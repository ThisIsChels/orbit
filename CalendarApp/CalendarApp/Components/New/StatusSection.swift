//
//  StatusSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct StatusSection: View {
    @Binding var status: String

    private let statusOptions: [String] = [
        "None",
        "Not Started",
        "In Progress",
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Status")
                    .foregroundColor(.moonBeige)

                Spacer()

                Menu {
                    ForEach(statusOptions, id: \.self) { option in
                        Button(option) { status = option }
                    }
                } label: {
                    HStack {
                        Text(status)
                            .foregroundColor(.gray)

                        Image(systemName: "chevron.up.chevron.down")
                            .foregroundColor(.moonBeige)
                    }
                }
            }

        }
        .padding()
        .background(Color.semiDeepSpaceGray)
        .cornerRadius(25)
        .padding(.horizontal)
    }
}

//struct StatusSection_Previews: PreviewProvider {
//    static var previews: some View {
//        StatusSection(status: .constant("None"))
//            .preferredColorScheme(.dark)
//            .padding()
//    }
//}
