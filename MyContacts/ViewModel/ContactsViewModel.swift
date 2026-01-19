//
//  ContactsViewModel.swift
//  MyContacts
//
//  Created by Дима Кондратенко on 19.01.2026.
//

import Foundation

final class ContactsViewModel {
    
    var contacts: [Contact] = []
    
    // MARK: - Bindings
    
    var onStateChanged: (() -> Void)?
    
    // MARK: - Methods
    
    func loadData() {
        contacts = CoreDataManager.shared.fetchContacts()
        onStateChanged?()
    }
    
    func addContact(name: String, phone: String) {
        CoreDataManager.shared.createContact(name: name, phone: phone)
        loadData()
    }
    
    func deleteContact(at index: Int) {
        let contact = contacts[index]
        CoreDataManager.shared.delete(contact)
        contacts.remove(at: index)
        onStateChanged?()
    }
    
    func toggleFavorite(at index: Int) {
        let contact = contacts[index]
        CoreDataManager.shared.toggleFavorite(contact)
        loadData()
    }
}
