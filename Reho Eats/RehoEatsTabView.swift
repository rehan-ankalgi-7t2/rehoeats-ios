//
//  ContentView.swift
//  Reho Eats
//
//  Created by Rehan on 13/09/25.
//

import SwiftUI

struct RehoEatsTabView: View {
    var body: some View {
        TabView{
            Tab("Appetizers", systemImage: "house"){
                AppetizersListView()
            }
            
            Tab("Orders", systemImage: "fork.knife.circle.fill"){
                OrdersView()
            }
            
            Tab("Profile", systemImage: "person.crop.circle"){
                ProfileView()
            }
        }
        .accentColor(Color("PrimaryColor"))
    }
}

#Preview {
    RehoEatsTabView()
}
