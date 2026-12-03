# Estatística Multivariada com R

Este repositório reúne códigos, exercícios e relatórios desenvolvidos durante os estudos de **Estatística Multivariada**, utilizando a linguagem R.

O material apresenta aplicações de regressão, análise fatorial, análise de agrupamentos e escalonamento multidimensional. Os códigos registram o processo das análises, enquanto os relatórios em PDF apresentam os resultados, gráficos e interpretações de cada atividade.

## Conteúdos Abordados

- Regressão Linear Simples
- Regressão Linear Múltipla
- Regressão Logística
- Análise Fatorial
- Análise de Cluster
- Escalonamento Multidimensional
- Interpretação de modelos e resultados estatísticos
- Visualização e comunicação de resultados

## Projetos e Relatórios

| Tema | Conteúdo | Código | Relatórios em PDF |
| --- | --- | --- | --- |
| Regressão Linear Simples | Revisão e aplicação de modelos de regressão com uma variável explicativa. | [Acessar códigos](Regressão%20Linear%20Simples/) | [Acessar PDFs](PDF%27s%20Regressão%20Linear%20Simples/) |
| Regressão Linear Múltipla | Modelos com mais de uma variável explicativa, incluindo aplicações com investimentos e imóveis. | [Acessar códigos](Regressão%20Linear%20Múltipla/) | [Acessar PDFs](PDF%27s%20Regressão%20Linear%20Múltipla/) |
| Regressão Logística | Modelos para análise de resultados categóricos e probabilidades de ocorrência. | [Acessar códigos](Regressão%20Logística/) | [Acessar PDFs](PDF%27s%20Regressão%20Logística/) |
| Análise Fatorial | Identificação de fatores comuns entre variáveis e interpretação das dimensões encontradas. | [Acessar códigos](Análise%20Fatorial/) | [Acessar PDFs](PDF%27s%20Análise%20Fatorial/) |
| Cluster | Formação e interpretação de grupos com características semelhantes. | [Acessar códigos](Cluster/) | [Acessar PDFs](PDF%27s%20Cluster/) |
| Escalonamento Multidimensional | Representação das relações de proximidade e distância entre observações. | [Acessar código](Escalonamento/) | [Acessar PDF](PDF%20Escalonamento/) |

## Organização do Repositório

Os códigos em `.R` e `.Rmd` estão separados dos relatórios finais em PDF. Essa organização permite consultar o desenvolvimento da análise e, em seguida, visualizar os resultados apresentados no relatório correspondente.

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

## Bases de Dados

As bases de dados utilizadas nas atividades originais **não estão disponíveis neste repositório**. Por esse motivo, nem todos os códigos podem ser executados atualmente apenas com os arquivos presentes aqui.

O repositório mantém os scripts e os relatórios produzidos durante os estudos. Os PDFs permitem consultar os resultados das análises mesmo quando a base original não está mais disponível.

Alguns arquivos podem ser executados apenas quando não dependem de uma base externa ou quando a base necessária está disponível no ambiente de execução. Nos demais casos, seria necessário localizar ou disponibilizar novamente a base usada na atividade.

## Caminho dos Arquivos

Nos scripts que acessam arquivos locais, foi utilizado:

```r
setwd("~/Downloads")
```

Esse caminho indica que os arquivos de dados, quando disponíveis, devem ser colocados na pasta `Downloads`. Em outro computador, o caminho pode ser ajustado conforme a localização da base de dados.

## Tecnologias Utilizadas

- **Linguagem:** R
- **Ambiente:** RStudio
- **Documentação:** RMarkdown
- **Análises:** regressão, análise fatorial, cluster e escalonamento
- **Visualização:** gráficos estatísticos produzidos no R

## Como Consultar o Repositório

Para consultar o material, escolha um dos temas na tabela acima. A pasta de códigos reúne os arquivos utilizados no desenvolvimento das análises, enquanto a pasta de PDFs reúne os relatórios e resultados correspondentes.

Para executar um código, abra o arquivo no RStudio, verifique se as dependências e a base de dados estão disponíveis e confirme o caminho definido em `setwd("~/Downloads")`.

## Objetivo

Este repositório tem como objetivo organizar os estudos de Estatística Multivariada com R, registrando as técnicas aprendidas, os códigos desenvolvidos e os resultados obtidos nas atividades.

## Autoria

Desenvolvido como parte dos estudos de Estatística Multivariada.
