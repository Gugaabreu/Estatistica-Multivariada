# Estatística Multivariada com R

Este repositório reúne códigos, exercícios e relatórios desenvolvidos durante os estudos de **Estatística Multivariada**, utilizando a linguagem R.

Os códigos registram o desenvolvimento das análises, enquanto os relatórios em PDF apresentam os resultados, gráficos e interpretações de cada atividade.

## Projetos em Destaque

| Projeto | Tema | Entregáveis |
| --- | --- | --- |
| Regressão Linear Simples | Revisão e aplicação de modelos de regressão com uma variável explicativa. | [Códigos](Regressão%20Linear%20Simples/) · [PDFs](PDF%27s%20Regressão%20Linear%20Simples/) |
| Regressão Linear Múltipla | Análise da influência conjunta de diferentes variáveis em investimentos e imóveis. | [Códigos](Regressão%20Linear%20Múltipla/) · [PDFs](PDF%27s%20Regressão%20Linear%20Múltipla/) |
| Regressão Logística | Modelos para análise de resultados categóricos e probabilidades. | [Códigos](Regressão%20Logística/) · [PDFs](PDF%27s%20Regressão%20Logística/) |
| Análise Fatorial | Identificação de fatores comuns entre variáveis. | [Códigos](Análise%20Fatorial/) · [PDFs](PDF%27s%20Análise%20Fatorial/) |
| Análise de Cluster | Formação e interpretação de grupos semelhantes. | [Códigos](Cluster/) · [PDFs](PDF%27s%20Cluster/) |
| Escalonamento Multidimensional | Representação visual de proximidades e distâncias. | [Código](Escalonamento/) · [PDF](PDF%20Escalonamento/) |

## Relatórios Técnicos

Os relatórios foram produzidos a partir dos códigos em RMarkdown e estão organizados por tema.

| Relatório | Descrição |
| --- | --- |
| [Revisão de RLS](PDF%27s%20Regressão%20Linear%20Simples/Aula-00-Revisao-de-RLS.pdf) | Revisão dos conceitos de regressão linear simples. |
| [Atividade de RLS](PDF%27s%20Regressão%20Linear%20Simples/Atividade-1-Revisão-RLS.pdf) | Exercícios de aplicação de regressão linear simples. |
| [RLM e Investimentos](PDF%27s%20Regressão%20Linear%20Múltipla/Aula-01-RLM-Investimentos-ALUNOS.pdf) | Aplicação de regressão múltipla em investimentos. |
| [RLM e Imóveis](PDF%27s%20Regressão%20Linear%20Múltipla/Aula-03-Exercicio-Imoveis.pdf) | Análise de variáveis relacionadas ao preço de imóveis. |
| [Regressão Logística - Atividade](PDF%27s%20Regressão%20Logística/Atividade-1-Grupo-2.pdf) | Construção e interpretação de um modelo logístico. |
| [Regressão Logística - Aula 04](PDF%27s%20Regressão%20Logística/Aula-04-Exemplo-02-ALUNOS.pdf) | Exemplo de aplicação de regressão logística. |
| [Regressão Logística - Aula 05](PDF%27s%20Regressão%20Logística/Aula-05-Exemplo-03-ALUNOS.pdf) | Análise de probabilidades com regressão logística. |
| [Análise Fatorial - Atividade](PDF%27s%20Análise%20Fatorial/Atividade-2-Grupo-2.pdf) | Identificação de fatores comuns entre variáveis. |
| [Análise Fatorial - Aula 08](PDF%27s%20Análise%20Fatorial/Aula-08-Analise-Fatorial-ALUNOS.pdf) | Aplicação e interpretação da análise fatorial. |
| [Análise Fatorial e Estresse](PDF%27s%20Análise%20Fatorial/Aula-09-Analise-Fatorial-Estresse.pdf) | Análise fatorial aplicada ao estudo de estresse. |
| [Cluster de Municípios](PDF%27s%20Cluster/Aula-06-Municipios-ALUNOS.pdf) | Agrupamento de municípios semelhantes. |
| [Cluster de Refrigerantes](PDF%27s%20Cluster/Aula-06-Refrigerantes-ALUNOS.pdf) | Agrupamento com base nas características de refrigerantes. |
| [Escalonamento Multidimensional](PDF%20Escalonamento/Aula%2007%20-%20Escalonamento%20Multidimensional.pdf) | Representação das distâncias entre observações. |

## Conteúdos Abordados

- Regressão Linear Simples
- Regressão Linear Múltipla
- Regressão Logística
- Análise Fatorial
- Análise de Cluster
- Escalonamento Multidimensional
- Interpretação de modelos e resultados estatísticos
- Visualização e comunicação de resultados

## Organização do Repositório

As pastas de códigos contêm arquivos `.R` e `.Rmd`. As pastas iniciadas por `PDF` contêm os relatórios e resultados correspondentes.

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

As bases utilizadas nas atividades originais **não estão disponíveis neste repositório**. Portanto, nem todos os códigos podem ser executados atualmente apenas com os arquivos presentes aqui.

Os scripts foram mantidos para registrar o desenvolvimento das análises, enquanto os PDFs preservam os resultados obtidos durante as atividades. Para executar um código que dependa de uma base externa, seria necessário localizar ou disponibilizar novamente os dados utilizados.

## Caminho dos Arquivos

Nos scripts que acessam arquivos locais, foi utilizado:

```r
setwd("~/Downloads")
```

Quando uma base estiver disponível, ela deve ser colocada na pasta `Downloads`. Em outro computador, o caminho pode ser ajustado conforme a localização dos arquivos.

## Como Consultar ou Executar

Para consultar os estudos, escolha um tema na tabela de projetos, acesse a pasta de códigos e depois consulte os PDFs correspondentes.

Para tentar executar um código, abra o arquivo no RStudio, verifique se os pacotes e a base necessária estão disponíveis e confirme o caminho definido em `setwd("~/Downloads")`.

## Tecnologias Utilizadas

- **Linguagem:** R
- **Ambiente:** RStudio
- **Documentação:** RMarkdown
- **Análises:** regressão, análise fatorial, cluster e escalonamento
- **Relatórios:** arquivos PDF produzidos a partir das análises

## Objetivo

Este repositório tem como objetivo organizar os estudos de Estatística Multivariada com R, registrando as técnicas aprendidas, os códigos desenvolvidos, os exercícios realizados e os resultados obtidos.

## Autoria

Desenvolvido como parte dos estudos de Estatística Multivariada.
