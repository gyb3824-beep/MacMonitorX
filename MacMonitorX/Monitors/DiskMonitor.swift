import Foundation

public struct DiskMonitor {
    public init() {}

    public func sample() -> DiskMetrics {
        let homeDirectory = FileManager.default.homeDirectoryForCurrentUser.path
        guard let values = try? FileManager.default.attributesOfFileSystem(forPath: homeDirectory),
              let total = values[.systemSize] as? NSNumber,
              let free = values[.systemFreeSize] as? NSNumber
        else {
            return DiskMetrics(usedBytes: 0, totalBytes: 0, freeBytes: 0)
        }

        let totalBytes = total.uint64Value
        let freeBytes = free.uint64Value
        return DiskMetrics(
            usedBytes: totalBytes > freeBytes ? totalBytes - freeBytes : 0,
            totalBytes: totalBytes,
            freeBytes: freeBytes
        )
    }
}
