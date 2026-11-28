import SwiftUI

/// Nextlayer3D's actual signature button look, matching the website's
/// .nl-btn-primary (Nextlayer.css): a green→sky gradient pill, not a flat
/// system tint. Liquid Glass is layered on top of the real gradient
/// rather than replacing it, so it's still genuinely "Nextlayer3D" and
/// genuinely glass at the same time.
struct NLPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.bold())
            .foregroundStyle(.white)
            .padding(.vertical, 14)
            .padding(.horizontal, 24)
            .frame(maxWidth: .infinity)
            .background(AccentColors.nlGreenSkyGradient)
            .clipShape(Capsule())
            .glassEffect(in: Capsule())
            .opacity(configuration.isPressed ? 0.85 : 1)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == NLPrimaryButtonStyle {
    static var nlPrimary: NLPrimaryButtonStyle { NLPrimaryButtonStyle() }
}
