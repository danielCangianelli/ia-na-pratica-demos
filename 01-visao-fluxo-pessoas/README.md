# 1. Visão Computacional: Análise de Fluxo de Pessoas

Esta é uma Prova de Conceito (POC) em Python que utiliza um modelo YOLOv8 para detectar, rastrear e contar pessoas em tempo real a partir de uma webcam.

O script estabelece uma linha virtual na tela e monitora o fluxo, registrando o número de entradas e saídas, além de exibir a contagem atual de pessoas na cena. A interface visual foi aprimorada para incluir um painel de informações (HUD), rastros de movimento e rótulos claros.

### Tecnologias Utilizadas
* **Python 3**
* **OpenCV:** Para captura e manipulação de vídeo em tempo real.
* **Ultralytics YOLOv8:** Para a detecção e o rastreamento de objetos (pessoas).
* **NumPy:** Para cálculos numéricos.

### Como Executar

**1. Pré-requisitos**
* Python 3.8 ou superior instalado.
* Uma webcam conectada e funcionando.

**2. Instalação das Dependências**
Abra um terminal ou prompt de comando e instale as bibliotecas necessárias via pip:
```bash
pip install opencv-python ultralytics numpy
```

**3. Modelo YOLOv8**
* O modelo pré-treinado (yolov8s.pt) será baixado automaticamente pela biblioteca ultralytics na primeira vez que o script for executado. É necessária uma conexão com a internet para este passo inicial.

**4. Execução**

* Salve o código como `vs_people_flow.py` (ou outro nome de sua preferência).
* Abra um terminal na pasta onde você salvou o arquivo.
* Execute o script com o comando:
```bash
python vs_people_flow.py
```

* Uma janela com a imagem da sua webcam será aberta, mostrando as detecções.
* Para encerrar a execução, pressione a tecla 'q' com a janela do vídeo selecionada.


