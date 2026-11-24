//
//  PomodoroViewModel.swift
//  Leodoro
//
//  Created by David Lachner on 24.11.26.
//

import Foundation
import SwiftUI

class PomodoroViewModel {
    var pomodoroManager: PomodoroManager
    
    var progress: Double
    var progressColor: Color
    var isProgressVisible: Bool
    
    init(pomodoroManager: PomodoroManager) {
        progress = 0
        progressColor = .pormodoRed
        isProgressVisible = true
        
        self.pomodoroManager = pomodoroManager
    }
}
