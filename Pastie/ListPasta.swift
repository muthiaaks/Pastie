//
//  ListPasta.swift
//  Pastie
//
//  Created by erin on 20/04/26.
//

import SwiftUI

struct ListPasta: View {
    let image: Image
    let pasta: String
    let caption: String
    
    init(image: Image, pasta: String, caption: String) {
        self.image = image
        self.pasta = pasta
        self.caption = caption
    }
    
    var body: some View {
        HStack{
            image
                .resizable()
                .scaledToFit()
                .clipShape(Circle())
                .frame(width: 77, height: 100, alignment: .leading)
                .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
            Spacer()
            VStack(){
                    Text(pasta)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: 250, alignment: .leading)

//                    Text(caption)
//                        .foregroundStyle(.primary)
//                        .frame(alignment: .leading)
//                        .frame(maxWidth: 220, alignment: .leading)
            }
//         Spacer()
//            .padding(12)
        }
        .padding(.horizontal , 30)
        .background(
            RoundedRectangle(cornerRadius: 15, style: .continuous)
                .fill(.thinMaterial)
//                .shadow(radius: 5)
        )
        
        
    }
        
        
}

#Preview {
    ListPasta(image: Image("tes"), pasta: "Spaghetti", caption: "8 mins")
}
