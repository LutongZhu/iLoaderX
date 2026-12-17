import SwiftUI

/// The look of the tiles inside the app (tools, headers, My apps, the custom
/// IPA): iLoader X's garnet Liquid Glass, or siboot X's white glyphs on a
/// garnet pattern. Settings › Icons switches it; every tile follows at once.
/// The app icons (SideStore, LiveContainer, AltStore, Madeira, iLoader X) are
/// the apps' own and look the same in both.
enum IconStyle: String, CaseIterable, Identifiable {
    case iLoaderX
    case sibootX

    /// The UserDefaults key `@AppStorage` reads.
    static let key = "iconStyle"

    var id: String { rawValue }

    /// Names, not translated.
    var title: String {
        switch self {
        case .iLoaderX: return "iLoader X"
        case .sibootX: return "siboot X"
        }
    }

    /// The tiles drawn in siboot X's look too (`<name>-Siboot` in the asset
    /// catalog, made by tools/icon/build_assets.py).
    private static let sibootArt: Set<String> = [
        "AppsLogo", "MyAppsLogo", "CertsLogo", "DownloadsLogo", "EntitlementsLogo", "JITLogo",
        "LocationLogo", "PairingLogo", "SideBySideLogo", "SourcesLogo", "CustomIPALogo",
        "ProfilesLogo", "DevicesLogo",
    ]

    /// The asset to draw for `name` in this look.
    func art(_ name: String) -> String {
        self == .sibootX && Self.sibootArt.contains(name) ? name + "-Siboot" : name
    }

    static var current: IconStyle {
        IconStyle(rawValue: UserDefaults.standard.string(forKey: key) ?? "") ?? .iLoaderX
    }
}

// MARK: - An app's icon by bundle ID

/// The icon for an installed app, by its bundle ID: iLoader X's own,
/// SideStore's, LiveContainer's, Madeira's or AltStore's (with or without the
/// ".<team ID>" signing adds), and the custom IPA tile for anything else.
enum AppArt {
    static let iLoaderXBundleID = "com.iamgasgass.iloaderx"

    static func image(forBundleID id: String) -> String {
        if id == iLoaderXBundleID || id.hasPrefix(iLoaderXBundleID + ".") { return "AppLogo" }
        return MyApps.source(of: id).iconImage
    }
}

/// An installed app's tile, by bundle ID, in the current icon look.
struct AppArtTile: View {
    let bundleID: String
    var side: CGFloat = 32

    @AppStorage(IconStyle.key) private var style: IconStyle = .iLoaderX

    var body: some View {
        let tile = RoundedRectangle(cornerRadius: side * 23 / 86, style: .continuous)
        Image(style.art(AppArt.image(forBundleID: bundleID)))
            .resizable()
            .interpolation(.high)
            .scaledToFill()
            .frame(width: side, height: side)
            .clipShape(tile)
            // A dark icon would melt into the card without it.
            .overlay(tile.strokeBorder(Theme.hairline, lineWidth: 1))
            .accessibilityHidden(true)
    }
}

// MARK: - Settings › Icons

/// Settings › Icons: the two looks side by side, each with a few of its
/// tiles; a tap switches every tile in the app.
struct IconStyleSection: View {
    @EnvironmentObject private var loc: Localizer
    @AppStorage(IconStyle.key) private var style: IconStyle = .iLoaderX

    private static let sample = ["AppsLogo", "CertsLogo", "JITLogo", "SourcesLogo"]

    var body: some View {
        Section {
            HStack(spacing: 12) {
                ForEach(IconStyle.allCases) { choice in
                    Button {
                        guard choice != style else { return }
                        withAnimation(.easeInOut(duration: 0.2)) { style = choice }
                    } label: { card(choice) }
                        .buttonStyle(.plain)
                        .accessibilityLabel(choice.title)
                        .accessibilityAddTraits(choice == style ? .isSelected : [])
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
        } header: {
            Text(L("Icons"))
        } footer: {
            Text(L("The look of the tool tiles and app tiles inside iLoader X: iLoader X's garnet glass, or siboot X's white glyphs on a garnet pattern. The apps' own icons stay the same."))
        }
    }

    private func card(_ choice: IconStyle) -> some View {
        let selected = choice == style
        let shape = RoundedRectangle(cornerRadius: 16, style: .continuous)
        let tile = RoundedRectangle(cornerRadius: 28 * 23 / 86, style: .continuous)
        return VStack(spacing: 8) {
            HStack(spacing: 6) {
                ForEach(Self.sample, id: \.self) { name in
                    Image(choice.art(name))
                        .resizable()
                        .interpolation(.high)
                        .frame(width: 28, height: 28)
                        .clipShape(tile)
                        .overlay(tile.strokeBorder(Theme.hairline, lineWidth: 1))
                }
            }
            Text(choice.title)
                .font(.footnote.weight(selected ? .semibold : .regular))
                .foregroundStyle(selected ? .primary : .secondary)
        }
        .padding(10)
        .frame(maxWidth: .infinity)
        .background(shape.fill(Color.primary.opacity(0.04)))
        .overlay(shape.strokeBorder(selected ? Color.accentColor : Color.primary.opacity(0.12),
                                    lineWidth: selected ? 2.5 : 1))
        .contentShape(shape)
    }
}
