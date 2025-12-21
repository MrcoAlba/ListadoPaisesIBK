//
//  FixedSizeAsyncImage.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import SwiftUI

struct FixedSizeAsyncImage: View {
    let url: String
    let width: CGFloat = 220
    let height: CGFloat = 140

    var body: some View {
        AsyncImage(url: URL(string: url)) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: width, height: height)

            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: width, height: height)

            case .failure:
                Image(systemName: "photo")
                    .frame(width: width, height: height)

            @unknown default:
                EmptyView()
            }
        }
    }
}
