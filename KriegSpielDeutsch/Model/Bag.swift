//
//  Bag.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
/**
 * Verwaltet den Vorrat an Heiltränken und Vitaminen.
 */
class Bag {
    var healingPotions: Int
    var vitamins: Int

    init(healingPotions: Int = 3, vitamins: Int = 1) {
        self.healingPotions = healingPotions
        self.vitamins = vitamins
    }

    /**
     * Verwendet einen Heiltrank, um die Gesundheit des Helden auf die Hälfte der maximalen Lebenspunkte wiederherzustellen.
     */
    func useHealingPotion(hero: Hero, completion: @escaping (String) -> Void) {
        if healingPotions > 0 {
            let halfOfMaxHp = hero.maxHp / 2
            if hero.getHp() < halfOfMaxHp {
                let remainingToHalf = halfOfMaxHp - hero.getHp()
                hero.heal(remainingToHalf)
                completion("\(hero.name) verwendet einen Heiltrank und stellt die Hälfte seiner Lebenspunkte wieder her.")
            } else {
                completion("\(hero.name) hat bereits mehr als die Hälfte seiner Lebenspunkte. Der Trank wurde nicht verwendet.")
            }
            healingPotions -= 1
        } else {
            completion("Keine Heiltränke mehr verfügbar.")
        }
    }

    /**
     * Gibt dem Helden ein Vitamin, um den nächsten Schaden zu erhöhen.
     */
    func takeVitamin(hero: Hero, completion: @escaping (String) -> Void) {
        if vitamins > 0 {
            hero.takeVitamin()
            vitamins -= 1
            completion("\(hero.name) verwendet ein Vitamin.")
        } else {
            completion("Keine Vitamine mehr verfügbar.")
        }
    }
}
