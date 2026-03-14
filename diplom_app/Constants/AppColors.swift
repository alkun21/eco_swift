//
//  AppColors.swift
//  diplom_app
//
//  Те же цвета, что в constants/colors.dart — для использования в SwiftUI.
//

import SwiftUI

extension Color {
    // MARK: - Основные цвета (из Dart AppColors)
    /// зелёный — основной цвет бренда
    static let appPrimaryGreen = Color(hex: 0x82CD48)
    /// Светло-зелёный фон (поля ввода, кнопка «Назад»)
    static let appLightGreen = Color(hex: 0xE5F2D9)
    /// Зелёный для кнопок (светлая кнопка «Get Started»)
    static let appButtonGreen = Color(hex: 0xC0EB94)
    /// Голубой акцент (ссылки «Зарегестрируйтесь», «Войти»)
    static let appAccentBlue = Color(hex: 0x12A1B5)

    /// Основной фон экрана
    static let appBackground = Color(hex: 0xF5F5F5)
    /// Белый фон экранов приветствия/логина
    static let appBackgroundWhite = Color.white
    
    /// Тёмный текст
    static let appTextDark = Color.black.opacity(0.87)
    /// Светлый текст (на кнопках)
    static let appTextLight = Color.white
    /// Основной  текст
    static let appTextPrimary = Color(hex: 0x27832C)
    
    /// Нижняя полоска (чуть темнее основного зелёного)
    static let appFooterGreen = Color(hex: 0x82CD48)
    
    /// Кнопка «Выйти» (светло-красный/розовый)
    static let appLogoutRed = Color(hex: 0xE57373)

    // MARK: - Статусы
    static let appSuccess = Color(hex: 0x4CAF50)
    static let appError = Color(hex: 0xE53935)
    static let appWarning = Color(hex: 0xFFA726)
    
    // MARK: - Hex initializer
    init(hex: UInt, alpha: Double = 1) {
        let r = Double((hex >> 16) & 0xFF) / 255
        let g = Double((hex >> 8) & 0xFF) / 255
        let b = Double(hex & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}
