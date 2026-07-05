//
//  RegistrationValidator.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

final class RegistrationValidator {

    func validate(_ data: RegistrationData) -> Result<Void, RegistrationValidationError> {
        let firstName = data.firstName.trimmingCharacters(in: .whitespacesAndNewlines)
        let secondName = data.secondName.trimmingCharacters(in: .whitespacesAndNewlines)

        guard firstName.count >= 2 else {
            return .failure(.invalidFirstName)
        }

        guard secondName.count >= 2 else {
            return .failure(.invalidSecondName)
        }

        guard let birthDate = data.birthDate else {
            return .failure(.birthDateNotSelected)
        }

        guard isAgeValid(birthDate) else {
            return .failure(.invalidAge)
        }

        guard isPasswordValid(data.password) else {
            return .failure(.weakPassword)
        }

        guard data.password == data.confirmPassword else {
            return .failure(.passwordsDoNotMatch)
        }

        return .success(())
    }

    private func isPasswordValid(_ password: String) -> Bool {
        let hasMinimumLength = password.count >= 8
        let hasDigit = password.contains { $0.isNumber }
        let hasUppercase = password.contains { $0.isUppercase }

        return hasMinimumLength && hasDigit && hasUppercase
    }

    private func isAgeValid(_ birthDate: Date) -> Bool {
        let calendar = Calendar.current

        guard let minimumBirthDate = calendar.date(
            byAdding: .year,
            value: -14,
            to: Date()
        ) else {
            return false
        }

        return birthDate <= minimumBirthDate
    }
}
