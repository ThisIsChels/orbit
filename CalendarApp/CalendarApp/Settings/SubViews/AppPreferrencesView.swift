//
//  AppPreferrencesView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 12/10/25.
//

import SwiftUI

struct AppPreferrencesView: View {

    @Environment(\.dismiss) private var dismiss
    
    @State private var isDarkModeEnabled: Bool = true
    @State private var fontSize: Double = 16
    @State private var eventNotificationsOn: Bool = true
    @State private var taskNotificationsOn: Bool = true
    @State private var reminderNotificationsOn: Bool = true
    @State private var startWeekOn: String = "Sunday"
    @State private var defaultView: String = "Month"
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Fixed Header
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Color.moonBeige)
                        .frame(width: 32, height: 32)
                }

                Spacer()

                Text("App Preferences")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color.moonBeige)

                Spacer()

                Color.clear
                    .frame(width: 32, height: 32)
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
            .background(Color.spaceGray)

            // Scrollable content
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Everything previously below the header begins here

                    Text("Appearence")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Color.moonBeige)
                        .padding(.horizontal, 20)

                    SettingsSectionCard {
                        SettingsFieldRow(label: "Theme") {
                            HStack {
                                Text(isDarkModeEnabled ? "Dark Mode" : "Light Mode")
                                    .font(.system(size: 16))
                                    .foregroundStyle(Color.moonBeige.opacity(0.7))
                                Spacer()
                                Toggle("", isOn: $isDarkModeEnabled)
                                    .labelsHidden()
                            }
                        }

                        SettingsFieldRow(label: "Font Size", showDivider: false) {
                            Picker("", selection: $fontSize) {
                                Text("Small").tag(14.0)
                                Text("Default").tag(16.0)
                                Text("Large").tag(20.0)
                            }
                            .labelsHidden()
                            .pickerStyle(.segmented)
                        }
                    }

                    Text("Calendar Behavior")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Color.moonBeige)
                        .padding(.horizontal, 20)

                    SettingsSectionCard {
                        SettingsFieldRow(label: "Start Week On") {
                            Picker("", selection: $startWeekOn) {
                                Text("Sunday").tag("Sunday")
                                Text("Monday").tag("Monday")
                            }
                            .labelsHidden()
                            .pickerStyle(.segmented)
                        }

                        SettingsFieldRow(label: "Default View", showDivider: false) {
                            Picker("", selection: $defaultView) {
                                Text("Month").tag("Month")
                                Text("Week").tag("Week")
                                Text("Day").tag("Day")
                                Text("Agenda").tag("Agenda")
                            }
                            .labelsHidden()
                            .pickerStyle(.segmented)
                        }
                    }

                    Text("Notifications")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(Color.moonBeige)
                        .padding(.horizontal, 20)

                    SettingsSectionCard {
                        SettingsFieldRow(label: nil) {
                            HStack {
                                Text("Events")
                                    .font(.system(size: 20))
                                    .foregroundStyle(Color.moonBeige.opacity(0.7))
                                Spacer()
                                Toggle("", isOn: $eventNotificationsOn)
                                    .labelsHidden()
                            }
                        }

                        SettingsFieldRow(label: nil) {
                            HStack {
                                Text("Tasks")
                                    .font(.system(size: 20))
                                    .foregroundStyle(Color.moonBeige.opacity(0.7))
                                Spacer()
                                Toggle("", isOn: $taskNotificationsOn)
                                    .labelsHidden()
                            }
                        }

                        SettingsFieldRow(label: nil, showDivider: false) {
                            HStack {
                                Text("Reminders")
                                    .font(.system(size: 20))
                                    .foregroundStyle(Color.moonBeige.opacity(0.7))
                                Spacer()
                                Toggle("", isOn: $reminderNotificationsOn)
                                    .labelsHidden()
                            }
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.spaceGray.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
}

//#Preview {
//    AppPreferrencesView()
//        .preferredColorScheme(ColorScheme.dark)
//}
