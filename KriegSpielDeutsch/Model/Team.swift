//
//  Team.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
/**
 * Verwaltet das Team der Helden.
 */
class Team {
    let heroes: [Hero]

    init(heroes: [Hero]) {
        self.heroes = heroes
    }

    /**
     * Überprüft, ob mindestens ein Held noch am Leben ist.
     */
    func isAnyHeroAlive() -> Bool {
        return heroes.contains { $0.isAlive() }
    }

    /**
     * Sucht einen Helden anhand seines Namens.
     */
    func findHeroByName(_ heroName: String) -> Hero? {
        return heroes.first { $0.name == heroName }
    }
}
