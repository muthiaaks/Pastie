//
//  TimerObject.swift
//  PastaTimer
//
//  Created by Firda Afriyanti on 18/04/26.
//

import SwiftUI

@Observable
class TimerObject{
    let timerColor: Color = .pink
    let length: Int
    
    init(length: Int) {
        self.length = length
    }
    
    var timer: Timer? = nil
    var timeElapsed: Int = 0
    
    var isTimerRunning = false
    
    var remainingTime: Int {
        length - timeElapsed
    }
    
    var progress: CGFloat {
        CGFloat(length - remainingTime) / CGFloat(length)
    }
    func startTimer() {
        isTimerRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [self] _ in
            if self.remainingTime > 0 {
                timeElapsed += 1
            }else {
                stopTimer()
            }
        }
    }
    func stopTimer() {
        if isTimerRunning {
            isTimerRunning = false
            timer?.invalidate()
        }
    }
    
    func resetTimer() {
        timeElapsed = 0
        isTimerRunning = false
        timer?.invalidate()
        timer = nil
    }
    
    var playButtonDisabled: Bool {
        guard remainingTime > 0, !isTimerRunning else {return true}
        return false
    }
    
    var pauseButtonDisabled: Bool {
        guard remainingTime > 0, isTimerRunning else {return true}
        return false
    }
    
    var resetButtonDisabled: Bool {
        guard remainingTime != length, !isTimerRunning else {return true}
        return false
    }
}

