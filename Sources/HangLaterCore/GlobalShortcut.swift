import Foundation

public struct ShortcutModifiers: OptionSet, Codable, Hashable, Sendable {
    public let rawValue: UInt32

    public init(rawValue: UInt32) {
        self.rawValue = rawValue
    }

    public static let command = ShortcutModifiers(rawValue: 1 << 0)
    public static let option = ShortcutModifiers(rawValue: 1 << 1)
    public static let control = ShortcutModifiers(rawValue: 1 << 2)
    public static let shift = ShortcutModifiers(rawValue: 1 << 3)
}

public struct GlobalShortcut: Codable, Equatable, Sendable {
    public let keyCode: UInt32
    public let modifiers: ShortcutModifiers
    public let key: String

    public init(keyCode: UInt32, modifiers: ShortcutModifiers, key: String) {
        self.keyCode = keyCode
        self.modifiers = modifiers
        self.key = key.uppercased()
    }

    /// Carbon virtual key code for the physical L key.
    public static let showClotheslineDefault = GlobalShortcut(
        keyCode: 37,
        modifiers: [.control, .option],
        key: "L"
    )

    public var isValid: Bool {
        !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !modifiers.intersection([.command, .option, .control]).isEmpty
    }

    public var displayText: String {
        var text = ""
        if modifiers.contains(.control) { text += "⌃" }
        if modifiers.contains(.option) { text += "⌥" }
        if modifiers.contains(.shift) { text += "⇧" }
        if modifiers.contains(.command) { text += "⌘" }
        return text + key
    }
}

public enum GlobalShortcutStorage {
    public static let defaultsKey = "showClotheslineShortcut"

    public static func load(from defaults: UserDefaults = .standard) -> GlobalShortcut {
        guard let data = defaults.data(forKey: defaultsKey),
              let shortcut = try? JSONDecoder().decode(GlobalShortcut.self, from: data),
              shortcut.isValid else { return .showClotheslineDefault }
        return shortcut
    }

    public static func save(_ shortcut: GlobalShortcut, to defaults: UserDefaults = .standard) {
        guard shortcut.isValid, let data = try? JSONEncoder().encode(shortcut) else { return }
        defaults.set(data, forKey: defaultsKey)
    }
}
