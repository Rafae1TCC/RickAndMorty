//
//  RMService.swift
//  RickAndMorty
//
//  Created by Rafael Cabrera on 8/22/26.
//

import Foundation

enum RMAPIError: Error, Equatable {
    case invalidUrl
    case requestFailed
    case invalidResponse
    case badStatusCode
    case noResults
    case decodingFailed
}

class RMService{
    
    //STEP #1 - BASE URL
    private let baseURL:String = "https://rickandmortyapi.com/api/character"
    
    //STEP #2 - BUILD THE URL SAFELY
    //Challenge #1 Create a function that receives name and page number, and throws errors, it should return my entire response
    func fetchResponse(name: String?, page: Int) async throws -> RMResponse {
        
        guard var urlComponents = URLComponents(string: baseURL) else {
            throw RMAPIError.invalidUrl
        }
        
        var queryItems:[URLQueryItem] = []
        
        queryItems.append(URLQueryItem(name: "page", value: String(page)))
        
        // Challenge #2
        // If name is empty ignore but if name has a value then add the query parameter to my query items, use the name thats comming from the function
        
        if let name = name, !name.isEmpty {
            queryItems.append(URLQueryItem(name: "name", value: name))
        }
        
        guard let url:URL = urlComponents.url else{
            throw RMAPIError.invalidUrl
        }
        
        var dataAndResponse : (Data,URLResponse) = try await URLSession.shared.data(from:url)
        
        //JSON
        let data:Data = dataAndResponse.0
        //Status code and Headers
        let response:URLResponse = dataAndResponse.1
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw RMAPIError.invalidResponse
        }
        
        let statusCode:Int = httpResponse.statusCode
        
        if statusCode == 200 {
            print("API connection...")
        } else if statusCode == 404 {
            throw RMAPIError.noResults
        } else {
            throw RMAPIError.badStatusCode
        }
        
        let decoder:JSONDecoder = JSONDecoder()
        
        do{
            let decodeData:RMResponse = try decoder.decode(RMResponse.self, from: data)
            return decodeData
        }catch{
            throw RMAPIError.decodingFailed
        }
        
    }
}
