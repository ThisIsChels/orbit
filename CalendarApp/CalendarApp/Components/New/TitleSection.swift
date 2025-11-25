//
//  TitleSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct TitleSection: View {
    @Binding var title: String
    @Binding var location: String
    var showLocationField: Bool = true   // allow hiding for Reminders/Tasks

    var body: some View {
        GroupedBox {
            // TITLE
            GroupedBoxRow {
                TextField("Title", text: $title)
            }

            // LOCATION (optional)
            if showLocationField {
                Divider().padding(.horizontal)

                GroupedBoxRow {
                    TextField("Location or Video Call", text: $location)
                }
            }
        }
    }
}

// MARK: - PREVIEW
//struct TitleSection_Previews: PreviewProvider {
//    static var previews: some View {
//        TitleSection(
//            title: .constant(""),
//            location: .constant(""),
//            showLocationField: true
//        )
//        .preferredColorScheme(.dark)
//        .padding()
//    }
//}
