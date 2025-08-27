//
//  ActionSelectionView.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//
import SwiftUI

/**
 * Benutzeroberfläche zur Auswahl von Aktionen oder Gegenständen für den Helden.
 */
struct ActionSelectionView: View {
    let hero: Hero
    let viewModel: GameViewModel
    let onActionSelected: (Action?) -> Void

    var body: some View {
        VStack {
            Text("Wähle eine Aktion für \(hero.name)")
                .font(.headline)
                .padding()

            ForEach(hero.actions, id: \.name) { action in
                Button(action: {
                    onActionSelected(action)
                }) {
                    Text(action.name)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }

            Button(action: {
                onActionSelected(nil)
                viewModel.performTurn(hero: hero, usePotion: true)
            }) {
                Text("Heiltrank verwenden (\(viewModel.bag.healingPotions) übrig)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.bag.healingPotions > 0 ? Color.green : Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .disabled(viewModel.bag.healingPotions <= 0)

            Button(action: {
                onActionSelected(nil)
                viewModel.performTurn(hero: hero, useVitamin: true)
            }) {
                Text("Vitamin verwenden (\(viewModel.bag.vitamins) übrig)")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(viewModel.bag.vitamins > 0 ? Color.orange : Color.gray)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .disabled(viewModel.bag.vitamins <= 0)
        }
    }
}
