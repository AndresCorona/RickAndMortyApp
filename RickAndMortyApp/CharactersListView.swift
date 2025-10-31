//
//  CharactersListView.swift
//  RickAndMortyApp
//
//  Created by ADMIN on 28/10/25.
//

import SwiftUI

struct CharactersListView: View {
    @StateObject var charactersListViewModel = CharactersListViewModel()
    @State var characterName: String = ""
    @State var status: String = ""
    @State var species: String = ""
    @State var isPresenting = false
    var statusVlues = ["","alive", "dead", "unknown"]
    var speciesValues = ["","Human","Animal", "Alien"]
    var body: some View {
        NavigationStack{
            VStack{
                HStack{
                    Spacer()
                    TextField("Serch by character name", text: $characterName)
                        .padding()
                        .frame(maxWidth: .infinity, maxHeight: 40)
                        .background(.green)
                        .cornerRadius(25)
                    Spacer()
                    Button(action: {
                        Task{
                            await charactersListViewModel.getAllCharacters(characterName: characterName, status: status, species: species)
                        }
                    }){
                        Image(systemName: "magnifyingglass.circle")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 30, height: 30)
                        
                    }
                    Spacer()
                }.padding()
                
                HStack{
                    Spacer()
                    Text("Status")
                    Picker("Status", selection: $status) {
                        ForEach(statusVlues, id: \.self) { fruit in
                            Text(fruit)
                        }
                    }.foregroundColor(.black)
                        .onChange(of: status) { oldValue, newValue in
                            Task{
                                await charactersListViewModel.getAllCharacters(characterName: characterName, status: status, species: species)
                            }
                        }
                    Spacer()
                    Text("Species")
                    Picker("Species", selection: $species) {
                        ForEach(speciesValues, id: \.self) { fruit in
                            Text(fruit)
                        }
                    }.foregroundColor(.black)
                        .onChange(of: species) { oldValue, newValue in
                            Task{
                                await charactersListViewModel.getAllCharacters(characterName: characterName, status: status, species: species)
                            }
                        }
                    Spacer()
                }.foregroundColor(.black)
                ScrollViewReader { proxy in
                    List{
                        ForEach(charactersListViewModel.responseCharactersData?.results ?? []) { character in
                            NavigationLink(destination: CharacterView(characterId: character.id)){
                                CharacterCard(character: character)
                            }
                        }
                    }.listStyle(.plain)
                    HStack{
                        if  charactersListViewModel.hasPrevPage {
                            Spacer()
                            Button(action: {
                                Task{
                                    await charactersListViewModel.getNextPage(urlNexPage: (charactersListViewModel.responseCharactersData?.info.prev)!)
                                }
                                if let primerElemento = charactersListViewModel.responseCharactersData?.results.first {
                                    withAnimation {
                                        proxy.scrollTo(primerElemento.id, anchor: .top)
                                    }
                                }
                            }){
                                Text("Prev Page")
                            }
                            Spacer()
                        }else{
                            VStack{
                                
                            }
                            Spacer()
                        }
                        if  charactersListViewModel.hasNextPage {
                            Button(action: {
                                Task{
                                    await charactersListViewModel.getNextPage(urlNexPage: (charactersListViewModel.responseCharactersData?.info.next)!)
                                }
                                if let primerElemento = charactersListViewModel.responseCharactersData?.results.first {
                                    withAnimation {
                                        proxy.scrollTo(primerElemento.id, anchor: .top)
                                    }
                                }
                            }){
                                Text("Next Page")
                            }
                            Spacer()
                        }
                    }
                }
                
                
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
                .toolbar{
                    ToolbarItem(placement: .navigationBarLeading){
                        Text("Characters")
                            .foregroundColor(.black)
                    }
                    ToolbarItem(placement: .navigationBarTrailing){
                        Button(action: {
                            isPresenting.toggle()
                        }){
                            Text("Favorites")
                        }
                    }
                }
                .fullScreenCover(isPresented: $isPresenting,
                                 onDismiss: {}) {
                    CharactersFavsView(action: {
                        isPresenting.toggle()
                    })
                }
                .onAppear{
                    Task{
                        await charactersListViewModel.getAllCharacters(characterName: "", status: "", species: "")
                    }
                }
        }
    }
}

#Preview {
    CharactersListView()
}
