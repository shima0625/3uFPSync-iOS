import Foundation

/// Persistent storage for IPAs that have been re-personalized to the bundled
/// 3u/c1f2 FairPlay selector.  The install flow uses a temporary workspace;
/// this copy is made before that workspace is removed.
enum GeneratedIPAStore {
    static let directoryName = "GeneratedIPAs"

    static var directoryURL: URL {
        FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(directoryName, isDirectory: true)
    }

    static func save(_ sourceURL: URL, originalName: String) throws -> URL {
        let fm = FileManager.default
        try fm.createDirectory(at: directoryURL, withIntermediateDirectories: true)

        let originalBase = URL(fileURLWithPath: originalName)
            .deletingPathExtension()
            .lastPathComponent
        let safeBase = sanitize(originalBase.isEmpty ? "App" : originalBase)
        let destination = directoryURL.appendingPathComponent(
            "\(safeBase).anonymous-c1f2.ipa"
        )

        // Keep the newest generated IPA for a given source name.  This avoids
        // accumulating duplicate copies when the user retries an install.
        if fm.fileExists(atPath: destination.path) {
            try fm.removeItem(at: destination)
        }
        try fm.copyItem(at: sourceURL, to: destination)
        return destination
    }

    private static func sanitize(_ value: String) -> String {
        let invalid = CharacterSet(charactersIn: "/\\:?%*|\"<>\n\r")
        let scalars = value.unicodeScalars.map { invalid.contains($0) ? "_" : String($0) }
        let result = scalars.joined().trimmingCharacters(in: .whitespacesAndNewlines)
        return result.isEmpty ? "App" : result
    }
}
