//
//  ContentView.swift
//  PastaTimer
//
//  Created by Firda Afriyanti on 18/04/26.
//

import SwiftUI

struct TimerView: View {
    let timerObject: TimerObject
    @State private var isPlaying: Bool = false
    @State private var isTimesUp: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image("bgpasta")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .ignoresSafeArea(edges: .top)
                
                VStack(spacing: 20) {
                    Text("Boiling Pasta")
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundStyle(.black)
                        .padding(.bottom, 20)
                    
                    ZStack {
                        Circle()
                            .stroke(lineWidth: 30)
                            .foregroundStyle(timerObject.timerColor.opacity(0.4))
                            .frame(width: 280)
                        Circle()
                            .trim(from: 0.0, to: min(1 - timerObject.progress, 1.0))
                            .stroke(timerObject.timerColor.gradient, style: StrokeStyle(lineWidth: 30, lineCap: .round, lineJoin: .miter))
                            .rotationEffect(Angle(degrees: -90))
                            .shadow(radius: 2)
                            .frame(width: 280)
                        Circle()
                            .stroke(lineWidth: 15)
                            .foregroundStyle(Color(uiColor: .systemBackground))
                            .shadow(color: timerObject.timerColor.opacity(0.5), radius: 5)
                            .frame(width: 40)
                            .offset(x: -140)
                            .rotationEffect(.degrees(90 - 360 * timerObject.progress))
                        VStack {
                            Text(displayTime(timerObject.length))
                                .monospacedDigit()
                                .font(.system(size: 25))
                                .foregroundStyle(.gray)
                            Text(displayTime(timerObject.remainingTime))
                                .monospacedDigit()
                                .font(.system(size: 80))
                        }
                        .foregroundColor(timerObject.timerColor)
                        .bold()
                        .contentTransition(.numericText())
                    }
                    
                    HStack(spacing: 54) {
                        Button {
                            if !isPlaying {
                                timerObject.startTimer()
                            } else {
                                timerObject.stopTimer()
                            }
                            isPlaying.toggle()
                        } label: {
                            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                .font(.system(size: 40))
                                .foregroundStyle(timerObject.timerColor)
                                .frame(width: 80, height: 80)
                                .background(Color.white)
                                .clipShape(Circle())
                                .shadow(color: Color.black.opacity(0.2), radius: 5, x: 1, y: 5)
                        }
                        
                        Button {
                            timerObject.resetTimer()
                            isPlaying = false
                            
                        } label: {
                            Image(systemName: "gobackward")
                                .font(.system(size: 40))
                                .foregroundStyle(timerObject.timerColor)
                                .frame(width: 80, height: 80)
                                .background(Color.white)
                                .clipShape(Circle())
                                .shadow(color: Color.black.opacity(0.2), radius: 5, x: 1, y: 5)
                        }
                    }
                    .padding(.top, 20)
                }
                .animation(.linear, value: timerObject.remainingTime)
                .navigationTitle("Pasta Timer")
                .navigationBarTitleDisplayMode(.inline)
                .onChange(of: timerObject.remainingTime) { newValue in
                    if newValue == 0 { isTimesUp = true }
                }
                .navigationDestination(isPresented: $isTimesUp) {
                    TimesUpView()
                }
            }
        }
    }
    func displayTime(_ totalSecond: Int) -> String {
        let minutes = totalSecond / 60
        let second = totalSecond % 60
        return String(format: "%01d:%02d", minutes, second)
    }
}

#Preview {
    TimerView(timerObject: TimerObject(length: 5))
}
