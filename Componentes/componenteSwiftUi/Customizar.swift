//
//  Customizar.swift
//  componenteSwiftUi
//
//  Created by isagomez on 15/04/26.
//

import SwiftUI

struct Customizar: View {
    var body: some View {
        
        Rectangle()
            //.foregroundColor(Color(red: 0.1, green: 0.2, blue: 0.3))
            .fill(Color(red: 32/255, green: 102/255, blue: 255/255))
            .frame(width: 100, height: 100)
    }
}

#Preview {
    Customizar()
}
