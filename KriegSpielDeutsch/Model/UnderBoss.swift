//
//  UnderBoss.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//

class UnderBoss: Opponent {
    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "Dark Magic", damage: 30),
            Action(name: "Shadow Strike", damage: 60)
        ]
    }
    // ...
}
