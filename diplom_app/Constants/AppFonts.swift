//
//  AppFonts.swift
//  diplom_app
//
//  Стили текста по аналогии с constants/text_styles.dart.
//

import SwiftUI

enum AppFonts {
    // MARK: - Заголовки
    static let h1 = Font.system(size: 48, weight: .bold)
    static let h2 = Font.system(size: 24, weight: .semibold)
    static let h3 = Font.system(size: 18, weight: .semibold)
    
    // MARK: - Основной текст
    static let body = Font.system(size: 16)
    static let bodySmall = Font.system(size: 14)
    
    // MARK: - Кнопки
    static let button = Font.system(size: 18, weight: .semibold)
    
    // MARK: - Поля ввода (плейсхолдер)
    static let inputHint = Font.system(size: 16, weight: .semibold)
    
    // MARK: - Ссылки
    static let link = Font.system(size: 14, weight: .semibold)
}
