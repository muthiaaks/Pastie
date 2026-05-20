//
//  NextView.swift
//  Pastie
//
//  Created by erin on 20/04/26.
//

import SwiftUI
struct TipRow: View {
    let iconName: String
    let iconBackgroundColor: Color
    let title: String
    let description: String
    let backgroundColor: Color
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: iconName)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.ultraThickMaterial)
                .frame(width: 40, height: 40)
                .background(iconBackgroundColor)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text(description)
                    .font(.system(size: 15))
                    .foregroundStyle(.secondary)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(backgroundColor)
        .cornerRadius(15)
        
    }
}

struct NextView: View {
    
    var duration: Int
    var onClick: () -> Void
    
    var body: some View {
        NavigationStack {
            ZStack {
                ScrollView (.vertical, showsIndicators: false) {
                    VStack(spacing: 12) {
                        Text("While the Water Boils...")
                            .font(.system(size: 25))
                            .bold()
                            .foregroundStyle(.primary)
                        Image("boiling.water")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 250)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        
                        TipRow(
                            iconName: "drop.fill",
                            iconBackgroundColor: .primary,
                            title: "Use Enough Water",
                            description: "Make sure to fill the pot 2/3 full of water to prevent the pasta from sticking.",
                            backgroundColor: Color.pink.opacity(0.2)
                        )
                        TipRow(
                            iconName: "frying.pan.fill",
                            iconBackgroundColor: .primary,
                            title: "Stir Occasionally",
                            description: "Stir the pasta during cooking to prevent it from sticking together.",
                            backgroundColor: .pink.opacity(0.2)
                        )
                        TipRow(
                            iconName: "fork.knife",
                            iconBackgroundColor: .primary,
                            title: "Taste Before Done",
                            description: "Taste the pasta 1–2 minutes before the timer ends to check the texture.",
                            backgroundColor: .pink.opacity(0.2)
                        )
                        TipRow(
                            iconName: "frying.pan.fill",
                            iconBackgroundColor: .primary,
                            title: "Cover with Lid",
                            description: "Cover the pot while cooking to reduce water loss.",
                            backgroundColor: .pink.opacity(0.2)
                        )
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                
                VStack {
                    Spacer()
                    Button(action:{
                        onClick()
                    }){
                        Text("Let's Cook the Pasta!")
                            .font(.system(size: 20, weight: .bold))
                            .frame(maxWidth: 335)
                            .foregroundColor(.white)
                            .padding(15)
                            .background(Color.pink)
                            .clipShape(Capsule())
                    }
                }
            }
        }
    }
}

#Preview {
    NextView( duration: 10){
        
    }
}
