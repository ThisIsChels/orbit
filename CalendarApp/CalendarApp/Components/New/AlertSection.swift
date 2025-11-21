//
//  AlertSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct AlertSection: View {
    @Binding var alertOption: String

    let alertOptions: [String] = [
        "None",
        "At time of event",
        "5 minutes before",
        "10 minutes before",
        "15 minutes before",
        "30 minutes before",
        "1 hour before",
        "1 day before"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Alert")
                    .foregroundColor(.moonBeige)

                Spacer()

                Menu {
                    ForEach(alertOptions, id: \.self) { option in
                        Button(option) {
                            alertOption = option
                        }
                    }
                } label: {
                    HStack {
                        Text(alertOption)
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

//struct AlertSection_Previews: PreviewProvider {
//    static var previews: some View {
//        AlertSection(alertOption: .constant("15 minutes before"))
//            .preferredColorScheme(.dark)
//            .padding()
//    }
//}
