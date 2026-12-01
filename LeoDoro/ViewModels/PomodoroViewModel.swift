//
//  PomodoroViewModel.swift
//  Leodoro
//
//  Created by Matthias Schütz on 24.11.26.
//
 
import Foundation
import SwiftUI
 
@Observable
class PomodoroViewModel {
 
    var pomodoroManager: PomodoroManager
 
    var progressColor: Color
    var isProgressVisisble: Bool
 
    init(pomodoroManager: PomodoroManager) {
        self.pomodoroManager = pomodoroManager
 
        self.progressColor = .pomodoroRed
        self.isProgressVisisble = true
    }
 
    var progress: Double {
        pomodoroManager.progress
    }
 
    var progressString: String {
        pomodoroManager.timeString
    }
 
    var isRunning: Bool {
        pomodoroManager.isRunning
    }
 
    func start() {
        pomodoroManager.start()
    }
 
    func pause() {
        pomodoroManager.pause()
    }
 
    func reset() {
        pomodoroManager.reset()
    }
}
