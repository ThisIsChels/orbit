//
//  SingleDateTimeSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct SingleDateTimeSection: View {
    @Binding var date: Date
    @Binding var time: Date
    @State private var isEnabled: Bool = false
    
    var label: String   // "Notify" or "Due"

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                Text(label)
                    .foregroundColor(.moonBeige)
                Spacer()
                Toggle("", isOn: $isEnabled)
                    .labelsHidden()
                    .tint(.green)
            }

            if isEnabled {
                HStack {
                    Text("When")
                        .foregroundColor(.moonBeige)

                    Spacer()

                    DatePicker("", selection: $date, displayedComponents: .date)
                        .labelsHidden()
                        .background(Color.black)
                        .clipShape(Capsule())
                        .tint(.white)

                    DatePicker("", selection: $time, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                        .background(Color.black)
                        .clipShape(Capsule())
                        .tint(.white)
                }
            }
        }
        .padding()
        .background(Color.semiDeepSpaceGray)
        .cornerRadius(25)
        .padding(.horizontal)
    }
}

//struct SingleDateTimeSection_Previews: PreviewProvider {
//    static var previews: some View {
//        SingleDateTimeSection(
//            date: .constant(Date()),
//            time: .constant(Date()),
//            label: "Notify"
//        )
//        .preferredColorScheme(.dark)
//        .padding()
//    }
//}
