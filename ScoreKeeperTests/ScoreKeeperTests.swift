//
//  ScoreKeeperTests.swift
//  ScoreKeeperTests
//
//  Created by 한상욱 on 8/6/25.
//

import Testing
@testable import ScoreKeeper

struct ScoreKeeperTests {
    
    
    @Test("Reset players scores", arguments: [0, 10, 20])
    func resetScores(to newValue: Int) async throws {
        var scoreboard = ScoreBoard(players: [
                    Player(name: "Elisha", score: 0),
                    Player(name: "Andre", score: 5),
                ])
        
        scoreboard.resetScore(to: newValue)
        
        for player in scoreboard.players {
            #expect(player.score == newValue)
        }
    }
    
    @Test("Highest score wins")
    func highestScoreWins() {
        let scoreboard = ScoreBoard(
                    players: [
                        Player(name: "Elisha", score: 0),
                        Player(name: "Andre", score: 4),
                    ],
                    state: .gameOver,
                    doesHighestScoreWin: true
                )
        
        let winners = scoreboard.winners
        #expect(winners == [Player(name: "Andre", score: 4)])
    }
    
    @Test("Lowest score wins")
    func lowestScoreWins() {
        let scoreboard = ScoreBoard(
            players: [
                Player(name: "Elisha", score: 0),
                Player(name: "Andre", score: 4),
            ],
            state: .gameOver,
            doesHighestScoreWin: false
        )
        let winners = scoreboard.winners
        #expect(winners == [Player(name: "Elisha", score: 0)])
    }

}
