//
//  ContentView.swift
//  HelloCombine-SwiftUI
//
//  Created by Vu Minh Hieu on 2/12/25.
//

import SwiftUI

struct ContentView: View {
  @StateObject var viewModel = ItemsViewModelCombine()
  @StateObject var viewModel2 = ItemsViewModelCallback()
    var body: some View {
//        VStack {
//          List(viewModel.allProduce, id: \.self) { Text($0) }
//          Button("Load All Items") {
//            viewModel.loadAllItems()
//          }
//        }
//        .padding()
      VStack {
        List(viewModel2.produces, id: \.self) { Text($0) }
        Button("Load All Items") {
          viewModel2.getAll()
        }
      }
      .padding()
    }
}

#Preview {
    ContentView()
}
