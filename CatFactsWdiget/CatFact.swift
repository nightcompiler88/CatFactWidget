//
//  CatFact.swift
//  CatFactsWdiget
//
//  Created by MrK on 13/12/2026.
//

import Foundation

struct CatFact: Identifiable, Hashable {
    let id = UUID()
    
    let text: String
    
    static let sampleFacts: [CatFact] = [
        CatFact(text: "Pete the cat is cool."),
        CatFact(text: "A group of cats is called a clowder."),
        CatFact(text: "The oldest known pet cat was found in a 9,500-year-old grave."),
        CatFact(text: "Cats have five toes on their paws, but only four on their back paws"),
        CatFact(text: "House cats can run up to 30 miles per hour.")
    ]
}
