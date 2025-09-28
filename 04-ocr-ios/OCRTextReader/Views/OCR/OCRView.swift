import SwiftUI

struct OCRView: View {
    @StateObject private var viewModel = OCRViewModel()
    @State private var showScanner = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 20) {
                if viewModel.scannedDocument == nil {
                    Spacer()
                    Image(systemName: "camera.viewfinder")
                        .font(.system(size: 80, weight: .light))
                        .foregroundColor(.secondary)
                    Text("Toque no botão abaixo para escanear um documento.")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    Spacer()
                    Button(action: { showScanner = true }) {
                        Label("Escanear e Analisar Documento", systemImage: "camera.fill")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .buttonStyle(PressableButtonStyle())
                    
                } else {
                    DocumentDetailView(document: viewModel.scannedDocument!)
                }
            }
            .padding()
            .navigationTitle("Leitor de Documentos")
            .toolbar {
                if viewModel.scannedDocument != nil {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Limpar") {
                            viewModel.clear()
                        }
                    }
                }
            }
            .sheet(isPresented: $showScanner) {
                DocumentScannerView { image in

                    Task {
                        await viewModel.scanCompleted(with: image?.prepareForOCR())
                    }
                }
            }
            
            if viewModel.isLoading {
                LoadingOverlayView()
            }
        }
        .alert("Erro", isPresented: .constant(viewModel.errorMessage != nil)) {
            Button("OK") { viewModel.errorMessage = nil }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}

struct DocumentDetailView: View {
    let document: ScannedDocument
    
    var body: some View {
        List {
            switch document {
            case .cpf(let data):
                Section(header: Text("CPF Identificado")) {
                    row(label: "Nome", value: data.nome)
                    row(label: "CPF", value: data.cpf)
                    row(label: "Nascimento", value: data.dataNascimento)
                }
            case .cnh(let data):
                Section(header: Text("CNH Identificada")) {
                    row(label: "Nome", value: data.nome)
                    row(label: "Nº Registro", value: data.numeroRegistro)
                    row(label: "Categoria", value: data.categoria)
                    row(label: "CPF", value: data.cpf)
                    row(label: "Nascimento", value: data.dataNascimento)
                    row(label: "Emissão", value: data.dataEmissao)
                    row(label: "Filiação (Mãe)", value: data.nomeMae)
                    row(label: "Validade", value: data.dataValidade)
                }
            }
        }
        .listStyle(InsetGroupedListStyle())
        .frame(maxHeight: .infinity)
    }
    
    @ViewBuilder
    private func row(label: String, value: String?) -> some View {
        if let value = value, !value.isEmpty {
            HStack {
                Text(label)
                    .foregroundColor(.gray)
                Spacer()
                Text(value)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.trailing)
            }
        }
    }
}
