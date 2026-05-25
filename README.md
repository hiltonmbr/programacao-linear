# Programação Linear 📈

Este repositório contém uma série de exercícios e exemplos resolvidos de **Programação Linear**, utilizando as linguagens de programação **Python** e **R**. O objetivo principal é demonstrar como modelar e resolver problemas de otimização matemática de forma computacional com o auxílio de bibliotecas consagradas.

## 📚 Estrutura do Repositório

O repositório é composto por vários Jupyter Notebooks (`.ipynb`) focados em diferentes aspectos da programação linear. Os arquivos combinam código, explicações passo a passo e visualizações gráficas:

### Exercícios em Python
- [`ex01.ipynb`](src/ex01.ipynb): Programação Linear com linguagem Python (Conceitos introdutórios)
- [`ex02.ipynb`](src/ex02.ipynb): Programação Linear com linguagem Python (Continuação com exemplos adicionais)
- [`ex03.ipynb`](src/ex03.ipynb): Programação Linear com linguagem Python (Resolução de problemas de Maximização usando PuLP)
- [`ex04.ipynb`](src/ex04.ipynb): Programação Linear com linguagem Python (Resolução de problemas de Minimização usando PuLP)
- [`ex05.ipynb`](src/ex05.ipynb): Programação Linear e o Método Simplex em Python (Implementação Nativa com uso de NumPy)
- [`ex06.ipynb`](src/ex06.ipynb): Programação Linear em Economia Financeira (Aplicações práticas usando Pandas e PuLP)

### Exercícios em R
- [`ex01-R.ipynb`](src/ex01-R.ipynb): Programação Linear com linguagem R (Introdução)
- [`ex02-R.ipynb`](src/ex02-R.ipynb): Programação Linear com linguagem R (Continuação e exemplos com pacote linprog)

## 🛠️ Tecnologias e Bibliotecas Utilizadas

**Para Python:**
- [Jupyter Notebook](https://jupyter.org/)
- [PuLP](https://coin-or.github.io/pulp/) (API para modelagem matemática e otimização linear)
- [NumPy](https://numpy.org/) (Álgebra linear e operações vetoriais)
- [Matplotlib](https://matplotlib.org/) (Visualização gráfica da região viável e limites de solução)
- [Pandas](https://pandas.pydata.org/) (Manipulação de dados estruturados)

**Para R:**
- [Linguagem R](https://www.r-project.org/)
- Pacote [`linprog`](https://cran.r-project.org/web/packages/linprog/index.html) (Resolução de problemas lineares utilizando o algoritmo Simplex)

## 🚀 Como Executar

Para executar os notebooks em seu ambiente local, garanta que você possui os pré-requisitos instalados em sua máquina.

### Configurando o ambiente Python

Utilizando o gerenciador de pacotes `pip`, instale as dependências executando o comando abaixo em seu terminal:
```bash
pip install jupyter pulp numpy matplotlib pandas
```

### Configurando o ambiente R

Para rodar os arquivos em R (`-R.ipynb`), é necessário ter o kernel R instalado no seu Jupyter (como o `IRkernel`). Dentro do console do R, instale a biblioteca de programação linear executando:
```R
install.packages("linprog")
```

### Iniciando o Jupyter

Após a instalação das dependências, navegue pelo terminal até a pasta onde este repositório foi clonado e execute:
```bash
jupyter notebook
```

Isso abrirá a interface web no seu navegador padrão, onde você poderá visualizar, editar e executar os códigos de cada exercício.

---

*Repositório construído para fins de estudo e aplicação de métodos quantitativos e pesquisa operacional.*
