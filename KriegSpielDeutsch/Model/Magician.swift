//
//  Magician.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
/**
 * Klasse des Magiers, ein Held mit Angriffs- und Heilaktionen.
 */
class Magician: Hero {
    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "BallOfSnow", damage: 40),
            Action(name: "Heal", damage: -20)
        ]
    }
}
