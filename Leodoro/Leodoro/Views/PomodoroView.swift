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

    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack {
            Text(viewModel.title)
                .font(.title)
                .bold()
                .padding([.leading, .trailing], 20)
                .padding(.top, 30)

            Text("Pomodoros: \(viewModel.pomodoroManager.pomodoroCount)")
                .font(.headline)

            Spacer()

            ZStack {
                CircularProgressView(progress:
                                        viewModel.progress,color:
                                        viewModel.progressColor
                    .opacity(viewModel.isProgressVisible ? 1 : 0))

                Image(viewModel.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            }.padding(60)

            Spacer()

            Text(viewModel.timeText)
                .font(.largeTitle)
                .bold()

            Button(viewModel.isPaused ? "Resume" : "Pause") {
                viewModel.pauseTimer()
            }
            .font(.title2)
            .foregroundColor(.white)
            .padding(.horizontal, 40)
            .padding(.vertical, 12)
            .background(viewModel.progressColor)
            .cornerRadius(20)
            .padding(.top, 10)
            .padding(.bottom, 40)
        }
        .frame(maxWidth: .infinity)
        .background(viewModel.progressColor.opacity(0.5))
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Close") {
                    viewModel.stopTimer()
                    dismiss()
                }
            }
        }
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
