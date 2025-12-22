//
//  OnboardingView.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import SwiftUI

struct OnboardingView: View {
    @State private var viewModel: OnboardingViewModel
    let onContinue: () -> Void

    init(countryDetail: CurrentCountryPresentation, onContinue: @escaping () -> Void) {
        _viewModel = State(wrappedValue: OnboardingViewModel(countryDetail: countryDetail))
        self.onContinue = onContinue
    }

    var body: some View {
        Group {
            switch viewModel.step {
            case .region:
                OnBoardingCard(
                    currentCountryContent: viewModel.countryDetail,
                    onButtonTap: { viewModel.next() }
                )

            case .borders:
                OnBoardingBordersCard(
                    currentCountryContent: viewModel.countryDetail,
                    onButtonTap: {
                        onContinue()
                    }
                )
            }
        }
    }
}
