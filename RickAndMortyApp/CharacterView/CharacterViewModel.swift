//
//  CharacterViewModel.swift
//  RickAndMortyApp
//
// 
//

import Foundation
import CoreData
import SwiftUICore

final class CharacterViewModel: ObservableObject {
    @Published var singleCharacterData: Character?
    var baseURL = "https://rickandmortyapi.com/api"
    func getCharacterById(characterId: Int) async {
        let url = URL(string: "\(baseURL)/character/\(characterId)")!
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            let responseData = try JSONDecoder().decode(Character.self, from: data)
            DispatchQueue.main.async {
                self.singleCharacterData = responseData
            }
            print(responseData)
        }catch{
            print(error.localizedDescription)
        }
    }
    func addCharacterToDataBase(character: Character, context: NSManagedObjectContext) {
        let newItem = Item(context: context)
        newItem.id = Int16(character.id)
        newItem.name = character.name
        newItem.status = character.status
        newItem.gender = character.gender
        newItem.image = character.image
        newItem.species = character.species
        do {
            try context.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
    }
    func deleteItem(by id: Int, context: NSManagedObjectContext) {
        let fetchRequest: NSFetchRequest<Item> = Item.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", id)
        
        do {
            let results = try context.fetch(fetchRequest)
            if let itemToDelete = results.first {
                context.delete(itemToDelete)
                try context.save()
                print("Item successfully deleted")
            } else {
                print("No item found")
            }
        } catch {
            print("Error deleting item: \(error.localizedDescription)")
        }
    }
}
