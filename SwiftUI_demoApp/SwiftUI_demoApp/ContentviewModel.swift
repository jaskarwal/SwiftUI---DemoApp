//
//  ContentviewModel.swift
//  SwiftUI_demoApp
//
//  Created by Jasmeet on 08/08/23.
//

import Foundation


class ContentViewModel: ObservableObject {
    
    var contentData: [String] = []
    @Published var userName = ""
    
    let urlCountry = "https://api.first.org/data/v1/countries"
    
    func getCountryData(completion: @escaping (Bool) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            Task {
                do{
                    let data = try await self.fetchCountriesData()
                    if let countryData = data?.data {
                        await MainActor.run {
                            for (key,value) in countryData {
                                self.contentData.append(key)
                            }
                            completion(true)
                        }
                    }
                } catch {
                    completion(false)
                    print(error)
                }
            }
        }
    }
    
    func setupUserInfo(name: String) {
        self.userName = name
    }
    
    func clearData() {
        self.userName = ""
        self.contentData = []
    }
    
    private func fetchCountriesData() async throws -> CountryList? {
        let url = URL(string: urlCountry)!
        
        //create a new urlRequest passing the url
        let request = URLRequest(url: url)
        
        //run the request and retrieve both the data and the response of the call
        let (data, _) = try await URLSession.shared.data(for: request)
        
        //checks if there are errors regarding the HTTP status code and decodes using the passed struct
        let fetchedData = try JSONDecoder().decode(CountryList.self, from: data)
        
        return fetchedData
    }
    
}
