import Foundation

public struct ProcessMonitor {
    public init() {}

    public func topProcesses(limit: Int = 5) -> [ProcessSample] {
        processes(limit: limit)
            .sorted { lhs, rhs in
                if lhs.cpuPercent == rhs.cpuPercent {
                    return lhs.memoryBytes > rhs.memoryBytes
                }
                return lhs.cpuPercent > rhs.cpuPercent
            }
            .prefix(limit)
            .map { $0 }
    }

    public func processes(limit: Int = 200) -> [ProcessSample] {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/bin/ps")
        process.arguments = ["-axo", "pid=,comm=,%cpu=,rss=", "-r"]

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()

        do {
            try process.run()
            process.waitUntilExit()
        } catch {
            return []
        }

        guard process.terminationStatus == 0 else {
            return []
        }

        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        guard let output = String(data: data, encoding: .utf8) else {
            return []
        }

        return output
            .split(separator: "\n")
            .compactMap(parseProcessLine)
            .filter { $0.pid > 0 }
            .prefix(limit)
            .map { $0 }
    }

    private func parseProcessLine(_ line: Substring) -> ProcessSample? {
        let parts = line.split(maxSplits: 3, omittingEmptySubsequences: true, whereSeparator: { $0 == " " || $0 == "\t" })
        guard parts.count == 4,
              let pid = Int32(parts[0]),
              let cpu = Double(parts[2]),
              let rssKilobytes = UInt64(parts[3])
        else {
            return nil
        }

        let executableName = URL(fileURLWithPath: String(parts[1])).lastPathComponent
        return ProcessSample(
            pid: pid,
            name: executableName.isEmpty ? String(parts[1]) : executableName,
            cpuPercent: cpu,
            memoryBytes: rssKilobytes * 1024
        )
    }
}
