//
//  SectionHeaderView.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 09.10.2025.
//

import UIKit
import SnapKit

final class SectionHeaderView: UICollectionReusableView {
    
    static let reuseID = "SectionHeaderView"

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .boldSystemFont(ofSize: 22)
        label.textColor = .label
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)
        
        titleLabel.snp.makeConstraints { (make) in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 16, bottom: 8, right: 16))
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func set(title: String?) {
        titleLabel.text = title
        isHidden = (title == nil || title?.isEmpty == true)
    }
    
}
