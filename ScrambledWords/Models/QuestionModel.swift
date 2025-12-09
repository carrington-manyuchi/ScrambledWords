//
//  QuestionModel.swift
//  ScrambledWords
//
//  Created by Manyuchi, Carrington C on 2025/12/09.
//

import Foundation

struct Question {
    let image: String
    var scrambledLetters: [Letter]
    let answer: String
}

//MARK: - Generate Questions
extension Question {
    static func generateQuestions() -> [Question] {
        return [
            Question(image: "orange", scrambledLetters: [
                Letter(id: 0, text: "A"),
                Letter(id: 1, text: "O"),
                Letter(id: 2, text: "E"),
                Letter(id: 3, text: "R"),
                Letter(id: 4, text: "N"),
                Letter(id: 5, text: "G")
            ], answer: "ORANGE"),
            
            Question(image: "banana", scrambledLetters: [
                Letter(id: 0, text: "A"),
                Letter(id: 1, text: "B"),
                Letter(id: 2, text: "A"),
                Letter(id: 3, text: "A"),
                Letter(id: 4, text: "N"),
                Letter(id: 5, text: "N")
            ], answer: "BANANA"),
            
            Question(image: "apple", scrambledLetters: [
                Letter(id: 0, text: "P"),
                Letter(id: 1, text: "L"),
                Letter(id: 2, text: "A"),
                Letter(id: 3, text: "P"),
                Letter(id: 4, text: "E")
            ], answer: "APPLE")
        ]
    }
}
