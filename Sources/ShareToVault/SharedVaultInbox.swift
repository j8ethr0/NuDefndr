// NuDefndr - nudefndr.com
// Transparency Repository - Share to Vault: photos sealed in the share sheet for the vault (v2.7.0)

import Foundation
import ImageIO

enum SharedVaultInbox {
    static let maximumPhotoSize = 20 * 1024 * 1024

    static let maximumPixelCount = 120_000_000

    static let contextLifetime: TimeInterval = 30 * 24 * 60 * 60

    enum SaveError: Error, Equatable {
        case unavailable
        case tooLarge
        case unreadable
        case writeFailed
    }

    private static var container: URL? {
        FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: AppKeys.appGroupID)
    }

    static var directory: URL? {
        container?.appendingPathComponent("VaultInbox", isDirectory: true)
    }

    private static var contextURL: URL? {
        container?.appendingPathComponent("vault-inbox-context.json")
    }

    static func isInbox(_ url: URL) -> Bool {
        guard let directory else { return false }
        return url.standardizedFileURL.path == directory.standardizedFileURL.path
    }

    private struct Published: Codable {
        var context: LockedCaptureContext
        var publishedAt: Date
    }

    @discardableResult
    static func publish(_ context: LockedCaptureContext, at date: Date = Date(), to url: URL? = nil) -> Bool {
        guard let url = url ?? contextURL,
              let data = try? JSONEncoder().encode(Published(context: context, publishedAt: date)) else { return false }
        do {
            try data.write(to: url, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
            return true
        } catch {
            return false
        }
    }

    static func publishedContext(at url: URL? = nil, now: Date = Date()) -> LockedCaptureContext? {
        guard let url = url ?? contextURL,
              let data = try? Data(contentsOf: url),
              let published = try? JSONDecoder().decode(Published.self, from: data) else { return nil }
        let age = now.timeIntervalSince(published.publishedAt)
        guard age >= -60, age <= contextLifetime else { return nil }
        return published.context
    }

    static func sealingKey(in context: LockedCaptureContext?) -> (keyID: Data, publicKey: Data)? {
        guard let context, context.revealsVault else { return nil }
        return context.sealingKey
    }

    private static let partExtension = "part"

    static func isStorablePhoto(at url: URL) -> Bool {
        guard let source = CGImageSourceCreateWithURL(url as CFURL, [kCGImageSourceShouldCache: false] as CFDictionary),
              CGImageSourceGetType(source) != nil,
              CGImageSourceGetCount(source) > 0,
              let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
              let width = properties[kCGImagePropertyPixelWidth] as? Int,
              let height = properties[kCGImagePropertyPixelHeight] as? Int,
              width > 0, height > 0 else { return false }
        return width * height <= maximumPixelCount
    }

    @discardableResult
    static func seal(photoAt url: URL,
                     to key: (keyID: Data, publicKey: Data),
                     into directory: URL,
                     at date: Date = Date()) throws -> UUID {
        let size = (try? FileManager.default.attributesOfItem(atPath: url.path)[.size] as? NSNumber)?.intValue
        guard let size, size > 0 else { throw SaveError.unreadable }
        guard size <= maximumPhotoSize else { throw SaveError.tooLarge }
        guard isStorablePhoto(at: url) else { throw SaveError.unreadable }
        guard let photo = try? Data(contentsOf: url, options: .mappedIfSafe) else { throw SaveError.unreadable }

        let sealed: (captureID: UUID, header: Data, ciphertext: Data)
        do {
            sealed = try LockedCaptureFormat.sealParts(imageData: photo, capturedAt: date,
                                                       to: key.publicKey, keyID: key.keyID)
        } catch {
            throw SaveError.unavailable
        }

        let fm = FileManager.default
        let part = directory.appendingPathComponent("\(sealed.captureID.uuidString).\(partExtension)")
        do {
            var created = false
            for _ in 0..<2 where !created {
                try fm.createDirectory(at: directory, withIntermediateDirectories: true)
                var folder = directory
                var values = URLResourceValues()
                values.isExcludedFromBackup = true
                try? folder.setResourceValues(values)
                created = fm.createFile(atPath: part.path, contents: nil,
                                        attributes: [.protectionKey: FileProtectionType.complete])
            }
            guard created else { throw SaveError.writeFailed }
            let handle = try FileHandle(forWritingTo: part)
            do {
                try handle.write(contentsOf: sealed.header)
                try handle.write(contentsOf: sealed.ciphertext)
                try handle.close()
            } catch {
                try? handle.close()
                throw error
            }
            try fm.moveItem(at: part, to: directory.appendingPathComponent(LockedCaptureFormat.fileName(for: sealed.captureID)))
        } catch {
            try? fm.removeItem(at: part)
            throw SaveError.writeFailed
        }
        return sealed.captureID
    }

    static func removeAbandonedParts(in directory: URL, olderThan age: TimeInterval = 600, now: Date = Date()) {
        let fm = FileManager.default
        guard let names = try? fm.contentsOfDirectory(atPath: directory.path) else { return }
        for name in names where name.hasSuffix("." + partExtension) {
            let url = directory.appendingPathComponent(name)
            let modified = (try? fm.attributesOfItem(atPath: url.path)[.modificationDate] as? Date) ?? .distantPast
            if now.timeIntervalSince(modified) > age { try? fm.removeItem(at: url) }
        }
    }

    static func removeIfEmpty(_ directory: URL) {
        _ = rmdir(directory.path)
    }

    @discardableResult
    static func removeInbox(at directory: URL? = nil) -> Bool {
        guard let directory = directory ?? self.directory else { return true }
        let fm = FileManager.default
        guard fm.fileExists(atPath: directory.path) else { return true }
        if (try? fm.removeItem(at: directory)) != nil { return true }
        for name in (try? fm.contentsOfDirectory(atPath: directory.path)) ?? [] {
            let url = directory.appendingPathComponent(name)
            if (try? fm.removeItem(at: url)) == nil { try? Data().write(to: url) }
        }
        try? fm.removeItem(at: directory)
        guard fm.fileExists(atPath: directory.path) else { return true }
        return ((try? fm.contentsOfDirectory(atPath: directory.path)) ?? ["?"]).allSatisfy { name in
            ((try? fm.attributesOfItem(atPath: directory.appendingPathComponent(name).path)[.size] as? NSNumber)?.intValue ?? 1) == 0
        }
    }
}
