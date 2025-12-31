//
//  ViewController.swift
//  Assignment2
//
//  Created by Pallavi on 2024-11-21.
//

import UIKit

class ViewController: UIViewController {

    // Outlets for UI elements
    @IBOutlet weak var laptopsButton: UIButton!
    @IBOutlet weak var monitorsButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set up UI
    }

    // Action for Monitor Button
    @IBAction func monitorButtonTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Error", message: "Monitor section is not available.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // Action for Laptop Button
    @IBAction func laptopButtonTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let laptopVC = storyboard.instantiateViewController(withIdentifier: "LaptopsViewController") as? LaptopsViewController {
            self.present(laptopVC, animated: true)
        }
    }
}

