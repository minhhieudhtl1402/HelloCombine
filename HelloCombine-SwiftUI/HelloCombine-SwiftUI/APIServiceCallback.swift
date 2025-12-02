//
//  APIServiceCallback.swift
//  HelloCombine-SwiftUI
//
//  Created by Vu Minh Hieu on 2/12/25.
//

import Foundation

class APIServiceCallback {
  func fetchFruits(completion: @escaping (Result<[String], Error>) -> Void) {
    let shouldFail = Bool.random()
    if shouldFail {
      completion(.failure(URLError(.badServerResponse)))
    } else {
      completion(.success(["Apple", "Banana"]))
    }
  }
  
  func fetchVegetables(completion: @escaping (Result<[String], Error>) -> Void) {
    let shouldFail = Bool.random()
    if shouldFail {
      completion(.failure(URLError(.cannotLoadFromNetwork)))
    } else {
      completion(.success(["Carrot"]))
    }
  }
}
