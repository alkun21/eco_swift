//
//  LoginView.swift
//  diplom_app
//
//  Экран входа: Welcome to Ecology, логотип, NickName/Пароль, Войти, ссылка на регистрацию.
//

import SwiftUI

struct LoginView: View {
    @State private var nickname = ""
    @State private var password = ""
    var onBack: () -> Void
    var onRegister: () -> Void
    /// Вызывается после успешного входа (пока можно вызывать при нажатии «Войти»; позже — после ответа API).
    var onLoginSuccess: ((String) -> Void)?
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: onBack) {
                    ZStack {
                        Circle()
                            .fill(Color.appLightGreen)
                            .frame(width: 44, height: 44)
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Color.appPrimaryGreen)
                    }
                }
                .padding(.leading, 20)
                Spacer()
            }
            .padding(.top, 8)
            
            ScrollView {
                VStack(spacing: 24) {
                    Text("Welcome to")
                        .font(AppFonts.h3)
                        .foregroundColor(Color.appTextDark)
                    Text("Ecology")
                        .font(AppFonts.h1)
                        .foregroundColor(Color.appPrimaryGreen)
                    Text("Добро пожаловать!!!")
                        .font(AppFonts.body)
                        .foregroundColor(Color.appTextDark)
                    ZStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 120, height: 120)
                            .shadow(color: Color.appPrimaryGreen.opacity(0.5), radius: 8, x: 0, y: 4)
                        Image("Icon_eco")
                            .resizable()
                            .foregroundColor(.white)
                            .scaledToFit()
                            .frame(width: 140, height: 120)
                    }
                    .padding(.vertical, 8)
                    
                    VStack(spacing: 16) {
                        TextField("NickName", text: $nickname)
                            .font(AppFonts.inputHint)
                            .foregroundColor(Color.appPrimaryGreen)
                            .padding()
                            .background(Color.appLightGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        
                        SecureField("Пароль", text: $password)
                            .font(AppFonts.inputHint)
                            .foregroundColor(Color.appPrimaryGreen)
                            .padding()
                            .background(Color.appLightGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.horizontal, 32)
                    
                    Button(action: {
                        onLoginSuccess?(nickname.isEmpty ? "User" : nickname)
                    }) {
                        Text("Войти")
                            .font(AppFonts.button)
                            .foregroundColor(Color.appTextLight)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.appPrimaryGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .padding(.horizontal, 32)
                    
                    HStack(spacing: 4) {
                        Text("Нет аккаунта?")
                            .font(AppFonts.bodySmall)
                            .foregroundColor(Color.appTextDark.opacity(0.8))
                        Button("Зарегестрируйтесь", action: onRegister)
                            .font(AppFonts.link)
                            .foregroundColor(Color.appAccentBlue)
                    }
                    .padding(.top, 8)
                }
                .padding(.vertical, 24)
            }
            
            Spacer(minLength: 0)
        
        }
        .ignoresSafeArea(edges: .bottom)
        .background(Color.appBackgroundWhite)
    }
}

#Preview {
    LoginView(onBack: {}, onRegister: {}, onLoginSuccess: nil)
}
