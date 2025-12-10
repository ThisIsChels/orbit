//
//  UploadsSettingsView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 12/10/25.
//

import SwiftUI

struct UploadsSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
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
                Text("Uploads")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color.moonBeige)

                Spacer()

                // Invisible spacer matching back button width to maintain perfect centering
                Color.clear
                    .frame(width: 32, height: 32)
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            
            Spacer()
            
            Text("Feature Unavailable")
                .foregroundColor(.moonBeige)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .background(Color.spaceGray.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
}

//#Preview {
//    UploadsSettingsView()
//}
