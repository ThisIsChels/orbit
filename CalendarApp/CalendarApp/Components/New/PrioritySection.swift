//
//  PrioritySection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct PrioritySection: View {
    @Binding var priority: String

    private let priorityOptions: [String] = [
        "None",
        "Low",
        "Medium",
        "High"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                Text("Priority")
                    .foregroundColor(.moonBeige)

                Spacer()

                Menu {
                    ForEach(priorityOptions, id: \.self) { option in
                        Button(option) { priority = option }
                    }
                } label: {
                    HStack {
                        Text(priority)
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

//struct PrioritySection_Previews: PreviewProvider {
//    static var previews: some View {
//        PrioritySection(priority: .constant("None"))
//            .preferredColorScheme(.dark)
//            .padding()
//    }
//}
