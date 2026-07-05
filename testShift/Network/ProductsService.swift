//
//  ProductsService.swift
//  testShift
//
//  Created by Аркадий Червонный on 05.07.2026.
//

import Foundation

protocol ProductsServiceProtocol {
    func fetchProducts(completion: @escaping (Result<[Product], NetworkError>) -> Void)
}

final class ProductsService: ProductsServiceProtocol {

    func fetchProducts(completion: @escaping (Result<[Product], NetworkError>) -> Void) {
        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            completion(.failure(.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error {
                completion(.failure(.transportError(error)))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse,
                  200..<300 ~= httpResponse.statusCode else {
                completion(.failure(.invalidResponse))
                return
            }

            guard let data else {
                completion(.failure(.emptyData))
                return
            }

            do {
                let products = try JSONDecoder().decode([Product].self, from: data)
                completion(.success(products))
            } catch {
                completion(.failure(.decodingError))
            }
        }.resume()
    }
}
