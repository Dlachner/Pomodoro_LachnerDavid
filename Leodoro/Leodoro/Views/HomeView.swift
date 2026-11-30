//
//  HomeView.swift
//  Leodoro
//
//  Created by David Lachner on 29.09.26.
//

import SwiftUI

struct HomeView: View {
    
    @State var timerIsShowing: Bool = false
    @AppStorage("points") var points: Int = 0

    var body: some View {
        VStack {
            
            HStack{
                Spacer()
                VStack{
                    Text("\(points)\nPoints")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(45)
                        .foregroundColor(.white)
                }.background(.pormodoRed)
                    .clipShape(Corners(corner: [.bottomLeft, .topLeft], size: CGSize(width: 50, height: 50)))
            }
            
            Spacer()
            
            VStackLayout(alignment: .leading, spacing: 10){
                Text("Ready to be productive?")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Complete a Pomodoro Session an collect points.")
            }.padding(20)
            
            Image("Pomodoro")
                .resizable()
                .scaledToFit()
                .padding([.leading, .trailing, .bottom], 40)
            
            Button("Start Pomodoro Session") {
                timerIsShowing = true
            }.font(.largeTitle)
                .foregroundColor(.pormodoRed)
                .padding(.bottom, 60)
            
                .sheet(isPresented: $timerIsShowing) {
                    NavigationView {
                        PomodoroView()
                    }
                }
        }.edgesIgnoringSafeArea(.top)
    }
}

#Preview {
    HomeView()
}
