//
//  OnboardingViewModel.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 22/12/25.
//

import Foundation
import SwiftUI

@MainActor
@Observable final class OnboardingViewModel {

    enum Step {
        case region
        case borders
    }

    private(set) var step: Step = .region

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
