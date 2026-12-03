################################################################
# Encontrar sensibilidade e especificidade com base no pcorte: #
################################################################
pROC::coords(
  roc_obj,
  x = informar pcorte,
  input = "threshold",
  ret = c(
    "threshold",
    "sensitivity",
    "specificity"
  ),
  transpose = FALSE
)

###########################################################
# Encontrar o corte associado a uma sensibilidade mínima: #
###########################################################
sensibilidade_desejada = informar o valor minimo

pontos_roc = pROC::coords(
  roc_obj,
  x = "all",
  ret = c(
    "threshold",
    "sensitivity",
    "specificity"
  ),
  transpose = FALSE
)

corte_sensibilidade = pontos_roc %>%
  filter(
    is.finite(threshold),
    sensitivity >= sensibilidade_desejada
  ) %>%
  arrange(
    desc(specificity)
  ) %>%
  slice(1) %>%
  mutate(
    taxa_falsos_positivos = 1 - specificity
  )

corte_sensibilidade

######################################################################
# Encontrar o corte associado a uma taxa de falsos positivos máxima: #
######################################################################
TFP_maxima = informar TFP maxima

pontos_roc = pROC::coords(
  roc_obj,
  x = "all",
  ret = c(
    "threshold",
    "sensitivity",
    "specificity"
  ),
  transpose = FALSE
)

corte_TFP = pontos_roc %>%
  filter(
    is.finite(threshold)
  ) %>%
  mutate(
    TFP = 1 - specificity
  ) %>%
  filter(
    TFP <= TFP_maxima
  ) %>%
  arrange(
    desc(sensitivity)
  ) %>%
  slice(1)

corte_TFP

