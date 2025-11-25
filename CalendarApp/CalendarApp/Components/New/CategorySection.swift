//
//  CategorySection.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/21/25.
//

import SwiftUI

struct CategorySection: View {
    @Binding var isCreatingCategory: Bool
    @Binding var selectedCategoryName: String
    @Binding var selectedColor: Color
    @Binding var displayOption: String
    @Binding var categoryName: String

    var defaultCategories: [CategoryItem] = [
        CategoryItem(name: "None", color: .moonBeige),
        CategoryItem(name: "Work", color: .yellow),
        CategoryItem(name: "Personal", color: .pink)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            if !isCreatingCategory {
                CategoryPickerSection(
                    selectedCategoryName: $selectedCategoryName,
                    selectedColor: $selectedColor,
                    isCreatingCategory: $isCreatingCategory,
                    defaultCategories: defaultCategories
                )
                Divider().padding(.vertical, 4)
                DisplayOptionRow(displayOption: $displayOption)
            } else {
                NewCategoryCreatorSection(
                    categoryName: $categoryName,
                    selectedColor: $selectedColor,
                    selectedCategoryName: $selectedCategoryName,
                    isCreatingCategory: $isCreatingCategory,
                    displayOption: $displayOption
                )
            }
        }
        .padding()
        .background(Color.semiDeepSpaceGray)
        .cornerRadius(25)
        .padding(.horizontal)
    }
}

// MARK: - CATEGORY PICKER (Default mode)
struct CategoryPickerSection: View {
    @Binding var selectedCategoryName: String
    @Binding var selectedColor: Color
    @Binding var isCreatingCategory: Bool
    var defaultCategories: [CategoryItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Category").foregroundColor(.moonBeige)
                Spacer()

                Menu {
                    ForEach(defaultCategories, id: \.name) { cat in
                        Button(cat.name) {
                            selectedCategoryName = cat.name
                            selectedColor = cat.color
                        }
                    }
                    Divider()
                    Button("New") { isCreatingCategory = true }
                } label: {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(selectedColor)
                            .frame(width: 12, height: 12)

                        Text(selectedCategoryName)
                            .foregroundColor(.gray)

                        Image(systemName: "chevron.up.chevron.down")
                            .foregroundColor(.moonBeige)
                    }
                }
            }
        }
    }
}

// MARK: - NEW CATEGORY MODE
struct NewCategoryCreatorSection: View {
    @Binding var categoryName: String
    @Binding var selectedColor: Color
    @Binding var selectedCategoryName: String
    @Binding var isCreatingCategory: Bool
    @Binding var displayOption: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("New Category").foregroundColor(.moonBeige)
                Spacer()
                Button("Done") {
                    selectedCategoryName = categoryName
                    isCreatingCategory = false
                }
                .foregroundColor(.moonBeige)
            }

            TextField("Category Name", text: $categoryName)
                .padding(.vertical, 12)

            ColorPickerRow(selectedColor: $selectedColor)

            DisplayOptionRow(displayOption: $displayOption)
        }
    }
}

// MARK: - COLOR PICKER ROW
struct ColorPickerRow: View {
    @Binding var selectedColor: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Color").foregroundColor(.moonBeige)

            ScrollView(.horizontal) {
                HStack(spacing: 14) {
                    ForEach([
                        Color.white, Color.purple, Color.pink,
                        Color.red, Color.orange, Color.yellow,
                        Color.mint, Color.cyan, Color.green,
                        Color.black, Color.moonBeige
                    ], id: \.self) { color in
                        Button(action: { selectedColor = color }) {
                            Circle()
                                .fill(color)
                                .frame(width: 24, height: 24)
                                .overlay(
                                    Circle()
                                        .stroke(selectedColor == color ? Color.white : .clear, lineWidth: 2)
                                )
                        }
                    }
                }
                .padding(.vertical, 12)
            }
        }
    }
}

// MARK: - DISPLAY OPTION ROW
struct DisplayOptionRow: View {
    @Binding var displayOption: String

    var body: some View {
        HStack {
            Text("Display").foregroundColor(.moonBeige)
            Spacer()
            Menu {
                Button("Title") { displayOption = "Title" }
                Button("Dot") { displayOption = "Dot" }
            } label: {
                HStack {
                    Text(displayOption).foregroundColor(.gray)
                    Image(systemName: "chevron.up.chevron.down")
                        .foregroundColor(.moonBeige)
                }
            }
        }
    }
}

struct CategoryItem {
    let name: String
    let color: Color
}

//struct CategorySection_Previews: PreviewProvider {
//    static var previews: some View {
//        CategorySection(
//            isCreatingCategory: .constant(false),
//            selectedCategoryName: .constant("Work"),
//            selectedColor: .constant(.yellow),
//            displayOption: .constant("Title"),
//            categoryName: .constant("")
//        )
//        .preferredColorScheme(.dark)
//        .padding()
//    }
//}
