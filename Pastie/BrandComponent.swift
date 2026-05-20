//
//  BrandComponent.swift
//  Pastie
//
//  Created by erin on 17/04/26.
//

import SwiftUI

struct BrandComponent: View {
    var id = UUID()
    let image: Image
    let text: String

    init(image: Image, text: String) {
        self.image = image
        self.text = text
    }

    var body: some View {
        VStack(spacing: 8) {
            image
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
            Text(text)
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 15, style: .continuous)
                .fill(.thinMaterial)
//                .shadow(radius:5)
        )
    }
}

#Preview {
    BrandComponent(image: Image("tes"), text: "Yellow")
}
