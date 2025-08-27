//
//  GameView.swift
//  Krieg
//
//  Created by Mahmoud Alame on 26.08.25.
//
import SwiftUI

/**
 * Hauptspielansicht, zeigt den Spielstatus und die Steuerelemente an.
 */
struct GameView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        VStack {
            Text("Rollenspiel-Spiel")
                .font(.largeTitle)
                .padding()

            ScrollView {
                Text(viewModel.gameStatus)
                    .padding()
                    .font(.body)
            }

            if !viewModel.isGameOver, let currentHero = viewModel.currentHero {
                Text("An der Reihe: \(currentHero.name)")
                    .font(.headline)
                    .padding()

                // Aktion auswählen
                ForEach(currentHero.actions, id: \.name) { action in
                    Button(action: {
                        viewModel.performTurn(action: action, hero: currentHero)
                    }) {
                        Text("Verwende \(action.name)")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }

                // Gegenstand auswählen
                Picker("Wähle Held für Gegenstand", selection: Binding(
                    get: { currentHero.name },
                    set: { _ in }
                )) {
                    ForEach(viewModel.heroes.filter { $0.isAlive() }, id: \.name) { hero in
                        Text(hero.name).tag(hero.name)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .padding()

                Button(action: {
                    if let hero = viewModel.heroes.first(where: { $0.name == currentHero.name }) {
                        viewModel.performTurn(hero: hero, usePotion: true)
                    }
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
                    if let hero = viewModel.heroes.first(where: { $0.name == currentHero.name }) {
                        viewModel.performTurn(hero: hero, useVitamin: true)
                    }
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
            } else {
                Text(viewModel.isGameOver ? "Spiel beendet" : "Spiel wird gestartet...")
                    .font(.title)
                    .padding()
            }
        }
        .onAppear {
            viewModel.startGame()
        }
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        GameView()
    }
}
