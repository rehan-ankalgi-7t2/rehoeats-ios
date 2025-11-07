//
//  AppetizersListView.swift
//  Reho Eats
//
//  Created by Rehan on 13/09/25.
//

import SwiftUI

struct AppetizersListView: View {
    
    @StateObject private var viewModel = FoodViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            
            List(viewModel.foods) { food in
                NavigationLink(destination: RecipeDetailsView(recipeId: food.id)) {
                    HStack {
                        AsyncImage(url: URL(string: food.image)) { image in
                            image.resizable()
                                .scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 50, height: 50)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        Text(food.title)
                            .font(.body)
                            .padding(.leading, 8)
                    }
                }
            }
            .navigationTitle("Reho Eats 🍔")
            .searchable(text: $searchText, prompt: "Search foods")   // ✅ search bar
                .onSubmit(of: .search) {   // Trigger search when user presses Enter
                    if !searchText.isEmpty {
                        viewModel.fetchFoods(query: searchText)
                    }
                }
                .onAppear {
                    viewModel.fetchFoods(query: searchText)
                }
            
            
        }
    }
}

#Preview {
    AppetizersListView()
}
