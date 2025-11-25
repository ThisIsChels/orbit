//
//  URLandNotesSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct URLandNotesSection: View {
    @Binding var url: String
    @Binding var notes: String

    var body: some View {
        GroupedBox {
            // URL FIELD
            GroupedBoxRow {
                TextField("URL", text: $url)
            }

            // NOTES FIELD
            GroupedBoxRow {
                TextField("Notes", text: $notes)
            }
//            GroupedBoxRow {
//                ZStack(alignment: .topLeading) {
//
//                    // Placeholder
//                    if notes.isEmpty {
//                        Text("Notes")
//                            .foregroundColor(.moonBeige.opacity(0.5))
//                            .padding(.top, 8)
//                    }
//
//                    // Multiline text editor
//                    TextEditor(text: $notes)
//                        .scrollContentBackground(.hidden)
//                        .foregroundColor(.moonBeige)
//                        .padding(.top, -4)
//                        .frame(minHeight: 120)
//                }
//            }
        }
    }
}

//struct URLandNotesSection_Previews: PreviewProvider {
//    static var previews: some View {
//        URLandNotesSection(
//            url: .constant(""),
//            notes: .constant("")
//        )
//        .preferredColorScheme(.dark)
//        .padding()
//    }
//}
