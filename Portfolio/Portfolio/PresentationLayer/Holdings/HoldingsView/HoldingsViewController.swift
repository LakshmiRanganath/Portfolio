//
//  HoldingsViewController.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import UIKit

final class HoldingsViewController: ManagedStateViewController {
    
    private let tableView = UITableView()
    private let containerView = UIView()
    private let footerView = HoldingsFooterContainerView()
    private let viewModel: HoldingsViewModel
    
    init(viewModel: HoldingsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override var contentView: UIView {
        containerView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupStickyFooter()
        load()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        updateTableInsets()
    }

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        
        tableView.register(
            HoldingTableViewCell.self,
            forCellReuseIdentifier: HoldingTableViewCell.reuseIdentifier
        )
        
        containerView.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupStickyFooter() {
        footerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(footerView)

        configureFooterView()

        footerView.onStateChange = { [weak self] in
            self?.updateTableInsets()
        }

        NSLayoutConstraint.activate([
            footerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func configureFooterView() {
        footerView.configure(
            currentValue: viewModel.currentValue,
            investment: viewModel.totalInvestment,
            todaysPL: viewModel.todaysPNL,
            totalPL: viewModel.totalPNL,
            totalPLPercent: viewModel.pNLpercent
        )
    }
    
    private func updateTableInsets() {
        let height = footerView.systemLayoutSizeFitting(
            UIView.layoutFittingCompressedSize
        ).height

        tableView.contentInset.bottom = height
        tableView.verticalScrollIndicatorInsets.bottom = height
    }
    
    private func load() {
        render(state: .loading)
        
        Task {
            await viewModel.loadHoldings()
            
            await MainActor.run {
                self.handleState()
            }
        }
    }
    
    private func handleState() {
        guard isViewLoaded, view.window != nil else { return }
        switch viewModel.state {
        case .loading:
            render(state: .loading)
            
        case .success:
            render(state: .success)
            updateTableInsets()
            tableView.reloadData()
            configureFooterView()
            
        case .error(let message):
            render(state: .error(message))
            
        default:
            break
        }
    }
    
    
    
}

extension HoldingsViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        viewModel.holdings.count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(
            withIdentifier: HoldingTableViewCell.reuseIdentifier,
            for: indexPath
        ) as! HoldingTableViewCell
        
        cell.configure(with: viewModel.holdings[indexPath.row])
        return cell
    }
}


extension HoldingsViewController: UITableViewDelegate {
    
}

