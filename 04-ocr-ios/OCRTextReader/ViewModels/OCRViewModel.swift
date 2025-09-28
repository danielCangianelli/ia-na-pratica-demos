import SwiftUI

@MainActor
class OCRViewModel: ObservableObject {
    
    @Published var scannedDocument: ScannedDocument?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let ocrService: OCRServiceProtocol
    private let parser: DocumentParserProtocol
    
    init(
        ocrService: OCRServiceProtocol = OCRService(),
        parser: DocumentParserProtocol = DocumentParser()
    ) {
        self.ocrService = ocrService
        self.parser = parser
    }
    
    func clear() {

        scannedDocument = nil
    }
    
    func scanCompleted(with image: UIImage?) async {

        guard let image = image else { return }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let result = try await ocrService.recognizeText(from: image)
            scannedDocument = parser.parse(text: result)
        } catch {
            handleError(error)
        }
        
        isLoading = false
    }
    
    private func handleError(_ error: Error) {
        if let ocrError = error as? OCRError {
            setError(error, context: "Ocorreu um erro no OCR")
        } else {
            setError(error, context: "Erro inesperado")
        }
    }
    
    private func setError(_ error: Error, context: String) {
        errorMessage = """
        \(context):
        \(error.localizedDescription)
        """
    }
}
