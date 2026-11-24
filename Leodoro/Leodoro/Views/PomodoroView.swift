//
//  PomodoroView.swift
//  Leodoro
//
//  Created by David Lachner on 24.11.26.
//

import SwiftUI

struct PomodoroView: View {
    @State var viewModel =
    PomodoroViewModel(pomodoroManager:
    PomodoroManager())
    
    var body: some View {
        VStack {
            Text("Focus")
                .font(.title)
                .padding([.leading, .trailing], 20)
                .padding(.top, 30)
            Spacer()
            
            ZStack {
                CircularProgressView(progress:
                                        viewModel.progress,color:
                                        viewModel.progressColor
                    .opacity(viewModel.isProgressVisible ? 1 : 0))
                
                Image("Pomodoro")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            }.padding(60)
            
            Spacer()
            
            Text(viewModel.timeText)
                .font(.largeTitle)
                .bold()

            // TODO: pause button
        }
        .background(viewModel.progressColor)
        .opacity(0.5)
        .task {
            await viewModel.startTimer()
        }
        .onDisappear() {
            viewModel.stopTimer()
        }
    }
}

#Preview {
    PomodoroView()
}
