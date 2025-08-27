//
//  FinalBoss.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
/**
 * Klasse des Endgegners, ein starker Gegner mit mehreren Aktionen.
 */
/**
 * Klasse des Endgegners, ein starker Gegner mit mehreren Aktionen.
 */
class FinalBoss: Opponent {
    private var isUsedUnderBoss: Bool = false

    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "FireBall", damage: 70),
            Action(name: "Hunt", damage: 10),
            Action(name: "UseUnderBoss", damage: 0)
        ]
    }

    override func doSomeAction(team: Team, completion: @escaping (String) -> Void) {
        let randomAction = isUsedUnderBoss ? actions.filter { $0.name != "UseUnderBoss" }.randomElement()! : actions.randomElement()!
        switch randomAction.name {
        case "FireBall":
            team.heroes.forEach { hero in
                hero.takeDamage(randomAction.damage)
                completion("\(name) verwendet Feuerball und verursacht \(randomAction.damage) Schaden bei \(hero.name).")
            }
        case "Hunt":
            let randomHero = team.heroes.randomElement()!
            let dmgBy10Percent = Int(Double(randomHero.getHp()) * 0.10)
            randomHero.takeDamage(dmgBy10Percent)
            completion("\(name) verwendet Jagd und verursacht \(dmgBy10Percent) Schaden bei \(randomHero.name).")
        case "UseUnderBoss":
            isUsedUnderBoss = true
            completion("\(name) ruft einen Unterboss herbei!")
        default:
            completion("")
        }
    }
}
