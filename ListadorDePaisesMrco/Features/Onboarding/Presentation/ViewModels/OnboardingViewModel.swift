//
//  OnboardingViewModel.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 22/12/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class OnboardingViewModel: ObservableObject {

    enum Step {
        case region
        case borders
    }

    @Published private(set) var step: Step = .region

    let countryDetail: CurrentCountryPresentation

    init(countryDetail: CurrentCountryPresentation) {
        self.countryDetail = countryDetail
    }
    func next() {
        switch step {
        case .region:
            step = .borders
        case .borders:
            break
        }
    }
}
