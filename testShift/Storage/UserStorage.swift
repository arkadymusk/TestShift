//
//  UserStorage.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

protocol UserStorageProtocol {
    var userName: String? { get set }
    var isRegistered: Bool { get set }
}

final class UserStorage: UserStorageProtocol {

    private enum Keys {
        static let userName = "userName"
        static let isRegistered = "isRegistered"
    }

    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    var userName: String? {
        get {
            userDefaults.string(forKey: Keys.userName)
        }
        set {
            userDefaults.set(newValue, forKey: Keys.userName)
        }
    }

    var isRegistered: Bool {
        get {
            userDefaults.bool(forKey: Keys.isRegistered)
        }
        set {
            userDefaults.set(newValue, forKey: Keys.isRegistered)
        }
    }
}
