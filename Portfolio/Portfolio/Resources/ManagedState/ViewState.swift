//
//  ViewState.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


enum ViewState: Equatable {
    case idle
    case loading
    case success
    case error(String)
}
