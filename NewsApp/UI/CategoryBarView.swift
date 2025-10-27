//
//  CategoryBarView.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 07.10.2025.
//

import UIKit
import SnapKit

final class CategoryBarView: UIView, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    var onSelect: ((Int) -> Void)?
    
    private let categories: [String]
    private var selectedIndex: Int = 0
    
    private lazy var collectiovView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 24
        layout.minimumInteritemSpacing = 24
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.register(CategoryCell.self, forCellWithReuseIdentifier: CategoryCell.reuseID)
        cv.delegate = self
        cv.dataSource = self
        cv.showsHorizontalScrollIndicator = false
        cv.backgroundColor = .clear
        cv.contentInset = .init(top: 0, left: 16, bottom: indicatorHeight + 8, right: 16)
        
        return cv
    }()
    private let indicatorView = UIView()
    private let indicatorHeight: CGFloat = 3
    
    // констрейнты индикатора, которые будем обновлять
    private var indicatorLeading: Constraint?
    private var indicatorWidth: Constraint?
    
    private var didLayoutInitiatly = false
    
    init(categories:[String], initialIndex: Int = 0) {
        self.categories = categories
        self.selectedIndex = min(max(0, initialIndex), max(0, categories.count - 1))
        
        
        super.init(frame: .zero)
        
        backgroundColor = .systemBackground
        
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
        
    private func setupUI() {
        addSubview(collectiovView)
        collectiovView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
        
        indicatorView.backgroundColor = .black
        indicatorView.layer.cornerRadius = indicatorHeight / 2
        indicatorView.isHidden = true
        collectiovView.addSubview(indicatorView)
        indicatorView.snp.makeConstraints { make in
            make.height.equalTo(indicatorHeight)
            make.bottom.equalTo(collectiovView.snp.bottom).inset(-6)
            indicatorLeading = make.leading.equalTo(collectiovView.snp.leading).offset(0).constraint
            indicatorWidth = make.width.equalTo(0).constraint
        }
    }
    
    
    override func layoutSubviews() {
        super.layoutSubviews()
        collectiovView.layoutIfNeeded()
        
        if (collectiovView.indexPathsForSelectedItems?.isEmpty ?? true),
           categories.indices.contains(selectedIndex) {
                let ip = IndexPath(item: selectedIndex, section: 0)
            collectiovView.selectItem(at: ip, animated: false, scrollPosition: [])
            if let cell = collectiovView.cellForItem(at: ip) as? CategoryCell {
                cell.isSelected = true
            }
            moveIndicator(to: selectedIndex, animated: false)
        }
        
        
    }
    
    //MARK: - Data source
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        categories.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CategoryCell.reuseID, for: indexPath) as! CategoryCell
        cell.configure(text: categories[indexPath.item], selected: indexPath.item == selectedIndex)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let text = categories[indexPath.item] as NSString
        let textWidth = text.size(withAttributes: [.font: UIFont.systemFont(ofSize: 18, weight: .semibold)]).width
        let width = ceil(textWidth) + 24
        let height: CGFloat = 10 + ceil("A".size(withAttributes: [.font: UIFont.systemFont(ofSize: 18, weight: .semibold)]).height) + 14
        return CGSize(width: width, height: height)
    }
    //MARK: - Delegate
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let oldIP = IndexPath(item: selectedIndex, section: 0)
        guard oldIP != indexPath else { return }
        
        if let oldCell = collectionView.cellForItem(at: oldIP) as? CategoryCell {
            oldCell.isSelected = false
        }
        
        if let newCell = collectionView.cellForItem(at: indexPath) as? CategoryCell {
            newCell.isSelected = true
        }
        
        selectedIndex = indexPath.item
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
        moveIndicator(to: selectedIndex, animated: true)
        onSelect?(selectedIndex)
    }
    func collectionView(_ collectionView: UICollectionView,
                        willDisplay cell: UICollectionViewCell,
                        forItemAt indexPath: IndexPath) {
        if indexPath.item == selectedIndex {
            cell.isSelected = true
            moveIndicator(to: selectedIndex, animated: false)
        }
        collectionView.bringSubviewToFront(indicatorView)
    }
    //MARK: - Indicator
    private func moveIndicator(to index: Int, animated: Bool) {
        collectiovView.layoutIfNeeded()
        let indexPath = IndexPath(item: index, section: 0)
        
        var x: CGFloat = 0
        var w: CGFloat = 0
        
        if let cell = collectiovView.cellForItem(at: indexPath) as? CategoryCell {
            let labelFrame = cell.convert(cell.titleLabel.frame, to: collectiovView)
            x = labelFrame.minX
            w = labelFrame.width
        } else if let attrs = collectiovView.layoutAttributesForItem(at: indexPath) {
            let cellFrame = attrs.frame
            let textWidth = (categories[index] as NSString).size(
                withAttributes: [.font:UIFont.systemFont(ofSize: 18, weight: .semibold)]).width
            x = cellFrame.minX + (cellFrame.width - textWidth) / 2
            w = textWidth
        } else {
            return
        }
        
        indicatorView.isHidden = false
        indicatorLeading?.update(offset: x)
        indicatorWidth?.update(offset: w)
        
        let animations = {
            self.collectiovView.layoutIfNeeded()
            self.collectiovView.bringSubviewToFront(self.indicatorView)
        }
        if animated  {
            UIView.animate(withDuration: 0.25, delay: 0, options: [.curveEaseInOut], animations: animations, completion: nil)
        } else {
            animations()
        }
    }
}
