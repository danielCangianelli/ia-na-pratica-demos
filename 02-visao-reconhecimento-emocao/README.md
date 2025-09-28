# 2. Visão Computacional: Reconhecimento Facial e de Emoções

Este projeto é uma Prova de Conceito (POC) em Python que utiliza Visão Computacional para realizar duas tarefas em tempo real sobre um vídeo:
1.  **Reconhecimento Facial:** Identifica pessoas pré-cadastradas a partir de um banco de imagens.
2.  **Análise de Emoções:** Detecta a emoção predominante (ex: feliz, triste, neutro) em cada rosto identificado.

O script processa um vídeo de entrada frame a frame e gera um novo vídeo com as detecções desenhadas.

### Tecnologias Utilizadas
* **Python 3**
* **OpenCV:** Para manipulação de vídeo (leitura e escrita de frames).
* **face_recognition:** Para a tarefa de reconhecimento facial.
* **DeepFace:** Para a tarefa de análise e detecção de emoções.
* **NumPy:** Para manipulação de arrays.

### Como Executar

**1. Preparação do Ambiente**
É recomendado o uso de um ambiente virtual (`venv`) para isolar as dependências.

**2. Instalação das Bibliotecas**
Com seu ambiente ativado, instale as bibliotecas necessárias via pip:
```bash
pip install opencv-python face_recognition deepface numpy tqdm
```

**3. Estrutura de Pastas e Arquivos**
Para que o script funcione corretamente, a estrutura de pastas deve ser a seguinte:

/02-visao-reconhecimento-emocao/
│
├── 📜 vs_recognize_detection.py
├── 📹 video.mp4                  (O vídeo de entrada que você quer analisar)
│
└── 📁 images/                    (Pasta para as imagens de treinamento)
    ├── 👤 daniel1.jpeg
    ├── 👤 daniel2.png
    └── 👤 outro_nome1.jpeg

**4. Treinamento do Reconhecimento Facial**

Dentro da pasta images/, adicione as fotos das pessoas que você deseja reconhecer.

Importante: O nome do arquivo da imagem deve ser o nome da pessoa + um número (ex: daniel1.jpeg, daniel2.jpeg, ana1.png). O script usará o nome do arquivo para identificar a pessoa no vídeo.

**5. Execução**

Coloque o vídeo que você deseja analisar na raiz da pasta do projeto com o nome `video.mp4`.

Ajuste de Rotação (Opcional): O script atual rotaciona o vídeo em 90 graus (cv2.ROTATE_90_CLOCKWISE), ideal para vídeos gravados com o celular na vertical. Se seu vídeo já estiver na orientação correta, comente ou remova esta linha no código.

Abra um terminal na pasta do projeto e execute o script:

```bash
python vs_recognize_detection.py
```

Aguarde o processamento. Uma barra de progresso indicará o andamento. O resultado será salvo como `output_video_recognize.mp4` nesta mesma pasta.