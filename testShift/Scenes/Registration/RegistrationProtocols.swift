//
//  RegistrationProtocols.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

protocol RegistrationViewProtocol: AnyObject {
    func showValidationError(_ message: String)
    func showRegistrationSuccess()
    func setRegistrationButtonEnabled(_ isEnabled: Bool)
}

protocol RegistrationPresenterProtocol: AnyObject {
    func register(with data: RegistrationData)
    var view: RegistrationViewProtocol? { get set }
    func fieldsDidChange(data: RegistrationData)
}
