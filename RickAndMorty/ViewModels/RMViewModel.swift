//
//  RMViewModel.swift
//  RickAndMorty
//
//  Created by Rafael Cabrera on 8/22/26.
//

import Foundation
import Combine

class RMViewModel:ObservableObject{
    
    @Published var characters:[RMCharacter] = []
    @Published var searchTxt:String = ""
    @Published var isLoading:Bool = false
    @Published var errorMessage:String = ""
    
    private var apiService:RMService = RMService()
    
    private var currentPage:Int = 1
    private var totalPages:Int = 1
    
    func loadPage(page:Int,appendResults:Bool) async {
        
        isLoading = true
        errorMessage = ""
        
        var nameFilter:String? = nil
        
        if !searchTxt.isEmpty{
            nameFilter = searchTxt
        }
        
        do{
            let response:RMResponse = try await apiService.fetchResponse(name: nameFilter, page: page)
                
            totalPages = response.info.pages
            
            if appendResults{
                characters.append(contentsOf: response.results)
            } else {
                characters = response.results
            }
        }catch let apiError as RMAPIError{
            if apiError == RMAPIError.noResults {
                characters = []
                errorMessage = "No characters found"
                totalPages = 1
            } else {
                errorMessage = "Network Error"
            }
        } catch {
            errorMessage = "Network Error"
        }
        
        isLoading = false
    }
    
    func loadFirstPage() async {
        currentPage = 1
        totalPages = 1
        characters = []
        errorMessage = ""
        
        await loadPage(page: currentPage, appendResults: false)
    }
    
    func loadNextPage() async {
        if isLoading {
            return
        }
        
        if currentPage >= totalPages{
            return
        }
        
        currentPage = currentPage + 1
        
        await loadPage(page: currentPage, appendResults: true)
    }
    
    func canLoadMore() -> Bool {
        return currentPage < totalPages
    }
}
