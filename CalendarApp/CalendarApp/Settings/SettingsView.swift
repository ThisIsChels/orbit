//
//  SettingsView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        VStack (spacing: 15) {
            HStack {
                Text("Settings")
                    .font(Font.largeTitle.bold())
                    .foregroundStyle(Color.moonBeige)
                Spacer()
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            .padding(.bottom, 5)
            
            NavigationLink {
                PersonalSettingsView()
            } label: {
                LargePillButton(
                    title: "Chelsey LaPointe",
                    description: "Edit personal info",
                    backgroundColor: .moonBeige,
                    foregroundColor: .spaceGray
                ) {}
            }
            
            NavigationLink {
                AppPreferrencesView()
            } label: {
                LargePillButton(
                    title: "App Preferences",
                    description: "Appearence, Notifications, Time zone",
                    backgroundColor: .deepSpaceGray,
                    foregroundColor: .moonBeige
                ) {}
            }
            
            NavigationLink {
                CategoriesSettingsView()
            } label: {
                LargePillButton(
                    title: "Categories",
                    description: "Create, remove or edit categories",
                    backgroundColor: .deepSpaceGray,
                    foregroundColor: .moonBeige
                ) {}
            }
            
            NavigationLink {
                UploadsSettingsView()
            } label: {
                LargePillButton(
                    title: "Uploads",
                    description: "Manage uploaded documents",
                    backgroundColor: .deepSpaceGray,
                    foregroundColor: .moonBeige
                ) {}
            }
            
            Spacer()
        }
        .background(Color.spaceGray.ignoresSafeArea())
    }
}

#Preview {
    SettingsView()
}
