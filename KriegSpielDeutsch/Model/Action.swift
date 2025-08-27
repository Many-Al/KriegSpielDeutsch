//
//  Action.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * Repräsentiert eine Aktion, die von einem Helden oder Gegner ausgeführt werden kann.
 * - damage == 0: Wirkt einen Schutzzauber (nicht schädigend).
 * - damage > 0: Verursacht Schaden beim Gegner.
 * - damage < 0: Heilt den Helden.
 */
struct Action {
    let name: String
    let damage: Int
}
