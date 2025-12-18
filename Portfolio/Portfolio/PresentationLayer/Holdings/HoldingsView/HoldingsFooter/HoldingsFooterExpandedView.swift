//
//  HoldingsFooterExpandedView.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import UIKit

final class HoldingsFooterExpandedView: UIView {
    private let containerView = UIView()
    private let stackView = UIStackView()

    private let currentValueRow = FooterRowView()
    private let investmentRow = FooterRowView()
    private let todaysPLRow = FooterRowView()

    private let separator = UIView()

    private let totalPLRow = FooterPLRowView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }
}

private extension HoldingsFooterExpandedView {
    func setupUI() {
        backgroundColor = .clear

        containerView.backgroundColor = .gray.withAlphaComponent(0.2)
        containerView.layer.cornerRadius = 16
        containerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        containerView.layer.borderColor = UIColor.separator.cgColor
        containerView.layer.borderWidth = 0.5

        stackView.axis = .vertical
        stackView.spacing = 20

        separator.backgroundColor = .separator
    }
}

private extension HoldingsFooterExpandedView {
    func setupLayout() {
        containerView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        separator.translatesAutoresizingMaskIntoConstraints = false

        addSubview(containerView)
        containerView.addSubview(stackView)

        stackView.addArrangedSubview(currentValueRow)
        stackView.addArrangedSubview(investmentRow)
        stackView.addArrangedSubview(todaysPLRow)
        stackView.addArrangedSubview(separator)
        stackView.addArrangedSubview(totalPLRow)

        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: topAnchor),
            containerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomAnchor),

            stackView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),

            separator.heightAnchor.constraint(equalToConstant: 1)
        ])
        
        let bottomSpacer = UIView()
        bottomSpacer.translatesAutoresizingMaskIntoConstraints = false
        bottomSpacer.heightAnchor.constraint(equalToConstant: 30).isActive = true

        stackView.addArrangedSubview(bottomSpacer)
    }
}


extension HoldingsFooterExpandedView {
    func configure(
        currentValue: Double,
        investment: Double,
        todaysPL: Double,
        totalPL: Double,
        totalPLPercent: Double
    ) {
        currentValueRow.configure(
            title: Strings.HoldingsFooter.currentValue,
            value: currentValue.currencyString(),
            valueColor: .label
        )

        investmentRow.configure(
            title: Strings.HoldingsFooter.totalInvestment,
            value: investment.currencyString(),
            valueColor: .label
        )

        todaysPLRow.configure(
            title: Strings.HoldingsFooter.todaysPL,
            value: todaysPL.currencyString(),
            valueColor: todaysPL >= 0 ? .systemGreen : .systemRed
        )

        totalPLRow.configure(
            title: Strings.HoldingsFooter.profitAndLoss,
            value: "\(totalPL.currencyString()) (\(totalPLPercent.format())%)",
            isPositive: totalPL >= 0,
            chevronImg: "chevron.down"
        )
    }
}

extension HoldingsFooterExpandedView {
    func onTotalPLTap(_ action: @escaping () -> Void) {
        totalPLRow.onTap = action
    }
}


