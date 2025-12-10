//
//  SummaryCountCircle.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/26/25.
//

import SwiftUI

struct SummaryCountCircle: View {
    let count: Int
    let label: String
    var isSelected: Bool = false
    let font: Font = .system(size: 18, weight: .regular)

    var body: some View {
        ZStack {
            Circle()
                .frame(width: isSelected ? 72 : 56)
                .overlay(
                    Circle()
                        .fill(isSelected ? Color.moonBeige : Color.spaceGray)
                        .stroke(Color.moonBeige, lineWidth: 1)
                )

            Text("\(count)")
                .font(.system(size: isSelected ? 30 : 23, weight: .semibold))
                .foregroundColor(isSelected ? .spaceGray : .moonBeige)

            if isSelected {
                CenteredCurvedText(
                    text: label,
                    radius: 43,
                    centerAngle: .degrees(-90),
                    perCharAngle: 18,
                    font: .system(size: 20, weight: .semibold),
                    color: .moonBeige
                )
            } else {
                CenteredCurvedText(
                    text: label,
                    radius: 34,
                    centerAngle: .degrees(-90),
                    perCharAngle: 20,
                    font: font,
                    color: .moonBeige
                )
            }
        }
    }
}

//#Preview {
//    SummaryCountCircle(count: 3, label: "Reminders")
//        .padding()
//    SummaryCountCircle(count: 2, label: "Events", isSelected: true)
//        .padding()
//    SummaryCountCircle(count: 100, label: "Tasks", isSelected: false)
//        .padding()
//        .preferredColorScheme(.dark)
//}

struct CenteredCurvedText: View {
    let text: String
    let radius: CGFloat
    let centerAngle: Angle
    let perCharAngle: Double
    let font: Font
    let color: Color

    var characters: [String] {
        text.map { String($0) }
    }

    var body: some View {
        let count = characters.count
        let totalArc = perCharAngle * Double(max(count - 1, 1))
        let start = centerAngle.degrees - totalArc / 2
        let end = centerAngle.degrees + totalArc / 2
        let span = end - start

        ZStack {
            ForEach(Array(characters.enumerated()), id: \.offset) { index, char in
                let fraction = Double(index) / Double(max(count - 1, 1))
                let angle = Angle.degrees(start + span * fraction)

                Text(char)
                    .font(font)
                    .foregroundColor(color)
                    .rotationEffect(angle + .degrees(90))
                    .offset(
                        x: radius * cos(angle.radians),
                        y: radius * sin(angle.radians)
                    )
            }
        }
    }
}
