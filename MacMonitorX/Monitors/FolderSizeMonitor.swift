import Foundation

public struct FolderSizeMonitor {
    public init() {}

    public func sample() -> [FolderUsage] {
        monitoredFolders().map(folderUsage)
    }

    public func monitoredFolders() -> [(name: String, url: URL)] {
        let home = FileManager.default.homeDirectoryForCurrentUser
        return [
            ("Downloads", home.appendingPathComponent("Downloads")),
            ("Desktop", home.appendingPathComponent("Desktop")),
            ("Xcode DerivedData", home.appendingPathComponent("Library/Developer/Xcode/DerivedData")),
            ("User cache", home.appendingPathComponent(".cache")),
            ("npm cache", home.appendingPathComponent(".npm")),
            ("conda cache", home.appendingPathComponent(".conda")),
            ("Ollama models", home.appendingPathComponent(".ollama")),
            ("Docker containers", home.appendingPathComponent("Library/Containers/com.docker.docker")),
            ("Docker group containers", home.appendingPathComponent("Library/Group Containers/group.com.docker"))
        ]
    }

    private func folderUsage(_ item: (name: String, url: URL)) -> FolderUsage {
        guard FileManager.default.fileExists(atPath: item.url.path) else {
            return FolderUsage(name: item.name, path: item.url.path, bytes: 0, isAccessible: false)
        }

        return FolderUsage(
            name: item.name,
            path: item.url.path,
            bytes: directorySize(at: item.url),
            isAccessible: true
        )
    }

    private func directorySize(at url: URL) -> UInt64 {
        guard let enumerator = FileManager.default.enumerator(
            at: url,
            includingPropertiesForKeys: [.isRegularFileKey, .totalFileAllocatedSizeKey, .fileAllocatedSizeKey],
            options: [.skipsHiddenFiles, .skipsPackageDescendants]
        ) else {
            return 0
        }

        var total: UInt64 = 0
        for case let fileURL as URL in enumerator {
            guard let values = try? fileURL.resourceValues(forKeys: [.isRegularFileKey, .totalFileAllocatedSizeKey, .fileAllocatedSizeKey]),
                  values.isRegularFile == true
            else {
                continue
            }

            let size = values.totalFileAllocatedSize ?? values.fileAllocatedSize ?? 0
            total += UInt64(max(size, 0))
        }
        return total
    }
}
