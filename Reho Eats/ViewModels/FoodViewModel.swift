//
//  FoodViewModel.swift
//  Reho Eats
//
//  Created by Rehan on 13/09/25.
//

import Foundation

class FoodViewModel: ObservableObject {
    @Published var foods: [Food] = []
    private let apiKey = "39d773e88bb74e3a88dbf46e5904a5e9" // Replace with your Spoonacular key

    func fetchFoods(query: String) {
        guard let url = URL(string: "https://api.spoonacular.com/recipes/complexSearch?query=\(query)&number=10&apiKey=\(apiKey)") else {
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(FoodResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.foods = decoded.results
                    }
                } catch {
                    print("Decoding error: \(error)")
                }
            }
        }.resume()
    }
}
