//
//  GroupedBox.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/20/25.
//

import SwiftUI

struct GroupedBox<Content: View>: View {
    let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        VStack(spacing: 0) {
            content()
        }
//        .background(Color.semiDeepSpaceGray)
        .cornerRadius(25)
        .padding(.horizontal)
    }
}

struct GroupedBoxRow<Content: View>: View {
    let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        content()
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .background(Color.semiDeepSpaceGray)
    }
}
