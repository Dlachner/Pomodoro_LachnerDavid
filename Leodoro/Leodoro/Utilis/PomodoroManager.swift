//
//  PomodoroManager.swift
//  Leodoro
//
//  Created by David Lachner on 24.11.26.
//

import Foundation

struct PomodoroManager {
    var workTime = 25 * 60
    var breakTime = 5 * 60
    var longBreakTime = 15 * 60

    var remainingTime = 25 * 60
    var isBreak = false
    var pomodoroCount = 0

    var currentTime: Int {
        if !isBreak {
            return workTime
        }
        if pomodoroCount % 4 == 0 {
            return longBreakTime
        }
        return breakTime
    }

    mutating func tick() {
        if remainingTime > 0 {
            remainingTime -= 1
        }
    }

    mutating func nextPhase() {
        if isBreak {
            isBreak = false
        } else {
            pomodoroCount += 1
            isBreak = true
        }
        remainingTime = currentTime
    }
}
