//
//  APIService.swift
//  HelloCombine
//
//  Created by Vu Minh Hieu on 2/12/25.
//

import Combine
import Foundation

class APIService {
  func fetchItems() -> AnyPublisher<[String], Error> {
    let shouldFail = Bool.random()
    
    if shouldFail {
      return Fail(error: URLError(.badServerResponse))
        .eraseToAnyPublisher()
    } else {
      return Just(["Apple", "Banana", "Orange"])
        .setFailureType(to: Error.self) // Just mặc định Error = Never → chuyển sang Error
        .eraseToAnyPublisher()
    }
  }
}
