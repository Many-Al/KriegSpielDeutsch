//
//  GameViewModel.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
import Foundation

/**
 * Ansichtsmodell zur Verwaltung des Spielzustands und zur Aktualisierung der Benutzeroberfläche.
 */
class GameViewModel: ObservableObject {
    @Published var gameStatus: String = ""
    @Published var isGameOver: Bool = false
    private let game: Game

    var heroes: [Hero] { game.team.heroes }
    var opponent: Opponent { game.opponent }
    var bag: Bag { game.bag }
    var currentHero: Hero? { game.currentHero() }

    init() {
        let team = Team(heroes: [
            Krieger(name: "Der Krieger", maxHp: 200),
            Magician(name: "Der Magier", maxHp: 200),
            Krieger(name: "Der Kämpfer", maxHp: 200)
        ])
        let opponent = FinalBoss(name: "Der Endgegner", maxHp: 500)
        let bag = Bag(healingPotions: 3, vitamins: 1)
        self.game = Game(team: team, opponent: opponent, bag: bag)
    }

    /**
     * Startet das Spiel.
     */
    func startGame() {
        game.start { [weak self] message in
            self?.gameStatus = message
        }
    }

    /**
     * Führt den nächsten Spielzug mit der gewählten Aktion oder dem gewählten Gegenstand aus.
     */
    func performTurn(action: Action? = nil, hero: Hero? = nil, usePotion: Bool = false, useVitamin: Bool = false) {
        guard !isGameOver else { return }
        game.nextTurn(action: action, hero: hero, usePotion: usePotion, useVitamin: useVitamin) { [weak self] message in
            self?.gameStatus = message
            if message.contains("Das Spiel ist vorbei!") || message.contains("Herzlichen Glückwunsch!") {
                self?.isGameOver = true
            }
        }
    }
}
