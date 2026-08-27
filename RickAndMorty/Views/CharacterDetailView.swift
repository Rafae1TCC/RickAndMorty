//
//  CharacterDetailView.swift
//  RickAndMorty
//
//  Created by Rafael Cabrera on 8/26/26.
//

import SwiftUI

struct CharacterDetailView: View {
    
    let character: RMCharacter
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let url = URL(string: character.image) {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 200, height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                
                Text(character.name)
                    .font(.title)
                    .fontWeight(.bold)
                
                VStack(alignment: .leading, spacing: 12) {
                    DetailRow(label: "Status", value: character.status)
                    DetailRow(label: "Species", value: character.species)
                    DetailRow(label: "Gender", value: character.gender)
                    DetailRow(label: "Origin", value: character.origin.name)
                    DetailRow(label: "Location", value: character.location.name)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .fontWeight(.semibold)
            Spacer()
            Text(value)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        CharacterDetailView(
            character: RMCharacter(
                id: 1,
                name: "Rick Sanchez",
                status: "Alive",
                species: "Human",
                type: "",
                gender: "Male",
                origin: RMPlace(name: "Earth (C-137)", url: ""),
                location: RMPlace(name: "Citadel of Ricks", url: ""),
                image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg"
            )
        )
    }
}
