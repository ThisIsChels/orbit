//
//  SettingsSection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 12/10/25.
//

import SwiftUI

struct SettingsSectionCard<Content: View>: View {
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            content()
        }
        .padding(20)
        .background(Color.semiDeepSpaceGray)
        .clipShape(RoundedRectangle(cornerRadius: 25, style: .continuous))
        .padding(.horizontal, 16)
    }
}

struct SettingsFieldRow<Content: View>: View {
    let label: String?
    var showDivider: Bool = true
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if let label = label {
                Text(label)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color.moonBeige.opacity(0.8))
            }

            content()
                .foregroundStyle(Color.moonBeige)
                .padding(.vertical, 8)

            if showDivider {
                Rectangle()
                    .frame(height: 0.5)
                    .foregroundStyle(Color.moonBeige.opacity(0.2))
            }
        }
    }
}
