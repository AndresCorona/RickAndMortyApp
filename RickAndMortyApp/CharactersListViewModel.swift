//
//  CharactersListViewModel.swift
//  RickAndMortyApp
//
//  Created by ADMIN on 28/10/25.
//

import Foundation

final class CharactersListViewModel: ObservableObject {
    @Published var responseCharactersData: CharactersResponseDataModel?
    @Published var hasNextPage: Bool = false
    @Published var hasPrevPage: Bool = false
    var baseURL = "https://rickandmortyapi.com/api"
    func getAllCharacters(characterName: String, status: String, species: String) async {
        var url: URL?
        if (characterName.isEmpty){
            if(status.isEmpty && species.isEmpty){
                url = URL(string: "\(baseURL)/character")!
            }else if(status.isEmpty && !species.isEmpty){
                url = URL(string: "\(baseURL)/character/?species=\(species)")!
            }else if(!status.isEmpty && species.isEmpty){
                url = URL(string: "\(baseURL)/character/?status=\(status)")!
            }else{
                url = URL(string: "\(baseURL)/character/?status=\(status)&species=\(species)")!
            }
        }else{
            if(status.isEmpty && species.isEmpty){
                url = URL(string: "\(baseURL)/character/?name=\(characterName)")!
            }else if(status.isEmpty && !species.isEmpty){
                url = URL(string: "\(baseURL)/character/?name=\(characterName)&species=\(species)")!
            }else if(!status.isEmpty && species.isEmpty){
                url = URL(string: "\(baseURL)/character/?name=\(characterName)&status=\(status)")!
            }else{
                url = URL(string: "\(baseURL)/character/?name=\(characterName)&status=\(status)&species=\(species)")!
            }
        }
        do{
            let (data, _) = try await URLSession.shared.data(from: url!)
            let responseData = try JSONDecoder().decode(CharactersResponseDataModel.self, from: data)
            DispatchQueue.main.async {
                self.responseCharactersData = responseData
                if(!responseData.info.next.isEmpty){
                    self.hasNextPage = true
                }else{
                    self.hasNextPage = false
                }
                if(responseData.info.prev != nil){
                    self.hasPrevPage = true
                }else{
                    self.hasPrevPage = false
                }
            }
            print(responseData)
        }catch{
            print(error.localizedDescription)
        }
    }
    func getNextPage(urlNexPage: String) async {
        let url = URL(string: "\(urlNexPage)")!
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            let responseData = try JSONDecoder().decode(CharactersResponseDataModel.self, from: data)
            DispatchQueue.main.async {
                self.responseCharactersData = responseData
                if(!responseData.info.next.isEmpty){
                    self.hasNextPage = true
                }else{
                    self.hasNextPage = false
                }
                if(responseData.info.prev != nil){
                    self.hasPrevPage = true
                }else{
                    self.hasPrevPage = false
                }
            }
            print(responseData)
           
        }catch{
            print(error.localizedDescription)
        }
    }
}
