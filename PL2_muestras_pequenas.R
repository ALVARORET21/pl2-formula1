# =====================================================================
# PL2 - Generacion de las muestras pequenas con sample()
# EJECUTAR A MANO (seleccionar lineas y Ctrl+Intro), UNA SOLA VEZ.
# NO forma parte del script principal PL2_F1.R, que lee los archivos que
# se guardan aqui. Asi, al ejecutar PL2_F1.R siempre salen los mismos
# resultados que en el informe (como en la practica 8, apartado 4a:
# "si borramos las variables podemos recuperar los datos").
# =====================================================================

# ---------------------------------------------------------------------
# 0. PAQUETE Y DATOS (se ejecuta una vez)
# ---------------------------------------------------------------------
if (!require("car")) install.packages("car")           # [P8 2.2] leveneTest
library(car)

f1 = read.csv("winersf1.csv")                          # [P1 7]
verstappen = f1$laps[substr(f1$winner_name, 5, 14) == "Verstappen"]    # [P1 4.4.1] / [P1 5]
alonso     = f1$laps[substr(f1$winner_name, 10, 15) == "Alonso"]

# ---------------------------------------------------------------------
# PASO 1: generar las muestras y comprobar las 3 condiciones
# REPETIR ESTE BLOQUE (seleccionarlo entero y Ctrl+Intro) hasta que:
#   - Shapiro de Verstappen: p-value > 0.05
#   - Shapiro de Alonso:     p-value > 0.05
#   - Levene:                Pr(>F) > 0.05
# Suelen hacer falta unos 6 intentos.
# ---------------------------------------------------------------------
(verstappen.peq = sample(verstappen, 20))              # [P8 4a] sample
(alonso.peq = sample(alonso, 20))

shapiro.test(verstappen.peq)                           # [P8 2.1]
shapiro.test(alonso.peq)

dV = data.frame(VALOR = verstappen.peq, MUESTRA = rep(c("Verstappen"), times = 20))   # [P8 2.2]
dA = data.frame(VALOR = alonso.peq, MUESTRA = rep(c("Alonso"), times = 20))
d = rbind(dV, dA)
leveneTest(d$VALOR, d$MUESTRA)

# ---------------------------------------------------------------------
# PASO 2: cuando se cumplan las 3 condiciones, GUARDAR las muestras
# (ejecutar solo estas dos lineas, una vez)
# ---------------------------------------------------------------------
write.csv2(verstappen.peq, "20vueltasverstappen.csv")  # [P8 4a]
write.csv2(alonso.peq, "20vueltasalonso.csv")
