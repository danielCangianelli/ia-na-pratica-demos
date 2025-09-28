import Foundation

protocol DocumentParserProtocol {
    func parse(text: String) -> ScannedDocument?
}

class DocumentParser: DocumentParserProtocol {

    func parse(text: String) -> ScannedDocument? {
        let normalizedText = text.uppercased().replacingOccurrences(of: " +", with: " ", options: .regularExpression)

        let cnhKeywords = ["VALIDADE", "HABILITACAO", "REGISTRO", "CATEGORIA", "SOBRENOME"]
        
        if cnhKeywords.contains(where: normalizedText.contains) {
            return .cnh(parseCNH(from: normalizedText))
        } else {
            return .cpf(parseCPF(from: normalizedText))
        }
    }

    private func parseCNH(from normalizedText: String) -> CNHData {
        var cnh = CNHData()
            let textWithFixedDates = normalizedText.replacingOccurrences(of: "(\\d{2})(\\d{2})/(\\d{4})", with: "$1/$2/$3", options: .regularExpression)
            
            let lines = textWithFixedDates.components(separatedBy: .newlines)
            let dateRegex = "(\\d{2}/\\d{2}/\\d{4})"
            if let labelIndex = lines.firstIndex(where: { $0.contains("NOME E SOBRENOME") || $0.contains("NOME") }) {
                let searchRange = (labelIndex + 1)..<min(labelIndex + 4, lines.count)
                for i in searchRange {
                    let currentLine = lines[i].trimmingCharacters(in: .whitespacesAndNewlines)
                    if !currentLine.isEmpty && currentLine.rangeOfCharacter(from: .decimalDigits) == nil && currentLine.count > 5 {
                        cnh.nome = currentLine
                        break
                    }
                }
            }
            cnh.nome = cnh.nome?.replacingOccurrences(of: "\n", with: " ").trimmingCharacters(in: .whitespacesAndNewlines)

            func findValue(from startIndex: Int, maxDistance: Int = 4, pattern: String) -> String? {
                let searchRange = startIndex..<min(startIndex + maxDistance, lines.count)
                for i in searchRange {
                    if let value = extractValue(from: lines[i], for: pattern) {
                        return value
                    }
                }
                return nil
            }

        if let labelIndex = lines.firstIndex(where: { $0.contains("EMISSÃO") && $0.contains("VALIDADE") }) {
                var datesFound: [String] = []
                let searchRange = labelIndex + 1..<min(labelIndex + 5, lines.count)
                for i in searchRange {
                    let line = lines[i]
                    let regex = try! NSRegularExpression(pattern: dateRegex)
                    let matches = regex.matches(in: line, range: NSRange(line.startIndex..., in: line))
                    datesFound.append(contentsOf: matches.map { String(line[Range($0.range, in: line)!]) })
                }
                if datesFound.count >= 2 {
                    cnh.dataEmissao = datesFound[0]
                    cnh.dataValidade = datesFound[1]
                }
            }
            
            if cnh.dataValidade == nil, let labelIndex = lines.firstIndex(where: { $0.contains("VALIDADE") }) {
                cnh.dataValidade = findValue(from: labelIndex + 1, pattern: dateRegex)
            }
            
            if let labelIndex = lines.firstIndex(where: { $0.contains("REGISTRO") }) {
                cnh.numeroRegistro = findValue(from: labelIndex + 1, pattern: "(\\d{9,11})")
            }

            if let labelIndex = lines.firstIndex(where: { $0.contains("NASCIMENTO") }) {
                cnh.dataNascimento = findValue(from: labelIndex + 1, pattern: dateRegex)
            }

            if let labelIndex = lines.firstIndex(where: { $0.contains("CAT") && $0.contains("HAB") }) {
                cnh.categoria = findValue(from: labelIndex, maxDistance: 3, pattern: "\\b([A-Z]{1,2})\\b")
            }

            cnh.cpf = extractValue(from: normalizedText, for: "(\\d{3}[\\.\\s-]?\\d{3}[\\.\\s-]?\\d{3}[-\\s]?\\d{2})")
            cnh.cpf = cnh.cpf?.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)

            if let filiacaoIndex = lines.firstIndex(where: { $0.contains("FILIAÇÃO") }) {
                let endKeywords = ["ASSINATURA", "NACIONALIDADE", "PERMISSÃO", "VALIDADE", "OBSERVAÇÕES", "CAT. HAB"]
                var endIndex = lines.count
                for i in (filiacaoIndex + 1)..<lines.count {
                    if endKeywords.contains(where: lines[i].contains) {
                        endIndex = i
                        break
                    }
                }
                let filiacaoBlock = lines[(filiacaoIndex + 1)..<endIndex]
                let nameLines = filiacaoBlock.compactMap { line -> String? in
                    let trimmedLine = line.trimmingCharacters(in: .whitespacesAndNewlines)
                    if !trimmedLine.isEmpty && trimmedLine.rangeOfCharacter(from: .decimalDigits) == nil && trimmedLine.count > 3 && !trimmedLine.contains("ACC") {
                        return trimmedLine
                    }
                    return nil
                }
                if !nameLines.isEmpty {
                    var fatherNameLineCount = 1
                    if nameLines.count > 1 && nameLines[1].split(separator: " ").count < 2 {
                        fatherNameLineCount = 2
                    }
                    if nameLines.count > fatherNameLineCount {
                        let motherNameParts = nameLines.dropFirst(fatherNameLineCount)
                        cnh.nomeMae = motherNameParts.joined(separator: " ")
                    }
                }
            }
            
            return cnh

    }

    private func parseCPF(from normalizedText: String) -> CPFData {
        var cpf = CPFData()

        cpf.cpf = extractValue(from: normalizedText, for: "(\\d{3}[\\.\\s-]?\\d{3}[\\.\\s-]?\\d{3}[-\\s]?\\d{2})")
        cpf.cpf = cpf.cpf?.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        

        cpf.nome = extractValue(from: normalizedText, for: "(?i)NOME\\s*\\n([^\\n]+)")
        
        let dateRegex = "(\\d{2}/\\d{2}/\\d{4})"
        cpf.dataNascimento = extractValue(from: normalizedText, for: "(?i)NASCIMENTO\\s*.*?" + dateRegex)
        
        return cpf
    }
    
    private func extractValue(from text: String, for pattern: String) -> String? {
        do {
            let regex = try NSRegularExpression(pattern: pattern, options: [])
            let range = NSRange(text.startIndex..., in: text)
            if let match = regex.firstMatch(in: text, options: [], range: range) {
                if match.numberOfRanges > 1, let valueRange = Range(match.range(at: 1), in: text) {
                    return String(text[valueRange]).trimmingCharacters(in: .whitespacesAndNewlines)
                }
            }
        } catch {
            print("Erro de Regex inválida ou execução: \(error.localizedDescription)")
        }
        return nil
    }
}
