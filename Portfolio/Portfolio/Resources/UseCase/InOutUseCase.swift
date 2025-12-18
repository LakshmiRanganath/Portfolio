//
//  InOutUseCase.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


protocol InOutUseCase {
    associatedtype Input
    associatedtype Output

    func execute(_ input: Input) async throws -> Output
}
