import Foundation

#if os(macOS)
  import Darwin
#endif

public struct AutohandFeatureFlagSettings: Codable, Sendable {
  public var environment: String?
  public var remoteOverrides: [String: String]?
  public var usageV2: Bool?
  public var awsBedrockProvider: Bool?
  public var slashGoal: Bool?
  public var tokenUsageStatus: Bool?
  public var experimentalFork: Bool?
  public var experimentalClone: Bool?
  public var experimentalHandoff: Bool?

  public init(
    environment: String? = nil,
    remoteOverrides: [String: String]? = nil,
    usageV2: Bool? = nil,
    awsBedrockProvider: Bool? = nil,
    slashGoal: Bool? = nil,
    tokenUsageStatus: Bool? = nil,
    experimentalFork: Bool? = nil,
    experimentalClone: Bool? = nil,
    experimentalHandoff: Bool? = nil
  ) {
    self.environment = environment
    self.remoteOverrides = remoteOverrides
    self.usageV2 = usageV2
    self.awsBedrockProvider = awsBedrockProvider
    self.slashGoal = slashGoal
    self.tokenUsageStatus = tokenUsageStatus
    self.experimentalFork = experimentalFork
    self.experimentalClone = experimentalClone
    self.experimentalHandoff = experimentalHandoff
  }
}

public struct AutohandCLIConfiguration: Sendable {
  public var cwd: String
  public var cliPath: String?
  public var debug: Bool
  public var timeout: TimeInterval
  public var model: String?
  public var provider: String?
  public var apiKey: String?
  public var baseURL: String?
  public var port: Int?
  public var runSettings: [String: AnyCodable]?
  public var bare: Bool?
  public var noDaemon: Bool?
  public var syncSettings: Bool?
  public var searchEngine: String?
  public var maxRequests: Int?
  public var maxDurationSeconds: Int?
  public var profile: String?
  public var settingOverrides: [String]
  public var allowedTools: [String]
  public var disallowedTools: [String]
  public var idleLogout: Bool?
  public var unrestricted: Bool?
  public var autoMode: Bool?
  public var autoSkill: Bool?
  public var autoCommit: Bool?
  public var contextCompact: Bool?
  public var fork: String?
  /// Keep this run out of session history and synchronization.
  public var ephemeral: Bool
  /// Legacy compatibility; use ephemeral to disable persistence.
  public var persistSession: Bool?
  public var sessionId: String?
  public var resume: Bool?
  public var continueSession: Bool?
  public var sessionPath: String?
  public var autoSaveInterval: Int?
  public var agentsMdEnabled: Bool?
  public var agentsMdCreate: Bool?
  public var agentsMdPath: String?
  public var agentsMdAutoUpdate: Bool?
  public var maxTokens: Int?
  public var compressionThreshold: Double?
  public var summarizationThreshold: Double?
  public var skills: [String]
  public var skillSources: [String]
  public var installMissingSkills: Bool?
  public var maxIterations: Int?
  public var maxRuntime: Int?
  public var maxCost: Double?
  public var displayLanguage: String?
  public var systemPrompt: String?
  public var systemPromptFile: String?
  public var appendSystemPrompt: String?
  public var appendSystemPromptFile: String?
  public var mcpConfig: String?
  public var agents: String?
  public var pluginDirectory: String?
  public var temperature: Double?
  public var yolo: String?
  public var yoloTimeout: Int?
  public var features: AutohandFeatureFlagSettings?
  public var autohandAIAPIKey: String?
  public var autohandAIBaseURL: String?
  public var autohandAIPlan: String?
  public var extraArguments: [String]
  public var environment: [String: String]

  public init(
    cwd: String = FileManager.default.currentDirectoryPath,
    cliPath: String? = nil,
    debug: Bool = false,
    timeout: TimeInterval = 300,
    model: String? = nil,
    provider: String? = nil,
    apiKey: String? = nil,
    baseURL: String? = nil,
    port: Int? = nil,
    bare: Bool? = nil,
    noDaemon: Bool? = nil,
    syncSettings: Bool? = nil,
    searchEngine: String? = nil,
    maxRequests: Int? = nil,
    maxDurationSeconds: Int? = nil,
    profile: String? = nil,
    settingOverrides: [String] = [],
    allowedTools: [String] = [],
    disallowedTools: [String] = [],
    idleLogout: Bool? = nil,
    unrestricted: Bool? = nil,
    autoMode: Bool? = nil,
    autoSkill: Bool? = nil,
    autoCommit: Bool? = nil,
    contextCompact: Bool? = nil,
    fork: String? = nil,
    persistSession: Bool? = nil,
    ephemeral: Bool = false,
    sessionId: String? = nil,
    resume: Bool? = nil,
    continueSession: Bool? = nil,
    sessionPath: String? = nil,
    autoSaveInterval: Int? = nil,
    agentsMdEnabled: Bool? = nil,
    agentsMdCreate: Bool? = nil,
    agentsMdPath: String? = nil,
    agentsMdAutoUpdate: Bool? = nil,
    maxTokens: Int? = nil,
    compressionThreshold: Double? = nil,
    summarizationThreshold: Double? = nil,
    skills: [String] = [],
    skillSources: [String] = [],
    installMissingSkills: Bool? = nil,
    maxIterations: Int? = nil,
    maxRuntime: Int? = nil,
    maxCost: Double? = nil,
    displayLanguage: String? = nil,
    systemPrompt: String? = nil,
    systemPromptFile: String? = nil,
    appendSystemPrompt: String? = nil,
    appendSystemPromptFile: String? = nil,
    mcpConfig: String? = nil,
    agents: String? = nil,
    pluginDirectory: String? = nil,
    temperature: Double? = nil,
    yolo: String? = nil,
    yoloTimeout: Int? = nil,
    features: AutohandFeatureFlagSettings? = nil,
    runSettings: [String: AnyCodable]? = nil,
    autohandAIAPIKey: String? = nil,
    autohandAIBaseURL: String? = nil,
    autohandAIPlan: String? = nil,
    extraArguments: [String] = [],
    environment: [String: String] = [:]
  ) {
    self.cwd = cwd
    self.cliPath = cliPath
    self.debug = debug
    self.timeout = timeout
    self.model = model
    self.provider = provider
    self.apiKey = apiKey
    self.baseURL = baseURL
    self.port = port
    self.runSettings = runSettings
    self.bare = bare
    self.noDaemon = noDaemon
    self.syncSettings = syncSettings
    self.searchEngine = searchEngine
    self.maxRequests = maxRequests
    self.maxDurationSeconds = maxDurationSeconds
    self.profile = profile
    self.settingOverrides = settingOverrides
    self.allowedTools = allowedTools
    self.disallowedTools = disallowedTools
    self.idleLogout = idleLogout
    self.unrestricted = unrestricted
    self.autoMode = autoMode
    self.autoSkill = autoSkill
    self.autoCommit = autoCommit
    self.contextCompact = contextCompact
    self.fork = fork
    self.persistSession = persistSession
    self.ephemeral = ephemeral
    self.sessionId = sessionId
    self.resume = resume
    self.continueSession = continueSession
    self.sessionPath = sessionPath
    self.autoSaveInterval = autoSaveInterval
    self.agentsMdEnabled = agentsMdEnabled
    self.agentsMdCreate = agentsMdCreate
    self.agentsMdPath = agentsMdPath
    self.agentsMdAutoUpdate = agentsMdAutoUpdate
    self.maxTokens = maxTokens
    self.compressionThreshold = compressionThreshold
    self.summarizationThreshold = summarizationThreshold
    self.skills = skills
    self.skillSources = skillSources
    self.installMissingSkills = installMissingSkills
    self.maxIterations = maxIterations
    self.maxRuntime = maxRuntime
    self.maxCost = maxCost
    self.displayLanguage = displayLanguage
    self.systemPrompt = systemPrompt
    self.systemPromptFile = systemPromptFile
    self.appendSystemPrompt = appendSystemPrompt
    self.appendSystemPromptFile = appendSystemPromptFile
    self.mcpConfig = mcpConfig
    self.agents = agents
    self.pluginDirectory = pluginDirectory
    self.temperature = temperature
    self.yolo = yolo
    self.yoloTimeout = yoloTimeout
    self.features = features
    self.autohandAIAPIKey = autohandAIAPIKey
    self.autohandAIBaseURL = autohandAIBaseURL
    self.autohandAIPlan = autohandAIPlan
    self.extraArguments = extraArguments
    self.environment = environment
  }

  public var cliArguments: [String] {
    var arguments = ["--mode", "rpc"]
    if bare == true { arguments.append("--bare") }
    if noDaemon == true { arguments.append("--no-daemon") }
    append(&arguments, flag: "--sync-settings", value: syncSettings)
    append(&arguments, flag: "--search-engine", value: searchEngine)
    append(&arguments, flag: "--max-requests", value: maxRequests)
    append(&arguments, flag: "--max-duration", value: maxDurationSeconds)
    append(&arguments, flag: "--profile", value: profile)
    for value in settingOverrides { arguments.append(contentsOf: ["--set", value]) }
    for value in allowedTools { arguments.append(contentsOf: ["--allowed-tools", value]) }
    for value in disallowedTools { arguments.append(contentsOf: ["--disallowed-tools", value]) }
    if unrestricted == true { arguments.append("--unrestricted") }
    if autoMode == true { arguments.append("--auto-mode") }
    if autoSkill == true { arguments.append("--auto-skill") }
    if autoCommit == true { arguments.append("--auto-commit") }
    if idleLogout == false { arguments.append("--no-idle-logout") }
    if contextCompact == false { arguments.append("--no-context-compact") }
    if contextCompact == true { arguments.append("--context-compact") }
    if let fork { append(&arguments, flag: "--fork", value: fork) }
    else if let reference = sessionId ?? sessionPath { append(&arguments, flag: "--sdk-session-reference", value: reference) }
    else if resume == true || continueSession == true { arguments.append("--sdk-resume-last") }
    append(&arguments, flag: "--auto-save-interval", value: autoSaveInterval)
    if agentsMdEnabled == false { arguments.append("--no-agents-md") }
    if agentsMdEnabled == true { arguments.append("--agents-md") }
    if agentsMdCreate == true { arguments.append("--agents-md-create") }
    append(&arguments, flag: "--agents-md-path", value: agentsMdPath)
    if agentsMdAutoUpdate == true { arguments.append("--agents-md-auto-update") }
    append(&arguments, flag: "--max-tokens", value: maxTokens)
    append(&arguments, flag: "--compression-threshold", value: compressionThreshold)
    append(&arguments, flag: "--summarization-threshold", value: summarizationThreshold)
    if !skills.isEmpty {
      arguments.append(contentsOf: ["--skills", skills.joined(separator: ",")])
    }
    if !skillSources.isEmpty {
      arguments.append(contentsOf: ["--skill-sources", skillSources.joined(separator: ",")])
    }
    if installMissingSkills == true { arguments.append("--install-missing-skills") }
    append(&arguments, flag: "--max-iterations", value: maxIterations)
    append(&arguments, flag: "--max-runtime", value: maxRuntime)
    append(&arguments, flag: "--max-cost", value: maxCost)
    append(&arguments, flag: "--display-language", value: displayLanguage)
    append(&arguments, flag: "--model", value: model)
    append(&arguments, flag: "--sys-prompt", value: systemPrompt)
    append(&arguments, flag: "--system-prompt-file", value: systemPromptFile)
    append(&arguments, flag: "--append-sys-prompt", value: appendSystemPrompt)
    append(&arguments, flag: "--append-system-prompt-file", value: appendSystemPromptFile)
    append(&arguments, flag: "--mcp-config", value: mcpConfig)
    append(&arguments, flag: "--agents", value: agents)
    append(&arguments, flag: "--plugin-dir", value: pluginDirectory)
    append(&arguments, flag: "--temperature", value: temperature)
    append(&arguments, flag: "--yolo", value: yolo)
    append(&arguments, flag: "--timeout", value: yoloTimeout)
    if needsRuntimeSettings || environment["AUTOHAND_RUN_SETTINGS"] != nil { arguments.append(contentsOf: ["--sdk-settings-version", "1"]) }
    if ephemeral { arguments.append("--ephemeral") }
    arguments.append(contentsOf: extraArguments)
    return arguments
  }

  private func append(_ arguments: inout [String], flag: String, value: String?) {
    guard let value, !value.isEmpty else { return }
    arguments.append(contentsOf: [flag, value])
  }

  private func append<T>(_ arguments: inout [String], flag: String, value: T?) {
    guard let value else { return }
    arguments.append(contentsOf: [flag, String(describing: value)])
  }

  var cliEnvironment: [String: String] {
    var values = environment
    if let key = autohandAIAPIKey ?? (provider == "autohandai" ? apiKey : nil) { values["AUTOHAND_AI_API_KEY"] = key }
    if let url = autohandAIBaseURL ?? (provider == "autohandai" ? baseURL : nil) { values["AUTOHAND_AI_BASE_URL"] = url }
    if let autohandAIPlan { values["AUTOHAND_AI_PLAN"] = autohandAIPlan }
    if let provider { values["AUTOHAND_PROVIDER"] = provider }
    return values
  }
}

public enum AutohandCLIClientError: Error, Sendable, LocalizedError {
  case alreadyRunning
  case notRunning
  case launchFailed(String)
  case transport(String)
  case timeout(method: String, seconds: TimeInterval)
  case invalidResponse(String)
  case rpc(method: String, code: Int, message: String)

  public var errorDescription: String? {
    switch self {
    case .alreadyRunning: return "The Autohand CLI process is already running."
    case .notRunning: return "The Autohand CLI process is not running."
    case .launchFailed(let message): return "Unable to launch the Autohand CLI: \(message)"
    case .transport(let message): return "Autohand CLI transport failed: \(message)"
    case .timeout(let method, let seconds):
      return "RPC method \(method) timed out after \(seconds) seconds."
    case .invalidResponse(let message): return "Invalid Autohand CLI response: \(message)"
    case .rpc(let method, let code, let message):
      return "RPC method \(method) failed (\(code)): \(message)"
    }
  }
}

private struct EmptyParameters: Codable, Sendable {}

private struct PromptParameters: Codable, Sendable {
  let message: String
  var stopWhen: [String: String]? = nil
}

public struct AutohandPromptResult: Codable, Sendable {
  public let success: Bool
}

public struct AutohandApplyFlagSettingsResult: Codable, Sendable {
  public let success: Bool?
  public let ok: Bool?
}

private struct SupportedCommandsResult: Codable, Sendable {
  let commands: [String]
}

private struct FeatureSettingsContainer: Codable, Sendable {
  let features: AutohandFeatureFlagSettings
}

private struct ApplyFlagSettingsParameters: Codable, Sendable {
  let settings: FeatureSettingsContainer
}

private struct AutoresearchLifecyclePayload: Codable, Sendable {
  let active: Bool
  let goal: String?
  let iteration: Int?
  let maxIterations: Int?
  let runsLogged: Int
  let statusText: String
  let subcommand: String
  let message: String?
  let timestamp: String
}

/// macOS JSON-RPC client for the Autohand CLI subprocess.
///
/// Existing provider-backed `Agent` and `Runner` APIs remain cross-platform;
/// this client is the opt-in CLI surface for command and autoresearch parity.
@available(
  iOS, unavailable, message: "The Autohand CLI subprocess is available on macOS hosts only."
)
public final class AutohandCLIClient: @unchecked Sendable {
  public typealias EventHandler = @Sendable (AutohandCLIEvent) -> Void
  public typealias NotificationHandler = @Sendable (WireNotification) throws -> Void

  private let configuration: AutohandCLIConfiguration
  private let eventHandler: EventHandler?
  private let promptGate = RequestGate()
  private let lifecycleLock = NSLock()
  private let stateLock = NSLock()
  private let inputLock = NSLock()
  private var notificationObservers: [(UUID, NotificationHandler)] = []
  private var nextID = 0
  private var process: Process?
  private var input: FileHandle?
  private var output: FileHandle?
  private var responseRouter: ResponseRouter?
  private var activePrompt: PromptNotifications?

  public init(configuration: AutohandCLIConfiguration = .init(), onEvent: EventHandler? = nil) {
    self.configuration = configuration
    self.eventHandler = onEvent
  }

  /// Observe every packet alongside typed events. Callbacks must not block the protocol reader.
  @discardableResult
  public func onNotification(_ callback: @escaping NotificationHandler) -> @Sendable () -> Void {
    let token = UUID()
    stateLock.withLock { notificationObservers.append((token, callback)) }
    return { [weak self] in
      guard let self else { return }
      self.stateLock.withLock { self.notificationObservers.removeAll { $0.0 == token } }
    }
  }

  public var isRunning: Bool {
    stateLock.withLock {
      process?.isRunning == true && responseRouter?.isFinished == false
    }
  }

  public func start() throws {
    lifecycleLock.lock()
    defer { lifecycleLock.unlock() }

    let existing = stateLock.withLock { (process, responseRouter) }
    if let existingProcess = existing.0 {
      guard !existingProcess.isRunning || existing.1?.isFinished == true else {
        throw AutohandCLIClientError.alreadyRunning
      }
      closeGeneration()
    }

    try validateCLIArguments(Array(configuration.cliArguments.dropLast(configuration.extraArguments.count)))
    let runtimeSettings = try configuration.runtimeSettings()
    let envelope = configuration.needsRuntimeSettings
      ? String(data: try JSONSerialization.data(withJSONObject: runtimeSettings), encoding: .utf8) : nil
    let responses = ResponseRouter()
    try stateLock.withLock {
      guard process == nil else { throw AutohandCLIClientError.alreadyRunning }

      let process = Process()
      let stdinPipe = Pipe()
      let stdoutPipe = Pipe()
      let stderrPipe = Pipe()

      if let cliPath = configuration.cliPath, !cliPath.isEmpty {
        process.executableURL = URL(fileURLWithPath: cliPath)
        process.arguments = configuration.cliArguments
      } else {
        process.executableURL = URL(fileURLWithPath: "/usr/bin/env")
        process.arguments = ["autohand"] + configuration.cliArguments
      }
      process.currentDirectoryURL = URL(fileURLWithPath: configuration.cwd)
      process.standardInput = stdinPipe
      process.standardOutput = stdoutPipe
      process.standardError = stderrPipe
      process.environment = ProcessInfo.processInfo.environment.merging(
        ["AUTOHAND_STREAM_TOOL_OUTPUT": "1"], uniquingKeysWith: { _, new in new }
      ).merging(configuration.cliEnvironment, uniquingKeysWith: { _, new in new })

      if let envelope { process.environment?["AUTOHAND_RUN_SETTINGS"] = envelope }
      stdoutPipe.fileHandleForReading.readabilityHandler = { [weak self, responses] handle in
        let data = handle.availableData
        if data.isEmpty {
          responses.finish()
        } else {
          responses.append(data) { line in
            self?.handleNotificationLine(line)
          }
        }
      }
      let debug = configuration.debug
      stderrPipe.fileHandleForReading.readabilityHandler = { handle in
        let data = handle.availableData
        guard debug, !data.isEmpty, let text = String(data: data, encoding: .utf8) else { return }
        FileHandle.standardError.write(Data("[autohand-cli] \(text)".utf8))
      }
      process.terminationHandler = { [responses] _ in responses.finish() }

      do {
        try process.run()
      } catch {
        stdoutPipe.fileHandleForReading.readabilityHandler = nil
        throw AutohandCLIClientError.launchFailed(error.localizedDescription)
      }

      self.process = process
      self.input = stdinPipe.fileHandleForWriting
      self.output = stdoutPipe.fileHandleForReading
      self.responseRouter = responses
    }
    do {
      if configuration.features != nil {
        let _: AnyCodable = try requestBlocking(
          method: "autohand.getState",
          parameters: [String: String]())
      }
    } catch {
      closeGeneration()
      throw error
    }
  }

  public func close() {
    lifecycleLock.withLock {
      closeGeneration()
    }
  }

  private func closeGeneration() {
    let owned: (
      process: Process?, input: FileHandle?, output: FileHandle?, responses: ResponseRouter?
    ) = inputLock.withLock {
      stateLock.withLock {
        let owned = (process, input, output, responseRouter)
        self.process = nil
        self.input = nil
        self.output = nil
        self.responseRouter = nil
        return owned
      }
    }

    owned.output?.readabilityHandler = nil
    inputLock.withLock {
      try? owned.input?.close()
    }
    owned.responses?.finish()

    if let process = owned.process, process.isRunning {
      process.terminate()
      let deadline = Date().addingTimeInterval(2)
      while process.isRunning && deadline.timeIntervalSinceNow > 0 {
        Thread.sleep(forTimeInterval: 0.01)
      }
      #if os(macOS)
        if process.isRunning {
          _ = Darwin.kill(process.processIdentifier, SIGKILL)
        }
      #endif
      process.waitUntilExit()
    }
  }

  deinit {
    close()
  }

  public func prompt(_ message: String) async throws -> AutohandPromptResult {
    let result = try await run(message)
    return AutohandPromptResult(success: result.success)
  }

  /// Start a lazy, memoized run. Only the active run may issue step decisions.
  public func send(_ message: String, options: AutohandPromptOptions = .init()) -> AutohandRun {
    AutohandRun(wake: { [self] in promptGate.wake() }) { [self] cancellation in
      try runPromptBlocking(message, options: options, cancellation: cancellation)
    }
  }

  public func run(_ message: String, options: AutohandPromptOptions = .init()) async throws -> AutohandRunResult {
    try await send(message, options: options).wait()
  }

  private func runPromptBlocking(_ message: String, options: AutohandPromptOptions,
    cancellation: RequestCancellation) throws -> AutohandRunResult {
    guard promptGate.acquire(cancellation: cancellation) else { throw CancellationError() }
    defer { promptGate.release() }
    if cancellation.isCancelled { throw CancellationError() }
    let notifications = PromptNotifications()
    stateLock.withLock { activePrompt = notifications }
    defer { stateLock.withLock { activePrompt = nil } }
    let acknowledgement = PromptAcknowledgement()
    let requestCancellation = RequestCancellation()
    DispatchQueue.global().async { [self] in
      acknowledgement.complete(Result {
        try requestBlocking(method: "autohand.prompt", parameters: PromptParameters(
          message: message, stopWhen: options.stopWhen.isEmpty ? nil : ["mode": "host"]),
          cancellation: requestCancellation, ownsPromptGate: true)
      })
    }
    let deadline = Date().addingTimeInterval(configuration.timeout)
    var steps: [AgentStep] = []
    var output = ""
    var terminal: AutohandRunStatus?
    var evaluation: StepEvaluation?
    var decisionID: String?
    defer { evaluation?.cancel() }
    do {
      while deadline.timeIntervalSinceNow > 0 {
        if cancellation.isCancelled { throw CancellationError() }
        if case .failure(let error) = acknowledgement.result { throw error }
        if let terminal, case .success(let ack) = acknowledgement.result {
          return AutohandRunResult(success: ack.success, output: output, steps: steps, status: terminal)
        }
        if let result = evaluation?.result, let stepID = decisionID, terminal == nil {
          let stop = try result.get()
          evaluation?.cancel()
          evaluation = nil
          decisionID = nil
          if cancellation.isCancelled { throw CancellationError() }
          let response: AutohandPromptResult = try requestBlocking(method: "autohand.stepDecision",
            parameters: StepDecisionParameters(stepId: stepID, stop: stop))
          guard response.success else {
            throw AutohandCLIClientError.invalidResponse("CLI rejected the step decision")
          }
        }
        if let line = notifications.next() {
          guard let frame = try JSONSerialization.jsonObject(with: line) as? [String: Any],
            let method = frame["method"] as? String else { continue }
          let parameters = frame["params"] as? [String: Any]
          switch method {
          case "autohand.stepEnd" where !options.stopWhen.isEmpty && terminal == nil:
            guard let parameters, JSONSerialization.isValidJSONObject(parameters), evaluation == nil else {
              throw AutohandCLIClientError.invalidResponse("Invalid completed step")
            }
            let event = try JSONDecoder().decode(StepEndEvent.self,
              from: JSONSerialization.data(withJSONObject: parameters))
            guard !event.stepId.isEmpty, event.step.stepNumber == steps.count + 1 else {
              throw AutohandCLIClientError.invalidResponse("Invalid completed step sequence")
            }
            steps.append(event.step)
            decisionID = event.stepId
            evaluation = StepEvaluation(conditions: options.stopWhen, steps: steps)
          case "autohand.messageEnd": output = parameters?["content"] as? String ?? output
          case "autohand.turnEnd":
            terminal = parameters?["reason"] as? String == "stop_condition" ? .stopped
              : parameters?["reason"] as? String == "aborted" ? .aborted : .completed
            evaluation?.cancel()
            evaluation = nil
          default: break
          }
        } else if !isRunning {
          throw AutohandCLIClientError.transport("CLI closed before the prompt completed")
        } else {
          Thread.sleep(forTimeInterval: 0.005)
        }
      }
      throw AutohandCLIClientError.timeout(method: "autohand.prompt", seconds: configuration.timeout)
    } catch {
      evaluation?.cancel()
      if terminal == nil && isRunning {
        let _: AutohandPromptResult? = try? requestBlocking(method: "autohand.abort", parameters: EmptyParameters())
        let drainDeadline = Date().addingTimeInterval(min(configuration.timeout, 2))
        while drainDeadline.timeIntervalSinceNow > 0 && isRunning {
          guard let line = notifications.next() else {
            Thread.sleep(forTimeInterval: 0.005)
            continue
          }
          if let frame = try? JSONSerialization.jsonObject(with: line) as? [String: Any],
            frame["method"] as? String == "autohand.turnEnd" {
            terminal = .aborted
            break
          }
        }
        if terminal == nil { close() }
      }
      requestCancellation.cancel()
      throw error
    }
  }

  public func command(_ command: String, arguments: String? = nil) async throws
    -> AutohandPromptResult
  {
    let normalized = command.hasPrefix("/") ? command : "/\(command)"
    let suffix = arguments.flatMap { $0.isEmpty ? nil : " \($0)" } ?? ""
    return try await prompt(normalized + suffix)
  }

  public func deepResearch(_ topic: String) async throws -> AutohandPromptResult {
    try await command("/deep-research", arguments: topic)
  }

  public func autoresearch(_ objective: String) async throws -> AutohandPromptResult {
    try await command("/autoresearch", arguments: objective)
  }

  /// Return effective subagents, including inline and enabled extension agents.
  public func supportedAgents() async throws -> [AgentInfo] {
    let result: SupportedAgentsResult = try await request(
      method: "autohand.getSupportedAgents", parameters: EmptyParameters())
    return result.agents
  }

  public func supportedCommands() async throws -> [String] {
    let result: SupportedCommandsResult = try await request(
      method: "autohand.getSupportedCommands", parameters: EmptyParameters())
    return result.commands.map { $0.hasPrefix("/") ? $0 : "/\($0)" }
  }

  public func supportsCommand(_ command: String) async throws -> Bool {
    let normalized = command.hasPrefix("/") ? command : "/\(command)"
    return try await supportedCommands().contains(normalized)
  }

  public func applyFeatureSettings(
    _ features: AutohandFeatureFlagSettings
  ) async throws -> AutohandApplyFlagSettingsResult {
    try await request(
      method: "autohand.applyFlagSettings",
      parameters: ApplyFlagSettingsParameters(settings: .init(features: features)))
  }

  public func getSkillsRegistry(
    _ parameters: GetSkillsRegistryParameters = .init()
  ) async throws -> GetSkillsRegistryResult {
    try await request(method: "autohand.getSkillsRegistry", parameters: parameters)
  }

  public func installSkill(_ parameters: InstallSkillParameters) async throws
    -> InstallSkillResult
  {
    try await request(method: "autohand.installSkill", parameters: parameters)
  }

  public func listMCPServers() async throws -> MCPListServersResult {
    try await request(method: "autohand.mcp.listServers", parameters: EmptyParameters())
  }

  public func listMCPTools(
    _ parameters: MCPListToolsParameters = .init()
  ) async throws -> MCPListToolsResult {
    try await request(method: "autohand.mcp.listTools", parameters: parameters)
  }

  public func getMCPServerConfigs() async throws -> MCPGetServerConfigsResult {
    try await request(method: "autohand.mcp.getServerConfigs", parameters: EmptyParameters())
  }

  public func reset() async throws -> ConversationResetResult {
    try await request(method: "autohand.reset", parameters: EmptyParameters())
  }

  public func acknowledgePermission(
    _ parameters: PermissionAcknowledgementParameters
  ) async throws -> PermissionAcknowledgementResult {
    try await request(method: "autohand.permissionAcknowledged", parameters: parameters)
  }

  public func respondToDirectoryAccess(
    _ parameters: DirectoryAccessResponseParameters
  ) async throws -> DirectoryAccessResponseResult {
    try await request(method: "autohand.directoryAccessResponse", parameters: parameters)
  }

  public func acknowledgeDirectoryAccess(
    _ parameters: DirectoryAccessAcknowledgementParameters
  ) async throws -> DirectoryAccessAcknowledgementResult {
    try await request(method: "autohand.directoryAccessAcknowledged", parameters: parameters)
  }

  public func decideChanges(
    _ parameters: ChangesDecisionParameters
  ) async throws -> ChangesDecisionResult {
    try await request(method: "autohand.changesDecision", parameters: parameters)
  }

  public func sessionHistory(
    _ parameters: SessionHistoryParameters = .init()
  ) async throws -> SessionHistoryResult {
    try await request(method: "autohand.getHistory", parameters: parameters)
  }

  public func sessionDetails(
    _ parameters: SessionDetailsParameters
  ) async throws -> SessionDetailsResult {
    try await request(method: "autohand.getSession", parameters: parameters)
  }

  public func attachSession(
    _ parameters: SessionAttachParameters
  ) async throws -> SessionAttachResult {
    try await request(method: "autohand.session.attach", parameters: parameters)
  }

  public func setYoloMode(
    _ parameters: YoloSetParameters,
    useCompatibilityAlias: Bool = false
  ) async throws -> YoloSetResult {
    let method = useCompatibilityAlias ? "autohand.yolo.set" : "autohand.yoloSet"
    return try await request(method: method, parameters: parameters)
  }

  public func registerVscodeMCPTools(
    _ parameters: MCPSetVscodeToolsParameters
  ) async throws -> MCPSetVscodeToolsResult {
    try await request(method: "autohand.mcp.setVscodeTools", parameters: parameters)
  }

  public func completeMCPInvocation(
    _ parameters: MCPInvokeResponseParameters
  ) async throws -> MCPInvokeResponseResult {
    try await request(method: "autohand.mcp.invokeResponse", parameters: parameters)
  }

  public func recommendProjectLearning(
    _ parameters: LearnRecommendParameters = .init()
  ) async throws -> LearnRecommendResult {
    try await request(method: "autohand.learn.recommend", parameters: parameters)
  }

  public func updateProjectLearning() async throws -> LearnUpdateResult {
    try await request(method: "autohand.learn.update", parameters: EmptyParameters())
  }

  public func generateProjectLearning(
    _ parameters: LearnGenerateParameters
  ) async throws -> LearnGenerateResult {
    try await request(method: "autohand.learn.generate", parameters: parameters)
  }

  public func toolsRegistry() async throws -> ToolsRegistryResult {
    try await request(method: "autohand.getToolsRegistry", parameters: EmptyParameters())
  }

  public func setContextCompaction(
    _ parameters: ContextCompactionParameters
  ) async throws -> ContextCompactionResult {
    try await request(method: "autohand.setContextCompact", parameters: parameters)
  }

  public func createBrowserHandoff(
    _ parameters: BrowserHandoffCreateParameters = .init()
  ) async throws -> BrowserHandoffCreateResult {
    try await request(method: "autohand.browserHandoff.create", parameters: parameters)
  }

  public func attachBrowserHandoff(
    _ parameters: BrowserHandoffAttachParameters
  ) async throws -> BrowserHandoffAttachResult {
    try await request(method: "autohand.browserHandoff.attach", parameters: parameters)
  }

  public func attachLatestBrowserHandoff() async throws -> BrowserHandoffAttachResult {
    try await request(
      method: "autohand.browserHandoff.attachLatest", parameters: EmptyParameters())
  }

  public func startAutoMode(
    _ parameters: AutoModeStartParameters
  ) async throws -> AutoModeStartResult {
    try await request(method: "autohand.automode.start", parameters: parameters)
  }

  public func autoModeStatus() async throws -> AutoModeStatusResult {
    try await request(method: "autohand.automode.status", parameters: EmptyParameters())
  }

  public func pauseAutoMode() async throws -> AutoModeOperationResult {
    try await request(method: "autohand.automode.pause", parameters: EmptyParameters())
  }

  public func resumeAutoMode() async throws -> AutoModeOperationResult {
    try await request(method: "autohand.automode.resume", parameters: EmptyParameters())
  }

  public func cancelAutoMode(
    _ parameters: AutoModeCancelParameters = .init()
  ) async throws -> AutoModeOperationResult {
    try await request(method: "autohand.automode.cancel", parameters: parameters)
  }

  public func autoModeLog(
    _ parameters: AutoModeLogParameters = .init()
  ) async throws -> AutoModeLogResult {
    try await request(method: "autohand.automode.getLog", parameters: parameters)
  }

  public func goal() async throws -> GoalSnapshotResult {
    try await request(method: "autohand.goal.get", parameters: EmptyParameters())
  }

  public func createGoal(_ parameters: GoalCreateParameters) async throws -> GoalMutationRPCResult {
    try await request(method: "autohand.goal.create", parameters: parameters)
  }

  public func updateGoal(_ parameters: GoalUpdateParameters) async throws -> GoalMutationRPCResult {
    try await request(method: "autohand.goal.update", parameters: parameters)
  }

  public func clearGoal() async throws -> GoalMutationRPCResult {
    try await request(method: "autohand.goal.clear", parameters: EmptyParameters())
  }

  public func queueGoal(_ parameters: GoalCreateParameters) async throws -> GoalMutationRPCResult {
    try await request(method: "autohand.goal.queue", parameters: parameters)
  }

  public func startQueuedGoal() async throws -> GoalMutationRPCResult {
    try await request(method: "autohand.goal.startQueued", parameters: EmptyParameters())
  }

  public func goalTemplates() async throws -> GoalTemplatesResult {
    try await request(method: "autohand.goal.listTemplates", parameters: EmptyParameters())
  }

  public func startAutoresearch(_ parameters: AutoresearchStartParameters) async throws
    -> AutoresearchStartResult
  {
    try await request(method: "autohand.autoresearch.start", parameters: parameters)
  }

  public func autoresearchStatus() async throws -> AutoresearchStatusResult {
    try await request(method: "autohand.autoresearch.status", parameters: EmptyParameters())
  }

  public func stopAutoresearch() async throws -> AutoresearchStopResult {
    try await request(method: "autohand.autoresearch.stop", parameters: EmptyParameters())
  }

  public func autoresearchHistory() async throws -> AutoresearchHistoryResult {
    try await request(method: "autohand.autoresearch.history", parameters: EmptyParameters())
  }

  public func replayAutoresearch(_ parameters: AutoresearchReplayParameters) async throws
    -> AutoresearchReplayResult
  {
    try await request(method: "autohand.autoresearch.replay", parameters: parameters)
  }

  public func rescoreAutoresearch(_ parameters: AutoresearchRescoreParameters) async throws
    -> AutoresearchRescoreResult
  {
    try await request(method: "autohand.autoresearch.rescore", parameters: parameters)
  }

  public func compareAutoresearch(_ parameters: AutoresearchCompareParameters) async throws
    -> AutoresearchCompareResult
  {
    try await request(method: "autohand.autoresearch.compare", parameters: parameters)
  }

  public func autoresearchPareto() async throws -> AutoresearchParetoResult {
    try await request(method: "autohand.autoresearch.pareto", parameters: EmptyParameters())
  }

  public func pinAutoresearch(_ parameters: AutoresearchPinParameters) async throws
    -> AutoresearchPinResult
  {
    try await request(method: "autohand.autoresearch.pin", parameters: parameters)
  }

  public func pruneAutoresearch(
    _ parameters: AutoresearchPruneParameters = .init()
  ) async throws -> AutoresearchPruneResult {
    try await request(method: "autohand.autoresearch.prune", parameters: parameters)
  }

  /// Send an ordinary CLI RPC operation while preserving its full JSON result.
  public func rpc(_ method: String, parameters: [String: AnyCodable] = [:]) async throws -> [String: AnyCodable] {
    try await request(method: method, parameters: parameters)
  }

  public func setBrowserCapabilities(protocolVersion: Int, extensionVersion: String? = nil,
    tools: [String]) async throws -> [String: AnyCodable] {
    var params = ["protocolVersion": AnyCodable(protocolVersion), "tools": AnyCodable(tools)]
    if let extensionVersion { params["extensionVersion"] = AnyCodable(extensionVersion) }
    return try await rpc("autohand.browserCapabilities.set", parameters: params)
  }

  public func setPermissionMode(_ mode: String) async throws -> [String: AnyCodable] {
    try await rpc("autohand.permissionModeSet", parameters: ["mode": AnyCodable(mode)])
  }
  public func setMaxThinkingTokens(_ count: Int?) async throws -> [String: AnyCodable] {
    try await rpc("autohand.maxThinkingTokensSet", parameters: ["maxThinkingTokens": AnyCodable(count as Any? ?? NSNull())])
  }
  public func getState() async throws -> [String: AnyCodable] { try await rpc("autohand.getState") }
  public func getMessages() async throws -> [String: AnyCodable] { try await rpc("autohand.getMessages") }
  public func getSupportedModels() async throws -> [String: AnyCodable] { try await rpc("autohand.getSupportedModels") }
  public func getContextUsage() async throws -> [String: AnyCodable] { try await rpc("autohand.getContextUsage") }
  public func reloadPlugins() async throws -> [String: AnyCodable] { try await rpc("autohand.reloadPlugins") }
  public func getAccountInfo() async throws -> [String: AnyCodable] { try await rpc("autohand.getAccountInfo") }
  public func setModel(_ model: String) async throws -> [String: AnyCodable] {
    try await rpc("autohand.modelSet", parameters: ["model": AnyCodable(model)])
  }
  public func toggleMCPServer(_ name: String, enabled: Bool) async throws -> [String: AnyCodable] {
    try await rpc("autohand.mcp.toggleServer", parameters: ["serverName": AnyCodable(name), "enabled": AnyCodable(enabled)])
  }
  public func reconnectMCPServer(_ name: String) async throws -> [String: AnyCodable] {
    try await rpc("autohand.mcp.reconnectServer", parameters: ["serverName": AnyCodable(name)])
  }
  public func setMCPServers(_ servers: [String: AnyCodable]) async throws -> [String: AnyCodable] {
    try await rpc("autohand.mcp.setServers", parameters: ["servers": AnyCodable(servers.mapValues(\.value))])
  }
  public func setPlanMode(_ enabled: Bool) async throws -> [String: AnyCodable] {
    try await rpc("autohand.planModeSet", parameters: ["enabled": AnyCodable(enabled)])
  }
  public func respondToPermission(_ parameters: [String: AnyCodable]) async throws -> [String: AnyCodable] {
    try await rpc("autohand.permissionResponse", parameters: parameters)
  }

  private func request<Parameters: Encodable & Sendable, Result: Decodable & Sendable>(
    method: String,
    parameters: Parameters
  ) async throws -> Result {
    let cancellation = RequestCancellation()
    return try await withTaskCancellationHandler {
      try Task.checkCancellation()
      return try await performBlockingRPC { [self, cancellation] in
        try requestBlocking(
          method: method, parameters: parameters, cancellation: cancellation)
      }
    } onCancel: {
      cancellation.cancel()
      promptGate.wake()
    }
  }

  private func requestBlocking<Parameters: Encodable, Result: Decodable>(
    method: String,
    parameters: Parameters,
    cancellation: RequestCancellation? = nil,
    ownsPromptGate: Bool = false
  ) throws -> Result {
    let gate = method == "autohand.prompt" && !ownsPromptGate ? promptGate : nil
    if let gate {
      guard gate.acquire(cancellation: cancellation) else { throw CancellationError() }
    }
    defer { gate?.release() }

    if cancellation?.isCancelled == true { throw CancellationError() }
    let id = stateLock.withLock { () -> Int in
      nextID += 1
      return nextID
    }
    let parameterData = try JSONEncoder().encode(parameters)
    let parameterObject = try JSONSerialization.jsonObject(with: parameterData)
    let request: [String: Any] = [
      "jsonrpc": "2.0",
      "id": id,
      "method": method,
      "params": parameterObject,
    ]
    var encoded = try JSONSerialization.data(withJSONObject: request)
    encoded.append(0x0A)
    let connection = try inputLock.withLock {
      try stateLock.withLock { () throws -> (input: FileHandle, responses: ResponseRouter) in
        guard process?.isRunning == true, let input, let responseRouter else {
          throw AutohandCLIClientError.notRunning
        }
        return (input, responseRouter)
      }
    }
    let responses = connection.responses
    responses.register(id: id)
    defer { responses.unregister(id: id) }
    cancellation?.bind(responses: responses)
    defer { cancellation?.unbind(responses: responses) }
    if cancellation?.isCancelled == true { throw CancellationError() }
    do {
      try inputLock.withLock {
        let input = try stateLock.withLock { () throws -> FileHandle in
          guard process?.isRunning == true,
            self.input === connection.input,
            responseRouter === responses
          else {
            throw AutohandCLIClientError.notRunning
          }
          return connection.input
        }
        try input.write(contentsOf: encoded)
      }
    } catch {
      if error is AutohandCLIClientError { throw error }
      throw AutohandCLIClientError.transport(error.localizedDescription)
    }

    let deadline = Date().addingTimeInterval(max(configuration.timeout, 0.001))
    switch responses.take(id: id, until: deadline, cancellation: cancellation) {
    case .line(let line):
      guard let object = try JSONSerialization.jsonObject(with: line) as? [String: Any] else {
        throw AutohandCLIClientError.invalidResponse("Invalid JSON-RPC response for \(method)")
      }
      if let error = object["error"] as? [String: Any] {
        throw AutohandCLIClientError.rpc(
          method: method,
          code: error["code"] as? Int ?? 0,
          message: error["message"] as? String ?? "Unknown RPC error")
      }
      guard let result = object["result"] else {
        throw AutohandCLIClientError.invalidResponse("Missing result for \(method)")
      }
      let data = try JSONSerialization.data(withJSONObject: result)
      return try JSONDecoder().decode(Result.self, from: data)
    case .cancelled:
      throw CancellationError()
    case .finished:
      throw AutohandCLIClientError.transport("CLI stdout closed while waiting for \(method)")
    case .timeout:
      throw AutohandCLIClientError.timeout(method: method, seconds: configuration.timeout)
    }
  }

  private func handleNotificationLine(_ line: Data) {
    guard let object = try? JSONSerialization.jsonObject(with: line) as? [String: Any],
      let method = object["method"] as? String,
      object["id"] == nil
    else { return }
    let observers = stateLock.withLock { notificationObservers }
    for (_, observer) in observers {
      do {
        // Parse separately so reference-backed JSON values cannot leak mutations between observers.
        let packet = try JSONDecoder().decode(WireNotification.self, from: line)
        try observer(packet)
      } catch {
        // User observers cannot disrupt typed events or pending RPC responses.
      }
    }
    stateLock.withLock { activePrompt }?.append(line)
    handleNotification(method: method, parameters: object["params"])
  }

  private func handleNotification(method: String, parameters: Any?) {
    guard let eventHandler else { return }
    guard let parameters else {
      eventHandler(.rawNotification(method: method, params: AnyCodable(NSNull())))
      return
    }
    guard let parameters = parameters as? [String: Any] else {
      eventHandler(.rawNotification(method: method, params: AnyCodable(parameters)))
      return
    }
    guard JSONSerialization.isValidJSONObject(parameters),
      let data = try? JSONSerialization.data(withJSONObject: parameters)
    else { return }

    let fallback = {
      let payload = (try? JSONDecoder().decode([String: AnyCodable].self, from: data)) ?? [:]
      eventHandler(
        .notification(
          method: method, payload: payload, timestamp: parameters["timestamp"] as? String))
    }

    switch method {
    case "autohand.updateAvailable":
      guard let event = try? JSONDecoder().decode(UpdateAvailableEvent.self, from: data) else { return fallback() }
      eventHandler(.updateAvailable(event))
    case "autohand.skillAttachment":
      guard let event = try? JSONDecoder().decode(SkillAttachmentEvent.self, from: data) else { return fallback() }
      eventHandler(.skillAttachment(event))
    case "autohand.hook.programStatus":
      guard let event = try? JSONDecoder().decode(HookProgramStatusEvent.self, from: data) else { return fallback() }
      eventHandler(.hookProgramStatus(event))
    case "autohand.turnEnd":
      guard let event = try? JSONDecoder().decode(AutohandTurnEndEvent.self, from: data) else {
        return
      }
      eventHandler(.turnEnd(event))
    case "autohand.autoresearch.start", "autohand.autoresearch.status",
      "autohand.autoresearch.pause":
      guard
        let payload = try? JSONDecoder().decode(AutoresearchLifecyclePayload.self, from: data)
      else {
        return
      }
      let phase = method.split(separator: ".").last.map(String.init) ?? "status"
      eventHandler(
        .autoresearchLifecycle(
          .init(
            phase: phase,
            active: payload.active,
            goal: payload.goal,
            iteration: payload.iteration,
            maxIterations: payload.maxIterations,
            runsLogged: payload.runsLogged,
            statusText: payload.statusText,
            subcommand: payload.subcommand,
            message: payload.message,
            timestamp: payload.timestamp)))
    case "autohand.autoresearch.event":
      guard let event = try? JSONDecoder().decode(AutoresearchOperationEvent.self, from: data)
      else {
        return
      }
      eventHandler(.autoresearchOperation(event))
    case "autohand.automode.iteration":
      guard let event = try? JSONDecoder().decode(AutoModeIterationEvent.self, from: data) else {
        return
      }
      eventHandler(.autoModeIteration(event))
    case "autohand.automode.complete":
      guard let event = try? JSONDecoder().decode(AutoModeCompleteEvent.self, from: data) else {
        return
      }
      eventHandler(.autoModeComplete(event))
    case "autohand.automode.error":
      guard let event = try? JSONDecoder().decode(AutoModeErrorEvent.self, from: data) else {
        return
      }
      eventHandler(.autoModeError(event))
    case "autohand.hook.preTool":
      guard let event = try? JSONDecoder().decode(HookPreToolEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookPreTool(event))
    case "autohand.hook.postTool":
      guard let event = try? JSONDecoder().decode(HookPostToolEvent.self, from: data),
        event.duration.isFinite
      else {
        fallback()
        return
      }
      eventHandler(.hookPostTool(event))
    case "autohand.hook.fileModified":
      guard let event = try? JSONDecoder().decode(HookFileModifiedEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookFileModified(event))
    case "autohand.hook.prePrompt":
      guard let event = try? JSONDecoder().decode(HookPrePromptEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookPrePrompt(event))
    case "autohand.hook.postResponse":
      guard let event = try? JSONDecoder().decode(HookPostResponseEvent.self, from: data),
        event.duration.isFinite
      else {
        fallback()
        return
      }
      eventHandler(.hookPostResponse(event))
    case "autohand.hook.sessionError":
      guard let event = try? JSONDecoder().decode(HookSessionErrorEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookSessionError(event))
    case "autohand.hook.stop":
      guard let event = try? JSONDecoder().decode(HookStopEvent.self, from: data),
        event.duration.isFinite
      else {
        fallback()
        return
      }
      eventHandler(.hookStop(event))
    case "autohand.hook.sessionStart":
      guard let event = try? JSONDecoder().decode(HookSessionStartEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookSessionStart(event))
    case "autohand.hook.sessionEnd":
      guard let event = try? JSONDecoder().decode(HookSessionEndEvent.self, from: data),
        event.duration.isFinite
      else {
        fallback()
        return
      }
      eventHandler(.hookSessionEnd(event))
    case "autohand.hook.subagentStop":
      guard let event = try? JSONDecoder().decode(HookSubagentStopEvent.self, from: data),
        event.duration.isFinite
      else {
        fallback()
        return
      }
      eventHandler(.hookSubagentStop(event))
    case "autohand.hook.permissionRequest":
      guard let event = try? JSONDecoder().decode(HookPermissionRequestEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookPermissionRequest(event))
    case "autohand.hook.notification":
      guard let event = try? JSONDecoder().decode(HookNotificationEvent.self, from: data) else {
        fallback()
        return
      }
      eventHandler(.hookNotification(event))
    case "autohand.hook.contextCompacted":
      guard let event = try? JSONDecoder().decode(HookContextCompactedEvent.self, from: data),
        event.croppedCount >= 0, event.usagePercent.isFinite, event.usagePercent >= 0
      else {
        fallback()
        return
      }
      eventHandler(.hookContextCompacted(event))
    case "autohand.hook.contextOverflow":
      guard let event = try? JSONDecoder().decode(HookContextOverflowEvent.self, from: data),
        event.tokensBefore >= 0, event.tokensAfter >= 0, event.croppedCount >= 0,
        event.usagePercent.isFinite, event.usagePercent >= 0
      else {
        fallback()
        return
      }
      eventHandler(.hookContextOverflow(event))
    case "autohand.hook.contextWarning":
      guard let event = try? JSONDecoder().decode(HookContextWarningEvent.self, from: data),
        event.usagePercent.isFinite, event.usagePercent >= 0, event.remainingTokens >= 0
      else {
        fallback()
        return
      }
      eventHandler(.hookContextWarning(event))
    case "autohand.hook.contextCritical":
      guard let event = try? JSONDecoder().decode(HookContextCriticalEvent.self, from: data),
        event.usagePercent.isFinite, event.usagePercent >= 0, event.remainingTokens >= 0
      else {
        fallback()
        return
      }
      eventHandler(.hookContextCritical(event))
    case "autohand.mcp.invokeRequest":
      guard let event = try? JSONDecoder().decode(MCPInvocationRequestEvent.self, from: data) else {
        return
      }
      eventHandler(.mcpInvocationRequest(event))
    case "autohand.mcp.toolsChanged":
      guard let event = try? JSONDecoder().decode(MCPToolsChangedEvent.self, from: data) else {
        return
      }
      eventHandler(.mcpToolsChanged(event))
    case "autohand.learn.progress":
      guard let event = try? JSONDecoder().decode(LearnProgressEvent.self, from: data) else {
        return
      }
      eventHandler(.learnProgress(event))
    default:
      fallback()
    }
  }
}

private final class RequestCancellation: @unchecked Sendable {
  private let lock = NSLock()
  private var cancelled = false
  private weak var responses: ResponseRouter?

  var isCancelled: Bool { lock.withLock { cancelled } }

  func cancel() {
    let responses = lock.withLock { () -> ResponseRouter? in
      cancelled = true
      return self.responses
    }
    responses?.wake()
  }

  func bind(responses: ResponseRouter) {
    let alreadyCancelled = lock.withLock { () -> Bool in
      self.responses = responses
      return cancelled
    }
    if alreadyCancelled { responses.wake() }
  }

  func unbind(responses: ResponseRouter) {
    lock.withLock {
      if self.responses === responses { self.responses = nil }
    }
  }
}

private final class RequestGate: @unchecked Sendable {
  private let condition = NSCondition()
  private var occupied = false

  func acquire(cancellation: RequestCancellation?) -> Bool {
    condition.lock()
    defer { condition.unlock() }
    while occupied && cancellation?.isCancelled != true {
      condition.wait()
    }
    guard cancellation?.isCancelled != true else { return false }
    occupied = true
    return true
  }

  func release() {
    condition.lock()
    occupied = false
    condition.broadcast()
    condition.unlock()
  }

  func wake() {
    condition.lock()
    condition.broadcast()
    condition.unlock()
  }
}

private enum ResponseWaitResult {
  case line(Data)
  case cancelled
  case finished
  case timeout
}

/// Frames stdout once and dispatches responses by JSON-RPC ID.
///
/// A caller may abandon its waiter without leaving a stale response for the
/// next request. Notifications are delivered independently of request waits.
private final class ResponseRouter: @unchecked Sendable {
  private let condition = NSCondition()
  private let appendLock = NSLock()
  private var buffer = Data()
  private var pending: Set<Int> = []
  private var responses: [Int: Data] = [:]
  private var finished = false

  var isFinished: Bool {
    condition.withLock { finished }
  }

  func append(_ data: Data, onNotification: (Data) -> Void) {
    appendLock.withLock {
      var framed: [Data] = []
      condition.lock()
      buffer.append(data)
      while let newline = buffer.firstIndex(of: 0x0A) {
        framed.append(buffer.prefix(upTo: newline))
        buffer.removeSubrange(...newline)
      }
      condition.unlock()

      for line in framed {
        guard let object = try? JSONSerialization.jsonObject(with: line) as? [String: Any]
        else { continue }
        if let id = object["id"] as? Int {
          condition.lock()
          if pending.contains(id) {
            responses[id] = line
            condition.broadcast()
          }
          condition.unlock()
        } else if object["method"] is String {
          onNotification(line)
        }
      }
    }
  }

  func register(id: Int) {
    condition.lock()
    pending.insert(id)
    responses.removeValue(forKey: id)
    condition.unlock()
  }

  func unregister(id: Int) {
    condition.lock()
    pending.remove(id)
    responses.removeValue(forKey: id)
    condition.unlock()
  }

  func take(
    id: Int,
    until deadline: Date,
    cancellation: RequestCancellation?
  ) -> ResponseWaitResult {
    condition.lock()
    defer { condition.unlock() }
    while responses[id] == nil && !finished && cancellation?.isCancelled != true
      && deadline.timeIntervalSinceNow > 0
    {
      condition.wait(until: deadline)
    }
    if let line = responses.removeValue(forKey: id) { return .line(line) }
    if cancellation?.isCancelled == true { return .cancelled }
    if finished { return .finished }
    return .timeout
  }

  func wake() {
    condition.lock()
    condition.broadcast()
    condition.unlock()
  }

  func finish() {
    condition.lock()
    finished = true
    condition.broadcast()
    condition.unlock()
  }

}

private struct StepDecisionParameters: Codable, Sendable {
  let stepId: String
  let stop: Bool
}

private final class PromptAcknowledgement: @unchecked Sendable {
  private let lock = NSLock()
  private var stored: Result<AutohandPromptResult, any Error>?
  var result: Result<AutohandPromptResult, any Error>? { lock.withLock { stored } }
  func complete(_ result: Result<AutohandPromptResult, any Error>) { lock.withLock { stored = result } }
}

private final class PromptNotifications: @unchecked Sendable {
  private let lock = NSLock()
  private var frames: [Data] = []
  private var cursor = 0
  func append(_ data: Data) { lock.withLock { frames.append(data) } }
  func next() -> Data? {
    lock.withLock {
      guard cursor < frames.count else { return nil }
      let result = frames[cursor]
      cursor += 1
      if cursor >= 256 { frames.removeFirst(cursor); cursor = 0 }
      return result
    }
  }
}

/// A lazy run with a stable result. Abort is scoped to this run, including while queued.
@available(iOS, unavailable, message: "The Autohand CLI subprocess is available on macOS hosts only.")
public final class AutohandRun: @unchecked Sendable {
  private let lock = NSLock()
  private let cancellation = RequestCancellation()
  private let operation: @Sendable (RequestCancellation) throws -> AutohandRunResult
  private let wake: @Sendable () -> Void
  private var task: Task<AutohandRunResult, any Error>?

  fileprivate init(wake: @escaping @Sendable () -> Void,
    operation: @escaping @Sendable (RequestCancellation) throws -> AutohandRunResult) {
    self.operation = operation
    self.wake = wake
  }

  public func abort() { cancellation.cancel(); wake() }

  public func wait() async throws -> AutohandRunResult {
    let task = lock.withLock {
      if let stored = self.task { return stored }
      let created = Task { [self] in
        try await performBlockingRPC { [self] in try operation(cancellation) }
      }
      self.task = created
      return created
    }
    return try await withTaskCancellationHandler { try await task.value } onCancel: { self.abort() }
  }
}

/// Pipe waits must not occupy a thread in Swift's cooperative executor.
private func performBlockingRPC<Value: Sendable>(
  _ operation: @escaping @Sendable () throws -> Value
) async throws -> Value {
  try await withCheckedThrowingContinuation { continuation in
    DispatchQueue.global().async {
      continuation.resume(with: Result(catching: operation))
    }
  }
}
