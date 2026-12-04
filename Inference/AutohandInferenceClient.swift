// Copyright Autohand. SPDX-License-Identifier: Apache-2.0
import Foundation

/// Errors contain neither the bearer token nor upstream message bodies.
public enum AutohandInferenceError: Error, Equatable, Sendable {
    case httpStatus(Int)
    case invalidResponse
    case invalidEvent
    case incompleteStream
    case insecureEndpoint
    case transport(URLError.Code)
}

/// Streams chat completions to Apple clients without a subprocess or vendor SDK.
public struct AutohandInferenceClient: Sendable {
    private let apiKey: String
    private let baseURL: URL
    private let session: URLSession

    /// The endpoint is a trusted HTTPS API root, including its version path.
    public init(apiKey: String, baseURL: URL = URL(string: "https://api.autohand.ai/v1")!,
                session: URLSession = .shared) {
        self.apiKey = apiKey
        self.baseURL = baseURL
        self.session = session
    }

    /// Send an encoded chat completion with `stream: true`. Each element is one
    /// SSE data payload. The caller decodes the payload according to the model API.
    /// Iteration succeeds only after the endpoint sends its [DONE] marker.
    public func streamChat(request body: Data) -> AsyncThrowingStream<Data, Error> {
        AsyncThrowingStream { continuation in
            let task = Task {
                do {
                    try Task.checkCancellation()
                    guard baseURL.scheme?.lowercased() == "https" else {
                        throw AutohandInferenceError.insecureEndpoint
                    }
                    var request = Self.request(apiKey: apiKey, baseURL: baseURL)
                    request.setValue("text/event-stream", forHTTPHeaderField: "Accept")
                    request.httpBody = body
                    let (bytes, response) = try await session.bytes(for: request, delegate: RejectRedirects())
                    guard let response = response as? HTTPURLResponse else {
                        throw AutohandInferenceError.invalidResponse
                    }
                    guard (200..<300).contains(response.statusCode) else {
                        throw AutohandInferenceError.httpStatus(response.statusCode)
                    }
                    guard response.mimeType?.lowercased() == "text/event-stream" else {
                        throw AutohandInferenceError.invalidResponse
                    }
                    var parser = EventParser()
                    for try await byte in bytes {
                        if let data = try parser.receive(byte) {
                            if data == EventParser.done {
                                continuation.finish()
                                return
                            }
                            if case .terminated = continuation.yield(data) { return }
                        }
                    }
                    throw AutohandInferenceError.incompleteStream
                } catch is CancellationError {
                    continuation.finish(throwing: CancellationError())
                } catch let error as URLError {
                    if error.code == .cancelled {
                        continuation.finish(throwing: CancellationError())
                    } else {
                        continuation.finish(throwing: AutohandInferenceError.transport(error.code))
                    }
                } catch let error as AutohandInferenceError {
                    continuation.finish(throwing: error)
                } catch {
                    continuation.finish(throwing: AutohandInferenceError.invalidResponse)
                }
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }

    /// Common request used by the code-agent provider and the inference product.
    package static func request(apiKey: String, baseURL: URL) -> URLRequest {
        var request = URLRequest(url: baseURL.appendingPathComponent("chat/completions"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        return request
    }
}

// Never replay prompts or credentials to an endpoint chosen by an HTTP redirect.
private final class RejectRedirects: NSObject, URLSessionTaskDelegate {
    func urlSession(_ session: URLSession, task: URLSessionTask,
                    willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest,
                    completionHandler: @escaping @Sendable (URLRequest?) -> Void) {
        completionHandler(nil)
    }
}

private struct EventParser {
    static let done = Data("[DONE]".utf8)
    private static let maxBytes = 4 * 1024 * 1024
    private var line = Data()
    private var event = Data()
    private var hasData = false
    private var afterCR = false
    private var firstLine = true

    mutating func receive(_ byte: UInt8) throws -> Data? {
        if afterCR {
            afterCR = false
            if byte == 10 { return nil }
        }
        if byte != 10 && byte != 13 {
            guard line.count < Self.maxBytes else { throw AutohandInferenceError.invalidEvent }
            line.append(byte)
            return nil
        }
        afterCR = byte == 13
        defer {
            line.removeAll(keepingCapacity: true)
            firstLine = false
        }
        if firstLine && line.starts(with: [0xef, 0xbb, 0xbf]) {
            line = Data(line.dropFirst(3))
        }
        if line.isEmpty {
            guard hasData else { return nil }
            defer {
                event = Data()
                hasData = false
            }
            return event
        }
        guard let text = String(data: line, encoding: .utf8) else {
            throw AutohandInferenceError.invalidEvent
        }
        let parts = text.split(separator: ":", maxSplits: 1, omittingEmptySubsequences: false)
        guard parts.first == "data" else { return nil }
        var value = parts.count == 2 ? parts[1] : Substring()
        if value.first == " " { value = value.dropFirst() }
        guard event.count + value.utf8.count + (hasData ? 1 : 0) <= Self.maxBytes else {
            throw AutohandInferenceError.invalidEvent
        }
        if hasData { event.append(10) }
        event.append(contentsOf: value.utf8)
        hasData = true
        return nil
    }
}
