//
//  ContentView.swift
//  ScrambledWords
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct ContentView: View {
    @State private var letters: [Letter] = [
        Letter(id: 0, text: "O"),
        Letter(id: 1, text: "R"),
        Letter(id: 2, text: "A"),
        Letter(id: 3, text: "N"),
        Letter(id: 4, text: "G"),
        Letter(id: 5, text: "E")
    ]
    @State private var guessedLetters: [Letter] = []
    @State private var score: Int = 0
    
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.background
                    .ignoresSafeArea()
                VStack {
                    VStack {
                        Spacer()
                        Image("orange")
                            .resizable()
                            .frame(width: 100, height: 100)
                        Spacer()
                        HStack {
                            ForEach(Array(guessedLetters.enumerated()), id: \.1) { index, guessedLetter in
                                VStack {
                                    LetterView(letter: guessedLetter)
                                        .onTapGesture {
                                            guessedLetters.remove(at: index)
                                            letters[guessedLetter.id].text = guessedLetter.text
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
                    Text("Score: 0")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.top)
                    
                    HStack {
                        ForEach(Array(letters.enumerated()), id: \.1) { index, letter in
                            LetterView(letter: letter)
                                .onTapGesture {
                                    if !letter.text.isEmpty {
                                        guessedLetters.append(letter)
                                        letters[index].text = ""
                                    }
                                   
                                }
                        }
                        
                    }
                    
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
