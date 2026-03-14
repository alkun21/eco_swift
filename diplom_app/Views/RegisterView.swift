//
//  RegisterView.swift
//  diplom_app
//
//  Экран регистрации: Welcome to Ecology, поля (NickName, Email, Телефон, Пароль, Подтверждение), чекбокс, кнопка, ссылка Войти.
import SwiftUI

struct RegisterView: View {
    @State private var nickname = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var acceptTerms = true
    var onBack: () -> Void
    var onLogin: () -> Void
    /// Вызывается после успешной регистрации (пока при нажатии кнопки; позже — после ответа API).
    var onRegisterSuccess: ((String) -> Void)?
    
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
                VStack(spacing: 15) {
                    Text("Welcome to")
                        .font(AppFonts.h3)
                        .foregroundColor(Color.appTextDark)
                    Text("Ecology")
                        .font(AppFonts.h1)
                        .foregroundColor(Color.appPrimaryGreen)
                    Text("Зарегестрируйтесь")
                        .font(AppFonts.body)
                        .foregroundColor(Color.appTextDark)
                        .padding(.bottom,-5)
                    Text("в нашем приложении")
                        .font(AppFonts.body)
                    .foregroundColor(Color.appTextDark)
                    
                    VStack(spacing: 14) {
                        TextField("NickName", text: $nickname)
                            .font(AppFonts.inputHint)
                            .foregroundColor(Color.appPrimaryGreen)
                            .padding()
                            .background(Color.appLightGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        
                        TextField("@gmail.com", text: $email)
                            .font(AppFonts.inputHint)
                            .foregroundColor(Color.appPrimaryGreen)
                            .padding()
                            .background(Color.appLightGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        
                        TextField("+7 777 777 77 77", text: $phone)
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
                        
                        SecureField("Подтверждение пароля", text: $confirmPassword)
                            .font(AppFonts.inputHint)
                            .foregroundColor(Color.appPrimaryGreen)
                            .padding()
                            .background(Color.appLightGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.horizontal, 32)
                    HStack(alignment: .top, spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(acceptTerms ? Color.appLightGreen : Color.clear)
                                .frame(width: 24, height: 24)
                            Circle()
                                .stroke(Color.appPrimaryGreen, lineWidth: 2)
                                .frame(width: 24, height: 24)
                            if acceptTerms {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(Color.appPrimaryGreen)
                            }
                        }
                        .onTapGesture { acceptTerms.toggle() }
                        Text("Я принимаю условия конфид.")
                            .font(AppFonts.bodySmall)
                            .foregroundColor(Color.appTextDark)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 32)
                    
                    Button(action: {
                        onRegisterSuccess?(nickname.isEmpty ? "User" : nickname)
                    }) {
                        Text("Регистрироваться")
                            .font(AppFonts.button)
                            .foregroundColor(Color.appTextLight)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.appFooterGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                    .padding(.horizontal, 32)
                    .padding(.top, 8)
                    HStack(spacing: 4) {
                        Text("Есть аккаунт ?")
                            .font(AppFonts.bodySmall)
                            .foregroundColor(Color.appTextDark)
                        Button("Войти", action: onLogin)
                            .font(AppFonts.link)
                            .foregroundColor(Color.appAccentBlue)
                    }
                    .padding(.top, 8)
                }
                .padding(.vertical, 20)
            }
            Spacer(minLength: 0)
        }
        .ignoresSafeArea(edges: .bottom)
        .background(Color.appBackgroundWhite)
    }
}
#Preview {
    RegisterView(onBack: {}, onLogin: {}, onRegisterSuccess: nil)
}
