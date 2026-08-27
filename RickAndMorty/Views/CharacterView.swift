//
//  CharacterView.swift
//  RickAndMorty
//
//  Created by Rafael Cabrera on 8/22/26.
//

import SwiftUI

struct CharacterView:View {
    
    @StateObject private var viewModel:RMViewModel = RMViewModel()
    
    
    var body: some View {
        NavigationStack{
            if viewModel.errorMessage.isEmpty == false {
                Text(viewModel.errorMessage)
                    .foregroundStyle(.red)
                    .padding(.horizontal)
            }
            
            List(viewModel.characters){ character in
                NavigationLink {
                    CharacterDetailView(character: character)
                }label:{
                    HStack(spacing: 12){
                        if let url:URL = URL(string: character.image){
                            AsyncImage(url: url) { image in image
                                    .resizable()
                                    .scaledToFill()
                                
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 50, height: 50)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        VStack(alignment: .leading){
                            Text(character.name)
                            Text(character.status).font(.footnote)
                        }
                    }
                }
            }
            
            if viewModel.canLoadMore(){
                HStack{
                    if viewModel.isLoading {
                        ProgressView()
                    } else {
                        Button("Load More"){
                            Task{
                                await viewModel.loadNextPage()
                            }
                        }
                    }
                }
            }
            
        }.onAppear{
            if viewModel.characters.isEmpty {
                Task{
                    await viewModel.loadFirstPage()
                }
            }
        }
    }
}

#Preview {
    CharacterView()
}
