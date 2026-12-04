import DesignSystem
import SwiftUI

/// First run: no folder, no photographs. The icon, the one action worth taking,
/// and the keys worth knowing — the keys rendered as keycaps so the least
/// important line on the screen is still readable against the canvas.
/// Deliberately not a controls skeleton — the pill appears once there is
/// something to control.
struct EmptyStageView: View {
    let onOpenFolder: () -> Void

    var body: some View {
        VStack(spacing: DS.Space.md) {
            Image(systemName: "photo.on.rectangle.angled")
                .font(.system(size: 42, weight: .light))
                .foregroundStyle(DS.Color.textTertiary)
                .accessibilityHidden(true)

            Button("Open a Folder…", action: onOpenFolder)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .accessibilityHint("Choose a folder of photographs to show")

            keyboardHints
        }
        .padding(DS.Space.lg)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// The only in-app documentation of the bare keys the key monitor handles:
    /// the menu bar carries the ⌘-modified variants only.
    ///
    /// One accessibility element, not eight. The chips are separate `Text`
    /// views, and left alone VoiceOver reads them as fragments.
    private var keyboardHints: some View {
        HStack(spacing: DS.Space.xxs) {
            KeyCap("⌘O")
            Text("open")
            Text("·").accessibilityHidden(true)

            KeyCap("←")
            KeyCap("→")
            Text("skip")
            Text("·").accessibilityHidden(true)

            KeyCap("space")
            Text("pause")
            Text("·").accessibilityHidden(true)

            KeyCap("F")
            Text("full screen")
        }
        .font(DS.Font.hint)
        .foregroundStyle(DS.Color.textSecondary)
        .padding(.top, DS.Space.xs)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(
            "Keyboard shortcuts: Command-O open, left and right arrow skip, "
                + "space pause, F full screen"
        )
    }

    /// One bordered keycap. The border is `DS.Color.boundary`, not `hairline`:
    /// hairline is decorative and measures 1.34:1 against the canvas, below the
    /// 3:1 non-text floor a boundary has to clear.
    private struct KeyCap: View {
        private let keys: String

        init(_ keys: String) {
            self.keys = keys
        }

        var body: some View {
            Text(keys)
                .font(DS.Font.counter)
                .padding(.horizontal, DS.Space.xxs)
                .padding(.vertical, DS.Space.xxs)
                .overlay {
                    RoundedRectangle(cornerRadius: DS.Radius.control)
                        .strokeBorder(DS.Color.boundary, lineWidth: 1)
                }
        }
    }
}
