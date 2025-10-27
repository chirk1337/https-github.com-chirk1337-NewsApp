//
//  CategoryCell.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 07.10.2025.
//

import UIKit
import SnapKit

final class CategoryCell: UICollectionViewCell {
    static let reuseID = "CategoryCell"
    
    let titleLabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        titleLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        titleLabel.textColor = .tertiaryLabel
        titleLabel.textAlignment = .center
        
        contentView.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 10, left: 12, bottom: 14, right: 12))
        }
    }
    
    override var isSelected: Bool {
        didSet {
            titleLabel.textColor = isSelected ? .label : .tertiaryLabel
        }
    }
    func configure(text: String, selected: Bool) {
        titleLabel.text = text
        isSelected = selected
    }
}
