import Foundation

struct RecipeModel: Codable, Identifiable {
    let id: Int
    let title: String
    let image: String
    let servings: Int
    let readyInMinutes: Int
    let cookingMinutes: Int?
    let preparationMinutes: Int?
    let sourceName: String?
    let sourceUrl: String?
    let spoonacularSourceUrl: String?
    let healthScore: Double?
    let spoonacularScore: Double?
    let pricePerServing: Double?
    let instructions: String?
    let dishTypes: [String]?
    let extendedIngredients: [Ingredient]?
    let summary: String?
    let winePairing: WinePairing?
}

// MARK: - Ingredient
struct Ingredient: Codable, Identifiable {
    let id: Int
    let name: String
    let original: String
    let amount: Double
    let unit: String
    let image: String?
}

// MARK: - Wine Pairing
struct WinePairing: Codable {
    let pairedWines: [String]?
    let pairingText: String?
    let productMatches: [WineProduct]?
}

// MARK: - Wine Product
struct WineProduct: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String?
    let price: String?
    let imageUrl: String?
    let averageRating: Double?
    let ratingCount: Double?
    let score: Double?
    let link: String?
}
