# 5. Forecast de Vendas com Séries Temporais

Esta Prova de Conceito (POC), desenvolvida em um Jupyter Notebook, demonstra como utilizar Machine Learning para realizar a previsão de vendas (forecast) com base em dados históricos.

O projeto utiliza a biblioteca `Prophet` (desenvolvida pelo Facebook) para analisar um histórico de 3 anos de vendas, identificar padrões de tendência e sazonalidade (anual e semanal), e gerar uma projeção para o ano seguinte. O objetivo é transformar dados passados em uma ferramenta para planejamento estratégico.

### Tecnologias Utilizadas
* **Python 3**
* **Jupyter Notebook:** Para a análise interativa.
* **Pandas:** Para manipulação e leitura dos dados.
* **Prophet:** A biblioteca principal para a modelagem de séries temporais.
* **Matplotlib:** Para a visualização dos gráficos.

### Como Executar

**1. Pré-requisitos**
* Python 3.8 ou superior instalado.
* Jupyter Notebook ou Jupyter Lab instalado.

**2. Estrutura de Arquivos**
* Para que o notebook funcione corretamente, o arquivo de dados `vendas_historico_realista.csv` deve estar na mesma pasta que o arquivo `series_temp.ipynb`.

**3. Instalação das Dependências**
* Abra um terminal ou prompt de comando e instale as bibliotecas necessárias via pip:
  ```bash
  pip install jupyter pandas prophet matplotlib
  ````

**4. Execução**
No seu terminal, navegue até a pasta do projeto.
Inicie o Jupyter com o comando:
```bash
jupyter notebook
```
No seu navegador, abra o arquivo `series_temp.ipynb`.

Execute as células do notebook em ordem para ver a análise, os gráficos e a previsão final.