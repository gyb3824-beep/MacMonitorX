import Foundation

public struct DeveloperToolMonitor {
    private let processMonitor: ProcessMonitor

    public init(processMonitor: ProcessMonitor = ProcessMonitor()) {
        self.processMonitor = processMonitor
    }

    public func sample() -> [DeveloperToolUsage] {
        let processes = processMonitor.processes(limit: 200)

        return DeveloperToolKind.allCases.map { kind in
            let matches = processes.filter { process in
                kind.processNameHints.contains { hint in
                    process.name.localizedCaseInsensitiveContains(hint)
                }
            }

            return DeveloperToolUsage(
                kind: kind,
                processCount: matches.count,
                cpuPercent: matches.reduce(0) { $0 + $1.cpuPercent },
                memoryBytes: matches.reduce(0) { $0 + $1.memoryBytes }
            )
        }
    }
}
