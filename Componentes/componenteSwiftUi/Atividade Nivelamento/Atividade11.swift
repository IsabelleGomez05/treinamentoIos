//
//  Atividade11.swift
//  componenteSwiftUi
//
//  Created by isagomez on 24/04/26.
//

import SwiftUI

struct PerguntaQuiz {
    let enunciado: String
    let opcoes: [String]
    let indiceCorreto: Int
}

struct TemaQuiz {
    let nome: String
    let perguntas: [PerguntaQuiz]
}

struct Atividade11: View {

    @State private var temaSelecionado: TemaQuiz?
    @State private var indicePerguntaAtual = 0
    @State private var opcaoSelecionada: Int?
    @State private var respostaConfirmada = false
    @State private var acertouPerguntaAtual = false
    @State private var totalAcertos = 0

    private let temas: [TemaQuiz] = [
        TemaQuiz(
            nome: "SwiftUI",
            perguntas: [
                PerguntaQuiz(
                    enunciado: "Qual estrutura cria uma tela no SwiftUI?",
                    opcoes: ["struct + View", "class + UIViewController", "enum + Codable", "protocol + NSObject"],
                    indiceCorreto: 0
                ),
                PerguntaQuiz(
                    enunciado: "Qual property wrapper cria estado local na View?",
                    opcoes: ["@Binding", "@State", "@Environment", "@ObservedObject"],
                    indiceCorreto: 1
                ),
                PerguntaQuiz(
                    enunciado: "Qual container organiza elementos na vertical?",
                    opcoes: ["HStack", "ZStack", "VStack", "Group"],
                    indiceCorreto: 2
                ),
                PerguntaQuiz(
                    enunciado: "Qual componente exibe uma lista rolável de itens?",
                    opcoes: ["List", "Text", "Image", "Spacer"],
                    indiceCorreto: 0
                ),
                PerguntaQuiz(
                    enunciado: "Para repetir visualmente um conjunto de dados no SwiftUI usamos:",
                    opcoes: ["switch", "ForEach", "guard", "while"],
                    indiceCorreto: 1
                )
            ]
        ),
        TemaQuiz(
            nome: "iOS Geral",
            perguntas: [
                PerguntaQuiz(
                    enunciado: "Linguagem principal para desenvolvimento iOS atualmente:",
                    opcoes: ["Java", "Kotlin", "Swift", "Python"],
                    indiceCorreto: 2
                ),
                PerguntaQuiz(
                    enunciado: "IDE oficial para apps iOS:",
                    opcoes: ["Android Studio", "Visual Studio", "Xcode", "IntelliJ"],
                    indiceCorreto: 2
                ),
                PerguntaQuiz(
                    enunciado: "Qual framework declarativo da Apple para UI?",
                    opcoes: ["UIKit", "SwiftUI", "CoreData", "Combine"],
                    indiceCorreto: 1
                ),
                PerguntaQuiz(
                    enunciado: "Formato comum de envio de dados para APIs REST:",
                    opcoes: ["XML", "CSV", "YAML", "JSON"],
                    indiceCorreto: 3
                ),
                PerguntaQuiz(
                    enunciado: "Qual versão de controle é mais usada em projetos iOS?",
                    opcoes: ["SVN", "Mercurial", "Git", "Perforce"],
                    indiceCorreto: 2
                )
            ]
        )
    ]

    private var perguntaAtual: PerguntaQuiz? {
        guard let temaSelecionado else { return nil }
        return temaSelecionado.perguntas[indicePerguntaAtual]
    }

    var body: some View {
        VStack(spacing: 20) {
            if temaSelecionado == nil {
                Text("Escolha um tema")
                    .font(.title2.bold())

                ForEach(temas.indices, id: \.self) { indice in
                    Button(temas[indice].nome) {
                        iniciarQuiz(com: temas[indice])
                    }
                    .buttonStyle(.borderedProminent)
                    .frame(maxWidth: .infinity)
                }
            } else if let perguntaAtual {
                Text("Pergunta \(indicePerguntaAtual + 1) de 5")
                    .font(.headline)

                Text(perguntaAtual.enunciado)
                    .font(.title3)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)

                VStack(spacing: 10) {
                    ForEach(perguntaAtual.opcoes.indices, id: \.self) { indice in
                        Button {
                            if !respostaConfirmada {
                                opcaoSelecionada = indice
                            }
                        } label: {
                            HStack {
                                Text("\(indice + 1). \(perguntaAtual.opcoes[indice])")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding()
                            .background(corDaOpcao(indice: indice, pergunta: perguntaAtual))
                            .foregroundColor(.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                }

                if respostaConfirmada {
                    Text(acertouPerguntaAtual ? "Correto!" : "Errado!")
                        .font(.headline)
                        .foregroundColor(acertouPerguntaAtual ? .green : .red)

                    if indicePerguntaAtual < 4 {
                        Button("Próxima pergunta") {
                            proximaPergunta()
                        }
                        .buttonStyle(.borderedProminent)
                    } else {
                        VStack(spacing: 8) {
                            Text("Fim do quiz")
                                .font(.title3.bold())
                            Text("Você acertou \(totalAcertos) de 5")
                                .font(.headline)
                        }

                        Button("Escolher outro tema") {
                            reiniciarTudo()
                        }
                        .buttonStyle(.bordered)
                    }
                } else {
                    Button("Confirmar resposta") {
                        confirmarResposta(pergunta: perguntaAtual)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(opcaoSelecionada == nil)
                }
            }
        }
        .padding()
    }

    private func iniciarQuiz(com tema: TemaQuiz) {
        temaSelecionado = tema
        indicePerguntaAtual = 0
        opcaoSelecionada = nil
        respostaConfirmada = false
        acertouPerguntaAtual = false
        totalAcertos = 0
    }

    private func confirmarResposta(pergunta: PerguntaQuiz) {
        guard let opcaoSelecionada else { return }
        respostaConfirmada = true
        acertouPerguntaAtual = opcaoSelecionada == pergunta.indiceCorreto

        if acertouPerguntaAtual {
            totalAcertos += 1
        }
    }

    private func proximaPergunta() {
        indicePerguntaAtual += 1
        opcaoSelecionada = nil
        respostaConfirmada = false
        acertouPerguntaAtual = false
    }

    private func reiniciarTudo() {
        temaSelecionado = nil
        indicePerguntaAtual = 0
        opcaoSelecionada = nil
        respostaConfirmada = false
        acertouPerguntaAtual = false
        totalAcertos = 0
    }

    private func corDaOpcao(indice: Int, pergunta: PerguntaQuiz) -> Color {
        guard let opcaoSelecionada else {
            return Color.gray.opacity(0.15)
        }

        if !respostaConfirmada {
            return indice == opcaoSelecionada ? Color.blue.opacity(0.25) : Color.gray.opacity(0.15)
        }

        if indice == pergunta.indiceCorreto {
            return Color.green.opacity(0.25)
        }

        if indice == opcaoSelecionada {
            return Color.red.opacity(0.25)
        }

        return Color.gray.opacity(0.15)
    }
}

#Preview {
    Atividade11()
}
