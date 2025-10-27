//
//  FeaturedCell.swift
//  NewsApp
//
//  Created by Анатолий Чириков on 08.10.2025.
//

import UIKit
import SnapKit

final class FeaturedCell: UICollectionViewCell {
    static let resuID = "FeaturedCell"

    // UI
    private let imageView = UIImageView()
    private let overlayView = UIView()
    private let categoryLabel = TagLabel()
    private let timeLabel = UILabel()
    private let titleLabel = UILabel()
    private let actionsStack = UIStackView()
    private let bookmarkButton = UIButton(type: .system)
    private let shareButton = UIButton(type: .system)

    // Loading
    private var imageTask: URLSessionDataTask?
    private var currentImageURL: URL?

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        currentImageURL = nil
        imageView.image = nil
        titleLabel.text = nil
        timeLabel.text = nil
        categoryLabel.text = nil
        bookmarkButton.setImage(UIImage(systemName: "bookmark"), for: .normal)
    }

    private func setupUI() {
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 16
        contentView.layer.masksToBounds = true

        // Image
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true

        // Overlay (градиент снизу)
        overlayView.isUserInteractionEnabled = false
        let gradient = CAGradientLayer()
        gradient.colors = [
            UIColor.black.withAlphaComponent(0.0).cgColor,
            UIColor.black.withAlphaComponent(0.6).cgColor,
            UIColor.black.withAlphaComponent(0.95).cgColor
        ]
        gradient.locations = [0.0, 0.55, 1.0]
        overlayView.layer.addSublayer(gradient)

        // Category badge
        categoryLabel.textColor = .white
        categoryLabel.backgroundColor = UIColor.white.withAlphaComponent(0.18)
        categoryLabel.font = .systemFont(ofSize: 12, weight: .semibold)
        categoryLabel.layer.cornerRadius = 10
        categoryLabel.layer.masksToBounds = true
        categoryLabel.contentInsests = .init(top: 4, left: 8, bottom: 4, right: 8)

        // Time label
        timeLabel.textColor = .white.withAlphaComponent(0.9)
        timeLabel.font = .systemFont(ofSize: 12, weight: .regular)
        timeLabel.setContentCompressionResistancePriority(.required, for: .horizontal)

        // Title
        titleLabel.textColor = .white
        titleLabel.font = .boldSystemFont(ofSize: 22)
        titleLabel.numberOfLines = 3

        // Actions
        actionsStack.axis = .horizontal
        actionsStack.spacing = 12

        bookmarkButton.tintColor = .white
        bookmarkButton.setImage(UIImage(systemName: "bookmark"), for: .normal)

        shareButton.tintColor = .white
        shareButton.setImage(UIImage(systemName: "square.and.arrow.up"), for: .normal)

        actionsStack.addArrangedSubview(bookmarkButton)
        actionsStack.addArrangedSubview(shareButton)

        contentView.addSubview(imageView)
        contentView.addSubview(overlayView)
        contentView.addSubview(categoryLabel)
        contentView.addSubview(timeLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(actionsStack)

        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        overlayView.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.top.equalToSuperview().offset(80) // верхняя часть без затемнения
        }

        categoryLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(12)
            make.left.equalToSuperview().offset(12)
        }

        timeLabel.snp.makeConstraints { make in
            make.centerY.equalTo(categoryLabel)
            make.right.equalToSuperview().inset(12)
            make.left.greaterThanOrEqualTo(categoryLabel.snp.right).offset(8)
        }

        titleLabel.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(16)
            make.right.equalToSuperview().inset(16)
            make.bottom.equalToSuperview().inset(56)
        }

        actionsStack.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(12)
            make.bottom.equalToSuperview().inset(12)
            make.height.equalTo(36)
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        overlayView.layer.sublayers?.first?.frame = overlayView.bounds
    }

    // MARK: - Configure

    func configure(with item: NewsItem, category: String? = nil, imageURL: URL? = nil) {
        titleLabel.text = item.title
        categoryLabel.text = (category?.isEmpty == false) ? category?.uppercased() : nil
        timeLabel.text = item.publishedAt.relativeTimeString()

        // Load image if provided
        if let url = imageURL {
            setImage(url: url)
        } else {
            imageView.image = UIImage(systemName: "photo") // плейсхолдер
        }
    }

    private func setImage(url: URL) {
        imageTask?.cancel()
        currentImageURL = url
        imageView.image = nil

        imageTask = ImageLoader.shared.load(url) { [weak self] img, fromURL in
            guard let self = self, self.currentImageURL == fromURL else { return }
            self.imageView.image = img ?? UIImage(systemName: "photo")
        }
    }
}
