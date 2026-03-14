//
//  OnboardingView.swift
//  diplom_app
//
//  Первый экран: логотип, кнопка «Get Started», зелёная полоска внизу.
import SwiftUI
struct OnboardingView: View {
    var onGetStarted: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 160, height: 160)
                    .shadow(color: Color.appPrimaryGreen.opacity(0.5), radius: 8, x: 0, y: 4)
                Image("Icon_eco")
                    .resizable()
                    .foregroundColor(.white)
                    .scaledToFit()
                    .frame(width: 210, height: 230)
            }
            .padding(.bottom, 40)
            
            Button(action: onGetStarted) {
                Text("Get Started")
                    .font(AppFonts.button)
                    .foregroundColor(Color.appTextPrimary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.appButtonGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .padding(.horizontal, 40)
            Spacer()
            Rectangle()
                .fill(Color.appPrimaryGreen)
                .frame(height: 100)
        }
        .ignoresSafeArea(edges: .bottom)
        .background(Color.appBackgroundWhite)
    }
}
#Preview {
    OnboardingView { }
}
