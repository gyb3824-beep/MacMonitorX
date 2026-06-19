import Foundation

public struct AnalysisRule: Sendable {
    public var id: String
    public var evaluate: @Sendable (SystemSnapshot) -> Recommendation?

    public init(id: String, evaluate: @escaping @Sendable (SystemSnapshot) -> Recommendation?) {
        self.id = id
        self.evaluate = evaluate
    }
}

public struct RuleEngine: Sendable {
    private let rules: [AnalysisRule]

    public init(rules: [AnalysisRule] = RuleEngine.defaultRules) {
        self.rules = rules
    }

    public func evaluate(_ snapshot: SystemSnapshot) -> [Recommendation] {
        rules.compactMap { $0.evaluate(snapshot) }
    }

    public static let defaultRules: [AnalysisRule] = [
        AnalysisRule(id: "high-cpu") { snapshot in
            guard snapshot.cpu.usagePercent >= 85 else { return nil }
            return Recommendation(
                id: "high-cpu",
                severity: .high,
                titleEN: "CPU pressure is high",
                titleZH: "CPU 压力较高",
                detailEN: "CPU usage is \(MetricFormatters.percent(snapshot.cpu.usagePercent)), which can slow builds, model inference, and UI responsiveness.",
                detailZH: "当前 CPU 使用率为 \(MetricFormatters.percent(snapshot.cpu.usagePercent))，可能影响编译、模型推理和界面响应。",
                actionEN: "Check the top processes and pause heavy build, training, or indexing jobs if they are not needed.",
                actionZH: "查看高占用进程，暂停不必要的编译、训练或索引任务。"
            )
        },
        AnalysisRule(id: "memory-pressure") { snapshot in
            guard snapshot.memory.usagePercent >= 82 else { return nil }
            let chrome = snapshot.topProcesses.first { $0.name.localizedCaseInsensitiveContains("chrome") }
            let titleEN = chrome == nil ? "Memory pressure is elevated" : "Chrome is using significant memory"
            let titleZH = chrome == nil ? "内存压力较高" : "Chrome 正在占用较多内存"
            return Recommendation(
                id: "memory-pressure",
                severity: snapshot.memory.usagePercent >= 92 ? .high : .medium,
                titleEN: titleEN,
                titleZH: titleZH,
                detailEN: "Memory usage is \(MetricFormatters.percent(snapshot.memory.usagePercent)) of \(MetricFormatters.bytes(snapshot.memory.totalBytes)).",
                detailZH: "内存使用率为 \(MetricFormatters.percent(snapshot.memory.usagePercent))，总内存 \(MetricFormatters.bytes(snapshot.memory.totalBytes))。",
                actionEN: chrome == nil ? "Close unused apps or reduce parallel developer workloads." : "Close unused Chrome tabs or move heavy browsing sessions to a later time.",
                actionZH: chrome == nil ? "关闭暂时不用的应用，或减少并行开发任务。" : "建议关闭部分 Chrome 标签页，或稍后再进行重度浏览任务。"
            )
        },
        AnalysisRule(id: "low-disk") { snapshot in
            guard snapshot.disk.totalBytes > 0 else { return nil }
            let freeRatio = Double(snapshot.disk.freeBytes) / Double(snapshot.disk.totalBytes)
            guard freeRatio < 0.15 else { return nil }
            return Recommendation(
                id: "low-disk",
                severity: freeRatio < 0.08 ? .high : .medium,
                titleEN: "Disk free space is low",
                titleZH: "磁盘剩余空间不足",
                detailEN: "Only \(MetricFormatters.bytes(snapshot.disk.freeBytes)) is free. Low disk space can break Xcode builds, Docker pulls, and model downloads.",
                detailZH: "当前仅剩 \(MetricFormatters.bytes(snapshot.disk.freeBytes)) 可用空间，可能影响 Xcode 编译、Docker 拉取和模型下载。",
                actionEN: "Review Downloads, Xcode DerivedData, Docker cache, npm cache, and Ollama models before deleting anything.",
                actionZH: "建议先检查 Downloads、Xcode DerivedData、Docker 缓存、npm 缓存和 Ollama 模型目录，不会自动删除。"
            )
        },
        AnalysisRule(id: "python-heavy") { snapshot in
            guard let python = snapshot.developerTools.first(where: { $0.kind == .python && ($0.cpuPercent >= 30 || $0.memoryBytes >= 2_000_000_000) }) else {
                return nil
            }
            return Recommendation(
                id: "python-heavy",
                severity: python.cpuPercent >= 70 ? .high : .medium,
                titleEN: "Python workload is active",
                titleZH: "Python 任务占用较高",
                detailEN: "Python is using \(MetricFormatters.percent(python.cpuPercent)) CPU and \(MetricFormatters.bytes(python.memoryBytes)) memory.",
                detailZH: "Python 当前占用 \(MetricFormatters.percent(python.cpuPercent)) CPU 和 \(MetricFormatters.bytes(python.memoryBytes)) 内存。",
                actionEN: "This may be training, inference, data processing, or a notebook. Confirm it is expected before stopping it.",
                actionZH: "这可能是训练、推理、数据处理或 Notebook 任务。请先确认任务用途，再决定是否停止。"
            )
        },
        AnalysisRule(id: "docker-heavy") { snapshot in
            guard let docker = snapshot.developerTools.first(where: { $0.kind == .docker && ($0.cpuPercent >= 25 || $0.memoryBytes >= 3_000_000_000) }) else {
                return nil
            }
            return Recommendation(
                id: "docker-heavy",
                severity: docker.memoryBytes >= 6_000_000_000 ? .high : .medium,
                titleEN: "Docker resource usage is high",
                titleZH: "Docker 资源占用较高",
                detailEN: "Docker is using \(MetricFormatters.percent(docker.cpuPercent)) CPU and \(MetricFormatters.bytes(docker.memoryBytes)) memory.",
                detailZH: "Docker 当前占用 \(MetricFormatters.percent(docker.cpuPercent)) CPU 和 \(MetricFormatters.bytes(docker.memoryBytes)) 内存。",
                actionEN: "Inspect running containers and image/cache growth. MacMonitorX only suggests; it never deletes Docker data.",
                actionZH: "建议检查运行中的容器、镜像和缓存增长。MacMonitorX 只提示，不会删除 Docker 数据。"
            )
        },
        AnalysisRule(id: "large-developer-cache") { snapshot in
            guard let folder = snapshot.folderUsages.filter({ $0.isAccessible }).max(by: { $0.bytes < $1.bytes }),
                  folder.bytes >= 8_000_000_000
            else {
                return nil
            }
            return Recommendation(
                id: "large-developer-cache-\(folder.name)",
                severity: folder.bytes >= 20_000_000_000 ? .high : .low,
                titleEN: "Large developer cache detected",
                titleZH: "发现较大的开发缓存目录",
                detailEN: "\(folder.name) uses \(MetricFormatters.bytes(folder.bytes)).",
                detailZH: "\(folder.name) 当前占用 \(MetricFormatters.bytes(folder.bytes))。",
                actionEN: "Review this folder manually before cleanup. MacMonitorX does not delete files.",
                actionZH: "请手动检查后再清理。MacMonitorX 不会删除任何文件。"
            )
        }
    ]
}
