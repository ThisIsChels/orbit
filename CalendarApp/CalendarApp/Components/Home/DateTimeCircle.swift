//
//  DateTimeCircle.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/26/25.
//

import SwiftUI

struct DateTimeCircle: View {

    // MARK: - Settings
    let radius: CGFloat = 0
    let textColor: Color = .moonBeige
    let font: Font = .system(size: 18, weight: .semibold)
    @State private var rotationAngle: Double = 0
    @State private var now: Date = Date()

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE. MMM d, yyyy"
        return formatter.string(from: now)
    }

    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: now)
    }

    var body: some View {
        ZStack {
            CurvedText(
                text: formattedDate + "   " + formattedTime + "  ",
                radius: 60,
                startAngle: .degrees(-110),
                endAngle: .degrees(222),
                font: font,
                color: textColor
            )
        }
        .rotationEffect(.degrees(rotationAngle))
        .onAppear {
            withAnimation(Animation.linear(duration: 60).repeatForever(autoreverses: false)) {
                rotationAngle = 360
            }
            Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { _ in
                now = Date()
            }
        }
    }
}

//#Preview {
//    ZStack {
//        Color.black.ignoresSafeArea()
//        DateTimeCircle()
//    }
//}

// MARK: - Curve
struct CurvedText: View {
    let text: String
    let radius: CGFloat
    let startAngle: Angle
    let endAngle: Angle
    let font: Font
    let color: Color

    var characters: [String] {
        text.map { String($0) }
    }

    var body: some View {
        let total = characters.count - 1
        let delta = endAngle.degrees - startAngle.degrees

        ZStack {
            ForEach(Array(characters.enumerated()), id: \.offset) { index, char in
                let fraction = Double(index) / Double(total)
                let angle = Angle(degrees: startAngle.degrees + (delta * fraction))

                Text(char)
                    .kerning(0)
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
