//
//  PomodoroViewModel.swift
//  Leodoro
//
//  Created by David Lachner on 24.11.26.
//

import Foundation
import SwiftUI

@Observable
class PomodoroViewModel {
    var pomodoroManager: PomodoroManager

    var progress: Double
    var progressColor: Color
    var isProgressVisible: Bool

    var timerRunning = false
    var timeText = "25:00"

    init(pomodoroManager: PomodoroManager) {
        progress = 0
        progressColor = .pormodoRed
        isProgressVisible = true

        self.pomodoroManager = pomodoroManager
    }

    func startTimer() async {
        timerRunning = true

        while timerRunning {
            try? await Task.sleep(for: .seconds(1))
            pomodoroManager.tick()

            let minutes = pomodoroManager.remainingTime / 60
            let seconds = pomodoroManager.remainingTime % 60
            timeText = "\(minutes):\(seconds)" // TODO: 0 vor den sekunden fehlt

            progress = 1 - Double(pomodoroManager.remainingTime) / Double(pomodoroManager.workTime)

            if pomodoroManager.remainingTime == 0 {
                timerRunning = false
                // TODO: pause starten + farbe auf grün
            }
        }
    }

    func stopTimer() {
        timerRunning = false
    }
}
