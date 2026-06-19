import Darwin
import Foundation

public final class CPUMonitor {
    private var previousTicks: [UInt64]?

    public init() {}

    public func sample() -> CPUMetrics {
        var info = host_cpu_load_info()
        var count = mach_msg_type_number_t(MemoryLayout<host_cpu_load_info_data_t>.stride / MemoryLayout<integer_t>.stride)
        let result = withUnsafeMutablePointer(to: &info) { pointer in
            pointer.withMemoryRebound(to: integer_t.self, capacity: Int(count)) { reboundPointer in
                host_statistics(mach_host_self(), HOST_CPU_LOAD_INFO, reboundPointer, &count)
            }
        }

        guard result == KERN_SUCCESS else {
            return CPUMetrics(usagePercent: 0)
        }

        let ticks = [
            UInt64(info.cpu_ticks.0),
            UInt64(info.cpu_ticks.1),
            UInt64(info.cpu_ticks.2),
            UInt64(info.cpu_ticks.3)
        ]

        defer { previousTicks = ticks }

        guard let previousTicks else {
            return CPUMetrics(usagePercent: 0)
        }

        let deltas = zip(ticks, previousTicks).map { current, previous in
            current >= previous ? current - previous : 0
        }
        let total = deltas.reduce(0, +)
        guard total > 0 else {
            return CPUMetrics(usagePercent: 0)
        }

        let idle = deltas[2]
        let usage = Double(total - idle) / Double(total) * 100
        return CPUMetrics(usagePercent: min(max(usage, 0), 100))
    }
}
