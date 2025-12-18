//
//  HoldingCell.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import UIKit

import UIKit

final class HoldingTableViewCell: UITableViewCell {
    
    static let reuseIdentifier = Strings.HoldingsTableView.holdingTableViewCell
    private let symbolLabel = UILabel()
    private let netQtyLabel = UILabel()
    private let ltpLabel = UILabel()
    private let pnlLabel = UILabel()
    
    private let t1BadgeLabel: UILabel = {
        let label = UILabel()
        label.text = Strings.HoldingsTableView.t1Holdings
        label.font = .systemFont(ofSize: 11, weight: .medium)
        label.textColor = .darkGray
        label.backgroundColor = UIColor.systemGray5
        label.layer.cornerRadius = 4
        label.clipsToBounds = true
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension HoldingTableViewCell {
    func setupUI() {
        symbolLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        symbolLabel.textColor = .label
        symbolLabel.numberOfLines = 0
        symbolLabel.lineBreakMode = .byWordWrapping
        
        netQtyLabel.font = .systemFont(ofSize: 13)
        netQtyLabel.textColor = .secondaryLabel
    
        ltpLabel.font = .systemFont(ofSize: 15, weight: .medium)
        ltpLabel.textColor = .label
        ltpLabel.textAlignment = .right
        ltpLabel.setContentHuggingPriority(.required, for: .horizontal)
        ltpLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        pnlLabel.font = .systemFont(ofSize: 14, weight: .semibold)
        pnlLabel.textAlignment = .right
        pnlLabel.setContentHuggingPriority(.required, for: .horizontal)
        pnlLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        
        contentView.addSubview(symbolLabel)
        contentView.addSubview(t1BadgeLabel)
        contentView.addSubview(netQtyLabel)
        contentView.addSubview(ltpLabel)
        contentView.addSubview(pnlLabel)
    }
}

private extension HoldingTableViewCell {
    
    func setupConstraints() {
        [symbolLabel, t1BadgeLabel, netQtyLabel, ltpLabel, pnlLabel]
            .forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        
        NSLayoutConstraint.activate([
            // Symbol
            symbolLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            symbolLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            symbolLabel.trailingAnchor.constraint(lessThanOrEqualTo: ltpLabel.leadingAnchor, constant: -8),

            // T1 badge
            t1BadgeLabel.leadingAnchor.constraint(equalTo: symbolLabel.trailingAnchor, constant: 8),
            t1BadgeLabel.centerYAnchor.constraint(equalTo: symbolLabel.centerYAnchor),
            t1BadgeLabel.heightAnchor.constraint(equalToConstant: 18),
            t1BadgeLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 70),

            // LTP (right-aligned, fixed)
            ltpLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            ltpLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            // Net Qty
            netQtyLabel.topAnchor.constraint(equalTo: symbolLabel.bottomAnchor, constant: 16),
            netQtyLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            netQtyLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),

            // P&L
            pnlLabel.centerYAnchor.constraint(equalTo: netQtyLabel.centerYAnchor),
            pnlLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
}


extension HoldingTableViewCell {
    
    func configure(with holding: UserHolding) {
        symbolLabel.text = holding.symbol
        netQtyLabel.text = "\(Strings.HoldingsCell.netQty) \(holding.quantity)"
        ltpLabel.text = "\(Strings.HoldingsCell.ltp)  \(holding.ltp.currencyString())"
        let pnlText = holding.pnl.currencyString()
        pnlLabel.text = "\(Strings.HoldingsCell.pnl) \(pnlText)"
        if holding.pnl >= 0 {
            pnlLabel.textColor = UIColor.systemGreen
        } else {
            pnlLabel.textColor = UIColor.systemRed
        }
        
        // Optional badge
        t1BadgeLabel.isHidden = !holding.t1Holding
    }
}
