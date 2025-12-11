//
//  LargePillButton.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 12/10/25.
//

import SwiftUI

struct LargePillButton: View {
    let title: String
    let description: String?
    let backgroundColor: Color
    let foregroundColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 20, weight: .semibold))
                    
                    if let description {
                        Text(description)
                            .font(.system(size: 12, weight: .regular))
                            .opacity(0.8)
                    }
                }

                Spacer()

                Image(systemName: "arrow.right")
                    .font(.system(size: 18, weight: .semibold))
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .frame(width: 364, height: 63, alignment: .center)
        }
        .buttonStyle(.plain)
        .background(backgroundColor)
        .foregroundStyle(foregroundColor)
        .clipShape(Capsule())
    }
}

//#Preview {
//    VStack(spacing: 20) {
//        // Light pill (like "Chelsey LaPointe")
//        LargePillButton(
//            title: "Chelsey LaPointe",
//            description: "Name, Birthday",
//            backgroundColor: .moonBeige,
//            foregroundColor: .spaceGray
//        ) {}
//
//        // Dark pill (like "Appearance")
//        LargePillButton(
//            title: "Appearance",
//            description: nil,
//            backgroundColor: .deepSpaceGray,
//            foregroundColor: .moonBeige
//        ) {}
//    }
//    .padding()
//    .preferredColorScheme(ColorScheme.dark)
//}
