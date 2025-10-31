//
//  ContentView.swift
//  RickAndMortyApp
//
//  Created by ADMIN on 28/10/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    var body: some View {
        CharactersListView()
    }
}
