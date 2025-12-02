//
//  ItemsViewModelCombine.swift
//  HelloCombine-SwiftUI
//
//  Created by Vu Minh Hieu on 2/12/25.
//

import Combine

class ItemsViewModelCombine: ObservableObject {
  @Published var allProduce: [String] = []
  private var cancellables: Set<AnyCancellable> = []
  
  private let api = APIServiceCombine()
  
  func loadAllItems() {
    let fruitPublisher = api.fetchFruits()
      .catch { _ in
        Just([])
      }
    let vegetablesPublisher = api.fetchVegetables()
      .catch { _ in
        Just([])
      }
    
    Publishers.CombineLatest(fruitPublisher, vegetablesPublisher)
      .map { fruits, vegetables in
        fruits + vegetables
      }
      .sink { [weak self] combineItems in
        self?.allProduce = combineItems
        print("All items: ", combineItems)
      }
      .store(in: &cancellables)
  }
}
