//
//  CarModelTableViewCell.swift
//  CarModel
//
//  Created by Koushik Reddy Kambham on 9/2/25.
//

import UIKit

class CarModelTableViewCell: UITableViewCell {
    
    let carTitleLabel = UILabel()
    let rightIcon = UIImageView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupCell() {
        backgroundColor = .systemBackground
        
        carTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(carTitleLabel)
        
        rightIcon.contentMode = .scaleAspectFit
        rightIcon.translatesAutoresizingMaskIntoConstraints = false
        rightIcon.tintColor = .systemGray
        contentView.addSubview(rightIcon)
        
        NSLayoutConstraint.activate([
            carTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            carTitleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),

            rightIcon.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            rightIcon.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            rightIcon.widthAnchor.constraint(equalToConstant: 24),
            rightIcon.heightAnchor.constraint(equalToConstant: 24)
        ])

    }
    
    func configure(with viewModel: Model) {
        carTitleLabel.text = viewModel.name
        rightIcon.image = UIImage(systemName: viewModel.leftIcon)
    }
}
