//
//  Game.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * Verwaltet den Spielablauf und die Interaktionen zwischen Team und Gegner.
 */
/**
 * Verwaltet den Spielablauf und die Interaktionen zwischen Team und Gegner.
 */
class Game {
    let team: Team // Zugriff auf internal gelassen (nicht private)
    let opponent: Opponent // Zugriff auf internal gelassen (nicht private)
    let bag: Bag // Zugriff auf internal gelassen (nicht private)
    private var currentHeroIndex: Int = 0

    init(team: Team, opponent: Opponent, bag: Bag) {
        self.team = team
        self.opponent = opponent
        self.bag = bag
    }

    /**
     * Startet das Spiel und verwaltet die Spielrunden, bis Sieg oder Niederlage.
     */
    func start(completion: @escaping (String) -> Void) {
        completion("Willkommen im Spiel!\nDie Schlacht beginnt!")
        updateStatus(completion: completion)
    }

    /**
     * Führt den nächsten Spielzug aus.
     */
    func nextTurn(action: Action?, hero: Hero?, usePotion: Bool, useVitamin: Bool, completion: @escaping (String) -> Void) {
        var messages: [String] = []

        if let hero = hero, let action = action, !usePotion, !useVitamin {
            hero.performAction(action, opponent: opponent) { message in
                messages.append(message)
            }
        } else if let hero = hero, usePotion {
            bag.useHealingPotion(hero: hero) { message in
                messages.append(message)
            }
        } else if let hero = hero, useVitamin {
            bag.takeVitamin(hero: hero) { message in
                messages.append(message)
            }
        }

        if opponent.isAlive() {
            opponent.doSomeAction(team: team) { message in
                if !message.isEmpty {
                    messages.append(message)
                }
            }
        }

        currentHeroIndex = (currentHeroIndex + 1) % team.heroes.count
        while !team.heroes[currentHeroIndex].isAlive() && team.isAnyHeroAlive() {
            currentHeroIndex = (currentHeroIndex + 1) % team.heroes.count
        }

        messages.append(updateStatus(completion: completion))

        if !team.isAnyHeroAlive() {
            completion("Du wurdest von \(opponent.name) besiegt. Das Spiel ist vorbei!")
        } else if !opponent.isAlive() {
            completion("Herzlichen Glückwunsch! Du hast \(opponent.name) besiegt.")
        } else {
            completion(messages.joined(separator: "\n"))
        }
    }

    /**
     * Aktualisiert den Spielstatus (Lebenspunkte der Helden und des Gegners).
     */
    private func updateStatus(completion: @escaping (String) -> Void) -> String {
        let status = team.heroes.map { "\($0.name) - Lebenspunkte: \($0.getHp())" }.joined(separator: "\n") + "\nGegner: \(opponent.name) - Lebenspunkte: \(opponent.hp)"
        completion(status)
        return status
    }

    /**
     * Gibt den aktuellen Helden zurück, dessen Zug gerade ist.
     */
    func currentHero() -> Hero? {
        return team.heroes[currentHeroIndex].isAlive() ? team.heroes[currentHeroIndex] : nil
    }
}
