import cv2
from ultralytics import YOLO
from collections import deque
import numpy as np

model = YOLO('yolov8s.pt')

COR_VERDE_CLARO = (107, 204, 134)
COR_AZUL_ESCURO = (139, 0, 0)
COR_BRANCO = (255, 255, 255)
COR_VERMELHO_ESCURO = (0, 0, 139)
COR_LARANJA = (0, 165, 255)

cap = cv2.VideoCapture(0)
if not cap.isOpened():
    print("Erro: Não foi possível abrir a webcam.")
    exit()

entradas = 0
saidas = 0

historico_posicoes = {}
TAMANHO_RASTRO = 10

def draw_dashed_line(img, p1, p2, color, thickness=1, dash_length=10):
    x1, y1 = p1
    x2, y2 = p2
    dx = x2 - x1
    dy = y2 - y1
    dist = np.sqrt(dx**2 + dy**2)
    dashes = int(dist / dash_length)
    
    for i in range(dashes):
        start = (int(x1 + (dx/dashes) * i), int(y1 + (dy/dashes) * i))
        end = (int(x1 + (dx/dashes) * (i + 0.5)), int(y1 + (dy/dashes) * (i + 0.5)))
        cv2.line(img, start, end, color, thickness)

while True:
    success, frame = cap.read()
    if success:
        
        results = model.track(frame, persist=True, verbose=False, classes=[0])

        altura, largura, _ = frame.shape
        linha_x = int(largura / 2)

        if results[0].boxes.id is not None:
            boxes = results[0].boxes.xyxy.cpu().numpy().astype(int)
            ids = results[0].boxes.id.cpu().numpy().astype(int)

            for box, track_id in zip(boxes, ids):
                x1, y1, x2, y2 = box
                centro_x = int((x1 + x2) / 2)
                
                if track_id not in historico_posicoes:
                    historico_posicoes[track_id] = deque(maxlen=TAMANHO_RASTRO)
                historico_posicoes[track_id].append((centro_x, int((y1 + y2) / 2)))

                if len(historico_posicoes[track_id]) > 1:
                    posicao_anterior = historico_posicoes[track_id][-2]
                    posicao_anterior_x = posicao_anterior[0]
                    
                    if posicao_anterior_x < linha_x and centro_x >= linha_x:
                        entradas += 1
                    elif posicao_anterior_x > linha_x and centro_x <= linha_x:
                        saidas += 1
        
        draw_dashed_line(frame, (linha_x, 0), (linha_x, altura), COR_LARANJA, 2)
        cv2.putText(frame, "<- SAIDA", (linha_x - 120, 30), cv2.FONT_HERSHEY_SIMPLEX, 0.7, COR_BRANCO, 2)
        cv2.putText(frame, "ENTRADA ->", (linha_x + 20, 30), cv2.FONT_HERSHEY_SIMPLEX, 0.7, COR_BRANCO, 2)

        if results[0].boxes.id is not None:
            for box, track_id in zip(boxes, ids):
                x1, y1, x2, y2 = box
                
                if track_id in historico_posicoes:
                    pontos = list(historico_posicoes[track_id])
                    for i in range(1, len(pontos)):
                        cv2.line(frame, pontos[i-1], pontos[i], COR_VERDE_CLARO, 2)

                label = f'ID: {track_id}'
                (w, h), _ = cv2.getTextSize(label, cv2.FONT_HERSHEY_SIMPLEX, 0.7, 2)
                cv2.rectangle(frame, (x1, y1 - h - 15), (x1 + w, y1 - 10), COR_VERDE_CLARO, -1)
                cv2.putText(frame, label, (x1, y1 - 15), cv2.FONT_HERSHEY_SIMPLEX, 0.7, COR_AZUL_ESCURO, 2)
                
                cv2.rectangle(frame, (x1, y1), (x2, y2), COR_VERDE_CLARO, 2)

        overlay = frame.copy()
        cv2.rectangle(overlay, (5, 5), (250, 150), (0, 0, 0), -1)
        alpha = 0.6
        frame = cv2.addWeighted(overlay, alpha, frame, 1 - alpha, 0)

        person_counter = len(results[0].boxes) if results[0].boxes.id is not None else 0
        cv2.putText(frame, f'Pessoas: {person_counter}', (15, 40), cv2.FONT_HERSHEY_SIMPLEX, 1, COR_BRANCO, 2)
        cv2.putText(frame, f'Entradas: {entradas}', (15, 80), cv2.FONT_HERSHEY_SIMPLEX, 1, COR_BRANCO, 2)
        cv2.putText(frame, f'Saidas: {saidas}', (15, 120), cv2.FONT_HERSHEY_SIMPLEX, 1, COR_BRANCO, 2)

        cv2.imshow("Contador de Fluxo de Pessoas", frame)

        if cv2.waitKey(1) & 0xFF == ord('q'):
            break
    else:
        break

cap.release()
cv2.destroyAllWindows()