//
//  CharacterCard.swift
//  RickAndMortyApp
//
//  Created by ADMIN on 28/10/25.
//

import SwiftUI

struct CharacterCard: View {
    var character: Character
    var body: some View {
        VStack{
            Text(character.name)
                .font(.title)
            HStack{
                Text("Status: \(character.status)")
                Text("Species: \(character.species)")
            }
            AsyncImage(url: URL(string: character.image)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure(let error):
                    VStack {
                        Image(systemName: "exclamationmark.triangle")
                        Text("Error: \(error.localizedDescription)")
                            .onAppear(){
                                print(error.localizedDescription)
                            }                            }
                @unknown default:
                    EmptyView()
                }
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
            .cornerRadius(20)
            .padding(.bottom, 60)
    }
}

#Preview {
    CharacterCard(character: .empty)
}
