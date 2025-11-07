//
//  RecipeViewModel.swift
//  Reho Eats
//
//  Created by Rehan on 14/09/25.
//

import Foundation

class RecipeViewModel: ObservableObject {
    @Published var recipe: RecipeModel?   // single recipe
    private let apiKey = "39d773e88bb74e3a88dbf46e5904a5e9" // Replace with your Spoonacular key

    func fetchRecipeById(recipeId: Int) {
        guard let url = URL(string: "https://api.spoonacular.com/recipes/\(recipeId)/information?includeNutrition=false&apiKey=\(apiKey)") else {
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    // decode single recipe
                    let decoded = try JSONDecoder().decode(RecipeModel.self, from: data)
                    DispatchQueue.main.async {
                        self.recipe = decoded
                    }
                } catch {
                    print("Decoding error: \(error)")
                }
            } else if let error = error {
                print("Network error: \(error.localizedDescription)")
            }
        }.resume()
    }
}
