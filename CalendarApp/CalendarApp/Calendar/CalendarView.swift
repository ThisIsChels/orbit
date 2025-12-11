//
//  CalendarView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct CalendarView: View {
    var body: some View {
        GeometryReader { geo in
            KVKCalendarBridge(
                frame: CGRect(origin: .zero, size: geo.size)
            )
            .edgesIgnoringSafeArea(.all)
        }
    }
}

#Preview {
    CalendarView()
        .preferredColorScheme(.dark)
}
