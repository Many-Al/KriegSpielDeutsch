//
//  Opponent.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
/**
 * Basisklasse für Gegner, verwaltet Lebenspunkte und Aktionen.
 */
/**
 * Basisklasse für Gegner, verwaltet Lebenspunkte und Aktionen.
 */
class Opponent {
    let name: String
    let maxHp: Int
    var hp: Int
    var actions: [Action]

    init(name: String, maxHp: Int) {
        self.name = name
        self.maxHp = maxHp
        self.hp = maxHp
        self.actions = []
    }

    /**
     * Führt eine Aktion gegen das Heldenteam aus.
     */
    func doSomeAction(team: Team, completion: @escaping (String) -> Void) {
        completion("")
    }

    /**
     * Wendet Schaden auf den Gegner an.
     */
    func takeDamage(_ damage: Int) {
        hp = max(hp - damage, 0)
    }

    /**
     * Überprüft, ob der Gegner noch am Leben ist.
     */
    func isAlive() -> Bool {
        return hp > 0
    }
}
