//
//  Hero.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//

import Foundation

import Foundation

/**
 * Basisklasse für Helden, verwaltet Aktionen, Gesundheit und Boni.
 */
class Hero {
    let name: String
    let maxHp: Int
    var hp: Int
    var actions: [Action]
    var isProtectiveSpell: Bool = false
    var isTakingVitamin: Bool = false

    init(name: String, maxHp: Int) {
        self.name = name
        self.maxHp = maxHp
        self.hp = maxHp
        self.actions = []
    }

    /**
     * Führt eine Aktion aus (Angriff, Heilung oder Schutzzauber).
     */
    func performAction(_ action: Action, opponent: Opponent, completion: @escaping (String) -> Void) {
        var damage = action.damage
        if isTakingVitamin {
            damage = Int(Double(damage) * 1.10)
            isTakingVitamin = false
        }
        switch damage {
        case 0:
            isProtectiveSpell = true
            completion("\(name) wirkt einen Schutzzauber.")
        case let d where d > 0:
            let finalDamage = Int.random(in: 0...100) >= 30 ? Int(Double(damage) * 1.5) : damage
            opponent.takeDamage(finalDamage)
            let message = Int.random(in: 0...100) >= 30 ? "\(name) greift \(opponent.name) mit \(finalDamage) Schaden an (kritischer Treffer)!" : "\(name) greift \(opponent.name) mit \(finalDamage) Schaden an."
            completion(message)
        default:
            heal(-damage)
            completion("\(name) heilt sich um \(-damage) Lebenspunkte.")
        }
    }

    /**
     * Wendet Schaden an, berücksichtigt dabei aber den Schutzzauber.
     */
    func takeDamage(_ damage: Int) {
        if !isProtectiveSpell {
            hp = max(hp - damage, 0)
        }
        isProtectiveSpell = false
    }

    /**
     * Heilt den Helden, ohne die maximale Gesundheit zu überschreiten.
     */
    func heal(_ healing: Int) {
        hp = min(hp + healing, maxHp)
    }

    /**
     * Aktiviert den Vitamin-Boost, um den nächsten Schaden zu erhöhen.
     */
    func takeVitamin() {
        isTakingVitamin = true
    }

    /**
     * Überprüft, ob der Held noch am Leben ist.
     */
    func isAlive() -> Bool {
        return hp > 0
    }

    /**
     * Gibt die aktuellen Lebenspunkte zurück.
     */
    func getHp() -> Int {
        return hp
    }
}
