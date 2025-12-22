//
//  OnboardingView.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import SwiftUI

struct OnboardingView: View {
    let countryDetail: CurrentCountryPresentation
    let onContinue: () -> Void
    var body: some View {
        OnBoardingCard(
            currentCountryContent: countryDetail,
            onButtonTap: onContinue
        )
    }
}
