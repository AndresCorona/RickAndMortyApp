//
//  CharactersResponseDataModel.swift
//  RickAndMortyApp
//
//  Created by ADMIN on 28/10/25.
//

import Foundation
import MapKit

struct CharactersResponseDataModel: Decodable {
    let info: Info
    let results: [Character]
}
struct Info: Decodable {
    let count: Int
    let pages: Int
    let next: String
    let prev: String?
}
struct Character: Decodable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let image: String
    
    static let empty: Character = .init(id: 0, name: "No Name", status: "No Status", species: "No species", gender: "No gender", image: "")
}
struct Location: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
}
