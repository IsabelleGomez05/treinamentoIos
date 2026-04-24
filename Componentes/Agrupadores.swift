//
//  Agrupadores.swift
//  componenteSwiftUi
//
//  Created by isagomez on 15/04/26.
//

import SwiftUI

// Estrutura de uma estrela
struct StarShape: Shape {
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outerRadius = min(rect.width, rect.height) / 2
        let innerRadius = outerRadius / 2.5
        let points = 5
        let angleStep = .pi / CGFloat(points)
        
        var path = Path()
        
        for i in 0..<(2 * points) {
            let angle = CGFloat(i) * angleStep - .pi / 2
            let radius = i % 2 == 0 ? outerRadius : innerRadius
            let point = CGPoint(
                x: center.x + radius * cos(angle),
                y: center.y + radius * sin(angle)
            )
            
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        
        path.closeSubpath()
        return path
    }
}

struct Agrupadores: View {
    var body: some View {
        //VStack -. agrupamento vertical
        //HStack -. agrupamento horizontal
        //VStack -. agrupamento via camadas
        
//        ZStack {
//            Text("Hello, World1 !")
//            Text("Hello, World2 !")
//            Text("Hello, World3 !")
//            Text("Hello, World4 !")
//            Text("Hello, World5 !")
//        }
        
        ZStack {
            //propriedade do grupo
            Color.green
            
            Rectangle()
                .fill(Color.gray)
                .frame(width: 350, height: 350)
            
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.red)
                .frame(width: 300, height: 300)
            
            Capsule()
                .fill(Color.blue)
                .frame(width: 250, height: 200)
            
            Ellipse()
                .fill(Color.yellow)
                .frame(width: 200, height: 200)
            
            Circle()
                .fill(Color.pink)
                .frame(width: 100, height: 100)
            
            StarShape()
                .fill(Color.green)
                .frame(width: 100, height: 100)
                
                
        }
       
    }
}

#Preview {
    Agrupadores()
}
