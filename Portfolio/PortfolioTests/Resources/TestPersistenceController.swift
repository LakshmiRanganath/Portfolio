//
//  TestPersistenceController.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


internal import CoreData

final class TestPersistenceController {
    
    static let shared = TestPersistenceController()
    
    let container: NSPersistentContainer
    
    init() {
        container = NSPersistentContainer(name: "Portfolio") // <-- MUST match your .xcdatamodeld
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        description.shouldAddStoreAsynchronously = false
        
        container.persistentStoreDescriptions = [description]
        
        container.loadPersistentStores { _, error in
            if let error {
                fatalError("Failed to load store: \(error)")
            }
        }
    }
}
