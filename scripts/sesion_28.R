library(tidyverse)
#install.packages("car")
#install.packages("lmtest")
library(car)      # residualPlots, crPlots
library(lmtest)   # bptest, dwtest

View(mtcars)

###### Encontrar la regresión lineal de mpg (millas por galón)
###### respecto de wt, hp, qsec, am

mis_autos = mtcars[,c("wt","hp","qsec","am","mpg")]
mis_autos
mis_autos_predictoras = mtcars[,c("wt","hp","qsec","am")]

mis_autos_est = as.data.frame(scale(mis_autos_predictoras))
mis_autos_est$mpg = mis_autos$mpg

View(mis_autos_est)

mi_modelo = lm(mpg ~ wt + hp + qsec + am, data=mis_autos_est)
summary(mi_modelo)

##### mpg = 20.0906 -3.1683*wt -1.2099*hp +1.4485*qsec +1.4598*am 

mi_modelo_simplificado = step(mi_modelo)
summary(mi_modelo_simplificado)

##### En el modelo simplificado
##### mpg = 20.0906 -3.8321*wt +2.1906*qsec +1.4650*am 







