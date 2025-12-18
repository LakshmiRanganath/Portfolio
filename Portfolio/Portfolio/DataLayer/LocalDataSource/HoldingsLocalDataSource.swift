//
//  HoldingsLocalDataSource.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


import CoreData

final class HoldingsLocalDataSource {
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
    }

    func fetchHoldings() throws -> [UserHoldingCD] {
        let request: NSFetchRequest<UserHoldingCD> = UserHoldingCD.fetchRequest()

        let entities = try context.fetch(request)
        return entities
    }
    
    func syncHoldings(_ holdings: [UserHoldingDTO]) throws {
        let existingHoldings = try fetchHoldings()

        // Map existing holdings by symbol
        var existingBySymbol = [String: UserHoldingCD]()

        existingHoldings.forEach {
            if let symbol = $0.symbol {
                existingBySymbol[symbol] = $0
            }
        }


        // Insert or Update
        for holding in holdings {
            let holdingCD = existingBySymbol[holding.symbol] ?? UserHoldingCD(context: context)
            edit(holding: holding, holdingCD: holdingCD)

            existingBySymbol.removeValue(forKey: holding.symbol)
        }

        // Delete holdings missing from server
        for deletedHolding in existingBySymbol.values {
            context.delete(deletedHolding)
            save()
        }
    }
    
    func add(holding: UserHoldingDTO) {
        let holdingCD = UserHoldingCD(context: context)
        edit(holding: holding, holdingCD: holdingCD)
    }
    
    func edit(holding: UserHoldingDTO, holdingCD: UserHoldingCD) {
        holdingCD.apply(holding: holding)
        save()
    }
    
    func save() {
        do {
            try context.save()
        } catch {
            print("Save failed")
        }
    }
    
    func deleteItem(holdingCD: UserHoldingCD) {
        context.delete(holdingCD)
        save()
    }

    func clear() {
        let request: NSFetchRequest<UserHoldingCD> = UserHoldingCD.fetchRequest()
        let objects = try? context.fetch(request)
        objects?.forEach { context.delete($0) }
        save()
    }
}
