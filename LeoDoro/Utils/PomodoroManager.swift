//
//  PomodoroManager.swift
//  Leodoro
//
//  Created by Matthias Schütz on 24.11.26.
//
 
import Foundation
import Observation
 
@Observable
class PomodoroManager {
 
    let totalSeconds = 1500
    var remainingSeconds = 1500
    var isRunning = false
 
    //Task Logik mit Internet herausgefunden
    private var timerTask: Task<Void, Never>?
    var progress: Double = 0
    var timeString: String = "00:00"
 
 
    func start() {
        if isRunning{
            return
        }
        if remainingSeconds <= 0{
            return
        }
        isRunning = true
 
        timerTask = Task {
            while isRunning && remainingSeconds > 0 {
                do{
                    try await Task.sleep(for: .seconds(1))
                }catch{
                    break
                }
                if !Task.isCancelled && isRunning {
                    remainingSeconds -= 1
                    progress = 1.0-Double(remainingSeconds)/Double(totalSeconds)
                    timeString = String(format: "%02d:%02d", remainingSeconds/60, remainingSeconds%60)
                }
            }
            isRunning = false
            timerTask = nil
        }
    }
 
 
    func pause() {
        isRunning = false
        timerTask?.cancel()
        timerTask = nil
    }
 
 
 
    func reset() {
        pause()
        remainingSeconds = totalSeconds
        progress = 0
        timeString = "00:00"
    }
}
