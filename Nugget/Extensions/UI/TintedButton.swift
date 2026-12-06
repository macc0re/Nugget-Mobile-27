//
//  TintedButton.swift
//  Nugget
//
//  Updated with a native Liquid Glass appearance on supported iOS versions.
//

import SwiftUI

struct TintedButton: ButtonStyle {
    var color: Color
    var material: UIBlurEffect.Style?
    var fullwidth: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        buttonContent(configuration)
    }

    @ViewBuilder
    private func buttonContent(_ configuration: Configuration) -> some View {
        if #available(iOS 26.0, *) {
            configuration.label
                .padding(15)
                .frame(maxWidth: fullwidth ? .infinity : nil)
                .foregroundStyle(color)
                .glassEffect(
                    material == nil
                        ? .regular.tint(color).interactive()
                        : .regular,
                    in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                )
                .scaleEffect(configuration.isPressed ? 0.98 : 1)
                .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
        } else {
            configuration.label
                .padding(15)
                .frame(maxWidth: fullwidth ? .infinity : nil)
                .background(
                    material == nil
                        ? AnyView(color.opacity(0.2))
                        : AnyView(MaterialView(material!))
                )
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .foregroundColor(color)
                .scaleEffect(configuration.isPressed ? 0.98 : 1)
                .animation(.easeOut(duration: 0.16), value: configuration.isPressed)
        }
    }

    init(color: Color = .blue, fullwidth: Bool = false) {
        self.color = color
        self.fullwidth = fullwidth
    }

    init(color: Color = .blue, material: UIBlurEffect.Style, fullwidth: Bool = false) {
        self.color = color
        self.material = material
        self.fullwidth = fullwidth
    }
}

#if DEBUG
struct FullwidthTintedButton_Previews: PreviewProvider {
    static var previews: some View {
        Button("Example") {}
            .buttonStyle(TintedButton(color: .red, fullwidth: true))
            .padding()
    }
}
#endif
