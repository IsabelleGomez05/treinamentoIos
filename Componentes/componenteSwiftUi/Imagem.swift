//
//  Imagem.swift
//  componenteSwiftUi
//
//  Created by isagomez on 15/04/26.
//

import SwiftUI

struct Imagem: View {
    var body: some View {
        
        Image("foot")
            .resizable()
            .frame(width: 200, height: 200)
    }
}

#Preview {
    Imagem()
}
