//
//  FetchService.swift
//  BBQuotes
//
//  Created by Krishnanunni K A on 29/11/26.
//
import Foundation

struct FetchService {
    private enum FetchError:Error{
        case badResponse
    }
    
    private let baseURL = URL(string: "https://breaking-bad-api-six.vercel.app/api")!
    
    func fetchQuote(from show:String) async throws -> Quote{
        //building fetch url
        let quoteURL = baseURL.appending(path: "quotes/random")
        let fetchURL = quoteURL.appending(queryItems: [URLQueryItem(name: "production", value: show)])
        // fetch
        let (data,response) = try await URLSession.shared.data(from: fetchURL)
        
//        handle response
        
        guard let response = response as? HTTPURLResponse , response.statusCode == 200
                else{
            throw FetchError.badResponse
        }
        // decoding data
        
        let quote = try JSONDecoder().decode(Quote.self, from: data)
      
        // return Quote
        
        return quote
        
    }
    
    func fetchCharater(_ name:String) async throws -> Char {
        let charURL = baseURL.appending(path: "characters")
        let fetchURL = charURL.appending(queryItems: [URLQueryItem(name: "name", value: name)])
        
        let (data,response) = try await URLSession.shared.data(from: fetchURL)
        
        
        guard let response = response as? HTTPURLResponse , response.statusCode == 200
                else{
            throw FetchError.badResponse
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let charaters = try decoder.decode([Char].self, from: data)
        
        return charaters[0]
    }
    
    func fetchDeath(for character:String) async throws -> Death? {
        
        let fetchURL = baseURL.appending(path: "deaths")
        
        let (data, response) = try await URLSession.shared.data(from: fetchURL)
        
        guard let response =  response as? HTTPURLResponse, response.statusCode == 200
                else{
            throw FetchError.badResponse
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        let deaths = try decoder.decode([Death].self, from: data)
        
        for death in deaths {
            if death.character == character{
                return death
            }
        }
        
        return nil
    }
    
    
    
}
