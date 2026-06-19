import Darwin
import Foundation

public final class NetworkMonitor {
    private var previousSample: InterfaceByteSample?

    public init() {}

    public func sample() -> NetworkMetrics {
        let currentSample = readInterfaceBytes()
        defer { previousSample = currentSample }

        guard let previousSample else {
            return NetworkMetrics(downloadBytesPerSecond: 0, uploadBytesPerSecond: 0)
        }

        let elapsed = currentSample.date.timeIntervalSince(previousSample.date)
        guard elapsed > 0 else {
            return NetworkMetrics(downloadBytesPerSecond: 0, uploadBytesPerSecond: 0)
        }

        let downloaded = currentSample.receivedBytes >= previousSample.receivedBytes
            ? currentSample.receivedBytes - previousSample.receivedBytes
            : 0
        let uploaded = currentSample.sentBytes >= previousSample.sentBytes
            ? currentSample.sentBytes - previousSample.sentBytes
            : 0

        return NetworkMetrics(
            downloadBytesPerSecond: Double(downloaded) / elapsed,
            uploadBytesPerSecond: Double(uploaded) / elapsed
        )
    }

    private func readInterfaceBytes() -> InterfaceByteSample {
        var received: UInt64 = 0
        var sent: UInt64 = 0
        var interfaces: UnsafeMutablePointer<ifaddrs>?

        guard getifaddrs(&interfaces) == 0, let firstInterface = interfaces else {
            return InterfaceByteSample(receivedBytes: 0, sentBytes: 0, date: Date())
        }
        defer { freeifaddrs(interfaces) }

        var pointer: UnsafeMutablePointer<ifaddrs>? = firstInterface
        while let interfacePointer = pointer {
            let interface = interfacePointer.pointee
            let flags = Int32(interface.ifa_flags)
            let isUp = (flags & IFF_UP) == IFF_UP
            let isLoopback = (flags & IFF_LOOPBACK) == IFF_LOOPBACK

            if isUp, !isLoopback, let data = interface.ifa_data {
                let networkData = data.assumingMemoryBound(to: if_data.self).pointee
                received += UInt64(networkData.ifi_ibytes)
                sent += UInt64(networkData.ifi_obytes)
            }

            pointer = interface.ifa_next
        }

        return InterfaceByteSample(receivedBytes: received, sentBytes: sent, date: Date())
    }
}

private struct InterfaceByteSample {
    var receivedBytes: UInt64
    var sentBytes: UInt64
    var date: Date
}
