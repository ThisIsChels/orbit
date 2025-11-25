//
//  DateSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct DateSection: View {
    @Binding var isAllDay: Bool
    @Binding var startDate: Date
    @Binding var startTime: Date
    @Binding var endDate: Date
    @Binding var endTime: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // All-day toggle row
            HStack {
                Text("All-day")
                    .foregroundColor(.moonBeige)
                Spacer()
                Toggle("", isOn: $isAllDay)
                    .labelsHidden()
                    .tint(.green)
            }

            // STARTS
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Starts")
                        .foregroundColor(.moonBeige)

                    Spacer()

                    // Always show Date
                    DatePicker("", selection: $startDate, displayedComponents: .date)
                        .labelsHidden()
                        .background(Color.black)
                        .clipShape(Capsule())
                        .tint(.white)

                    // Show time only when NOT all-day
                    if !isAllDay {
                        DatePicker("", selection: $startTime, displayedComponents: .hourAndMinute)
                            .labelsHidden()
                            .background(Color.black)
                            .clipShape(Capsule())
                            .tint(.white)
                    }
                }
            }

            // ENDS
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Ends")
                        .foregroundColor(.moonBeige)

                    Spacer()

                    // Always show Date
                    DatePicker("", selection: $endDate, displayedComponents: .date)
                        .labelsHidden()
                        .background(Color.black)
                        .clipShape(Capsule())
                        .tint(.white)

                    // Show time only when NOT all-day
                    if !isAllDay {
                        DatePicker("", selection: $endTime, displayedComponents: .hourAndMinute)
                            .labelsHidden()
                            .background(Color.black)
                            .clipShape(Capsule())
                            .tint(.white)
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

//struct DateSection_Previews: PreviewProvider {
//    static var previews: some View {
//        DateSection(
//            isAllDay: .constant(false),
//            startDate: .constant(Date()),
//            startTime: .constant(Date()),
//            endDate: .constant(Date()),
//            endTime: .constant(Date()),
//        )
//        
//        .preferredColorScheme(.dark)
//    }
//}
