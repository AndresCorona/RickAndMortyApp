//
//  RickAndMortyAppApp.swift
//  RickAndMortyApp
//
//  Created by ADMIN on 28/10/25.
//

import SwiftUI

@main
struct RickAndMortyAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
