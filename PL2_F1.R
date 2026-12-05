# =====================================================================
# PL2 - Estadistica inferencial
# Vueltas de los Grandes Premios ganados por Verstappen y Alonso
# Datos: winersf1.csv (Kaggle: Winners Formula 1 1950 to 2025)
# Etiquetas: [P1] [P3] [P6] [P7] [P8] [P9] [P10] = practica de la que sale
# cada comando. Estructura igual que el informe (apartados 3.1 a 3.4).
# IMPORTANTE: winersf1.csv debe estar en la carpeta del proyecto RStudio.
# Ejecutar todo: Ctrl+A y despues Ctrl+Intro.
# =====================================================================

# ---------------------------------------------------------------------
# 0. PAQUETES
# ---------------------------------------------------------------------
if (!require("BSDA")) install.packages("BSDA")         # [P8 3c] z.test
library(BSDA)                                          # [P1 4.4.2]
if (!require("car")) install.packages("car")           # [P7 1.1] qqPlot / [P8 2.2] leveneTest
library(car)
if (!require("ggplot2")) install.packages("ggplot2")   # [P8 3a] ggplot
library(ggplot2)

alfa = 1 - 0.95                                        # [P8 3a] nivel de significacion

# ---------------------------------------------------------------------
# 1. DATOS: MUESTRAS GRANDES (todos los GP de cada piloto)
# ---------------------------------------------------------------------
f1 = read.csv("winersf1.csv")                          # [P1 7]
nrow(f1)                                               # [P1 6] debe dar 1142

# Se filtra por el apellido (posiciones de texto), como en la PL1
es.verstappen = substr(f1$winner_name, start = 5, stop = 14) == "Verstappen"   # [P1 4.4.1]
es.alonso     = substr(f1$winner_name, start = 10, stop = 15) == "Alonso"
pilotos = f1[es.verstappen | es.alonso, ]              # [P1 6] / [P3 1.1]

verstappen = pilotos$laps[substr(pilotos$winner_name, 5, 14) == "Verstappen"]   # [P1 5]
alonso     = pilotos$laps[substr(pilotos$winner_name, 10, 15) == "Alonso"]

(nV = length(verstappen))                              # debe dar 65
(nA = length(alonso))                                  # debe dar 32

# ---------------------------------------------------------------------
# 2. DATOS: MUESTRAS PEQUENAS (20 GP de cada piloto, tomados de las grandes)
# Se generaron UNA VEZ con sample() (ver PL2_muestras_pequenas.R), repitiendo
# hasta superar Shapiro-Wilk y Levene (p-valor > 0.05), y se guardaron en
# archivos. Aqui se recuperan, como en la practica 8 (apartado 4a).
# ---------------------------------------------------------------------
write.csv2(verstappen, "vueltasverstappen.csv")        # [P8 4a] muestras grandes
write.csv2(alonso, "vueltasalonso.csv")

x = read.csv2("20vueltasverstappen.csv")               # [P8 4a]
(verstappen.peq = x$x)
x = read.csv2("20vueltasalonso.csv")
(alonso.peq = x$x)

(nV.p = length(verstappen.peq))                        # debe dar 20
(nA.p = length(alonso.peq))                            # debe dar 20

# Tabla 1: muestras ordenadas
sort(verstappen)                                       # [P1 5]
sort(verstappen.peq)
sort(alonso)
sort(alonso.peq)

# ---------------------------------------------------------------------
# 3.1 NORMALIDAD DE LOS DATOS (muestras pequenas)
# ---------------------------------------------------------------------
# Figura 1: histogramas con la curva Normal ([P6 2] hist/curve, [P8 4a] par)
L = seq(from = 25, to = 80, by = 5)                    # [P1 5]
par(mfrow = c(1, 2))                                   # [P1 8.3]
hist(verstappen.peq, breaks = L, freq = FALSE, ylim = c(0, 0.15), main = "Verstappen (muestra pequeña)", xlab = "Vueltas por Gran Premio", ylab = "Densidad")
curve(dnorm(x, mean(verstappen.peq), sd(verstappen.peq)), 30, 90, add = TRUE, col = "red")
hist(alonso.peq, breaks = L, freq = FALSE, ylim = c(0, 0.15), main = "Alonso (muestra pequeña)", xlab = "Vueltas por Gran Premio", ylab = "Densidad")
curve(dnorm(x, mean(alonso.peq), sd(alonso.peq)), 30, 90, add = TRUE, col = "red")
par(mfrow = c(1, 1))

# Figura 2: diagramas QQ con region de aceptacion del 95% ([P7 1.1] qqPlot)
par(mfrow = c(1, 2))
qqPlot(verstappen.peq, main = "Verstappen (muestra pequeña)")
qqPlot(alonso.peq, main = "Alonso (muestra pequeña)")
par(mfrow = c(1, 1))

# Tabla 2: test de Shapiro-Wilk ([P8 2.1])
shapiro.test(verstappen.peq)
shapiro.test(alonso.peq)

# ---------------------------------------------------------------------
# 3.2 HOMOGENEIDAD DE VARIANZAS (muestras pequenas): test de Levene [P8 2.2]
# ---------------------------------------------------------------------
dV = data.frame(VALOR = verstappen.peq, MUESTRA = rep(c("Verstappen"), times = 20))   # [P8 2.2]
dA = data.frame(VALOR = alonso.peq, MUESTRA = rep(c("Alonso"), times = 20))
d = rbind(dV, dA)
leveneTest(d$VALOR, d$MUESTRA)

# ---------------------------------------------------------------------
# 3.3 INTERVALOS DE CONFIANZA
# ---------------------------------------------------------------------
(z = qnorm(1 - alfa/2, 0, 1))                          # [P7 1]

# ---- 3.3.1 Intervalos para las medias poblacionales ([P7 2] y [P7 3])
# Muestras grandes (z)
mV = mean(verstappen)
sV = sd(verstappen)
mA = mean(alonso)
sA = sd(alonso)
(LiV = mV - z*(sV/sqrt(nV)))
(LsV = mV + z*(sV/sqrt(nV)))
(LiA = mA - z*(sA/sqrt(nA)))
(LsA = mA + z*(sA/sqrt(nA)))

# Muestras pequenas (t)
mV.p = mean(verstappen.peq)
sV.p = sd(verstappen.peq)
mA.p = mean(alonso.peq)
sA.p = sd(alonso.peq)
t.V = qt(1 - alfa/2, nV.p - 1)                         # [P7 1]
t.A = qt(1 - alfa/2, nA.p - 1)
(LiV.p = mV.p - t.V*(sV.p/sqrt(nV.p)))
(LsV.p = mV.p + t.V*(sV.p/sqrt(nV.p)))
(LiA.p = mA.p - t.A*(sA.p/sqrt(nA.p)))
(LsA.p = mA.p + t.A*(sA.p/sqrt(nA.p)))

# Tablas 3 y 4 (resumen redondeado para copiar al informe)
tabla3 = data.frame(Medida = c("Tamano muestra", "Media muestral", "Limite inferior IC", "Limite superior IC"),
                    Verstappen = c(nV, round(mV, 2), round(LiV, 2), round(LsV, 2)),
                    Alonso = c(nA, round(mA, 2), round(LiA, 2), round(LsA, 2)))
tabla3
tabla4 = data.frame(Medida = c("Tamano muestra", "Media muestral", "Limite inferior IC", "Limite superior IC"),
                    Verstappen = c(nV.p, round(mV.p, 2), round(LiV.p, 2), round(LsV.p, 2)),
                    Alonso = c(nA.p, round(mA.p, 2), round(LiA.p, 2), round(LsA.p, 2)))
tabla4

# Figura 3: intervalos para la media de cada piloto ([P8 3a] ggplot)
datos.grafico = data.frame(
  grupo = c("Verstappen (muestra grande)", "Alonso (muestra grande)", "Verstappen (muestra pequeña)", "Alonso (muestra pequeña)"),
  media = c(mV, mA, mV.p, mA.p),
  li = c(LiV, LiA, LiV.p, LiA.p),
  ls = c(LsV, LsA, LsV.p, LsA.p)
)
datos.grafico$grupo = factor(datos.grafico$grupo, levels = datos.grafico$grupo)   # mantiene el orden indicado
fig3 = ggplot(datos.grafico, aes(x = grupo, y = media)) + ylim(50, 70) +
  xlab("Piloto") + ylab("Media poblacional (vueltas por Gran Premio)") +
  geom_point(size = 3) +
  geom_text(aes(y = media, label = round(media, 2)), hjust = 1.5, size = 3) +
  geom_errorbar(aes(ymin = li, ymax = ls), width = 0.05) +
  geom_text(aes(y = li, label = round(li, 2)), vjust = 1.5, hjust = 0.5, size = 3, color = "blue") +
  geom_text(aes(y = ls, label = round(ls, 2)), vjust = -0.5, hjust = 0.5, size = 3, color = "red") +
  ggtitle("Intervalos al 95% para la media poblacional de cada piloto") +
  theme(plot.title = element_text(hjust = 0.5))
print(fig3)

# ---- 3.3.2 Intervalos para la diferencia de medias ([P8 1] tabla de formulas)
# Muestras grandes (z, varianzas desconocidas, n y m >= 30)
(dif.g = mV - mA)
(Li.dif.g = mV - mA - z*sqrt((sV^2/nV) + (sA^2/nA)))
(Ls.dif.g = mV - mA + z*sqrt((sV^2/nV) + (sA^2/nA)))

# Muestras pequenas (t, varianzas iguales segun el test de Levene)
(sp = sqrt(((nV.p - 1)*sV.p^2 + (nA.p - 1)*sA.p^2) / (nV.p + nA.p - 2)))
(t.dif = qt(1 - alfa/2, nV.p + nA.p - 2))
(dif.p = mV.p - mA.p)
(Li.dif.p = mV.p - mA.p - t.dif*sp*sqrt((1/nV.p) + (1/nA.p)))
(Ls.dif.p = mV.p - mA.p + t.dif*sp*sqrt((1/nV.p) + (1/nA.p)))

# Comprobacion con funciones de R ([P8 3c] z.test, [P8 4d] t.test)
z.test(verstappen, alonso, sigma.x = sV, sigma.y = sA, conf.level = 0.95)
t.test(verstappen.peq, alonso.peq, conf.level = 0.95, var.equal = TRUE)

# Tabla 5
tabla5 = data.frame(Medida = c("Diferencia de medias muestrales", "Limite inferior IC", "Limite superior IC"),
                    Muestras.grandes = c(round(dif.g, 2), round(Li.dif.g, 2), round(Ls.dif.g, 2)),
                    Muestras.pequenas = c(round(dif.p, 2), round(Li.dif.p, 2), round(Ls.dif.p, 2)))
tabla5

# Figura 4: intervalos para la diferencia de medias ([P8 4e])
datos.grafico = data.frame(
  tamano = c("Muestras grandes", "Muestras pequeñas"),
  dif.medias = c(dif.g, dif.p),
  li = c(Li.dif.g, Li.dif.p),
  ls = c(Ls.dif.g, Ls.dif.p)
)
fig4 = ggplot(datos.grafico, aes(x = tamano, y = dif.medias)) + ylim(-12, 12) +
  xlab("Tamaño de las muestras") + ylab("Diferencia de medias poblacionales (vueltas)") +
  geom_point(size = 3) +
  geom_text(aes(y = dif.medias, label = round(dif.medias, 2)), hjust = 1.5, size = 3) +
  geom_errorbar(aes(ymin = li, ymax = ls), width = 0.05) +
  geom_text(aes(y = li, label = round(li, 2)), vjust = 1.5, hjust = 0.5, size = 3, color = "blue") +
  geom_text(aes(y = ls, label = round(ls, 2)), vjust = -0.5, hjust = 0.5, size = 3, color = "red") +
  ggtitle("Intervalo al 95% para la diferencia de medias (Verstappen - Alonso)") +
  theme(plot.title = element_text(hjust = 0.5))
print(fig4)

# ---- 3.3.3 Intervalos para proporciones (muestras grandes) ([P7 4])
# Tipos de Gran Premio segun sus vueltas (los mismos intervalos de la PL1):
#   Corto: menos de 55 vueltas | Medio: de 55 a menos de 65 | Largo: 65 o mas
ngV = c(length(verstappen[verstappen < 55]),
        length(verstappen[verstappen >= 55 & verstappen < 65]),
        length(verstappen[verstappen >= 65]))          # [P7 1.1] length(x[condicion])
ngA = c(length(alonso[alonso < 55]),
        length(alonso[alonso >= 55 & alonso < 65]),
        length(alonso[alonso >= 65]))
ngV                                                    # 17 21 27
ngA                                                    # 5 16 11
(pV = ngV/nV)
(pA = ngA/nA)
(LiV.pr = pV - z*sqrt(pV*(1 - pV)/nV))
(LsV.pr = pV + z*sqrt(pV*(1 - pV)/nV))
(LiA.pr = pA - z*sqrt(pA*(1 - pA)/nA))
(LsA.pr = pA + z*sqrt(pA*(1 - pA)/nA))

# Tabla 6
tabla6 = data.frame(Tipo = c("Corto", "Medio", "Largo"),
                    Prop.Verstappen = round(pV, 2), Li.Verstappen = round(LiV.pr, 2), Ls.Verstappen = round(LsV.pr, 2),
                    Prop.Alonso = round(pA, 2), Li.Alonso = round(LiA.pr, 2), Ls.Alonso = round(LsA.pr, 2))
tabla6

# Figura 5: intervalos para las proporciones ([P7 4] / [P8 6a])
datos.grafico = data.frame(
  grupo = c("Cortos (Verstappen)", "Cortos (Alonso)", "Medios (Verstappen)", "Medios (Alonso)", "Largos (Verstappen)", "Largos (Alonso)"),
  prop = c(pV[1], pA[1], pV[2], pA[2], pV[3], pA[3]),
  li = c(LiV.pr[1], LiA.pr[1], LiV.pr[2], LiA.pr[2], LiV.pr[3], LiA.pr[3]),
  ls = c(LsV.pr[1], LsA.pr[1], LsV.pr[2], LsA.pr[2], LsV.pr[3], LsA.pr[3])
)
datos.grafico$grupo = factor(datos.grafico$grupo, levels = datos.grafico$grupo)
fig5 = ggplot(datos.grafico, aes(x = grupo, y = prop)) + ylim(0, 1) +
  xlab("Tipo de Gran Premio") + ylab("Proporción poblacional") +
  geom_point(size = 3) +
  geom_text(aes(y = prop, label = round(prop, 2)), hjust = 1.5, size = 3) +
  geom_errorbar(aes(ymin = li, ymax = ls), width = 0.05) +
  geom_text(aes(y = li, label = round(li, 2)), vjust = 1.5, hjust = 0.5, size = 3, color = "blue") +
  geom_text(aes(y = ls, label = round(ls, 2)), vjust = -0.5, hjust = 0.5, size = 3, color = "red") +
  ggtitle("Intervalos al 95% para la proporción poblacional de cada tipo de Gran Premio") +
  theme(plot.title = element_text(hjust = 0.5))
print(fig5)

# ---- 3.3.4 Intervalo para la diferencia de proporciones ([P8 1] y [P8 6])
(dif.pr = pV - pA)
(Li.dif.pr = pV - pA - z*sqrt((pV*(1 - pV)/nV) + (pA*(1 - pA)/nA)))
(Ls.dif.pr = pV - pA + z*sqrt((pV*(1 - pV)/nV) + (pA*(1 - pA)/nA)))

# Comprobacion con prop.test ([P8 6c]) para cada tipo de Gran Premio
prop.test(c(ngV[1], ngA[1]), c(nV, nA), conf.level = 1 - alfa, correct = FALSE)
prop.test(c(ngV[2], ngA[2]), c(nV, nA), conf.level = 1 - alfa, correct = FALSE)
prop.test(c(ngV[3], ngA[3]), c(nV, nA), conf.level = 1 - alfa, correct = FALSE)

# Tabla 7
tabla7 = data.frame(Tipo = c("Corto", "Medio", "Largo"),
                    Dif.proporciones = round(dif.pr, 2), Limite.inferior = round(Li.dif.pr, 2), Limite.superior = round(Ls.dif.pr, 2))
tabla7

# Figura 6: intervalos para la diferencia de proporciones ([P8 6d])
datos.grafico = data.frame(
  tipo = c("Cortos", "Medios", "Largos"),
  dif.prop = dif.pr,
  li = Li.dif.pr,
  ls = Ls.dif.pr
)
datos.grafico$tipo = factor(datos.grafico$tipo, levels = datos.grafico$tipo)
fig6 = ggplot(datos.grafico, aes(x = tipo, y = dif.prop)) + ylim(-0.5, 0.5) +
  xlab("Tipo de Gran Premio") + ylab("Diferencia de proporciones poblacionales") +
  geom_point(size = 3) +
  geom_text(aes(y = dif.prop, label = round(dif.prop, 2)), hjust = 1.5, size = 3) +
  geom_errorbar(aes(ymin = li, ymax = ls), width = 0.05) +
  geom_text(aes(y = li, label = round(li, 2)), vjust = 1.5, hjust = 0.5, size = 3, color = "blue") +
  geom_text(aes(y = ls, label = round(ls, 2)), vjust = -0.5, hjust = 0.5, size = 3, color = "red") +
  ggtitle("Intervalos al 95% para la diferencia de proporciones (Verstappen - Alonso)") +
  theme(plot.title = element_text(hjust = 0.5))
print(fig6)

# ---------------------------------------------------------------------
# 3.4 CONTRASTES DE HIPOTESIS (todos bilaterales, nivel de significacion 0.05)
# ---------------------------------------------------------------------
# ---- 3.4.1 Diferencia de medias: H0: mu_V = mu_A  vs  HA: mu_V distinta de mu_A
# Muestras grandes ([P9 6 y 7]): region de aceptacion (-z, z)
(zo = (mV - mA)/sqrt((sV^2/nV) + (sA^2/nA)))
(z.alfa.medios = qnorm(1 - alfa/2, 0, 1))
(-z.alfa.medios <= zo) & (zo <= z.alfa.medios)         # TRUE = dentro de la region: no se rechaza H0
(p.valor.med.g = 2*(1 - pnorm(abs(zo), 0, 1)))
z.test(verstappen, alonso, alternative = "two.sided", sigma.x = sV, sigma.y = sA, conf.level = 0.95)

# Muestras pequenas ([P9 8]): varianzas iguales, region (-t, t) con n+m-2 grados de libertad
(to = (mV.p - mA.p)/(sp*sqrt((1/nV.p) + (1/nA.p))))
(t.alfa.medios = qt(1 - alfa/2, nV.p + nA.p - 2))
(-t.alfa.medios <= to) & (to <= t.alfa.medios)
(p.valor.med.p = 2*(1 - pt(abs(to), nV.p + nA.p - 2)))
t.test(verstappen.peq, alonso.peq, alternative = "two.sided", conf.level = 0.95, var.equal = TRUE)

# Tabla 8
tabla8 = data.frame(Muestras = c("Grandes", "Pequenas"),
                    Estadistico = c(round(zo, 2), round(to, 2)),
                    Region.aceptacion = c(paste("(", round(-z.alfa.medios, 2), ", ", round(z.alfa.medios, 2), ")", sep = ""),
                                          paste("(", round(-t.alfa.medios, 2), ", ", round(t.alfa.medios, 2), ")", sep = "")),
                    p.valor = c(round(p.valor.med.g, 3), round(p.valor.med.p, 3)))
tabla8

# ---- 3.4.2 Diferencia de medianas (no parametrico, [P10 4] Mann-Whitney-Wilcoxon)
# H0: M_V = M_A  vs  HA: M_V distinta de M_A
median(verstappen)                                     # [P2] mediana muestral
median(alonso)
median(verstappen.peq)
median(alonso.peq)

# Muestras grandes
(test.med.g = wilcox.test(verstappen, alonso, paired = FALSE, alternative = "two.sided", conf.level = 0.95, exact = FALSE))
(Wo.g = test.med.g$statistic)                          # [P10 Anexo]
(Uo.g = Wo.g + nV*(nV + 1)/2)
(sigma.g = sqrt(nV*nA*(nV + nA + 1)/12))
(zo.med.g = (Wo.g - nV*nA/2)/sigma.g)
(-z.alfa.medios <= zo.med.g) & (zo.med.g <= z.alfa.medios)
(p.valor.mediana.g = test.med.g$p.value)

# Muestras pequenas
(test.med.p = wilcox.test(verstappen.peq, alonso.peq, paired = FALSE, alternative = "two.sided", conf.level = 0.95, exact = FALSE))
(Wo.p = test.med.p$statistic)
(Uo.p = Wo.p + nV.p*(nV.p + 1)/2)
(sigma.p = sqrt(nV.p*nA.p*(nV.p + nA.p + 1)/12))
(zo.med.p = (Wo.p - nV.p*nA.p/2)/sigma.p)
(-z.alfa.medios <= zo.med.p) & (zo.med.p <= z.alfa.medios)
(p.valor.mediana.p = test.med.p$p.value)

# Tabla 9
tabla9 = data.frame(Muestras = c("Grandes", "Pequenas"),
                    Mediana.Verstappen = c(median(verstappen), median(verstappen.peq)),
                    Mediana.Alonso = c(median(alonso), median(alonso.peq)),
                    Uo = c(as.numeric(Uo.g), as.numeric(Uo.p)),
                    Zo = c(round(as.numeric(zo.med.g), 2), round(as.numeric(zo.med.p), 2)),
                    p.valor = c(round(p.valor.mediana.g, 3), round(p.valor.mediana.p, 3)))
tabla9

# ---- 3.4.3 Diferencia de proporciones ([P9 9 y 10]), muestras grandes
# H0: p_V = p_A  vs  HA: p_V distinta de p_A, para cada tipo de Gran Premio
(zo.pr = (pV - pA)/sqrt((pV*(1 - pV)/nV) + (pA*(1 - pA)/nA)))
(-z.alfa.medios <= zo.pr) & (zo.pr <= z.alfa.medios)   # un valor por tipo: Corto, Medio, Largo
(p.valor.pr = 2*(1 - pnorm(abs(zo.pr), 0, 1)))

# Comprobacion del p-valor con prop.test ([P9 10 c]); su p-valor es similar
prop.test(c(ngV[1], ngA[1]), c(nV, nA), alternative = "two.sided", conf.level = 0.95, correct = FALSE)
prop.test(c(ngV[2], ngA[2]), c(nV, nA), alternative = "two.sided", conf.level = 0.95, correct = FALSE)
prop.test(c(ngV[3], ngA[3]), c(nV, nA), alternative = "two.sided", conf.level = 0.95, correct = FALSE)

# Tabla 10
tabla10 = data.frame(Tipo = c("Corto", "Medio", "Largo"),
                     Zo = round(zo.pr, 2),
                     Region.aceptacion = paste("(", round(-z.alfa.medios, 2), ", ", round(z.alfa.medios, 2), ")", sep = ""),
                     p.valor = round(p.valor.pr, 2))
tabla10

# ---------------------------------------------------------------------
# 4. EXTRA: GRAFICOS INTERACTIVOS (paquete plotly; no es de las practicas)
# Se guardan como archivos .html que se abren en el navegador: al pasar el
# raton por encima salen los valores. Para verlos en RStudio: ggplotly(fig3)
# ---------------------------------------------------------------------
if (!require("plotly")) install.packages("plotly")
library(plotly)

# Versiones interactivas de las figuras 3 a 6 de intervalos de confianza
htmlwidgets::saveWidget(ggplotly(fig3), "figura3_interactiva.html", selfcontained = TRUE)
htmlwidgets::saveWidget(ggplotly(fig4), "figura4_interactiva.html", selfcontained = TRUE)
htmlwidgets::saveWidget(ggplotly(fig5), "figura5_interactiva.html", selfcontained = TRUE)
htmlwidgets::saveWidget(ggplotly(fig6), "figura6_interactiva.html", selfcontained = TRUE)

# Diagrama adicional: cada Gran Premio ganado como un punto (al pasar el raton
# sale el nombre del Gran Premio y el ano)
fig7 = plot_ly(pilotos, x = ~year, y = ~laps, color = ~winner_name, colors = c("orange", "blue"),
               type = "scatter", mode = "markers", text = ~paste(grand_prix, year), hoverinfo = "text+y") %>%
  layout(title = "Vueltas de cada Gran Premio ganado, por año",
         xaxis = list(title = "Año"), yaxis = list(title = "Vueltas por Gran Premio"))
htmlwidgets::saveWidget(fig7, "figura7_interactiva.html", selfcontained = TRUE)
