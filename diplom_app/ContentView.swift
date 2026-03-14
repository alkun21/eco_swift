//
//  ContentView.swift
//  diplom_app
//
//  Корневой экран: онбординг/логин/регистрация или главная с табами (после входа).
//

import SwiftUI

struct ContentView: View {
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @AppStorage("userNickname") private var userNickname = "NickName"
    @State private var showLogin = false
    @State private var showRegister = false

    var body: some View {
        Group {
            if isLoggedIn {
                MainTabView(isLoggedIn: $isLoggedIn, userNickname: $userNickname)
            } else if showLogin {
                LoginView(
                    onBack: { showLogin = false },
                    onRegister: {
                        showLogin = false
                        showRegister = true
                    },
                    onLoginSuccess: { nickname in
                        userNickname = nickname
                        isLoggedIn = true
                    }
                )
            } else if showRegister {
                RegisterView(
                    onBack: { showRegister = false },
                    onLogin: {
                        showRegister = false
                        showLogin = true
                    },
                    onRegisterSuccess: { nickname in
                        userNickname = nickname
                        isLoggedIn = true
                    }
                )
            } else {
                OnboardingView(onGetStarted: {
                    showLogin = true
                })
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isLoggedIn)
        .animation(.easeInOut(duration: 0.25), value: showLogin)
        .animation(.easeInOut(duration: 0.25), value: showRegister)
    }
}

#Preview {
    ContentView()
}
