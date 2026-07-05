//
//  RegistrationPresenter.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

final class RegistrationPresenter: RegistrationPresenterProtocol {
    weak var view: RegistrationViewProtocol?
    private let validator: RegistrationValidator
    private var storage: UserStorageProtocol

    init(validator: RegistrationValidator = RegistrationValidator(),
         storage: UserStorageProtocol = UserStorage()) {
        self.validator = validator
        self.storage = storage
    }

    func register(with data: RegistrationData) {
        let validationResult = validator.validate(data)

        switch validationResult {
        case .success:
            storage.userName = data.firstName
            storage.isRegistered = true
            view?.showRegistrationSuccess()
        case .failure(let error):
            view?.showValidationError(error.localizedDescription)
        }
    }
    
    func fieldsDidChange(data: RegistrationData) {
        let isFilled =
            !data.firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
            !data.secondName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
            data.birthDate != nil &&
            !data.password.isEmpty &&
            !data.confirmPassword.isEmpty

        view?.setRegistrationButtonEnabled(isFilled)
    }
}
