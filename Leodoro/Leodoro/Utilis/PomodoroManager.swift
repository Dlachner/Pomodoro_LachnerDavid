//
//  PomodoroManager.swift
//  Leodoro
//
//  Created by David Lachner on 24.11.26.
//

import Foundation

struct PomodoroManager {
    var workTime = 25 * 60
    var remainingTime = 25 * 60

    // TODO: pause (5 min) und lange pause nach 4 pomodoros

    mutating func tick() {
        if remainingTime > 0 {
            remainingTime -= 1
        }
    }
}
