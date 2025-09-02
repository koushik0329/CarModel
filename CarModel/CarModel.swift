//
//  CarModel.swift
//  CarModel
//
//  Created by Koushik Reddy Kambham on 9/2/25.
//

import UIKit

struct Model {
    let name: String
    let leftIcon: String
}

struct Maker {
    let maker : String
    let models : [Model]
}

class CarModel: UIViewController {
    
    //MARK: Properties
    
    var tableView : UITableView!
    
    var makers: [Maker] = [
        Maker(
            maker: "Tesla",
            models: [
                Model(name: "Model X", leftIcon: "car.fill"),
                Model(name: "Model Y", leftIcon: "car.fill")
            ]
        ),
        Maker(
            maker: "Toyota",
            models: [
                Model(name: "Corolla", leftIcon: "car.fill"),
                Model(name: "Camry", leftIcon: "car.fill"),
                Model(name: "Prius", leftIcon: "car.fill"),
                Model(name: "Supra", leftIcon: "car.fill")
            ]
        ),
        Maker(
            maker: "BMW",
            models: [
                Model(name: "X5", leftIcon: "car.fill"),
                Model(name: "X6", leftIcon: "car.fill"),
            ]
        ),
    ]
    
    //MARK: View Life Cycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupTableView()
    }
}

// MARK: - TableView DataSource & Delegate

extension CarModel: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return makers.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        makers[section].models.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CarCell", for: indexPath) as? CarModelTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: makers[indexPath.section].models[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return makers[section].maker
    }
}

// MARK: - Helper methods

extension CarModel{
      
    func setupUI(){
        view.backgroundColor = .systemBackground
    }
    
    func setupTableView(){
        tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(CarModelTableViewCell.self, forCellReuseIdentifier: "CarCell")
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}
