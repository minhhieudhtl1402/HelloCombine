//
//  Extension.swift
//  HelloCombine
//
//  Created by Vu Minh Hieu on 1/12/25.
//

public func example(of description: String,
                    action: () -> Void) {
  print("\n——— Example of:", description, "———")
  action()
}
