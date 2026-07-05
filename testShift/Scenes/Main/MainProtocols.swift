//
//  MainProtocols.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

protocol MainViewProtocol: AnyObject {
    func showProducts(_ products: [ProductCellModel])
    func showError(_ message: String)
    func showGreeting(_ message: String)
    func showExitAlert()
}

protocol MainPresenterProtocol: AnyObject {
    var view: MainViewProtocol? { get set }

    func viewDidLoad()
    func didTapGreetingButton()
    func didTapExitButton()
}
