//
//  APIServiceCombine.swift
//  HelloCombine-SwiftUI
//
//  Created by Vu Minh Hieu on 2/12/25.
//

import Combine
import Foundation

class APIServiceCombine {
  func fetchFruits() -> AnyPublisher<[String], Error> {
    let shouldFail = Bool.random()
    if shouldFail {
      return Fail(error: URLError(.badServerResponse))
        .eraseToAnyPublisher()
    } else {
      return Just(["Apple", "Banana"])
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
  }
  
  func fetchVegetables() -> AnyPublisher<[String], Error> {
    let shouldFail = Bool.random()
    if shouldFail {
      return Fail(error: URLError(.cannotLoadFromNetwork))
        .eraseToAnyPublisher()
    } else {
      return Just(["Carrot", "Tomato"])
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
  }
}
