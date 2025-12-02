//
//  ItemsViewModelCallback.swift
//  HelloCombine-SwiftUI
//
//  Created by Vu Minh Hieu on 2/12/25.
//

import Combine
import Foundation

class ItemsViewModelCallback: ObservableObject {
  var produces: [String] = []
  private let api = APIServiceCallback()
  
  func getAll() {
    let group = DispatchGroup()
    var fruits: [String] = []
    var vegetables: [String] = []
    group.enter()
    api.fetchFruits { result in
      switch result {
      case .success(let fruitsResult):
        fruits = fruitsResult
      case .failure(let error):
        print("fetchFruits error \(error)")
      }
      group.leave()
    }
    group.enter()
    api.fetchVegetables { result in
      switch result {
      case .success(let vegetableResult):
        vegetables = vegetableResult
      case .failure(let error):
        print("fetchVegetable error \(error)")
        
      }
      group.leave()
    }
    self.objectWillChange.send()
    
    group.notify(queue: .main) {
      self.objectWillChange.send()
      self.produces = fruits + vegetables
      print("All produces:", self.produces)
    }
  }
}
