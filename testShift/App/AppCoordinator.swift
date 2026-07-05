//
//  AppCoordinator.swift
//  testShift
//
//  Created by Аркадий Червонный on 02.07.2026.
//

import UIKit

final class AppCoordinator {
    private let navigationController: UINavigationController
    private let storage: UserStorageProtocol

    init(
        navigationController: UINavigationController,
        storage: UserStorageProtocol = UserStorage()
    ) {
        self.navigationController = navigationController
        self.storage = storage
    }

    func start() {
        if storage.isRegistered {
            showMainScreen()
        } else {
            showRegistrationScreen()
        }
    }

    private func showRegistrationScreen() {
        let viewController = RegistrationViewController(
            onRegistrationCompleted: { [weak self] in
                self?.showMainScreen()
            }
        )

        navigationController.setViewControllers(
            [viewController],
            animated: false
        )
    }

    private func showMainScreen() {
        let presenter = MainPresenter(storage: storage)
        let viewController = MainViewController(presenter: presenter)

        navigationController.setViewControllers(
            [viewController],
            animated: true
        )
    }
}
