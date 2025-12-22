//
//  AppRouter.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import SwiftUI

@MainActor
struct AppRouter: View {
    @AppStorage("isDoingOnboarding") private var isDoingOnboarding: Bool = true

    var body: some View {
        TabView {
            Text("Aplicación en desarrollo")
//            NavigationStack {
//                HeadlinesFactory.create()
//            }
//            .tabItem { Label(String(localized: "tab.headlines"), systemImage: "newspaper") }
//
//            NavigationStack {
//                FavouritesFactory.create()
//            }
//            .tabItem { Label(String(localized: "tab.favorites"), systemImage: "star") }
        }
        .sheet(isPresented: $isDoingOnboarding) {
            OnboardingView(countryDetail: .currentCountry){
                isDoingOnboarding = false
            }
        }
        
    }
}
static let BaseURL = "https://restcountries.com/v3.1/"