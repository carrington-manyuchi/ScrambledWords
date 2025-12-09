//
//  ContentView.swift
//  ScrambledWords
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct ContentView: View {
    @State private var guessedLetters: [Letter] = []
    @State private var showSuccess = false
    @State private var showFailure: Bool = false
    @State private var score: Int = 0
    @State private  var currentQuestionIndex: Int = 1
    
    @State private var questions: [Question] = [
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
    
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.background
                    .ignoresSafeArea()
                VStack {
                    VStack {
                        Spacer()
                        Image(questions[currentQuestionIndex].image)
                            .resizable()
                            .frame(width: 100, height: 100)
                        Spacer()
                        HStack {
                            ForEach(guessedLetters) { guessedLetter in
                                VStack {
                                    LetterView(letter: guessedLetter)
                                        .onTapGesture {
                                            if let index = guessedLetters.firstIndex(of: guessedLetter) {
                                                guessedLetters.remove(at: index)
                                                questions[currentQuestionIndex].scrambledLetters[guessedLetter.id].text = guessedLetter.text
                                            }
                                        }
                                    Rectangle()
                                        .fill(.white)
                                        .frame(width: 25, height: 2)
                                }
                            }
                        }
                        .padding(.bottom, 50)
                    }
                    .frame(width: geometry.size.width * 0.9, height: geometry.size.width * 0.9)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.border, lineWidth: 2)
                    }
                    Text("Score: \(score)")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.top)
                    
                    HStack {
                        ForEach(Array(questions[currentQuestionIndex].scrambledLetters.enumerated()), id: \.1) { index, letter in
                            LetterView(letter: letter)
                                .onTapGesture {
                                    if !letter.text.isEmpty {
                                        guessedLetters.append(letter)
                                        questions[currentQuestionIndex].scrambledLetters[index].text = ""
                                        if guessedLetters.count == questions[currentQuestionIndex].scrambledLetters.count {
                                            let guessedAnswer = guessedLetters.map { $0.text }.joined()
                                            if guessedAnswer == questions[currentQuestionIndex].answer {
                                                showSuccess = true
                                                score += 1
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                                    showSuccess = false
                                                    if currentQuestionIndex == questions.count - 1 {
                                                        currentQuestionIndex = 0
                                                    } else {
                                                        currentQuestionIndex += 1
                                                    }
                                                }
                                            } else {
                                                showFailure = true
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                                    showFailure = false
                                                    if currentQuestionIndex == questions.count - 1 {
                                                        currentQuestionIndex = 0
                                                    } else {
                                                        currentQuestionIndex += 1
                                                    }
                                                }
                                            }
                                            guessedLetters.removeAll()
                                        }
                                    }
                                }
                        }
                    }
                }
                if showSuccess {
                    VStack {
                        Image("tick")
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.black.opacity(0.3))
                }
                if showFailure {
                    VStack {
                        Image("cross")
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.black.opacity(0.3))
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

struct LetterView: View {
    let letter: Letter
    
    var body: some View {
        Text(letter.text)
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: 30, height: 30)
            .background(.white.opacity(0.4))
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}
