//
//  MainViewController.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import UIKit

final class MainViewController: UIViewController {
    private let greetingButton = UIButton(type: .system)
    private let exitButton = UIButton(type: .system)
    private let tableView = UITableView()
    
    private var presenter: MainPresenterProtocol
    
    init(presenter: MainPresenterProtocol = MainPresenter()) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
        self.presenter.view = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var products: [ProductCellModel] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        
        setupUI()
        setupActions()
        
        presenter.viewDidLoad()
    }
    
    private func setupUI() {
        setupExitButton()
        setupGreetingButton()
        setupTableView()
    }
    
    private func setupActions() {
        greetingButton.addTarget(
            self,
            action: #selector(didTapGreetingButton),
            for: .touchUpInside
        )
        
        exitButton.addTarget(
            self,
            action: #selector(didTapExitButton),
            for: .touchUpInside
        )
    }

    @objc
    private func didTapGreetingButton() {
        presenter.didTapGreetingButton()
    }
    
    @objc
    private func didTapExitButton() {
        presenter.didTapExitButton()
    }
    
    func showErrorAlert(message: String) {
        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        
        present(alert, animated: true)
    }
}

private extension MainViewController {
    func setupExitButton() {
        view.addSubview(exitButton)
        
        exitButton.translatesAutoresizingMaskIntoConstraints = false
        
        exitButton.setImage(UIImage(systemName: "rectangle.portrait.and.arrow.right"), for: .normal)
        exitButton.tintColor = .systemRed
        
        NSLayoutConstraint.activate([
            exitButton.widthAnchor.constraint(equalToConstant: 40),
            exitButton.heightAnchor.constraint(equalToConstant: 40),
            exitButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            exitButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
        ])
    }
    
    func setupGreetingButton() {
        view.addSubview(greetingButton)

        greetingButton.translatesAutoresizingMaskIntoConstraints = false

        greetingButton.setTitle("Приветствие", for: .normal)
        greetingButton.titleLabel?.font = .systemFont(
            ofSize: 20,
            weight: .semibold
        )
        greetingButton.backgroundColor = .systemBlue
        greetingButton.setTitleColor(.white, for: .normal)
        greetingButton.layer.cornerRadius = 14
        greetingButton.layer.masksToBounds = true

        NSLayoutConstraint.activate([
            greetingButton.widthAnchor.constraint(equalToConstant: 300),
            greetingButton.heightAnchor.constraint(equalToConstant: 50),
            greetingButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            greetingButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -100)
        ])
    }
    
    func setupTableView() {
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false

        tableView.dataSource = self
        
        tableView.register(ProductTableViewCell.self, forCellReuseIdentifier: ProductTableViewCell.reuseIdentifier)

        tableView.backgroundColor = .systemGroupedBackground
        tableView.separatorStyle = .singleLine
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 80

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: exitButton.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: greetingButton.topAnchor, constant: -48)
        ])

    }
}

extension MainViewController: MainViewProtocol {
    func showProducts(_ products: [ProductCellModel]) {
        self.products = products
        tableView.reloadData()
    }

    func showError(_ message: String) {
        showErrorAlert(message: message)
    }

    func showGreeting(_ message: String) {
        let alert = UIAlertController(
            title: "Приветствие",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "ОК", style: .default))

        present(alert, animated: true)
    }
    
    func showExitAlert() {
        let alert = UIAlertController(
            title: "Функция в разработке",
            message: "Мы работаем над этим...",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))

        present(alert, animated: true)
    }
}

extension MainViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        products.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: ProductTableViewCell.reuseIdentifier,
            for: indexPath
        ) as? ProductTableViewCell else {
            return UITableViewCell()
        }

        let product = products[indexPath.row]
        cell.configure(with: product)

        return cell
    }
}

