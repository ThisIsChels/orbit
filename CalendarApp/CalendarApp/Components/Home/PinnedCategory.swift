//
//  PinnedCategory.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/26/25.
//

import SwiftUI

struct PinnedCategory: View {
    @State private var showSheet = false
    @State private var isPressed = false
    
//    let category: String
    let color: Color
    let icon: String
    
    var body: some View {
        Circle()
            .fill(color)
            .frame(width: 60)
            .overlay(
                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundColor(.spaceGray)
            )
            .scaleEffect(isPressed ? 1.15 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: isPressed)
            .onTapGesture {
                isPressed = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                    isPressed = false
                    showSheet = true
                }
            }
            .sheet(isPresented: $showSheet) {
                FilterByCategoryView()
            }
    }
}

//#Preview {
//    PinnedCategory(color: .blue, icon: "face.smiling")
//}
