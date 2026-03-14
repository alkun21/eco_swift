//
//  ProfileView.swift
//  diplom_app
//
//  Экран профиля: аватар, NickName, История, Помощь, Настройки, Выйти.
//

import SwiftUI

struct ProfileView: View {
    let nickname: String
    let onLogout: () -> Void

    private let menuItems: [(title: String, icon: String)] = [
        ("История", "clock.arrow.circle"),
        ("Помощь", "questionmark.circle"),
        ("Настройки и конфиденциальность", "gearshape")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                menuButtons
                logoutButton
            }
            .padding(.bottom, 120)
        }
        .background(Color.appBackground)
    }

    private var header: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.appLightGreen)
                    .frame(width: 100, height: 100)
                Image("Avatarka")
                    .font(.system(size: 64))
                    .foregroundColor(Color.appTextPrimary)
            }
            Text(nickname)
                .font(AppFonts.h2)
                .foregroundColor(Color.appTextDark)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
        .background(Color.appLightGreen)
    }

    private var menuButtons: some View {
        VStack(spacing: 14) {
            ForEach(menuItems, id: \.title) { item in
                Button(action: {}) {
                    HStack {
                        Image(systemName: item.icon)
                            .font(.system(size: 20))
                            .foregroundColor(Color.appTextPrimary)
                            .frame(width: 28, alignment: .center)
                        Text(item.title)
                            .font(AppFonts.body)
                            .foregroundColor(Color.appTextDark)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(Color.appTextDark.opacity(0.5))
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .background(Color.appLightGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 28)
    }

    private var logoutButton: some View {
        Button(action: onLogout) {
            Text("Выйти")
                .font(AppFonts.button)
                .foregroundColor(Color.appTextLight)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.appLogoutRed)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding(.horizontal, 20)
        .padding(.top, 32)
    }
}

#Preview {
    ProfileView(nickname: "NickName", onLogout: {})
}
