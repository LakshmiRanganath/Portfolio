//
//  PortfolioViewController.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import UIKit

final class PortfolioViewController: UIViewController {
    
    private let segmentedControl =
    UISegmentedControl(items: [Strings.Navigation.positions, Strings.Navigation.holdings])
    
    private let pageViewController =
    UIPageViewController(
        transitionStyle: .scroll,
        navigationOrientation: .horizontal
    )
    
    private let pages: [UIViewController] = [
        PositionsViewController(),
        HoldingsViewController(viewModel: HoldingsViewModel())
    ]
    
    private var currentIndex = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureNavigationBar()
        setupUI()
        setupPageVC()
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        .lightContent
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "Portfolio"
        
        segmentedControl.selectedSegmentIndex = currentIndex
        segmentedControl.addTarget(
            self,
            action: #selector(segmentChanged),
            for: .valueChanged
        )
        
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(segmentedControl)
        
        NSLayoutConstraint.activate([
            segmentedControl.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 8
            ),
            segmentedControl.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 16
            ),
            segmentedControl.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -16
            )
        ])
    }
    
    private func setupPageVC() {
        addChild(pageViewController)
        pageViewController.view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pageViewController.view)
        
        NSLayoutConstraint.activate([
            pageViewController.view.topAnchor.constraint(
                equalTo: segmentedControl.bottomAnchor,
                constant: 8
            ),
            pageViewController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            pageViewController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            pageViewController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        pageViewController.dataSource = self
        pageViewController.delegate = self
        
        pageViewController.setViewControllers(
            [pages[currentIndex]],
            direction: .forward,
            animated: false
        )
        
        pageViewController.didMove(toParent: self)
    }
    
    @objc private func segmentChanged() {
        let index = segmentedControl.selectedSegmentIndex
        let direction: UIPageViewController.NavigationDirection =
        index > currentIndex ? .forward : .reverse
        
        pageViewController.setViewControllers(
            [pages[index]],
            direction: direction,
            animated: true
        )
        
        currentIndex = index
    }
    
    private func configureNavigationBar() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(red: 15/255, green: 45/255, blue: 85/255, alpha: 1)
        appearance.shadowColor = nil
        
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 17, weight: .semibold)
        ]

        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance

        navigationController?.navigationBar.tintColor = .white
        
        navigationItem.title = Strings.Navigation.portfolio

        navigationItem.leftBarButtonItem = makeBarButton(systemImage: "person.circle", action: #selector(profileTapped))

        navigationItem.rightBarButtonItems = [
            makeBarButton(systemImage: "arrow.up.arrow.down", action: #selector(sortTapped)),
            makeBarButton(systemImage: "magnifyingglass", action: #selector(searchTapped))
        ]

    }
    
    private func makeBarButton(systemImage: String, action: Selector) -> UIBarButtonItem {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: systemImage), for: .normal)
        button.tintColor = .white
        button.addTarget(self, action: action, for: .touchUpInside)
        return UIBarButtonItem(customView: button)
    }

    
    @objc private func profileTapped() {
        print("Profile tapped")
    }
    
    @objc private func sortTapped() {
        print("Sort tapped")
    }
    
    @objc private func searchTapped() {
        print("Search tapped")
    }

}

extension PortfolioViewController: UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    
    func pageViewController(_ pageViewController: UIPageViewController,
                            viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let index = pages.firstIndex(of: viewController),
              index > 0 else { return nil }
        return pages[index - 1]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController,
                            viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let index = pages.firstIndex(of: viewController),
              index < pages.count - 1 else { return nil }
        return pages[index + 1]
    }
    
    func pageViewController(_ pageViewController: UIPageViewController,
                            didFinishAnimating finished: Bool,
                            previousViewControllers: [UIViewController],
                            transitionCompleted completed: Bool) {
        guard completed,
              let vc = pageViewController.viewControllers?.first,
              let index = pages.firstIndex(of: vc) else { return }
        
        currentIndex = index
        segmentedControl.selectedSegmentIndex = index
    }
}
