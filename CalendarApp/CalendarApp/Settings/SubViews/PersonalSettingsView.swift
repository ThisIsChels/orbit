//
//  PersonalSettingsView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 12/10/25.
//

import SwiftUI

struct PersonalSettingsView: View {
    @State private var fullName: String = "Chelsey LaPointe" // TODO: replace with stored value
    @State private var preferredName: String = ""
    @State private var birthday: Date = Date()
    @State private var pronouns: String = ""
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Page title with back button
                HStack {
                    // Back button
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color.moonBeige)
                            .frame(width: 32, height: 32)
                    }

                    Spacer()

                    // Centered title
                    Text("Personal Info")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(Color.moonBeige)

                    Spacer()

                    // Invisible spacer matching back button width to maintain perfect centering
                    Color.clear
                        .frame(width: 32, height: 32)
                }
                .padding(.top, 20)
                .padding(.horizontal, 20)
                
                // Personal info card (New Item style)
                SettingsSectionCard {
                    SettingsFieldRow(label: "Full Name") {
                        TextField("Enter your name", text: $fullName)
                            .font(.system(size: 18))
                            .textFieldStyle(.plain)
                    }
                    
                    SettingsFieldRow(label: "Preferred Name") {
                        TextField("What should Orbit call you?", text: $preferredName)
                            .font(.system(size: 16))
                            .textFieldStyle(.plain)
                    }
                    
                    SettingsFieldRow(label: "Pronouns") {
                        TextField("e.g. she / her", text: $pronouns)
                            .font(.system(size: 16))
                            .textFieldStyle(.plain)
                    }
                    
                    SettingsFieldRow(label: "Birthday", showDivider: false) {
                        HStack {
                            DatePicker(
                                "",
                                selection: $birthday,
                                displayedComponents: .date
                            )
                            .labelsHidden()
                            .datePickerStyle(.compact)
                            .font(.system(size: 16))
                            .tint(Color.moonBeige)
                            
                            Spacer()
                        }
                    }
                }
                
                // Save button (hook up to persistence later)
                Button {
                    // TODO: Save personal info to your data model / Core Data
                } label: {
                    HStack {
                        Spacer()
                        Text("Save Changes")
                            .font(.system(size: 16, weight: .semibold))
                        Spacer()
                    }
                    .padding(.vertical, 12)
                    .background(Color.moonBeige)
                    .foregroundStyle(Color.spaceGray)
                    .clipShape(Capsule())
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                
                Spacer(minLength: 20)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.spaceGray.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
}

//#Preview {
//    PersonalSettingsView()
//        .preferredColorScheme(.dark)
//}
