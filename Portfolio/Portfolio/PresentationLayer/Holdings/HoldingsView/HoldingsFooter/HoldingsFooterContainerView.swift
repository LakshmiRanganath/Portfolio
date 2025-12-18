//
//  HoldingsFooterContainerView.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import UIKit

final class HoldingsFooterContainerView: UIView {
    enum State {
        case expanded
        case collapsed
    }
    
    private(set) var state: State = .expanded
    
    private let stackView = UIStackView()
    private let expandedView = HoldingsFooterExpandedView()
    private let collapsedView = HoldingsFooterCollapsedView()
    
    var onStateChange: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupLayout()
        setupTapForwarding()
        updateUI(animated: false)
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
}


private extension HoldingsFooterContainerView {
    func setupUI() {
        backgroundColor = .systemBackground
        
        stackView.axis = .vertical
        stackView.spacing = 0
        
        addSubview(stackView)
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        stackView.addArrangedSubview(expandedView)
        stackView.addArrangedSubview(collapsedView)
    }
    
    func setupLayout() {
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
}

private extension HoldingsFooterContainerView {
    func toggle() {
        state = (state == .expanded) ? .collapsed : .expanded
        updateUI(animated: true)
        onStateChange?()
    }
    
    func updateUI(animated: Bool) {
        let updates = {
            self.expandedView.isHidden = self.state != .expanded
            self.collapsedView.isHidden = self.state != .collapsed
        }

        if animated {
            UIView.animate(withDuration: 0.25, animations: updates)
        } else {
            updates()
        }
    }
    
    private func setupTapForwarding() {
        let toggleAction = { [weak self] in
            guard let self else { return }
            self.toggle()
        }

        collapsedView.onTotalPLTap(toggleAction)
        expandedView.onTotalPLTap(toggleAction)
    }
}

extension HoldingsFooterContainerView {
    func configure(
        currentValue: Double,
        investment: Double,
        todaysPL: Double,
        totalPL: Double,
        totalPLPercent: Double
    ) {
        collapsedView.configure(currentValue: currentValue,
                                investment: investment,
                                todaysPL: todaysPL,
                                totalPL: totalPL,
                                totalPLPercent: totalPLPercent)
        expandedView.configure(
            currentValue: currentValue,
            investment: investment,
            todaysPL: todaysPL,
            totalPL: totalPL,
            totalPLPercent: totalPLPercent
        )
    }
}



