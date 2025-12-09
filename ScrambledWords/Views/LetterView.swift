//
//  LetterView.swift
//  ScrambledWords
//
//  Created by Manyuchi, Carrington C on 2025/12/09.
//

import SwiftUI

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
