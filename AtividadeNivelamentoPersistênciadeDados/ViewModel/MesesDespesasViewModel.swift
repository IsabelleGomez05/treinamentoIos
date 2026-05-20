//
//  MesesDespesasViewModel.swift
//  AtividadeNivelamentoPersistênciadeDados
//
//  Created by isagomez on 20/05/26.
//

import Foundation
import SwiftUI
import Combine


class MesesDespesasViewModel: ObservableObject {
    
    @Published var meses: [String] = []
    
    init() {
        meses.append("Janeiro")
        meses.append("Fevereiro")
        meses.append("Março")
        meses.append("Abril")
        meses.append("Maio")
        meses.append("Junho")
        meses.append("Julho")
        meses.append("Agosto")
        meses.append("Setembro")
        meses.append("Outubro")
        meses.append("Novembro")
        meses.append("Dezembro")
    }
}

