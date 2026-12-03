########################
# GRAFICO DE INTERACAO #
########################
with(dataframe,
     interaction.plot(
       x.factor     = variavel_eixox,
       trace.factor = variavel_linhas,
       response     = variavel_resposta,
       fun          = mean,
       type         = "b",
       pch          = c(16, 17),
       col          = c("cor1", "cor2",etc),
       lwd          = 2,
       xlab         = "titulo do eixo x",
       ylab         = "titulo do eixo y",
       trace.label  = "titulo das linhas"
     ))

#############
# INTERACAO #
#############
modelo_aditivo =
  lm(resposta ~ quali1 + quali2,
     data = dataframe)

modelo_interacoes =
  lm(resposta ~ quali1 * quali2,
     data = dataframe)

################################
# MODELO COM INTERAÇÃO É ÚTIL? #
################################
summary(modelo_interacoes)


###############################
# INTERAÇÃO MELHORA O MODELO? #
###############################
anova(modelo_aditivo, modelo_interacoes)


#############################
# TESTE PARA CADA INTERAÇÃO #
#############################
drop1(modelo_interacoes, test = "F")

#####################
# MÉTODO DE SELEÇÃO #
#####################
library(MASS)

modelo_final =
  stepAIC(
    modelo_interacoes,
    direction = "backward"
  )

formula(modelo_final)

################
# MODELO FINAL #
################
resumo3 = summary(modelo_interacoes)
tabela5 = round(resumo3$coefficients,2) # guarda
# os coeficientes apenas com duas casas decimais
tabela6 = round(confint(modelo_interacoes, level = 0.95),2)
# guarda o LI e LS com 95% de confiança para os 
# coeficientes apenas com duas casas decimais

kable(tabela5,caption="Estimativa dos coeficientes e teste de hipóteses com interação") # formata a 
# tabela 5 e adiciona um título (caption)
kable(tabela6,caption="Intervalo de confiança dos coeficientes com interação") # formata a tabela 6 e 
# adiciona um título (caption)


##############
# R-QUADRADO #
##############
cat("O valor do R-quadrado AJUSTADO é: ", round(resumo3$adj.r.squared*100,2),"%")

#######################
# GRÁFICO DE RESÍDUOS #
#######################
par(mfrow = c(2, 2))
plot(modelo_final)

############
# PREVISAO #
############
newdata = data.frame(quali1 = "categoria", quali2="categoria",etc)

tabela7=round(predict(modelo_final, newdata, interval = "confidence", level= 0.95),2)

kable(tabela7,caption="Previsão e intervalo de confiança da previsão")
