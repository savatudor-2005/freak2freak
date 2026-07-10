//
//  SplashView.swift
//  Freak2Freak
//
//  Created by freak on 10.07.2026.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            // Fundalul negru
            Color.bgBase
                .ignoresSafeArea()
            VStack {
                Image("logo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 72, height: 72)
                    .cornerRadius(20)
                
                Text("freak2freak")
                    .padding(.top, 20)
                    .font(.system(size: 32))
                    .foregroundColor(Color.textPrimary)
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 5) {
                    Text("Feedback, not evaluations.")
                    Text("From one freak to another.")
                }
                .padding(.top, 12)
                .font(.system(size: 16))
                .foregroundColor(Color.textSecondary)
                .multilineTextAlignment(.center)
            }
        }
    }
}

#Preview {
    SplashView()
}
