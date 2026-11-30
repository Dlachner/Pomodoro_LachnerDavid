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
    var isPaused = false
    var timeText = "25:00"
    var title = "Focus"
    var imageName = "Pomodoro"

    init(pomodoroManager: PomodoroManager) {
        progress = 0
        progressColor = .pormodoRed
        isProgressVisible = true

        self.pomodoroManager = pomodoroManager
    }

    func startTimer() async {
        timerRunning = true

        while timerRunning && !Task.isCancelled {
            try? await Task.sleep(for: .seconds(1))

            if isPaused {
                isProgressVisible.toggle()
                continue
            }

            isProgressVisible = true
            pomodoroManager.tick()

            if pomodoroManager.remainingTime == 0 {
                pomodoroManager.nextPhase()
                updatePhase()

                if pomodoroManager.isBreak {
                    addPoints()
                }
            }

            updateTime()
        }
    }

    func stopTimer() {
        timerRunning = false
    }

    func pauseTimer() {
        isPaused.toggle()
        isProgressVisible = true
    }

    func addPoints() {
        let points = UserDefaults.standard.integer(forKey: "points")
        UserDefaults.standard.set(points + 10, forKey: "points")
    }

    func updateTime() {
        let minutes = pomodoroManager.remainingTime / 60
        let seconds = pomodoroManager.remainingTime % 60
        timeText = String(format: "%02d:%02d", minutes, seconds)

        progress = 1 - Double(pomodoroManager.remainingTime) / Double(pomodoroManager.currentTime)
    }

    func updatePhase() {
        if pomodoroManager.isBreak {
            progressColor = .promodoroGreen

            if pomodoroManager.pomodoroCount % 4 == 0 {
                title = "Long Break"
                imageName = "PomodoroShake"
            } else {
                title = "Break"
                imageName = "PomodoroCafe"
            }
        } else {
            progressColor = .pormodoRed
            imageName = "Pomodoro"
            title = "Focus"
        }
    }
}
