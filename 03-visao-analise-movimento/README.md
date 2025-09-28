# 3. Visão Computacional: Análise de Movimento (Pose Estimation)

Esta Prova de Conceito (POC) em Python utiliza a biblioteca MediaPipe do Google para realizar a **estimativa de pose** (pose estimation) em um vídeo.

O script identifica os principais pontos de referência (landmarks) do corpo humano e os utiliza para detectar e contar um movimento específico: o levantamento dos braços, simulando a contagem de repetições de um exercício como o polichinelo. A aplicação de negócio dessa tecnologia inclui análise de ergonomia, controle de qualidade em processos manuais e fisioterapia remota.

### Tecnologias Utilizadas
* **Python 3**
* **OpenCV:** Para manipulação de vídeo (leitura e escrita de frames).
* **MediaPipe:** Para a estimativa de pose e detecção de landmarks corporais.
* **tqdm:** Para exibir uma barra de progresso durante o processamento.

### Como Executar

**1. Preparação do Ambiente**
É recomendado o uso de um ambiente virtual (`venv`) para instalar as dependências.

**2. Instalação das Bibliotecas**
Com seu ambiente ativado, instale as bibliotecas necessárias via pip:
```bash
pip install opencv-python mediapipe tqdm
```

**3. Preparar o Vídeo**
Coloque o vídeo que você deseja analisar na mesma pasta do script.
Renomeie o vídeo de entrada para video.mp4 (ou altere o nome no final do código).
Ajuste de Rotação (Opcional): O script está configurado para rotacionar o vídeo em 90 graus, ideal para vídeos gravados com o celular na vertical. Se seu vídeo já estiver na orientação correta, comente ou remova a linha frame = cv2.rotate(...) no código.

**4. Execução**

Salve o código como `vs_pose_detection_arm_up.py` (ou outro nome de sua preferência).
Abra um terminal na pasta do projeto e execute o script:
```bash
python vs_pose_detection_arm_up.py
```

Aguarde o processamento, que será indicado por uma barra de progresso no terminal. Uma janela também mostrará o vídeo sendo processado em tempo real.
Para encerrar a execução antes do fim, pressione a tecla 'q' com a janela do vídeo selecionada.
O resultado final será salvo como `output_video_arm_up.mp4`.