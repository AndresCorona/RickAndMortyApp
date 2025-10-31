//
//  CharactersFavsView.swift
//  RickAndMortyApp
//
//  
//

import SwiftUI

struct CharactersFavsView: View {
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.id, ascending: true)],
        animation: .default)
    private var items: FetchedResults<Item>
    var action: () -> ()
    var body: some View {
        VStack{
            HStack{
                Spacer()
                Button(action: {
                    action()
                }){
                    Image(systemName: "x.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 30)
                        .foregroundColor(.red)
                }
            }.frame(alignment: .center)
            Text("My favorite characters")
                .font(.title).fontWeight(.bold)
                .padding(.bottom, 20)
            Spacer()
            
            if(!items.isEmpty){
                List{
                    ForEach(items) { character in
                        NavigationLink(destination: CharacterView(characterId: Int(character.id))){
                            CharacterCard(character: Character(id: Int(character.id), name: character.name ?? "No name", status: character.status ?? "No status", species: character.species ?? "No specie", gender: character.gender ?? "No gender", image: character.image ?? ""))
                        }
                        
                        
                    }
                }.listStyle(.plain)
                Spacer()
            }else{
                Text("No favorite characters")
                Spacer()
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity).foregroundColor(.black)
            .padding()
            .onAppear{
                print(items)
            }
    }
}

#Preview {
    CharactersFavsView(action: {})
}
