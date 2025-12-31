//
//  LaptopsViewController.swift
//  Assignment2
//
//  Created by Pallavi on 2024-11-25.
//

import UIKit

struct Laptop {
    var name: String
    var price: Double
    var additionalInfo: String
}

class LaptopsViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    // Step 1: Define the initial laptops array
    var laptops: [Laptop] = [
        Laptop(name: "MacBook Pro", price: 1999.99, additionalInfo: "16-inch"),
        Laptop(name: "Dell XPS", price: 1499.99, additionalInfo: "13-inch"),
        Laptop(name: "HP Spectre", price: 1399.99, additionalInfo: "2-in-1")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        // Set up navigation bar
        self.title = "Laptops"
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .close, target: self, action: #selector(closeTapped))
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped))

        // Configure the table view
        tableView.delegate = self
        tableView.dataSource = self

        // Step 2: Dynamically add the IBM Tablet
        addIBMTablet()

        // Step 3: Ensure there are at least 8 laptops
        while laptops.count < 8 {
            laptops.append(Laptop(name: "Extra Laptop", price: 999.99, additionalInfo: "Default Spec"))
        }
    }

    // Add the IBM Tablet based on the 5th digit of the student number
    func addIBMTablet() {
        let studentNumber = "8871471" // Replace with your actual student number
        if let fifthDigit = Int(String(studentNumber[studentNumber.index(studentNumber.startIndex, offsetBy: 4)])) {
            let tablet = Laptop(name: "IBM Tablet", price: 999.00, additionalInfo: "10-inch Touchscreen")
            laptops.insert(tablet, at: min(fifthDigit - 1, laptops.count))
        }
    }

    @IBAction func closeTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true, completion: nil)
    }
    @IBAction func addTapped(_ sender: UIBarButtonItem) {
        // Add a new laptop dynamically
        let newLaptop = Laptop(name: "Acer Aspire", price: 1199.99, additionalInfo: "13-inch, Lightweight")
        laptops.append(newLaptop)
        tableView.reloadData()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return laptops.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LaptopCell", for: indexPath)
        let laptop = laptops[indexPath.row]
        cell.textLabel?.text = "\(laptop.name) - $\(String(format: "%.2f", laptop.price))"
        cell.detailTextLabel?.text = laptop.additionalInfo
        return cell
    }
}
