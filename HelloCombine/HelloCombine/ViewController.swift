//
//  ViewController.swift
//  HelloCombine
//
//  Created by Vu Minh Hieu on 1/12/25.
//

import UIKit
import Combine

class ViewController: UIViewController {
  
  override func viewDidLoad() {
    super.viewDidLoad()
    
    example(of: "Publisher") {
      let myNotification = Notification.Name("MyNotification")
      let publisher = NotificationCenter.default.publisher(for: myNotification, object: nil)
      
      
      let center = NotificationCenter.default
      
      let observer = center.addObserver(forName: myNotification, object: nil, queue: nil) { notification in
        print("Notification received")
      }
      
      center.post(name: myNotification, object: nil)
      
      center.removeObserver(observer)
    }
    
    example(of: "MyClas") {
      let obj = MyClass()
      
      let publisher = ["Apple", "iOS", "Combine"].publisher
      
      
      _ = publisher
        .assign(to: \.name, on: obj)
    }
    
    example(of: "String") {
      let helloPublisher = "Hello Combine".publisher
      _ = helloPublisher
        .sink { print($0) }
    }
    
    example(of: "Reduce") {
      let pub1 = (1...10).publisher
      let pub2 = pub1.map { (value) -> String in
        "\(value)"
      }
      
      pub1
        .reduce(0, +)
        .sink { (value) in
          print(value)
        }
      
      pub2
        .reduce("", +)
        .sink { (value) in
          print(value)
        }
    }
    
    example(of: "Subcriber") {
      let myNotification = Notification.Name("MyNotification")
      
      let publisher: any Publisher<Notification, Never> = NotificationCenter.default.publisher(for: myNotification, object: nil)
      let center = NotificationCenter.default
      
      let subscription = publisher.sink { noti in
        print("Notification received from a publisher!")
      }
      
      let subscription2 = publisher.sink { completion in
        print("Received completion", completion)
      } receiveValue: { output in
        print("received output \(output)")
      }
      
      center.post(name: myNotification, object: nil)
    }
    
    example(of: "Just") {
      let just = Just("Hello world")
      
      _ = just.sink(receiveCompletion: { completion in
        print("received completion \(completion)")
      }, receiveValue: { value in
        print("received value \(value)")
      })
      
      _ = just
        .sink(
          receiveCompletion: {
            print("Received completion (another)", $0)
          },
          receiveValue: {
            print("Received value (another)", $0)
          })
    }
    
    example(of: "Just 2") {
      Just(1)
        .map { $0 + 1}
        .sink { print("Just 1 result \($0)")
        }
    }
  }
}

class MyClass {
  var name: String = "" {
    didSet {
      print(name)
    }
  }
}


