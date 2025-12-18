//
//  Mapper.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


protocol Mapper: Sendable {
    associatedtype Input
    associatedtype Output

    func map(_ input: Input) -> Output
}
