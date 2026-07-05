//
//  RegistrationViewController.swift
//  testShift
//
//  Created by Аркадий Червонный on 02.07.2026.
//

import UIKit

final class RegistrationViewController: UIViewController {
    private let registrationView = RegistrationView()
    private var presenter: RegistrationPresenterProtocol
    private let onRegistrationCompleted: () -> Void

    init(presenter: RegistrationPresenter = RegistrationPresenter(),
         onRegistrationCompleted: @escaping () -> Void) {
        self.presenter = presenter
        self.onRegistrationCompleted = onRegistrationCompleted
        super.init(nibName: nil, bundle: nil)
        self.presenter.view = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        view = registrationView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupActions()
    }
    
    private func setupActions() {
        registrationView.registrationButton.addTarget(
            self,
            action: #selector(didTapRegistrationButton),
            for: .touchUpInside
        )
        
        registrationView.firstNameTextField.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged
        )

        registrationView.secondNameTextField.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged
        )

        registrationView.passwordTextField.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged
        )

        registrationView.confirmPasswordTextField.addTarget(
            self,
            action: #selector(textFieldDidChange),
            for: .editingChanged
        )
        
        registrationView.onBirthDateSelected = { [weak self] in
            self?.presenter.fieldsDidChange(
                data: self?.makeRegistrationData() ?? RegistrationData(
                    firstName: "",
                    secondName: "",
                    birthDate: nil,
                    password: "",
                    confirmPassword: ""
                )
            )
        }
    }
    
    func makeRegistrationData() -> RegistrationData {
        RegistrationData(
            firstName: registrationView.firstNameTextField.text ?? "",
            secondName: registrationView.secondNameTextField.text ?? "",
            birthDate: registrationView.selectedBirthDate,
            password: registrationView.passwordTextField.text ?? "",
            confirmPassword: registrationView.confirmPasswordTextField.text ?? ""
        )
    }
    
    @objc
    func textFieldDidChange() {
        presenter.fieldsDidChange(data: makeRegistrationData())
    }
    
    @objc
    func didTapRegistrationButton() {
        presenter.register(with: makeRegistrationData())
    }

    func showAlert(message: String) {
        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )

        let action = UIAlertAction(
            title: "ОК",
            style: .default
        )

        alert.addAction(action)
        present(alert, animated: true)
    }
}

extension RegistrationViewController: RegistrationViewProtocol {
    func showValidationError(_ message: String) {
        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "ОК", style: .default))

        present(alert, animated: true)
    }

    func showRegistrationSuccess() {
        onRegistrationCompleted()
    }
    
    func setRegistrationButtonEnabled(_ isEnabled: Bool) {
        registrationView.setRegistrationButtonEnabled(isEnabled)
    }
}
