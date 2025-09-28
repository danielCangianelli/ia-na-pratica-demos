# 4. OCR para iOS com Extração de Dados de Documentos

Esta é uma Prova de Conceito (POC) de um aplicativo para iOS que demonstra o uso de tecnologias nativas da Apple para escanear, ler (OCR) e **interpretar** documentos brasileiros como CNH e CPF.

O projeto foi construído inteiramente em SwiftUI, utilizando os frameworks Vision e VisionKit para uma solução robusta e sem dependências de terceiros. O diferencial é o parser customizado que transforma o texto bruto extraído em dados estruturados e úteis, como Nome, CPF, Validade, etc.

### Tecnologias Utilizadas
* **Linguagem:** Swift
* **UI:** SwiftUI
* **Escaneamento:** VisionKit
* **OCR:** Vision
* **Concorrência:** async/await

### Como Executar

**1. Pré-requisitos**
* Um Mac com a versão mais recente do Xcode instalada.
* Um iPhone ou iPad físico (o scanner de documentos do VisionKit não funciona corretamente em simuladores).

**2. Setup do Projeto**
* Clone este repositório para o seu computador.
* Abra o arquivo de projeto (`.xcodeproj` ou `.swiftpm`) no Xcode.

**3. Execução**
1. Conecte seu dispositivo iOS ao Mac.
2. Selecione o seu dispositivo como o alvo (target) de execução no Xcode.
3. Pressione **Run** (ou `Cmd+R`).
4. O aplicativo será compilado e instalado no seu dispositivo.

**4. Uso do Aplicativo**
* Na tela principal, toque no botão para escanear.
* Utilize a câmera para enquadrar uma CNH ou CPF.
* Após a captura, o app processará a imagem e exibirá os dados extraídos de forma estruturada.