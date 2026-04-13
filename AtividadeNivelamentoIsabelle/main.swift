//
//  main.swift
//  AtividadeNivelamentoIsabelle
//
//  Created by isagomez on 13/04/26.
//

import Foundation

// MARK: - Protocolo e Modelo

protocol Entidade {
    var id: Int { get }
    var nome: String { get set }
}

struct Pessoa: Entidade {
    var id: Int
    var nome: String
    var idade: String
    var telefone: String
    var email: String
}

// MARK: - Struct de Ações (CRUD)

struct Acoes<T: Entidade> {

    private var vetor: [T] = []
    private var proximoId: Int = 1

    // Gera um ID único e incrementa o contador
    mutating func gerarId() -> Int {
        let id = proximoId
        proximoId += 1
        return id
    }

    // Verifica se o nome já está em uso (opcionalmente ignora um ID ao alterar)
    func nomeDisponivel(_ nome: String, excluindoId: Int? = nil) -> Bool {
        return vetor.first(where: {
            $0.nome.lowercased() == nome.lowercased() && $0.id != (excluindoId ?? -1)
        }) == nil
    }

    // Cadastra somente se o nome já foi validado externamente
    mutating func cadastrar(valor: T) {
        vetor.append(valor)
        print("Contato cadastrado com sucesso!")
    }

    func listar() -> [T] {
        return vetor
    }

    mutating func alterar(id: Int, novoValor: T) {
        guard let index = vetor.firstIndex(where: { $0.id == id }) else {
            print("Erro: o identificador \(id) não corresponde a nenhum contato da lista.")
            return
        }
        vetor[index] = novoValor
        print("Contato alterado com sucesso!")
    }

    mutating func remover(id: Int) {
        guard vetor.firstIndex(where: { $0.id == id }) != nil else {
            print("Erro: o identificador \(id) não corresponde a nenhum contato da lista.")
            return
        }
        vetor.removeAll { $0.id == id }
        print("Contato removido com sucesso!")
    }
}

// MARK: - Funções Auxiliares

func lerCampo(prompt: String) -> String {
    while true {
        print(prompt, terminator: " ")
        let valor = readLine()?.trimmingCharacters(in: .whitespaces) ?? ""
        if !valor.isEmpty {
            return valor
        }
        print("  Campo obrigatório. Por favor, preencha.")
    }
}

// MARK: - Sistema Principal

var sistema = Acoes<Pessoa>()

print("=============================================")
print("   Sistema de Gerenciamento de Contatos")
print("=============================================")

var rodando = true
while rodando {
    print("""

    --- Menu ---
    1. Cadastrar contato
    2. Listar contatos
    3. Alterar contato
    4. Remover contato
    5. Finalizar
    """)
    print("Escolha uma opção:", terminator: " ")
    let opcao = readLine()?.trimmingCharacters(in: .whitespaces) ?? ""

    switch opcao {

    // MARK: 1 - Cadastrar
    case "1":
        print("-- Cadastro de Contato --")
        let nome = lerCampo(prompt: "Nome:")
        if !sistema.nomeDisponivel(nome) {
            print("Erro: já existe um contato com o nome \"\(nome)\". Os nomes devem ser únicos.")
            break
        }
        let idade    = lerCampo(prompt: "Idade:")
        let telefone = lerCampo(prompt: "Telefone:")
        let email    = lerCampo(prompt: "E-mail:")
        let id       = sistema.gerarId()
        let pessoa   = Pessoa(id: id, nome: nome, idade: idade, telefone: telefone, email: email)
        sistema.cadastrar(valor: pessoa)

    // MARK: 2 - Listar
    case "2":
        print("-- Lista de Contatos --")
        let contatos = sistema.listar()
        if contatos.isEmpty {
            print("Nenhum contato cadastrado.")
        } else {
            for c in contatos {
                print("ID: \(c.id) | Nome: \(c.nome) | Idade: \(c.idade) | Telefone: \(c.telefone) | E-mail: \(c.email)")
            }
        }

    // MARK: 3 - Alterar
    case "3":
        print("-- Alterar Contato --")
        let contatosAlt = sistema.listar()
        if contatosAlt.isEmpty {
            print("Nenhum contato cadastrado.")
        } else {
            print("Contatos disponíveis:")
            for c in contatosAlt { print("  ID: \(c.id) | Nome: \(c.nome)") }

            print("Informe o ID do contato que deseja alterar:", terminator: " ")
            let idStr = readLine()?.trimmingCharacters(in: .whitespaces) ?? ""

            if let id = Int(idStr), contatosAlt.first(where: { $0.id == id }) != nil {
                let novoNome = lerCampo(prompt: "Novo nome:")
                if !sistema.nomeDisponivel(novoNome, excluindoId: id) {
                    print("Erro: já existe um contato com o nome \"\(novoNome)\". Os nomes devem ser únicos.")
                } else {
                    let novaIdade    = lerCampo(prompt: "Nova idade:")
                    let novoTelefone = lerCampo(prompt: "Novo telefone:")
                    let novoEmail    = lerCampo(prompt: "Novo e-mail:")
                    let atualizado   = Pessoa(id: id, nome: novoNome, idade: novaIdade, telefone: novoTelefone, email: novoEmail)
                    sistema.alterar(id: id, novoValor: atualizado)
                }
            } else {
                print("Erro: \"\(idStr)\" não corresponde a nenhum identificador da lista.")
            }
        }

    // MARK: 4 - Remover
    case "4":
        print("-- Remover Contato --")
        let contatosRem = sistema.listar()
        if contatosRem.isEmpty {
            print("Nenhum contato cadastrado.")
        } else {
            print("Contatos disponíveis:")
            for c in contatosRem { print("  ID: \(c.id) | Nome: \(c.nome)") }

            print("Informe o ID do contato que deseja remover:", terminator: " ")
            let idStr = readLine()?.trimmingCharacters(in: .whitespaces) ?? ""

            if let id = Int(idStr) {
                sistema.remover(id: id)
            } else {
                print("Erro: \"\(idStr)\" não corresponde a nenhum identificador da lista.")
            }
        }

    // MARK: 5 - Finalizar
    case "5":
        print("Sistema finalizado. Até logo!")
        rodando = false

    default:
        print("Opção inválida. Escolha entre 1 e 5.")
    }
}
