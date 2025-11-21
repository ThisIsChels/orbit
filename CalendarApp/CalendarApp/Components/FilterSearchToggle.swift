//
//  FilterSearchToggle.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct FilterSearchToggle: View {
    var body: some View {
        HStack(spacing: 24) {
            Image(systemName: "arrow.up.arrow.down")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(Color.moonBeige)

            Image(systemName: "magnifyingglass")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(Color.moonBeige)
        }
        .frame(width: 117, height: 44)
        .background(Color.deepSpaceGray)
        .overlay(
            Capsule()
                .stroke(Color.black, lineWidth: 1.5)
        )
        .clipShape(Capsule())
    }
}

//#Preview {
//    FilterSearchToggle()
//}
