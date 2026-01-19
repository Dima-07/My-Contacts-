//
//  CoreDataManager.swift
//  MyContacts
//
//  Created by Дима Кондратенко on 19.01.2026.
//

import Foundation
import CoreData
import UIKit

final class CoreDataManager {
    
    static let shared = CoreDataManager()
    private init() {}
    
    // MARK: - Core Data Stack
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "MyContacts")
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
        return container
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Error saving context: \(error)")
            }
        }
    }
    
    // MARK: - CRUD Operations
    
    func createContact(name: String, phone: String) {
        let contact = Contact(context: context)
        contact.fullName = name
        contact.phoneNumber = phone
        contact.isFavorite = false
        
        saveContext()
    }
    
    func fetchContacts() -> [Contact] {
        let request: NSFetchRequest<Contact> = Contact.fetchRequest()
        
        let sortFavorite = NSSortDescriptor(key: "isFavorite", ascending: false)
        let sortName = NSSortDescriptor(key: "fullName", ascending: true)
        request.sortDescriptors = [sortFavorite, sortName]
        
        do {
            return try context.fetch(request)
        } catch {
            print("Error fetching contacts: \(error)")
            return []
        }
    }
    
    func delete(_ contact: Contact) {
        context.delete(contact)
        saveContext()
    }
    
    func toggleFavorite(_ contact: Contact) {
        contact.isFavorite.toggle()
        saveContext()
    }
}
