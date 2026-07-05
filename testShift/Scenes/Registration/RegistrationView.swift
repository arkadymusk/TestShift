//
//  RegistrationView.swift
//  testShift
//
//  Created by Аркадий Червонный on 02.07.2026.
//

import UIKit

final class RegistrationView: UIView {
    let firstNameTextField = UITextField()
    let secondNameTextField = UITextField()
    let birthDayTextField = UITextField()
    let passwordTextField = UITextField()
    let confirmPasswordTextField = UITextField()
    let registrationButton = UIButton(type: .system)
    
    let titleLabel = UILabel()
    
    private let birthDatePicker = UIDatePicker()
    private let dateFormatter = DateFormatter()
    
    private(set) var selectedBirthDate: Date?
    
    var onBirthDateSelected: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemBackground
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setRegistrationButtonEnabled(_ isEnabled: Bool) {
        registrationButton.isEnabled = isEnabled
        registrationButton.alpha = isEnabled ? 1.0 : 0.5
    }
    
    @objc
    private func didTapDoneButton() {
        selectedBirthDate = birthDatePicker.date
        birthDayTextField.text = dateFormatter.string(from: birthDatePicker.date)
        birthDayTextField.resignFirstResponder()
        onBirthDateSelected?()
    }
    
    private func configureTextField(_ textField: UITextField, placeholder: String) {
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.font = .systemFont(ofSize: 17)
        textField.clearButtonMode = .whileEditing
        textField.backgroundColor = .secondarySystemBackground
    }
    
    private func setupUI() {
        setupTitleLabel()
        setupNameTextFields()
        setupBirthDayTextField()
        setupPasswordTextFields()
        setupRegistrationButton()
    }
}

private extension RegistrationView {
    func setupTitleLabel() {
        addSubview(titleLabel)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.text = "Регистрация"
        titleLabel.font = .systemFont(ofSize: 30, weight: .bold)
        
        titleLabel.textAlignment = .center
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 30),
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }
    
    func setupNameTextFields() {
        addSubview(firstNameTextField)
        addSubview(secondNameTextField)
        
        firstNameTextField.translatesAutoresizingMaskIntoConstraints = false
        secondNameTextField.translatesAutoresizingMaskIntoConstraints = false
        
        configureTextField(firstNameTextField, placeholder: "Имя")
        configureTextField(secondNameTextField, placeholder: "Фамилия")
        
        
        NSLayoutConstraint.activate([
            firstNameTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 40),
            firstNameTextField.centerXAnchor.constraint(equalTo: titleLabel.centerXAnchor),
            firstNameTextField.widthAnchor.constraint(equalToConstant: 320),
            
            secondNameTextField.topAnchor.constraint(equalTo: firstNameTextField.bottomAnchor, constant: 40),
            secondNameTextField.centerXAnchor.constraint(equalTo: firstNameTextField.centerXAnchor),
            secondNameTextField.widthAnchor.constraint(equalToConstant: 320),
        ])
    }
    
    func setupBirthDayTextField() {
        addSubview(birthDayTextField)
        birthDayTextField.translatesAutoresizingMaskIntoConstraints = false
        
        birthDatePicker.datePickerMode = .date
        birthDatePicker.preferredDatePickerStyle = .wheels
        birthDatePicker.maximumDate = Date()
        
        dateFormatter.dateFormat = "dd.MM.yyyy"
        
        birthDayTextField.inputView = birthDatePicker
        birthDayTextField.tintColor = .clear
        
        configureTextField(birthDayTextField, placeholder: "Дата рождения")
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let flexibleSpace = UIBarButtonItem(
            barButtonSystemItem: .flexibleSpace,
            target: nil,
            action: nil
        )
        
        let doneButton = UIBarButtonItem(
            title: "Готово",
            style: .done,
            target: self,
            action: #selector(didTapDoneButton)
        )
        
        toolbar.items = [flexibleSpace, doneButton]
        
        birthDayTextField.inputAccessoryView = toolbar
        
        NSLayoutConstraint.activate([
            birthDayTextField.topAnchor.constraint(equalTo: secondNameTextField.bottomAnchor, constant: 40),
            birthDayTextField.centerXAnchor.constraint(equalTo: secondNameTextField.centerXAnchor),
            birthDayTextField.widthAnchor.constraint(equalToConstant: 320)
        ])
    }
    
    func setupPasswordTextFields() {
        addSubview(passwordTextField)
        addSubview(confirmPasswordTextField)
        
        passwordTextField.translatesAutoresizingMaskIntoConstraints = false
        confirmPasswordTextField.translatesAutoresizingMaskIntoConstraints = false
        
        configureTextField(passwordTextField, placeholder: "Введите пароль")
        configureTextField(confirmPasswordTextField, placeholder: "Повторите пароль")
        
        passwordTextField.isSecureTextEntry = true
        confirmPasswordTextField.isSecureTextEntry = true

        passwordTextField.textContentType = .newPassword
        confirmPasswordTextField.textContentType = .newPassword

        passwordTextField.autocapitalizationType = .none
        confirmPasswordTextField.autocapitalizationType = .none

        passwordTextField.autocorrectionType = .no
        confirmPasswordTextField.autocorrectionType = .no
        
        NSLayoutConstraint.activate([
            passwordTextField.topAnchor.constraint(equalTo: birthDayTextField.bottomAnchor, constant: 40),
            passwordTextField.centerXAnchor.constraint(equalTo: birthDayTextField.centerXAnchor),
            passwordTextField.widthAnchor.constraint(equalToConstant: 320),
            
            confirmPasswordTextField.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 40),
            confirmPasswordTextField.centerXAnchor.constraint(equalTo: passwordTextField.centerXAnchor),
            confirmPasswordTextField.widthAnchor.constraint(equalToConstant: 320),
        ])
    }
    
    func setupRegistrationButton() {
        addSubview(registrationButton)
        registrationButton.translatesAutoresizingMaskIntoConstraints = false
        
        registrationButton.setTitle("Регистрация", for: .normal)
        registrationButton.titleLabel?.font = .systemFont(ofSize: 23, weight: .regular)
        registrationButton.setTitleColor(.black, for: .normal)
        registrationButton.backgroundColor = .systemBlue
        registrationButton.layer.cornerRadius = 12
        registrationButton.layer.masksToBounds = true
        
        
        NSLayoutConstraint.activate([
            registrationButton.widthAnchor.constraint(equalToConstant: 300),
            registrationButton.heightAnchor.constraint(equalToConstant: 50),
            registrationButton.topAnchor.constraint(equalTo: confirmPasswordTextField.bottomAnchor, constant: 80),
            registrationButton.centerXAnchor.constraint(equalTo: confirmPasswordTextField.centerXAnchor)
        ])
        
        setRegistrationButtonEnabled(false)
    }
    
}
