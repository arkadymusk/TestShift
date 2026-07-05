//
//  RegistrationValidationError.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

enum RegistrationValidationError: LocalizedError {
    case invalidFirstName
    case invalidSecondName
    case birthDateNotSelected
    case invalidAge
    case weakPassword
    case passwordsDoNotMatch

    var errorDescription: String? {
        switch self {
        case .invalidFirstName:
            return "Имя должно содержать минимум 2 символа"
        case .invalidSecondName:
            return "Фамилия должна содержать минимум 2 символа"
        case .birthDateNotSelected:
            return "Выберите дату рождения"
        case .invalidAge:
            return "Возраст должен быть не менее 14 лет"
        case .weakPassword:
            return "Пароль должен содержать минимум 8 символов, цифру и заглавную букву"
        case .passwordsDoNotMatch:
            return "Пароли не совпадают"
        }
    }
}
