//
//  ViewController.swift
//  programmatic layout assignment
//
//  Created by User on 13/08/25.
//

import UIKit

extension NSLayoutConstraint {
    func withPriority(_ priority: UILayoutPriority) -> NSLayoutConstraint {
        self.priority = priority
        return self
    }
}

class ViewController: UIViewController {
    
    lazy var label: UILabel = {
        let label = UILabel()
        label.text = "Ask me anything!"
        label.textColor = .white
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var image: UIImageView = {
        let image = UIImageView()
        image.translatesAutoresizingMaskIntoConstraints = false
        return image
    }()
    
    lazy var button: UIButton = {
        let button = UIButton()
        button.backgroundColor = .white
        button.setTitle("Ask", for: .normal)
        button.setTitleColor(.systemMint, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        button.layer.cornerRadius = 10
        
        button.translatesAutoresizingMaskIntoConstraints = false
        
        button.addTarget(self, action: #selector(handleAsk), for: .touchUpInside)
        
        return button
    }()
    
    let images: [String] = ["ball1", "ball2", "ball3", "ball4", "ball5"]
    
    @objc func handleAsk(){
        image.image = UIImage(named: images.randomElement()!)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        view.backgroundColor = .systemMint
        
    }
    
    func setupUI(){
        view.addSubview(label)
        view.addSubview(image)
        view.addSubview(button)
        
        
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor).withPriority(.defaultHigh),
            
            image.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            image.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            image.heightAnchor.constraint(equalToConstant: 240).withPriority(.defaultLow),
            image.widthAnchor.constraint(equalTo: image.heightAnchor, multiplier: 1.0).withPriority(.defaultHigh),
            image.heightAnchor.constraint(lessThanOrEqualToConstant: 240).withPriority(.defaultHigh),
            
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            button.topAnchor.constraint(greaterThanOrEqualTo: image.bottomAnchor, constant: 20),
            button.widthAnchor.constraint(equalToConstant: 150),
            button.heightAnchor.constraint(equalToConstant: 50),
            
        ])
    }
    
    


}

