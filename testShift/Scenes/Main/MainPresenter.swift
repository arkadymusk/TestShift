//
//  MainPresenter.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import UIKit

final class MainPresenter: MainPresenterProtocol {
    weak var view: MainViewProtocol?

    private let productsService: ProductsServiceProtocol
    private let storage: UserStorageProtocol

    init(productsService: ProductsServiceProtocol = ProductsService(), storage: UserStorageProtocol = UserStorage()) {
        self.productsService = productsService
        self.storage = storage
    }

    func viewDidLoad() {
        loadProducts()
    }

    func didTapGreetingButton() {
        let userName = storage.userName ?? "Пользователь"
        view?.showGreeting("Привет, \(userName)!")
    }
    
    func didTapExitButton() {
        view?.showExitAlert()
    }

    private func loadProducts() {
        productsService.fetchProducts { [weak self] result in
            DispatchQueue.main.async {
                guard let self else {
                    return
                }

                switch result {
                case .success(let products):
                    let cellModels = products.map { product in
                        ProductCellModel(title: product.title, priceText: String(format: "$%.2f", product.price))
                    }

                    self.view?.showProducts(cellModels)

                case .failure(let error):
                    print("Ошибка загрузки:", error)
                    self.view?.showError("Не удалось загрузить список товаров")
                }
            }
        }
    }
}
