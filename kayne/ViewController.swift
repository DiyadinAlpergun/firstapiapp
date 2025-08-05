//
//  ViewController.swift
//  kayne
//
//  Created by neodiyadin on 5.08.2025.
//
/*
import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var textLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func random(_ sender: Any) {
        let url = URL(string: "https://kanye.rest/")!
        let task = URLSession.shared.dataTask(with: url) { data: Data?, response: URLResponse?, error: Error?) in
            if let error = error {
                print("error")
                return
            }
            
            let json = try! JSONSerialization.jsonObject(with: data!, options: []) as! [String: String]
            print(json)
        }
        task.resume()
    }
    
}
*/

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var textLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func random(_ sender: Any) {
        let url = URL(string: "https://api.kanye.rest/")!
        let task = URLSession.shared.dataTask(with: url) { (data, response, error) in
            if let error = error {
                print("Error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("No data received")
                return
            }
            
            do {
                if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: String],
                   let quote = json["quote"] {
                    print(quote)
                    DispatchQueue.main.async {
                        self.textLabel.text = quote
                    }
                }
            } catch {
                print("JSON Parsing Error: \(error.localizedDescription)")
            }
        }
        task.resume()
    }
}
