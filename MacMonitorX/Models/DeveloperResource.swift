import Foundation

public enum DeveloperToolKind: String, CaseIterable, Identifiable, Sendable {
    case vscode = "VSCode"
    case xcode = "Xcode"
    case terminal = "Terminal"
    case docker = "Docker"
    case python = "Python"
    case node = "Node"
    case git = "Git"
    case ollama = "Ollama"

    public var id: String { rawValue }

    public var processNameHints: [String] {
        switch self {
        case .vscode:
            return ["Code", "Visual Studio Code"]
        case .xcode:
            return ["Xcode", "xcodebuild", "SourceKitService"]
        case .terminal:
            return ["Terminal", "iTerm2", "Warp"]
        case .docker:
            return ["Docker", "com.docker", "dockerd"]
        case .python:
            return ["python", "python3", "Python"]
        case .node:
            return ["node", "npm", "pnpm", "yarn"]
        case .git:
            return ["git"]
        case .ollama:
            return ["ollama", "Ollama"]
        }
    }
}

public struct DeveloperToolUsage: Identifiable, Equatable, Sendable {
    public var id: DeveloperToolKind { kind }
    public var kind: DeveloperToolKind
    public var processCount: Int
    public var cpuPercent: Double
    public var memoryBytes: UInt64

    public init(kind: DeveloperToolKind, processCount: Int, cpuPercent: Double, memoryBytes: UInt64) {
        self.kind = kind
        self.processCount = processCount
        self.cpuPercent = cpuPercent
        self.memoryBytes = memoryBytes
    }
}

public struct FolderUsage: Identifiable, Equatable, Sendable {
    public var id: String { path }
    public var name: String
    public var path: String
    public var bytes: UInt64
    public var isAccessible: Bool

    public init(name: String, path: String, bytes: UInt64, isAccessible: Bool) {
        self.name = name
        self.path = path
        self.bytes = bytes
        self.isAccessible = isAccessible
    }
}
