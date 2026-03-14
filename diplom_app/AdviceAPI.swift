//
//  AdviceAPI.swift
//  diplom_app
//
//  Вызов backend-эндпоинта /api/recycle-advice.
//

import Foundation

enum AdviceAPI {
    // Для симулятора на том же Mac backend доступен по этому адресу.
    // Для реального устройства понадобится IP вашего компьютера.
    static let baseURL = URL(string: "http://127.0.0.1:8000")!

    static func sendBottlePathToBackend(
        state: BottlePathState
    ) async throws -> BottlePathAdvice {
        let url = baseURL.appendingPathComponent("/api/recycle-advice")
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = BottlePathRequest(from: state)
        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard
            let http = response as? HTTPURLResponse,
            200 ..< 300 ~= http.statusCode
        else {
            let code = (response as? HTTPURLResponse)?.statusCode ?? -1
            throw NSError(domain: "AdviceError", code: code)
        }

        return try JSONDecoder().decode(BottlePathAdvice.self, from: data)
    }
}

