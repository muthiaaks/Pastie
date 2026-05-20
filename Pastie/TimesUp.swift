//
//  TimesUp.swift
//  PastaTimer
//
//  Created by Firda Afriyanti on 21/04/26.
//

import SwiftUI

struct TimesUpView: View {
    var LastTipsCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 9) {
                Text("Last Tips!")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.black)
                    .tracking(1.2)
            }
            TipRow(
                iconName: "fork.knife",
                iconBackgroundColor: .green,
                title: "Drain Immediately",
                description: "Remove from heat and drain right now to stop the cooking process and maintain that perfect bite.",
                backgroundColor: .clear
            )
            TipRow(
                iconName: "drop.fill",
                iconBackgroundColor: .blue,
                title: "Reserve Pasta Water",
                description: "Save 1/2 cup of the starchy water. It's the secret to emulsifying a rich, glossy sauce.",
                backgroundColor: .clear
            )
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 4)
    }
    var body: some View {
        NavigationStack{
            ZStack {
                Image("bgpasta2")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .ignoresSafeArea(edges: .top)
                VStack {
                    Spacer()
                    VStack {
                        Image(systemName: "checkmark")
                            .font(.system(size: 40, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 84, height: 84)
                            .background(Color.red)
                            .clipShape(Circle())
                        Text("Your Pasta is Ready")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundStyle(.black)
                            .padding(.bottom, 2)
                        Text("Turn Off the Heat and Strain!")
                            .font(.system(size: 17))
                            .foregroundStyle(.black.opacity(0.7))
                            .padding(.bottom, 60)
                        LastTipsCard
                    }
                    Spacer()
                    NavigationLink{
                        Screen1View()
                    } label: {
                        Text ("Done")
                            .font(.system(size: 20, weight: .bold))
                            .frame(width: 320)
                            .foregroundColor(.white)
                            .padding(15)
                            .background(Color.red)
                            .clipShape(Capsule())
                        //                            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
                            .padding(.top,60)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
            
        }
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    TimesUpView()
}
