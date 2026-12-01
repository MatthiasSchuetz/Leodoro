//
//  PomodoroView.swift
//  Leodoro
//
//  Created by Matthias Schütz on 24.11.26.
//
 
import SwiftUI
 
struct PomodoroView: View {
    @State var viewModel = PomodoroViewModel(pomodoroManager: PomodoroManager())
    
    var body: some View {
        
        VStack{
            Text("Pomodoro Clock")
                .font(.title)
                .padding([.leading, .trailing], 20)
                .padding(.top, 30)
            Spacer()
            ZStack{
                CircularProgressView(
                    progress: viewModel.progress,
                    color: viewModel.progressColor
                        .opacity(viewModel.isProgressVisisble ? 1 : 0)
                )
                Image("Pomodoro")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            }.padding(60)
            Spacer()
            
            Text("Time remaining: "+viewModel.progressString)
                .font(.largeTitle)
                .bold()
            Button(viewModel.isRunning ? "Pause" : "Start") {
                if viewModel.isRunning {
                    viewModel.pause()
                } else {
                    viewModel.start()
                }
            }
            .font(.title)
                        .bold()
                        .padding(.horizontal, 60)
                        .padding(.vertical, 12)
                        .background(viewModel.progressColor)
                        .clipShape(.capsule)
                        .foregroundStyle(.white)
        }.background(viewModel.progressColor.opacity(0.5))
            .task {
                // TODO start timer
                viewModel.start()
            }
            .onDisappear(){
                // TODO stop timer
            }
        
    }
}
#Preview {
    PomodoroView()
}
 
