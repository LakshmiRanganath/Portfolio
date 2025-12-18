//
//  ManagedStateViewController.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import UIKit

class ManagedStateViewController: UIViewController {

    // MARK: - Views managed centrally
    private let loadingView = LoadingView()
    private let errorView = ErrorView()

    // MARK: - Override point
    var contentView: UIView {
        fatalError("Subclasses must provide contentView")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupManagedViews()
    }

    // MARK: - Setup
    private func setupManagedViews() {
        view.backgroundColor = .systemBackground

        // Content view
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(contentView)

        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: view.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        // Loading & Error overlays
        [loadingView, errorView].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.isHidden = true
            view.addSubview($0)

            NSLayoutConstraint.activate([
                $0.topAnchor.constraint(equalTo: view.topAnchor),
                $0.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                $0.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                $0.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])
        }
    }

    // MARK: - Public render API
    func render(state: ViewState) {
        switch state {

        case .idle:
            show(content: false, loading: false, error: false)

        case .loading:
            show(content: false, loading: true, error: false)

        case .success:
            show(content: true, loading: false, error: false)

        case .error(let message):
            show(content: false, loading: false, error: true)
            errorView.configure(message: message)
        }
    }

    // MARK: - Helper
    private func show(content: Bool, loading: Bool, error: Bool) {
        contentView.isHidden = !content
        loadingView.isHidden = !loading
        errorView.isHidden = !error
    }

    // MARK: - Retry hook
    func onRetry() {
        // Subclasses override if needed
    }

    // MARK: - Wiring retry
    private func wireRetry() {
        errorView.onRetry = { [weak self] in
            self?.onRetry()
        }
    }
}
