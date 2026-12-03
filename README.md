# Estatística Multivariada

Este repositório reúne códigos, exercícios e relatórios desenvolvidos durante os estudos de **Estatística Multivariada com R**.

Os materiais apresentam aplicações práticas de técnicas estatísticas para análise de relações entre variáveis, redução de dimensionalidade, classificação e identificação de padrões em diferentes conjuntos de dados.

## Conteúdos Abordados

- Regressão Linear Simples
- Regressão Linear Múltipla
- Regressão Logística
- Análise Fatorial
- Análise de Cluster
- Escalonamento Multidimensional
- Interpretação de resultados estatísticos
- Visualização e comunicação de resultados

## Estrutura do Repositório

```text
.
├── Análise Fatorial/
├── Cluster/
├── Escalonamento/
├── PDF Escalonamento/
├── PDF's Análise Fatorial/
├── PDF's Cluster/
├── PDF's Regressão Linear Múltipla/
├── PDF's Regressão Linear Simples/
├── PDF's Regressão Logística/
├── Regressão Linear Múltipla/
├── Regressão Linear Simples/
└── Regressão Logística/
```

## Descrição das Pastas

### Regressão Linear Simples

Contém revisões e atividades de regressão linear simples, com análise da relação entre uma variável explicativa e uma variável resposta.

Os arquivos abordam construção de modelos, interpretação de coeficientes, avaliação da relação entre variáveis e análise dos resultados.

### Regressão Linear Múltipla

Reúne exercícios e aplicações de modelos com mais de uma variável explicativa.

Os principais temas são:

- Construção e interpretação de modelos múltiplos
- Análise de investimentos
- Estudo de preços de imóveis
- Avaliação da influência conjunta de variáveis
- Uso de comandos complementares em R

### Regressão Logística

Contém aplicações de regressão logística para analisar situações em que a variável resposta representa categorias ou resultados binários.

Os materiais trabalham a construção do modelo, a interpretação das variáveis e a análise da probabilidade de ocorrência dos eventos estudados.

### Análise Fatorial

Reúne atividades voltadas à análise fatorial, técnica utilizada para identificar dimensões ou fatores comuns entre diversas variáveis observadas.

Os exercícios incluem aplicações relacionadas à análise de estresse e outros conjuntos de dados, com interpretação dos fatores encontrados.

### Cluster

Contém aplicações de análise de agrupamentos, utilizada para reunir observações com características semelhantes.

Os materiais apresentam exemplos envolvendo municípios e marcas de refrigerantes, explorando a formação e a interpretação dos grupos.

### Escalonamento

Inclui material sobre escalonamento multidimensional, técnica utilizada para representar visualmente a proximidade ou a distância entre objetos e observações.

## Relatórios em PDF

As pastas iniciadas por `PDF` reúnem os relatórios produzidos a partir dos códigos em RMarkdown.

Os relatórios estão organizados de acordo com os temas estudados:

- Regressão Linear Simples
- Regressão Linear Múltipla
- Regressão Logística
- Análise Fatorial
- Cluster
- Escalonamento Multidimensional

Os arquivos PDF apresentam as análises, os gráficos, os resultados dos modelos e as interpretações desenvolvidas em cada atividade.

## Caminho dos Arquivos

Os scripts que precisam acessar bases de dados utilizam o seguinte caminho:

```r
setwd("~/Downloads")
```

Isso indica que os arquivos utilizados pelos códigos devem estar na pasta `Downloads` do usuário. Em outro computador, caso a base esteja em uma pasta diferente, o caminho deve ser ajustado conforme a localização dos arquivos.

## Tecnologias Utilizadas

- **Linguagem:** R
- **Ambiente de desenvolvimento:** RStudio
- **Documentação:** RMarkdown
- **Análise estatística:** regressão, análise fatorial, cluster e escalonamento
- **Visualização:** gráficos estatísticos produzidos no R

## Como Executar os Arquivos

Para executar os materiais, é necessário ter o R e o RStudio instalados.

1. Baixe ou clone este repositório.
2. Coloque as bases de dados utilizadas pelos scripts na pasta `Downloads`.
3. Abra o arquivo `.R` ou `.Rmd` correspondente no RStudio.
4. Verifique se o caminho definido em `setwd("~/Downloads")` corresponde ao local dos arquivos.
5. Execute o código ou faça a compilação do arquivo RMarkdown.

Alguns scripts dependem de bases de dados externas e de pacotes específicos do R. Nesses casos, pode ser necessário instalar os pacotes solicitados no próprio código.

## Objetivo do Repositório

Este repositório tem como objetivo organizar os estudos de Estatística Multivariada, registrando a aplicação de diferentes técnicas estatísticas em R e reunindo os respectivos códigos, exercícios, análises e relatórios.

## Autoria

Desenvolvido como parte dos estudos de Estatística Multivariada.
