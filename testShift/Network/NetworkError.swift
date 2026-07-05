//
//  NetworkError.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case emptyData
    case decodingError
    case transportError(Error)
}
