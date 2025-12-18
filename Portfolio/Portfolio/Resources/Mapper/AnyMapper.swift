//
//  AnyMapper.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


final class AnyMapper<Input, Output>: Mapper {

    private let _map: (Input) -> Output

    init<M: Mapper>(_ mapper: M)
    where M.Input == Input, M.Output == Output {
        self._map = mapper.map
    }

    func map(_ input: Input) -> Output {
        _map(input)
    }
}
