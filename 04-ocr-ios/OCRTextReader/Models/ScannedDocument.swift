import Foundation

enum ScannedDocument {
    case cpf(CPFData)
    case cnh(CNHData)
}

struct CPFData: Codable, Identifiable {
    let id = UUID()
    var nome: String?
    var cpf: String?
    var dataNascimento: String?
    let documentType = "CPF"
}

struct CNHData: Codable, Identifiable {
    let id = UUID()
    var nome: String?
    var numeroRegistro: String?
    var categoria: String?
    var cpf: String?
    var dataNascimento: String?
    var dataEmissao: String?
    var nomeMae: String?
    var dataValidade: String?
    let documentType = "CNH"
}
