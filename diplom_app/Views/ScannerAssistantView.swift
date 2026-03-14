//
//  ScannerAssistantView.swift
//  diplom_app
//
//  Мастер шагов для ИИ-помощника сортировки («Путь бутылки»).
//

import SwiftUI

struct ScannerAssistantView: View {
    @State private var state = BottlePathState()
    @State private var step: Int = 1
    @State private var advice: BottlePathAdvice?
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            VStack {
                if let advice {
                    Step6ResultView(advice: advice) {
                        // начать заново
                        state = BottlePathState()
                        self.advice = nil
                        step = 1
                    }
                } else {
                    currentStepView
                }

                if isLoading {
                    ProgressView()
                        .padding(.top, 8)
                }

                if let errorMessage {
                    Text(errorMessage)
                        .font(AppFonts.bodySmall)
                        .foregroundColor(.red)
                        .padding(.top, 4)
                }
            }
            .padding()
            .navigationTitle("Эко‑помощник")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    @ViewBuilder
    private var currentStepView: some View {
        switch step {
        case 1:
            Step1ItemTypeView(state: $state) { step = 2 }
        case 2:
            Step2PlasticCodeView(state: $state) {
                // если не видим цифру – идём уточнять текстуру, иначе – к чистоте
                step = state.noCode ? 3 : 4
            }
        case 3:
            Step3TextureView(state: $state) { step = 4 }
        case 4:
            Step4CleanlinessView(state: $state) { step = 5 }
        case 5:
            Step5CapsView(state: $state) {
                send()
            }
        default:
            Step1ItemTypeView(state: $state) { step = 2 }
        }
    }

    private func send() {
        isLoading = true
        errorMessage = nil
        Task {
            do {
                let result = try await AdviceAPI.sendBottlePathToBackend(state: state)
                advice = result
            } catch {
                errorMessage = "Не удалось получить совет. Проверьте backend."
                print("Advice error:", error)
            }
            isLoading = false
        }
    }
}

// MARK: - Шаг 1 – что в руках

struct Step1ItemTypeView: View {
    @Binding var state: BottlePathState
    var onNext: () -> Void

    private let options = ["бутылка", "контейнер", "пакет", "крышечка", "другое"]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Шаг 1: Что у тебя в руках?")
                .font(.title2.bold())
                .foregroundColor(.appTextPrimary)

            Text("Выбери тип предмета или напиши свой вариант.")
                .font(AppFonts.body)
                .foregroundColor(.appTextDark)

            TextField("Например, бутылка", text: $state.itemType)
                .font(AppFonts.body)
                .padding(10)
                .background(Color.appLightGreen)
                .clipShape(RoundedRectangle(cornerRadius: 14))

            VStack(spacing: 10) {
                ForEach(options, id: \.self) { item in
                    Button {
                        state.itemType = item
                    } label: {
                        HStack {
                            Text(item.capitalized)
                                .font(AppFonts.bodySmall)
                                .foregroundColor(
                                    state.itemType == item
                                    ? .white
                                    : .appTextPrimary
                                )
                            Spacer()
                            if state.itemType == item {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(
                                    state.itemType == item
                                    ? Color.appPrimaryGreen
                                    : Color.appLightGreen
                                )
                        )
                    }
                }
            }
            
            Button("Дальше") {
                onNext()
            }
            .font(AppFonts.button)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.appPrimaryGreen)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .padding(.top, 12)
        }
    }
}

// MARK: - Шаг 2 – код пластика 1–7

struct Step2PlasticCodeView: View {
    @Binding var state: BottlePathState
    var onNext: () -> Void

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Шаг 2: Найди маркировку")
                    .font(.title2.bold())
                    .foregroundColor(.appTextPrimary)

                Text("Переверни предмет и найди треугольник из стрелочек. Какая цифра внутри?")
                    .font(AppFonts.body)
                    .foregroundColor(.appTextDark)

                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(1...7, id: \.self) { code in
                        PlasticCodeCard(
                            code: code,
                            isSelected: state.plasticCode == code && !state.noCode
                        )
                        .onTapGesture {
                            state.plasticCode = code
                            state.noCode = false
                        }
                    }
                }

                Button {
                    state.plasticCode = nil
                    state.noCode = true
                    onNext()
                } label: {
                    Text("Не вижу цифру")
                        .font(AppFonts.bodySmall)
                        .foregroundColor(.appAccentBlue)
                        .padding(.vertical, 10)
                        .padding(.horizontal, 16)
                        .background(Color.appLightGreen.opacity(0.5))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(.top, 8)

                Button("Дальше") {
                    guard state.plasticCode != nil || state.noCode else { return }
                    onNext()
                }
                .font(AppFonts.button)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.appPrimaryGreen)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .padding(.bottom, 12)
            }
        }
    }
}

struct PlasticCodeCard: View {
    let code: Int
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 8) {
            Image("plastic_code_\(code)")
                .resizable()
                .scaledToFit()
                .frame(height: 60)

            Text("\(code)")
                .font(AppFonts.bodySmall)
                .foregroundColor(.appTextPrimary)
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(isSelected ? Color.appButtonGreen : Color.appBackgroundWhite)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isSelected ? Color.appPrimaryGreen : Color.clear, lineWidth: 2)
        )
        .shadow(color: .black.opacity(isSelected ? 0.1 : 0), radius: 6, y: 3)
    }
}

// MARK: - Шаг 3 – описание пластика

struct Step3TextureView: View {
    @Binding var state: BottlePathState
    var onNext: () -> Void

    private let options = [
        "прозрачный и твёрдый (как от колы)",
        "матовый и плотный",
        "шуршащий пакет",
        "тянущийся пакет"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Шаг 3: Какой у тебя пластик?")
                .font(.title2.bold())
                .foregroundColor(.appTextPrimary)

            Text("Если маркировку не видно, опиши пластик.")
                .font(AppFonts.body)
                .foregroundColor(.appTextDark)

            VStack(spacing: 12) {
                ForEach(options, id: \.self) { opt in
                    Button {
                        state.plasticTexture = opt
                    } label: {
                        HStack {
                            Text(opt)
                                .font(AppFonts.bodySmall)
                                .foregroundColor(.appTextDark)
                            Spacer()
                            if state.plasticTexture == opt {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.appPrimaryGreen)
                            }
                        }
                        .padding()
                        .background(Color.appLightGreen)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
            }
            
            Button("Дальше") {
                guard state.plasticTexture != nil else { return }
                onNext()
            }
            .font(AppFonts.button)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.appPrimaryGreen)
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }
}

// MARK: - Шаг 4 – чистота

struct Step4CleanlinessView: View {
    @Binding var state: BottlePathState
    var onNext: () -> Void

    private let options = [
        "чисто и сухо",
        "есть остатки",
        "помою прямо сейчас"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Шаг 4: Насколько чистый предмет?")
                .font(.title2.bold())
                .foregroundColor(.appTextPrimary)

            Text("Грязный пластик часто нельзя переработать.")
                .font(AppFonts.body)
                .foregroundColor(.appTextDark)

            VStack(spacing: 12) {
                ForEach(options, id: \.self) { opt in
                    Button {
                        state.cleanliness = opt
                    } label: {
                        HStack {
                            Text(opt.capitalized)
                                .font(AppFonts.bodySmall)
                            Spacer()
                            if state.cleanliness == opt {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.appPrimaryGreen)
                            }
                        }
                        .padding()
                        .background(Color.appLightGreen)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
            }

            if state.cleanliness == "есть остатки" {
                Text("Совет: ополосни предмет — грязный пластик может испортить всю партию вторсырья.")
                    .font(AppFonts.bodySmall)
                    .foregroundColor(.appTextDark)
            }
            
            Button("Дальше") {
                guard state.cleanliness != nil else { return }
                onNext()
            }
            .font(AppFonts.button)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.appPrimaryGreen)
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }
}

// MARK: - Шаг 5 – крышки и этикетки

struct Step5CapsView: View {
    @Binding var state: BottlePathState
    var onFinish: () -> Void

    private let options = [
        "снял крышку и отложил",
        "оставил крышку на месте",
        "у нас принимают вместе"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Шаг 5: Крышка и этикетка")
                .font(.title2.bold())
                .foregroundColor(.appTextPrimary)

            Text("Крышки часто делают из другого пластика. Как у тебя?")
                .font(AppFonts.body)
                .foregroundColor(.appTextDark)

            VStack(spacing: 12) {
                ForEach(options, id: \.self) { opt in
                    Button {
                        state.capsStatus = opt
                    } label: {
                        HStack {
                            Text(opt.capitalized)
                                .font(AppFonts.bodySmall)
                            Spacer()
                            if state.capsStatus == opt {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.appPrimaryGreen)
                            }
                        }
                        .padding()
                        .background(Color.appLightGreen)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
            }
            
            Button("Получить совет") {
                guard state.capsStatus != nil else { return }
                onFinish()
            }
            .font(AppFonts.button)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.appPrimaryGreen)
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }
}

// MARK: - Шаг 6 – результат от ИИ

struct Step6ResultView: View {
    let advice: BottlePathAdvice
    var onRestart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(statusEmoji + " " + advice.title)
                .font(.title2.bold())
                .foregroundColor(.appTextPrimary)

            Text(advice.advice)
                .font(AppFonts.body)
                .foregroundColor(.appTextDark)

            Spacer()

            Button("Начать заново") {
                onRestart()
            }
            .font(AppFonts.button)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.appPrimaryGreen)
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }

    private var statusEmoji: String {
        switch advice.status.uppercased() {
        case "OK": return "✅"
        case "HARD": return "⚠️"
        default: return "❌"
        }
    }
}

