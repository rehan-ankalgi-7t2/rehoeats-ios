//
//  Food.swift
//  Reho Eats
//
//  Created by Rehan on 13/09/25.
//

import SwiftUI

struct FoodResponse: Codable {
    let results: [Food]
}

struct Food: Codable, Identifiable {
    let id: Int
    let title: String
    let image: String
}
