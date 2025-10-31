//
//  CharacterView.swift
//  RickAndMortyApp
//
//
//

import SwiftUI
import MapKit
import CoreData

struct CharacterView: View {
    @Environment(\.managedObjectContext) private var context
    @StateObject private var characterViewModel = CharacterViewModel()
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 19.4326, longitude: -99.1332),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.id, ascending: true)],
        animation: .default)
    private var items: FetchedResults<Item>
    
    let locations = [
        Location(name: "Last Location", coordinate: CLLocationCoordinate2D(latitude:   19.4326 + Double.random(in: -0.05...0.05), longitude: -99.1332 + Double.random(in: -0.05...0.05)))
    ]
    var characterId: Int
    var body: some View {
        VStack{
            Text(characterViewModel.singleCharacterData?.name ?? "No name")
                .font(.title).foregroundColor(.black).bold()
            if (characterViewModel.singleCharacterData?.image != ""){
                AsyncImage(url: URL(string: characterViewModel.singleCharacterData?.image ?? "")) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(height: 300)
                    case .failure(let error):
                        VStack {
                            Image(systemName: "exclamationmark.triangle")
                            Text("Error: \(error.localizedDescription)")
                                .onAppear(){
                                    print(error.localizedDescription)
                                }
                        }
                    @unknown default:
                        EmptyView()
                    }
                }
                .cornerRadius(15)
            }else{
                VStack {
                    Image(systemName: "exclamationmark.triangle")
                }
            }
            HStack{
                Text("Status:\(characterViewModel.singleCharacterData?.status ?? "No Status")")
                    .foregroundColor(.black)
                Text("Specie:\(characterViewModel.singleCharacterData?.species ?? "No Specie")")
                    .foregroundColor(.black)
                Text("Gender:\(characterViewModel.singleCharacterData?.gender ?? "No Gender")")
                    .foregroundColor(.black)
            }
            VStack{
                Text("Last location")
                    .font(.title).foregroundColor(.black)
                Map(coordinateRegion: $region, annotationItems: locations) { location in
                    MapAnnotation(coordinate: location.coordinate) {
                        VStack {
                            Image(systemName: "mappin.circle.fill")
                                .foregroundColor(.blue)
                                .font(.title)
                            Text(location.name)
                                .font(.caption)
                                .fixedSize()
                                .foregroundColor(.white)
                        }
                    }
                }
                .cornerRadius(25)
                .mapStyle(.imagery)
            }.padding()
            
        }
        .onAppear(){
            Task{
                await characterViewModel.getCharacterById(characterId: characterId)
            }
        }
        .toolbar{
            ToolbarItem(placement: .navigationBarTrailing){
                Button(action: {
                    if(items.contains(where: {$0.id == characterId})){
                        characterViewModel.deleteItem(by: characterId, context: context)
                    }else{
                        characterViewModel.addCharacterToDataBase(character: characterViewModel.singleCharacterData ?? Character.empty, context: context)
                    }
                    
                }){
                    if(items.contains(where: {$0.id == characterId})){
                        Image(systemName: "star.fill")
                    }else{
                        Image(systemName: "star")
                    }
                }
            }
        }
    }
}


