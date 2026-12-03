#####################################
#  ATUALIZAR CODE CHUNK preliminar  #
#####################################

formula_modelo = reformulate(
  termlabels = c(variaveis_quanti, variaveis_quali),
  response = variavel_resposta
)

# Modelo preliminar
modelo1 = glm(
  formula = formula_modelo,
  data = dados_treino,
  family = binomial(link = "logit")
)

tabela_coeficientes = function(modelo) {
  as.data.frame(coef(summary(modelo))) %>%
    tibble::rownames_to_column("Termo") %>%
    dplyr::rename(
      Estimativa = Estimate,
      Erro_padrao = `Std. Error`,
      Estatistica_z = `z value`,
      Valor_p = `Pr(>|z|)`
    ) %>%
    mutate(
      Estimativa = sprintf("%.6f", Estimativa),
      Erro_padrao = sprintf("%.6f", Erro_padrao),
      Estatistica_z = round(Estatistica_z, 3),
      Valor_p = format.pval(
        Valor_p,
        digits = 3,
        eps = 0.001
      )
    )
}

kable(  tabela_coeficientes(modelo1),  caption = "Modelo logístico preliminar")



#################################
#    ATUALIZAR CODE CHUNK VIF   #
#################################
# Cálculo do GVIF
resultado_gvif = car::vif(modelo1)

# Organização dos resultados
tabela_gvif = resultado_gvif %>%
  as.data.frame() %>%
  tibble::rownames_to_column("Termo") %>%
  dplyr::rename(
    Graus_liberdade = Df,
    GVIF_ajustado = `GVIF^(1/(2*Df))`
  )

knitr::kable(
  tabela_gvif,
  digits = 3,
  col.names = c(
    "Termo",
    "GVIF",
    "Graus de liberdade",
    "GVIF ajustado"
  ),
  caption = "Fatores generalizados de inflação da variância"
)


##########################
#  CODE CHUNK graf_gvif  #
##########################
# Limite equivalente a VIF = 5
limite_gvif = sqrt(5)

dados_grafico_gvif = tabela_gvif %>%
  mutate(
    Classificacao = if_else(
      GVIF_ajustado >= limite_gvif,
      "GVIF ajustado ≥ 2,24",
      "GVIF ajustado < 2,24"
    ),
    Termo = forcats::fct_reorder(
      Termo,
      GVIF_ajustado,
      .desc = TRUE
    )
  )

ggplot(
  dados_grafico_gvif,
  aes(
    x = Termo,
    y = GVIF_ajustado,
    fill = Classificacao
  )
) +
  geom_col(width = 0.65) +
  geom_text(
    aes(
      label = scales::number(
        GVIF_ajustado,
        accuracy = 0.01,
        decimal.mark = ","
      )
    ),
    hjust = -0.15,
    fontface = "bold",
    size = 3.5
  ) +
  geom_hline(
    yintercept = limite_gvif,
    linetype = "dashed",
    color = "#B0003A"
  ) +
  coord_flip() +
  scale_fill_manual(
    values = c(
      "GVIF ajustado < 2,24" = "#9296A0",
      "GVIF ajustado ≥ 2,24" = "#B0005A"
    )
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.12))
  ) +
  labs(
    title = "Fatores Generalizados de Inflação da Variância",
    subtitle = "O limite 2,24 equivale ao critério VIF = 5",
    x = NULL,
    y = "GVIF ajustado",
    fill = NULL
  ) +
  theme_minimal() +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold"),
    axis.title.x = element_text(face = "bold"),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank()
  )


#########################
#  CODE CHUNK aic_gvif  #
#########################
modelo_sem_renda = update(
  modelo1, # atualize o número do modelo
  . ~ . - renda_mensal
)

modelo_sem_limite = update(
  modelo1, # atualize o número do modelo
  . ~ . - limite_credito_cartao
)

AIC(
  modelo1,
  modelo_sem_renda,
  modelo_sem_limite
)


#############################
#  CODE CHUNK contribuicao  #
#############################
drop1(
  modelo1, # atualize o número do modelo
  test = "Chisq"
)


#############################
#  CODE CHUNK modelo_gvif2  #
#############################
# Atualizando o modelo
modelo2 = update( # atualize o número do modelo
  modelo1, # atualize o número do modelo
  . ~ . - limite_credito_cartao
)

# Cálculo do GVIF
resultado_gvif2 = car::vif(modelo2) # atualize o número do modelo

# Organização dos resultados
tabela_gvif2 = resultado_gvif2 %>%
  as.data.frame() %>%
  tibble::rownames_to_column("Termo") %>%
  dplyr::rename(
    Graus_liberdade = Df,
    GVIF_ajustado = `GVIF^(1/(2*Df))`
  )

knitr::kable(
  tabela_gvif2,
  digits = 3,
  col.names = c(
    "Termo",
    "GVIF",
    "Graus de liberdade",
    "GVIF ajustado"
  ),
  caption = "Fatores generalizados de inflação da variância do modelo 2" # atualize o número do modelo
)


#############################
#  CODE CHUNK grafico_vif2  #
#############################
# Limite equivalente a VIF = 5
limite_gvif = sqrt(5)

dados_grafico_gvif2 = tabela_gvif2 %>%
  mutate(
    Classificacao = if_else(
      GVIF_ajustado >= limite_gvif,
      "GVIF ajustado >= 2,24",
      "GVIF ajustado < 2,24"
    ),
    Termo = forcats::fct_reorder(
      Termo,
      GVIF_ajustado,
      .desc = TRUE
    )
  )

ggplot(
  dados_grafico_gvif2,
  aes(
    x = Termo,
    y = GVIF_ajustado,
    fill = Classificacao
  )
) +
  geom_col(width = 0.65) +
  geom_text(
    aes(
      label = scales::number(
        GVIF_ajustado,
        accuracy = 0.01,
        decimal.mark = ","
      )
    ),
    hjust = -0.15,
    fontface = "bold",
    size = 3.5
  ) +
  geom_hline(
    yintercept = limite_gvif,
    linetype = "dashed",
    color = "#B0003A"
  ) +
  coord_flip() +
  scale_fill_manual(
    values = c(
      "GVIF ajustado < 2,24" = "#9296A0",
      "GVIF ajustado >= 2,24" = "#B0005A"
    )
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.12))
  ) +
  labs(
    title = "Fatores Generalizados de Inflação da Variância - Modelo 2",
    subtitle = "O limite 2,24 equivale ao critério VIF = 5",
    x = NULL,
    y = "GVIF ajustado",
    fill = NULL
  ) +
  theme_minimal() +
  theme(
    legend.position = "top",
    plot.title = element_text(face = "bold"),
    axis.title.x = element_text(face = "bold"),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank()
  )


############################
#  CODE CHUNK selecao_aic  #
############################
modelo_base = modelo2 # atualize o número do modelo

modelo_aic = step(
  modelo_base,
  direction = "backward",
)

formula(modelo_aic)

kable(
  tabela_coeficientes(modelo_aic),
  caption = "Modelo selecionado pelo AIC"
)


#####################
#  CODE CHUNK odds  #
#####################
ic_wald = confint.default(modelo_aic)

tabela_or = tibble(
  Termo = names(coef(modelo_aic)),
  OR = exp(coef(modelo_aic)),
  IC_95_inferior = exp(ic_wald[, 1]),
  IC_95_superior = exp(ic_wald[, 2])
) %>%
  filter(Termo != "(Intercept)") %>%
  mutate(across(where(is.numeric), ~ round(.x, 3)))

kable(
  tabela_or,
  caption = "Razões de chances e intervalos de 95%"
)


############################
#  CODE CHUNK incrementos  #
############################
incrementos = c(
  idade = 1,
  renda_mensal = 1000,
  tempo_emprego_anos = 1,
  valor_emprestimo = 1000,
  score_credito = 50
)

termos = intersect(names(incrementos), names(coef(modelo_aic)))

tabela_inc=tibble(
  Termo = termos,
  Incremento = unname(incrementos[Termo]),
  OR_incremento = exp(coef(modelo_aic)[Termo] * Incremento),
  Variacao_percentual = 100 * (OR_incremento - 1)
) %>%
  mutate(across(where(is.numeric), ~ round(.x, 3)))

kable(
  tabela_inc,
  caption = "Tabela automática de incrementos"
)


################################
#  CODE CHUNK matriz_confusao  #
################################
# Cálculo das probabilidades de ocorrência na amostra
dados_teste = dados_teste %>%  
  mutate(    
    p_ocorrencia = predict(modelo_aic, newdata = dados_teste, type = "response")  
  )

# Classificação dos clientes
ponto_corte = 0.50 # MUDE SE NECESSARIO
dados_teste = dados_teste %>%  
  mutate(    
    classe_prevista = if_else(p_ocorrencia >= ponto_corte, "Sim", "Nao"),    
    classe_prevista = factor(classe_prevista, levels = c("Nao", "Sim"))
  )


# Matriz de confusão
matriz = table(Previsto = dados_teste$classe_prevista,  Real = dados_teste[[variavel_resposta]])

tab_matriz=cbind(matriz)
rownames(tab_matriz) = c("Previsto: 0", "Previsto: 1")
colnames(tab_matriz) = c("Real: 0", "Real: 1")

kable(tab_matriz, caption = "Matriz de confusão: ponto de corte = 0,50")


#########################
#  CODE CHUNK metricas  #
#########################
VN = matriz["Nao", "Nao"]
FN = matriz["Nao", "Sim"]
FP = matriz["Sim", "Nao"]
VP = matriz["Sim", "Sim"]

metricas = tibble(  
  Metrica = c(    
    "Acurácia", "Sensibilidade", "Especificidade",
    "Precisão (VPP)", "Valor preditivo negativo",    
    "Taxa de falsos positivos", "Taxa de falsos negativos"  ),  
  Valor = c(    
    (VP + VN) / sum(matriz),    
    VP / (VP + FN),    
    VN / (VN + FP),    
    VP / (VP + FP),    
    VN / (VN + FN),    
    FP / (FP + VN),    
    FN / (FN + VP)  
  )) %>%  
  mutate(Percentual = scales::percent(Valor, accuracy = 0.1))

kable(  
  dplyr::select(metricas, Metrica, Percentual),  
  caption = "Desempenho com ponto de corte = 0,50")

