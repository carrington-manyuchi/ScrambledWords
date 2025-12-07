//
//  ContentView.swift
//  ScrambledWords
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct ContentView: View {
    @State private var letters: [String] = ["O", "R", "A", "N", "G", "E"]
    @State private var guessedLetters: [String] = []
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
                            ForEach(guessedLetters, id: \.self) { guessedLetter in
                                VStack {
                                    LetterView(character: "\(guessedLetter)")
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
                        ForEach(letters, id: \.self) { letter in
                            LetterView(character: "\(letter)")
                                .onTapGesture {
                                    guessedLetters.append(letter)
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
    let character: String
    
    var body: some View {
        Text(character)
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: 30, height: 30)
            .background(.white.opacity(0.4))
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}
