//
//  ContentView.swift
//  ScoreKeeper
//
//  Created by 한상욱 on 8/6/25.
//

import SwiftUI

struct ContentView: View {
    @State private var scoreBoard = ScoreBoard()
    @State private var startingPoints = 0
    var body: some View {
        VStack(alignment: .leading) {
            Text("Score Keeper")
                .font(.title)
                .bold()
                .padding(.bottom)
            
            SettingsView(
                doesHighestScoreWin: $scoreBoard.doesHighestScoreWin,
                startingPoints: $startingPoints)
            .disabled(scoreBoard.state != .setup)
            
            Grid {
                GridRow {
                    Text("Player")
                        .gridColumnAlignment(.leading)
                    Text("Score")
                        .opacity(scoreBoard.state == .setup ? 0.0 : 1.0)
                }
                .font(.headline)
                
                ForEach($scoreBoard.players) { $player in
                    
                    GridRow {
                        HStack {
                            if scoreBoard.winners.contains(player) {
                                Image(systemName: "crown.fill")
                                    .foregroundStyle(Color.yellow)
                            }
                            TextField("Name", text: $player.name)
                                .disabled(scoreBoard.state != .setup)
                        }
                        Text("\(player.score)")
                            .opacity(scoreBoard.state == .setup ? 0.0 : 1.0)
                        Stepper("\(player.score)", value: $player.score)
                            .labelsHidden()
                            .opacity(scoreBoard.state == .setup ? 0.0 : 1.0)
                    }
                    
                    
                    
                }
            }
            .padding(.vertical)
            
            
            Button("Add Player", systemImage: "plus") {
                scoreBoard.players.append(Player(name: "", score: 0))
            }
            .opacity(scoreBoard.state == .setup ? 1.0 : 0.0)
            
            Spacer()
            
            HStack {
                Spacer()
                switch scoreBoard.state {
                case .setup:
                    Button("Start Game", systemImage: "play.fill") {
                        scoreBoard.state = .playing
                        scoreBoard.resetScore(to: startingPoints)
                    }
                case .playing:
                    Button("End Game", systemImage: "stop.fill") {
                        scoreBoard.state = .gameOver
                    }
                case .gameOver:
                    Button("Reset Game", systemImage: "arrow.counterclockwise") {
                        scoreBoard.state = .setup
                    }
                
                }
                Spacer()
                
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.capsule)
            .controlSize(.large)
            .tint(.blue)
            

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
