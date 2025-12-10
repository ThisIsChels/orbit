//
//  CategoriesSettingsView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 12/10/25.
//

import SwiftUI

struct CategoriesSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var categories: [SettingsCategoryItem] = [
        SettingsCategoryItem(name: "School", color: .blue, isPinned: true, icon: "book.fill"),
        SettingsCategoryItem(name: "Personal", color: .pink, isPinned: true, icon: "person.fill"),
        SettingsCategoryItem(name: "Work", color: .yellow, isPinned: false),
        SettingsCategoryItem(name: "Health", color: .green, isPinned: false)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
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
                Text("Categories")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color.moonBeige)

                Spacer()

                // Invisible spacer matching back button width to maintain perfect centering
                Color.clear
                    .frame(width: 32, height: 32)
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            .padding(.bottom, 12)

            // Scrollable content
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Pinned categories section
                    if categories.contains(where: { $0.isPinned }) {
                        Text("Pinned")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color.moonBeige)
                            .padding(.horizontal, 20)

                        SettingsSectionCard {
                            ForEach($categories) { $category in
                                if category.isPinned {
                                    CategoryRow(category: $category, categoryListReference: categories) {
                                        deleteCategory(id: category.id)
                                    }
                                }
                            }
                        }
                    }

                    // Other categories section
                    if categories.contains(where: { !$0.isPinned }) {
                        Text("Other Categories")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color.moonBeige)
                            .padding(.horizontal, 20)

                        SettingsSectionCard {
                            ForEach($categories) { $category in
                                if !category.isPinned {
                                    CategoryRow(category: $category, categoryListReference: categories) {
                                        deleteCategory(id: category.id)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(.bottom, 24)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.spaceGray.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
    
    private func deleteCategory(id: UUID) {
        categories.removeAll { $0.id == id }
    }
}

struct SettingsCategoryItem: Identifiable {
    let id = UUID()
    var name: String
    var color: CategoryColorOption
    var isPinned: Bool
    var icon: String = "star.fill" // default placeholder icon
}

enum CategoryColorOption: String, CaseIterable, Identifiable {
    case blue
    case yellow
    case pink
    case green
    case purple

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .blue: return .blue
        case .yellow: return .yellow
        case .pink: return .pink
        case .green: return .green
        case .purple: return .purple
        }
    }

    var label: String {
        rawValue.capitalized
    }
}

struct CategoryRow: View {
    @Binding var category: SettingsCategoryItem
    let categoryListReference: [SettingsCategoryItem]?
    let onDelete: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            // Color picker swatch
            Menu {
                ForEach(CategoryColorOption.allCases) { option in
                    Button {
                        category.color = option
                    } label: {
                        HStack {
                            Circle()
                                .fill(option.color)
                                .frame(width: 14, height: 14)
                            Text(option.label)
                        }
                    }
                }
            } label: {
                Circle()
                    .fill(category.color.color)
                    .frame(width: 20)
            }

            // Editable name
            TextField("Category name", text: $category.name)
                .font(.system(size: 18))
                .textFieldStyle(.plain)

            if category.isPinned {
                Menu {
                    ForEach(["star.fill", "book.fill", "person.fill", "briefcase.fill", "heart.fill"], id: \.self) { symbol in
                        Button {
                            category.icon = symbol
                        } label: {
                            Label(symbol, systemImage: symbol)
                        }
                    }
                } label: {
                    Image(systemName: category.icon)
                        .font(.system(size: 18))
                        .foregroundStyle(Color.moonBeige.opacity(0.9))
                        .frame(width: 28, height: 28)
                }
            }

            Spacer()

            // Pin/unpin
            Button {
                if !category.isPinned {
                    // Attempting to pin — enforce max of 3
                    let pinnedCount = (categoryListReference?.filter { $0.isPinned }.count ?? 0)
                    if pinnedCount < 3 {
                        category.isPinned = true
                    }
                } else {
                    // Unpinning always allowed
                    category.isPinned = false
                }
            } label: {
                Image(systemName: category.isPinned ? "pin.fill" : "pin")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.moonBeige.opacity(0.8))
            }

            // Delete
            Button(role: .destructive) {
                onDelete()
            } label: {
                Image(systemName: "trash")
                    .font(.system(size: 16, weight: .semibold))
            }
        }
    }
}

#Preview {
    CategoriesSettingsView()
        .preferredColorScheme(.dark)
}
