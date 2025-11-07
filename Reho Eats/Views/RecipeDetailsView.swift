//
//  RecipeDetailsView.swift
//  Reho Eats
//
//  Created by Rehan on 13/09/25.
//

import SwiftUI

struct RecipeDetailsView: View {
    @StateObject private var viewModel = RecipeViewModel()
    let recipeId: Int

    var body: some View {
        ScrollView {
            if let recipe = viewModel.recipe {
                VStack(alignment: .leading, spacing: 16) {
                    AsyncImage(url: URL(string: recipe.image)) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    
                    Text(recipe.title)
                        .font(.title)
                        .bold()
                    
                    Text(recipe.summary ?? "")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .padding(.top, 4)
                }
                .padding()
            } else {
                ProgressView("Loading...")
            }
        }
        .onAppear {
            viewModel.fetchRecipeById(recipeId: recipeId)
        }
    }
}

#Preview {
    RecipeDetailsView(recipeId: 716429)
}
