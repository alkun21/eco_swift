//
//  BottlePathModels.swift
//  diplom_app
//
//  Состояние мастера «Путь бутылки» и модели запроса/ответа для backend.
//

import Foundation

// MARK: - Текущее состояние мастера

struct BottlePathState {
    var scenario: String = "plastic"   // plastic / paper / organic

    // Шаг 1
    var itemType: String = "бутылка"

    // Шаг 2
    var plasticCode: Int? = nil
    var noCode: Bool = false

    // Шаг 3
    var plasticTexture: String? = nil  // \"прозрачный\", \"шуршащий пакет\" и т.п.

    // Шаг 4
    var cleanliness: String? = nil     // \"чисто\", \"есть остатки\", \"помою\"

    // Шаг 5
    var capsStatus: String? = nil

    // Бумага
    var paperType: String? = nil
    var paperClean: Bool? = nil
    var paperHasPlastic: Bool? = nil

    // Органика
    var organicType: String? = nil
    var organicPure: Bool? = nil
    var compostOption: String? = nil
}

// MARK: - Модели для запроса/ответа backend

struct BottlePathRequest: Encodable {
    let scenario: String
    let item_type: String?
    let plastic_code: Int?
    let no_code: Bool
    let plastic_texture: String?
    let cleanliness: String?
    let caps_status: String?
    let paper_type: String?
    let paper_clean: Bool?
    let paper_has_plastic: Bool?
    let organic_type: String?
    let organic_pure: Bool?
    let compost_option: String?

    init(from state: BottlePathState) {
        scenario = state.scenario
        item_type = state.itemType
        plastic_code = state.plasticCode
        no_code = state.noCode
        plastic_texture = state.plasticTexture
        cleanliness = state.cleanliness
        caps_status = state.capsStatus
        paper_type = state.paperType
        paper_clean = state.paperClean
        paper_has_plastic = state.paperHasPlastic
        organic_type = state.organicType
        organic_pure = state.organicPure
        compost_option = state.compostOption
    }
}

struct BottlePathAdvice: Decodable {
    let status: String   // \"OK\", \"HARD\", \"NO\"
    let title: String
    let advice: String
}

