//
//  ButtonStyles.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/13/25.
//

import SwiftUI

struct PillButtonStyle: ButtonStyle {
    var color: Color
    
    func makeBody(configuration: Configuration) -> some View {
            configuration.label
            .font(.system(size: 20))
            .padding(.horizontal, 15)
            .padding(.vertical, 8)
            .background(Capsule().fill(color))
            .foregroundColor(.black)
        }
}

//#Preview {
//    VStack(spacing: 20) {
//        Button("Pill Button") {}
//            .buttonStyle(PillButtonStyle(color: Color.moonBeige))
//        
//        
//    }
//    .padding()
//    .background(Color(.systemBackground))
//}
