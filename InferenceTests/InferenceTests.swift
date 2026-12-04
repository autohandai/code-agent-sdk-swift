import Foundation
import XCTest
import AutohandInference

final class InferenceTests: XCTestCase {
    private func client(_ fixture: String) -> AutohandInferenceClient {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [FixtureProtocol.self]
        return AutohandInferenceClient(
            apiKey: "mock-key",
            baseURL: URL(string: "https://fixture.invalid/\(fixture)/v1")!,
            session: URLSession(configuration: config)
        )
    }

    private func collect(_ fixture: String) async throws -> [Data] {
        var events: [Data] = []
        for try await event in client(fixture).streamChat(request: Data(#"{"stream":true}"#.utf8)) {
            events.append(event)
        }
        return events
    }

    func testChunkedUTF8MultilineAndCommentedSSE() async throws {
        let events = try await collect("success")
        XCTAssertEqual(events.map { String(decoding: $0, as: UTF8.self) }, ["{\"text\":\n\"kākā\"}", "{\"done\":true}"])
    }

    func testStatusDoesNotExposeBody() async throws {
        do {
            _ = try await collect("denied")
            XCTFail("expected an HTTP failure")
        } catch let error as AutohandInferenceError {
            XCTAssertEqual(error, .httpStatus(403))
            XCTAssertFalse(String(describing: error).contains("private"))
        }
    }

    func testTruncatedStreamDoesNotReturnSuccess() async throws {
        do {
            _ = try await collect("truncated")
            XCTFail("expected a truncated stream")
        } catch let error as AutohandInferenceError {
            XCTAssertEqual(error, .incompleteStream)
        }
    }

    func testMalformedUTF8Fails() async throws {
        do {
            _ = try await collect("malformed")
            XCTFail("expected a malformed stream")
        } catch let error as AutohandInferenceError {
            XCTAssertEqual(error, .invalidEvent)
        }
    }

    func testCancellingConsumerStopsUpstreamRequest() async throws {
        let started = expectation(description: "consumer received first event")
        let stopped = expectation(forNotification: .init("InferenceFixtureStopped"), object: nil)
        let client = client("hanging")
        let task = Task {
            for try await _ in client.streamChat(request: Data(#"{"stream":true}"#.utf8)) {
                started.fulfill()
            }
        }
        await fulfillment(of: [started], timeout: 3)
        task.cancel()
        _ = await task.result
        await fulfillment(of: [stopped], timeout: 3)
    }

    func testDoneStopsServerThatKeepsConnectionOpen() async throws {
        let stopped = expectation(forNotification: .init("InferenceFixtureStopped"), object: nil)
        let events = try await collect("keep-open")
        XCTAssertEqual(events, [Data("{}".utf8)])
        await fulfillment(of: [stopped], timeout: 3)
    }

    func testInsecureEndpointRefusesCredential() async throws {
        let client = AutohandInferenceClient(apiKey: "mock-key", baseURL: URL(string: "http://fixture.invalid")!)
        do {
            for try await _ in client.streamChat(request: Data()) {}
            XCTFail("expected insecure endpoint failure")
        } catch let error as AutohandInferenceError {
            XCTAssertEqual(error, .insecureEndpoint)
        }
    }

    func testUnexpectedContentType() async throws {
        do {
            _ = try await collect("wrong-type")
            XCTFail("expected a content-type failure")
        } catch let error as AutohandInferenceError {
            XCTAssertEqual(error, .invalidResponse)
        }
    }
}

private final class FixtureProtocol: URLProtocol, @unchecked Sendable {
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        let path = request.url!.pathComponents
        XCTAssertEqual(Array(path.suffix(3)), ["v1", "chat", "completions"])
        XCTAssertEqual(request.httpMethod, "POST")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Authorization"), "Bearer mock-key")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Content-Type"), "application/json")
        XCTAssertEqual(request.value(forHTTPHeaderField: "Accept"), "text/event-stream")
        let stream = request.httpBodyStream
        stream?.open()
        defer { stream?.close() }
        var buffer = [UInt8](repeating: 0, count: 1024)
        let count = stream?.read(&buffer, maxLength: buffer.count) ?? 0
        let body = request.httpBody ?? Data(buffer.prefix(max(count, 0)))
        XCTAssertEqual(body, Data(#"{"stream":true}"#.utf8))
        let fixture = path[1]
        let response = HTTPURLResponse(url: request.url!, statusCode: fixture == "denied" ? 403 : 200,
            httpVersion: "HTTP/1.1", headerFields: ["Content-Type": fixture == "wrong-type" ? "text/html" : "text/event-stream; charset=utf-8"])!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        let bytes: Data
        switch fixture {
        case "keep-open": bytes = Data("data: {}\n\ndata: [DONE]\n\n".utf8)
        case "hanging": bytes = Data("data: {}\n\n".utf8)
        case "denied": bytes = Data("private".utf8)
        case "truncated": bytes = Data("data: {}\n\n".utf8)
        case "malformed": bytes = Data("data: ".utf8) + Data([0xff, 0x0a, 0x0a])
        default: bytes = Data(": keepalive\r\n\r\nevent: message\r\ndata:{\"text\":\r\ndata: \"kākā\"}\r\n\r\ndata: {\"done\":true}\n\ndata:[DONE]\n\n".utf8)
        }
        for index in bytes.indices {
            client?.urlProtocol(self, didLoad: Data([bytes[index]]))
        }
        if !["hanging", "keep-open"].contains(fixture) { client?.urlProtocolDidFinishLoading(self) }
    }
    override func stopLoading() {
        if ["hanging", "keep-open"].contains(request.url?.pathComponents.dropFirst().first ?? "") {
            NotificationCenter.default.post(name: .init("InferenceFixtureStopped"), object: nil)
        }
    }
}
