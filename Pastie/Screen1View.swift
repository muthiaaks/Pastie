//
//  Untitled.swift
//  Pastie
//
//  Created by erin on 17/04/26.
//

import SwiftUI

struct Screen1View: View {
    @State private var showNext = false
    @State private var selectedBrand: Brand? = allBrands.first
    @State private var selectedPasta: Pasta? = nil
    @State private var brands: [Brand] = allBrands
    @State private var pastas: [Pasta] = allPastas
    @State private var isShowTimer = false
    
    private var filteredPastas: [Pasta] {
        guard let selectedBrand else { return [] }
        return pastas.filter { $0.brandName == selectedBrand.name }
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Step 1")
                            .padding(.horizontal)
                            .foregroundStyle(.gray)
                        Text("Choose Your Brand")
                            .padding(.horizontal)
                            .font(.headline)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(brands) { brand in
                                    let isSelected = brand.id == selectedBrand?.id
                                    BrandComponent(image: Image(brand.image), text: brand.name)
                                        .onTapGesture {
                                            withAnimation {
                                                selectedBrand = brand
                                                selectedPasta = nil
                                            }
                                        }
                                        .background(isSelected ? Color.pink.opacity(0.15) : Color.clear)
                                        .cornerRadius(15)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 15)
                                                .stroke(isSelected ? Color.pink : Color.clear, lineWidth: 2)
                                        )
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        Text("Step 2")
                            .padding(.horizontal)
                            .foregroundStyle(.gray)
                        Text("Choose Your Pasta")
                            .padding(.horizontal)
                            .font(.headline)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            ForEach(filteredPastas, id: \.id) { pasta in
                                let isSelected = pasta.id == selectedPasta?.id
                                PastaRow(pasta: pasta, isSelected: isSelected)
                                    .onTapGesture {
                                        withAnimation { selectedPasta = pasta }
                                    }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 80)
                    }
                }
                
                if selectedPasta != nil {
                    VStack {
                        Button(action: {
                            showNext = true
                        }){
                            Text("Next")
                                .font(.system(size: 20, weight: .bold))
                                .frame(maxWidth: 320)
                                .foregroundColor(.white)
                                .padding(15)
                                .background(Color.pink)
                                .clipShape(Capsule())
                            //                                .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
                        }
                        NavigationLink(destination: TimerView(timerObject: TimerObject(length: selectedPasta?.duration ?? 0)), isActive: $isShowTimer){}
                    }
                }
                
            }
            .navigationTitle("PASTIE")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showNext){
                if let pasta = selectedPasta {
                    NextView(duration: pasta.duration){
                        showNext = false
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1){
                            isShowTimer = true
                        }
                    }
                    .sliderThumbVisibility(.visible)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

private struct PastaRow: View {
    let pasta: Pasta
    let isSelected: Bool
    
    var body: some View {
        ListPasta(image: Image(pasta.image), pasta: pasta.name, caption: "\(pasta.duration), mins")
            .background(isSelected ? Color.pink.opacity(0.15) : Color.clear)
            .cornerRadius(15)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isSelected ? Color.pink : Color.clear, lineWidth: 1.5)
            )
    }
}

#Preview {
    Screen1View()
}
