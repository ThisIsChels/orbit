//
//  CustomTabBar.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/12/25.
//

import SwiftUI

struct CustomTabBar: View {
    
    @Binding var selectedTab: Int
    @Namespace private var tabAnimation
    @State private var newButtonExpanded = false
    @State private var showingNewItemSheet = false
    @State private var showingNovaSheet = false
    @State private var showingUploadSheet = false
    
    let icons = ["circle", "calendar", "list.bullet", "gearshape"]
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            /// TABBAR AND PLUS BUTTON
            HStack(spacing: 12) {
                /// TABBAR
                HStack(spacing: 20) {
                    ForEach(0..<icons.count, id: \.self) { index in
                        Button(action: {
                            withAnimation(.spring(response: 0.2, dampingFraction: 0.9)) {
                                selectedTab = index
                            }
                        }) {
                            ZStack {
                                if selectedTab == index {
                                    Circle()
                                        .fill(Color.moonBeige)
                                        .frame(width: 50, height: 50)
                                        .matchedGeometryEffect(id: "indicator", in: tabAnimation)
                                        .overlay(
                                            Circle()
                                                .stroke(Color.clear)
                                        )
                                }
                                Image(systemName: icons[index])
                                    .font(.system(size: 24))
                                    .foregroundColor(selectedTab == index ? Color.spaceGray : Color.moonBeige)
                            }
                            .frame(width: 50, height: 50)
                        }
                    }
                    
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 8)
                .background(Color.deepSpaceGray)
                .clipShape(Capsule())
                
                /// PLUS BUTTON
                ZStack {
                    Button(action: {
                        withAnimation {
                            newButtonExpanded.toggle()
                        }
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 24))
                            .frame(width: 24, height: 24)
                            .padding()
                            .background(Color.moonBeige)
                            .foregroundColor(.spaceGray)
                            .clipShape(Circle())
                            .rotationEffect(Angle(degrees: newButtonExpanded ? 225 : 0))
                    }
                }
            }
            
            /// NEW MENU STACK
            ZStack {
                if newButtonExpanded {
                    Button(action: {
                        showingNewItemSheet = true
                    }) {
                        HStack {
                            Image(systemName: "plus")
                            Text("New Item")
                        }
                    }
                    .buttonStyle(PillButtonStyle(color: Color.moonBeige))
                    .offset(x: 0, y: -180)
                    .transition(.move(edge: .bottom))
                    .padding(.trailing, -10)
                    
                    Button(action: {
                        showingNovaSheet = true
                    }) {
                        HStack {
                            Image(systemName: "face.smiling")
                            Text("Nova")
                        }
                    }
                    .buttonStyle(PillButtonStyle(color: Color.moonBeige))
                    .offset(x: 0, y: -130)
                    .transition(.move(edge: .bottom))
                    .padding(.trailing, -45)
                    
                    Button(action: {
                        showingUploadSheet = true
                    }) {
                        HStack {
                            Image(systemName: "arrow.up.document")
                            Text("Upload")
                        }
                    }
                    .buttonStyle(PillButtonStyle(color: Color.moonBeige))
                    .offset(x: 0, y: -80)
                    .transition(.move(edge: .bottom))
                    .padding(.trailing, -27)
                }
            }
        }
        .sheet(isPresented: $showingNewItemSheet) {
            NewItemView()
                .presentationDetents([.large])
        }
        .sheet(isPresented: $showingNovaSheet) {
            NovaView()
                .presentationDetents([.large])
        }
        .sheet(isPresented: $showingUploadSheet) {
            UploadView()
                .presentationDetents([.large])
        }
        .onChange(of: selectedTab) { newTab, _ in
            newButtonExpanded = false
        }
    }
}

//#Preview {
//    CustomTabBar(selectedTab: .constant(0))
//}
