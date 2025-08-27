//
//  Krieger.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
/**
 * Klasse des Kriegers, ein Held mit Angriffsaktion und Schutzzauber.
 */
/**
 * Klasse des Kriegers, ein Held mit Angriffsaktion und Schutzzauber.
 */
class Krieger: Hero {
    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "Hit", damage: 20),
            Action(name: "Protective Spell", damage: 0)
        ]
    }
}
