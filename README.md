# Análisis inferencial del número de vueltas de los Grandes Premios de Fórmula 1 ganados por Max Verstappen y Fernando Alonso

Estadística – PL2: Informe de estadística inferencial · Universidad de Alcalá · Autor: Álvaro Rojo Doñoro

**Contenido del repositorio:** este informe (`README.md`), las figuras (`img/`), el código en R (`codigo/`), los datos (`datos/`) y las versiones interactivas de los diagramas (`interactivos/`).

**Diagramas interactivos** (al pasar el ratón por encima salen los valores):
[Figura 3](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura3_interactiva.html) ·
[Figura 4](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura4_interactiva.html) ·
[Figura 5](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura5_interactiva.html) ·
[Figura 6](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura6_interactiva.html) ·
[Diagrama adicional: vueltas de cada Gran Premio por año](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura7_interactiva.html)

## 1. Introducción

### 1.1 Contexto

El Campeonato del Mundo de Fórmula 1 se disputa desde 1950 y se compone de carreras denominadas Grandes Premios (GP). El número de vueltas que se completan en un GP depende fundamentalmente de la longitud del circuito, ya que la distancia total de la carrera es aproximadamente la misma en todos los GP. Entre los pilotos con más victorias en la historia del campeonato se encuentran el neerlandés Max Verstappen y el español Fernando Alonso, ambos con más de 30 GP ganados. En un análisis descriptivo previo de estos GP se observó que ambos pilotos presentan valores similares del número de vueltas. En este informe se pretende comprobar, mediante técnicas de estadística inferencial, si esa similitud puede extenderse a las poblaciones de las que proceden los datos.

### 1.2 Objetivo

El objetivo de la investigación llevada a cabo ha sido «realizar un análisis estadístico inferencial del número de vueltas de los Grandes Premios de Fórmula 1 ganados por Max Verstappen y por Fernando Alonso, comprobando si hay diferencias significativas entre los Grandes Premios ganados por uno y por otro».

### 1.3 Alcance

La investigación se limita a los GP del Campeonato del Mundo de Fórmula 1 celebrados entre 1950 y 2025 que figuran en el conjunto de datos utilizado, y concretamente a los GP ganados por Max Verstappen o por Fernando Alonso.

## 2. Metodología

### 2.1 Poblaciones y propiedad estudiada

Las poblaciones sobre las que se realizará la inferencia son dos y se desconoce su tamaño:

- GP del Campeonato del Mundo de Fórmula 1 ganados por Max Verstappen.
- GP del Campeonato del Mundo de Fórmula 1 ganados por Fernando Alonso.

Un individuo de cada población representa un GP del Campeonato del Mundo de Fórmula 1 ganado por el piloto correspondiente.

La propiedad de los individuos de las poblaciones que se ha utilizado en el estudio es «Número de vueltas completadas en un Gran Premio de Fórmula 1», numérica discreta, con valores enteros positivos. Se desconoce su varianza poblacional.

### 2.2 Muestras y origen de los datos

Los datos proceden del conjunto «Winners Formula 1 1950 to 2025», publicado en la plataforma Kaggle y disponible en https://www.kaggle.com/datasets/julianbloise/winners-formula-1-1950-to-2025, que se ha guardado en el archivo «winersf1.csv» (carpeta `datos/`). Cada fila del archivo corresponde a un GP e incluye, entre otras propiedades, el piloto ganador y el número de vueltas completadas.

Se han seleccionado dos muestras de cada población para realizar el estudio:

- Muestras grandes: se han utilizado los 65 GP ganados por Max Verstappen y los 32 GP ganados por Fernando Alonso que figuran en el archivo.
- Muestras pequeñas: para comparar resultados utilizando también muestras pequeñas, se ha seleccionado aleatoriamente, mediante la función sample de R, una muestra de 20 GP de los ganados por cada piloto, a partir de las respectivas muestras grandes. La selección se ha repetido hasta que ambas muestras superaron el test de normalidad y el test de homogeneidad de varianzas. Las muestras pequeñas se han guardado en los archivos «20vueltasverstappen.csv» y «20vueltasalonso.csv».

Las muestras, ordenadas de menor a mayor, son las que se muestran en la tabla 1.

**Tabla 1. Muestras utilizadas en el informe**

| Piloto | Tamaño de la muestra | Muestra (vueltas por Gran Premio) |
|---|---|---|
| Verstappen | Grande (65) | 1 28 44 44 50 50 50 51 51 52 52 53 53 53 53 53 53 55 56 56 56 56 56 57 57 57 57 57 57 58 58 58 58 63 63 63 63 64 66 66 66 66 69 70 70 70 70 70 71 71 71 71 71 71 71 71 71 71 71 71 72 72 72 78 78 |
| Verstappen | Pequeña (20) | 44 53 53 53 53 56 58 63 66 66 69 70 70 70 70 71 72 72 78 78 |
| Alonso | Grande (32) | 49 52 53 53 53 55 56 56 56 56 56 57 57 57 57 59 60 60 61 61 62 66 66 67 67 67 67 70 70 70 78 78 |
| Alonso | Pequeña (20) | 49 53 53 53 56 56 56 57 57 57 59 60 61 61 62 66 67 67 70 78 |

### 2.3 Normalidad de los datos

Se ha realizado una comprobación de la normalidad de los datos de las muestras pequeñas, y han superado la prueba de normalidad. En el caso de las muestras grandes, como su tamaño es mayor que 30, no es necesario comprobar la normalidad para los contrastes paramétricos, aplicando el Teorema Central del Límite. No obstante, dado que los datos de las muestras grandes presentan cierta asimetría, según se observó en el análisis descriptivo previo, se ha planteado además un contraste no paramétrico sobre las medianas, que no exige normalidad.

### 2.4 Homogeneidad de las varianzas

Dado que, tanto el cálculo de intervalos de confianza para la diferencia de medias poblacionales como el contraste de hipótesis para la diferencia de medias poblacionales, cuando se utilizan muestras pequeñas, se realizan de forma diferente en función de si las varianzas de las dos poblaciones son iguales o no, se ha realizado una comprobación de homogeneidad de las varianzas a partir de los datos de las muestras pequeñas, obteniéndose que son varianzas homogéneas.

### 2.5 Hipótesis

Para plantear las hipótesis sobre proporciones, los GP se han clasificado en tres tipos según su número de vueltas, con los mismos intervalos utilizados en el análisis descriptivo previo:

- GP corto: menos de 55 vueltas, es decir, número de vueltas en el rango [0, 55).
- GP medio: de 55 vueltas a menos de 65 vueltas, es decir, en el rango [55, 65).
- GP largo: 65 vueltas o más, es decir, en el rango [65, 80].

La investigación pretende comprobar si se cumplen las siguientes hipótesis. Todos los contrastes se han planteado de forma bilateral, con un nivel de significación de 0.05, es decir, con una confianza del 95%.

1. Hipótesis: Existe una diferencia significativa entre la media del número de vueltas de los GP ganados por Max Verstappen y la media del número de vueltas de los GP ganados por Fernando Alonso.
2. Hipótesis: Existe una diferencia significativa entre la mediana del número de vueltas de los GP ganados por Max Verstappen y la mediana del número de vueltas de los GP ganados por Fernando Alonso.
3. Hipótesis: Existe una diferencia significativa entre la proporción de GP cortos entre los ganados por Max Verstappen y la proporción de GP cortos entre los ganados por Fernando Alonso.
4. Hipótesis: Existe una diferencia significativa entre la proporción de GP medios entre los ganados por Max Verstappen y la proporción de GP medios entre los ganados por Fernando Alonso.
5. Hipótesis: Existe una diferencia significativa entre la proporción de GP largos entre los ganados por Max Verstappen y la proporción de GP largos entre los ganados por Fernando Alonso.

### 2.6 Herramientas

Se han procesado los datos utilizando la aplicación RStudio para Windows, versión 2026.09.0+174, y los paquetes: «BSDA», para utilizar la función z.test al comprobar los intervalos de confianza y los contrastes de hipótesis sobre muestras grandes; «car», para dibujar diagramas QQ para la comprobación de normalidad de los datos y realizar el test de Levene sobre la homogeneidad de varianzas; «ggplot2», para dibujar los diagramas de los intervalos de confianza; y «plotly», junto con «htmlwidgets», para generar las versiones interactivas de los diagramas.

## 3. Resultados

En este apartado se presentan los resultados obtenidos, que son la comprobación de la normalidad y de la homogeneidad de varianzas de las muestras pequeñas, los intervalos de confianza y los resultados de los contrastes de hipótesis planteados, con sus regiones de aceptación y p-valores.

### 3.1 Normalidad de los datos (muestras pequeñas)

Se ha realizado una comprobación visual para cada una de las muestras pequeñas de tamaño 20, obteniendo los histogramas de la figura 1, en los que se ha superpuesto la función de densidad de la distribución Normal con la media y la desviación estándar de cada muestra.

![Figura 1. Histogramas de las muestras pequeñas](img/figura1.png)

*Figura 1. Histogramas de las muestras pequeñas*

También se han obtenido los diagramas Q-Q (Wikipedia, 2020), con región de aceptación del 95%, que se representan en la figura 2.

![Figura 2. Diagramas QQ de las muestras pequeñas](img/figura2.png)

*Figura 2. Diagramas QQ de las muestras pequeñas*

En la tabla 2 se muestran los resultados de los test de normalidad realizados para cada una de las muestras.

**Tabla 2. Test de normalidad realizados**

| Test de normalidad | Muestra pequeña de Verstappen | Muestra pequeña de Alonso |
|---|---|---|
| Shapiro-Wilk | p-valor = 0.080 | p-valor = 0.190 |

En el caso de las muestras pequeñas, se ha superado el test de Shapiro-Wilk (Wikipedia, 2024), para un nivel de significación de 0.05, pues los p-valores superan dicho valor. Por tanto, puede asumirse que los datos tienen una distribución Normal.

### 3.2 Análisis de homogeneidad de varianzas (muestras pequeñas)

Para comprobar si las varianzas de las poblaciones son diferentes o iguales, se ha realizado un test de Levene de homogeneidad de varianzas (Wikipedia, 2022), utilizando las muestras pequeñas, obteniendo un p-valor = 0.156, por lo que se puede suponer que las varianzas de las poblaciones de los GP ganados por Verstappen y por Alonso son iguales.

### 3.3 Intervalos de confianza

Aunque puede haber otros métodos, en este informe el cálculo de los intervalos se ha realizado aplicando las fórmulas descritas en (Baron, 2014).

#### 3.3.1 Intervalos de confianza para medias poblacionales

En las tablas 3 y 4 se muestran los resultados del cálculo de los intervalos de confianza utilizando las muestras grandes y pequeñas, con una confianza del 95%, es decir, con un nivel de significación de 0.05.

**Tabla 3. Intervalo de confianza para la media poblacional usando muestras grandes**

| Medidas | Verstappen | Alonso |
|---|---|---|
| Tamaño de la muestra | 65 GP | 32 GP |
| Media muestral | 60.35 vueltas | 61.00 vueltas |
| Intervalo de confianza (95%) para la media poblacional | [57.41, 63.30] vueltas | [58.46, 63.54] vueltas |

**Tabla 4. Intervalo de confianza para la media poblacional usando muestras pequeñas**

| Medidas | Verstappen | Alonso |
|---|---|---|
| Tamaño de la muestra | 20 GP | 20 GP |
| Media muestral | 64.25 vueltas | 59.90 vueltas |
| Intervalo de confianza (95%) para la media poblacional | [59.78, 68.72] vueltas | [56.66, 63.14] vueltas |

En la figura 3 aparecen los intervalos de confianza para las medias poblacionales de los GP ganados por cada piloto, para cada muestra usada. Existe una [versión interactiva](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura3_interactiva.html) de este diagrama.

![Figura 3. Intervalos de confianza para la media poblacional de cada piloto](img/figura3.png)

*Figura 3. Intervalos de confianza para la media poblacional de cada piloto*

#### 3.3.2 Intervalos de confianza para la diferencia de medias poblacionales

En la tabla 5 se muestran los resultados del cálculo de los intervalos de confianza para la diferencia entre la media poblacional del número de vueltas de los GP ganados por Verstappen y la de los GP ganados por Alonso, con una confianza del 95%, utilizando las muestras grandes y utilizando las muestras pequeñas.

**Tabla 5. Intervalos de confianza para la diferencia de medias**

| Medidas | Muestras grandes | Muestras pequeñas |
|---|---|---|
| Tamaño de las muestras | Verstappen = 65 GP; Alonso = 32 GP | Verstappen = 20 GP; Alonso = 20 GP |
| Diferencia de medias muestrales (media de Verstappen menos media de Alonso) | -0.65 vueltas | 4.35 vueltas |
| Intervalo de confianza (95%) para la diferencia de medias poblacionales | [-4.53, 3.24] vueltas | [-0.98, 9.68] vueltas |

En la figura 4 aparecen los intervalos de confianza para la diferencia de medias, en función de las muestras utilizadas. Existe una [versión interactiva](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura4_interactiva.html) de este diagrama.

![Figura 4. Intervalos de confianza para la diferencia de medias según muestra](img/figura4.png)

*Figura 4. Intervalos de confianza para la diferencia de medias según muestra*

#### 3.3.3 Intervalos de confianza para proporciones (muestras grandes)

Para el cálculo de intervalos de confianza de proporciones se han utilizado sólo las muestras grandes¹. Se han calculado intervalos para las proporciones de GP cortos (menos de 55 vueltas), medios (de 55 a menos de 65 vueltas) y largos (65 vueltas o más) entre los GP ganados por cada piloto. En la tabla 6 se muestran los resultados, con una confianza del 95%.

**Tabla 6. Intervalos de confianza para proporciones usando muestras grandes**

| Medidas | Verstappen | Alonso |
|---|---|---|
| Tamaño de la muestra | 65 GP | 32 GP |
| Proporción muestral de GP cortos | 0.26 | 0.16 |
| Intervalo de confianza (95%) para la proporción poblacional de GP cortos | [0.15, 0.37] | [0.03, 0.28] |
| Proporción muestral de GP medios | 0.32 | 0.50 |
| Intervalo de confianza (95%) para la proporción poblacional de GP medios | [0.21, 0.44] | [0.33, 0.67] |
| Proporción muestral de GP largos | 0.42 | 0.34 |
| Intervalo de confianza (95%) para la proporción poblacional de GP largos | [0.30, 0.54] | [0.18, 0.51] |

¹ El método aplicado aquí es el que se describe en (Baron, 2014) para muestras grandes, conocido como método de Wald.

En la figura 5 aparecen los intervalos de confianza para las proporciones de GP cortos, medios y largos de cada piloto. Existe una [versión interactiva](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura5_interactiva.html) de este diagrama.

![Figura 5. Intervalos de confianza para las proporciones](img/figura5.png)

*Figura 5. Intervalos de confianza para las proporciones*

#### 3.3.4 Intervalo de confianza para la diferencia de proporciones (muestras grandes)

En la tabla 7 se muestran los resultados del cálculo de los intervalos de confianza para la diferencia de proporciones poblacionales de GP cortos, medios y largos entre los GP ganados por Verstappen y por Alonso, con una confianza del 95%, utilizando las muestras grandes.

**Tabla 7. Intervalos de confianza para la diferencia de proporciones**

| Medidas | GP cortos | GP medios | GP largos |
|---|---|---|---|
| Diferencia de proporciones muestrales (proporción de Verstappen menos proporción de Alonso) | 0.11 | -0.18 | 0.07 |
| Intervalo de confianza (95%) para la diferencia de proporciones poblacionales | [-0.06, 0.27] | [-0.38, 0.03] | [-0.13, 0.28] |

En la figura 6 aparecen los intervalos de confianza para la diferencia de proporciones, en función del tipo de GP. Existe una [versión interactiva](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura6_interactiva.html) de este diagrama.

![Figura 6. Intervalos de confianza para la diferencia de proporciones según el tipo de GP](img/figura6.png)

*Figura 6. Intervalos de confianza para la diferencia de proporciones según el tipo de GP*

### 3.4 Contrastes de hipótesis

Aunque puede haber otros métodos, en este informe los contrastes de hipótesis se han realizado aplicando las fórmulas descritas en (Baron, 2014). Todos los contrastes son bilaterales y se han realizado con un nivel de significación de 0.05. Como en todos los casos el p-valor obtenido es mayor que el nivel de significación, la hipótesis alternativa que se presenta en las tablas es que los parámetros de las dos poblaciones son diferentes.

#### 3.4.1 Contraste de hipótesis sobre la diferencia de medias poblacionales

En la tabla 8 se muestran los resultados obtenidos en el contraste de hipótesis planteado sobre la diferencia entre las medias poblacionales del número de vueltas de los GP ganados por Verstappen y por Alonso, tanto en el caso de utilizar muestras grandes como pequeñas.

**Tabla 8. Contraste de hipótesis sobre la diferencia de medias poblacionales**

| Tamaño de las muestras | Hipótesis nula (H0) | Hipótesis alternativa (HA) | Valor observado del estadístico | Región de aceptación | p-valor |
|---|---|---|---|---|---|
| Grandes: Verstappen = 65 GP; Alonso = 32 GP | μV = μA | μV ≠ μA | Zo = -0.33 | (-1.96, 1.96) | 0.745 |
| Pequeñas: Verstappen = 20 GP; Alonso = 20 GP | μV = μA | μV ≠ μA | to = 1.65 | (-2.02, 2.02) | 0.107 |

μV y μA son las medias poblacionales del número de vueltas de los GP ganados por Verstappen y por Alonso, respectivamente. La hipótesis nula (H0) es que ambas medias son iguales, y la hipótesis alternativa (HA) es que son diferentes.

En el caso de las muestras pequeñas, el cálculo de to se ha realizado teniendo en cuenta que las varianzas de las dos poblaciones son iguales, como se demostró en el apartado 3.2 mediante un test de Levene.

#### 3.4.2 Contraste de hipótesis (no paramétrico) sobre las medianas poblacionales

En la tabla 9 se muestran los resultados obtenidos en el contraste de hipótesis planteado sobre la diferencia entre las medianas poblacionales del número de vueltas de los GP ganados por Verstappen y por Alonso, tanto en el caso de utilizar muestras grandes como pequeñas.

**Tabla 9. Contraste de hipótesis sobre la diferencia de medianas poblacionales**

| Tamaño de las muestras | Hipótesis nula (H0) | Hipótesis alternativa (HA) | Medianas muestrales | Estadístico de contraste | Región de aceptación | p-valor |
|---|---|---|---|---|---|---|
| Grandes: Verstappen = 65 GP; Alonso = 32 GP | MV = MA | MV ≠ MA | mV = 58 vueltas; mA = 59.5 vueltas | Uo = 3234.5; Zo = 0.38 | (-1.96, 1.96) | 0.706 |
| Pequeñas: Verstappen = 20 GP; Alonso = 20 GP | MV = MA | MV ≠ MA | mV = 67.5 vueltas; mA = 58 vueltas | Uo = 469.5; Zo = 1.61 | (-1.96, 1.96) | 0.109 |

MV y MA son las medianas poblacionales del número de vueltas de los GP ganados por Verstappen y por Alonso, respectivamente, y mV y mA son las medianas muestrales. La hipótesis nula (H0) es que ambas medianas son iguales, y la hipótesis alternativa (HA) es que son diferentes. Como el tamaño de las muestras es superior a 10, la región de aceptación corresponde a la aproximación Normal (Zo) (Baron, 2014).

#### 3.4.3 Contrastes de hipótesis sobre diferencia de proporciones poblacionales

En la tabla 10 se muestran los resultados obtenidos, utilizando las muestras grandes (65 GP ganados por Verstappen y 32 GP ganados por Alonso), en el contraste de hipótesis sobre la diferencia de las proporciones de GP cortos, medios y largos entre los GP ganados por cada piloto.

**Tabla 10. Contrastes de hipótesis sobre la diferencia de proporciones poblacionales**

| Tipo de GP | Hipótesis nula (H0) | Hipótesis alternativa (HA) | Valor observado del estadístico | Región de aceptación | p-valor |
|---|---|---|---|---|---|
| GP cortos | pCV = pCA | pCV ≠ pCA | Zo = 1.25 | (-1.96, 1.96) | 0.21 |
| GP medios | pMV = pMA | pMV ≠ pMA | Zo = -1.67 | (-1.96, 1.96) | 0.09 |
| GP largos | pLV = pLA | pLV ≠ pLA | Zo = 0.69 | (-1.96, 1.96) | 0.49 |

pCV y pCA son las proporciones poblacionales de GP cortos entre los GP ganados por Verstappen y por Alonso, respectivamente; pMV y pMA son las de GP medios, y pLV y pLA las de GP largos. En todos los contrastes la hipótesis nula (H0) es que las proporciones son iguales, y la hipótesis alternativa (HA) es que son diferentes.

## 4. Análisis de resultados

### 4.1 Diferencia de medias poblacionales

En el caso de las muestras grandes (65 GP ganados por Verstappen y 32 GP ganados por Alonso), se observa que la media muestral de Verstappen es 60.35 vueltas por GP frente a 61.00 vueltas por GP de Alonso, y que los intervalos de confianza para la media de ambos pilotos se solapan casi por completo (tabla 3 y figura 3). En el caso de las muestras pequeñas (20 GP por piloto), la media muestral de Verstappen es 64.25 vueltas por GP frente a 59.90 vueltas por GP de Alonso, y también hay solapamiento entre los intervalos (tabla 4 y figura 3), que además son más amplios. Por tanto, sólo a partir de los intervalos para la media de cada piloto no puede afirmarse que la diferencia sea significativa, y es necesario comprobarlo con intervalos de confianza para la diferencia de medias y mediante un contraste de hipótesis sobre esa diferencia.

A partir de los intervalos de confianza para la diferencia de medias (tabla 5 y figura 4), con un nivel de confianza del 95%, tanto con muestras grandes (intervalo entre -4.53 vueltas por GP y 3.24 vueltas por GP) como con muestras pequeñas (intervalo entre -0.98 vueltas por GP y 9.68 vueltas por GP), los intervalos incluyen el valor cero, por lo que no se aprecia una diferencia significativa entre la media poblacional del número de vueltas de los GP de Verstappen y la de los GP de Alonso.

Esto se ratifica mediante contraste de hipótesis, ya que, como puede verse en la tabla 8, al realizar un contraste sobre la diferencia de medias poblacionales, planteando la hipótesis nula (H0) de que ambas medias son iguales, frente a la hipótesis alternativa (HA) de que son diferentes, se ha obtenido un p-valor = 0.745 con muestras grandes y un p-valor = 0.107 con muestras pequeñas, siendo en ambos casos superior al nivel de significación 0.05. Se obtiene la misma conclusión con la región de aceptación de la hipótesis nula, ya que el valor observado del estadístico de contraste con las muestras grandes (Zo = -0.33) está dentro de la región de aceptación (-1.96, 1.96), y el valor observado con las muestras pequeñas (to = 1.65) también está dentro de la región correspondiente (-2.02, 2.02).

Por lo que se puede concluir que, con una confianza del 95%, no puede afirmarse que la media poblacional del número de vueltas de los GP ganados por Verstappen sea diferente de la de los GP ganados por Alonso.

Resulta llamativo que la diferencia entre las medias muestrales sea negativa con las muestras grandes (-0.65 vueltas por GP) y positiva con las muestras pequeñas (4.35 vueltas por GP). Esto es esperable al seleccionar sólo 20 datos de cada piloto, ya que con muestras pequeñas la variabilidad de la media muestral es mayor, y por eso los intervalos son más amplios. Al ser las muestras pequeñas un subconjunto de las grandes, los resultados más precisos son los obtenidos con las muestras grandes.

En relación con los intervalos de confianza, puede afirmarse, con un nivel de confianza del 95%, que la media poblacional del número de vueltas de los GP de Verstappen está en el intervalo entre 57.41 vueltas por GP y 63.30 vueltas por GP, y que la de los GP de Alonso está entre 58.46 vueltas por GP y 63.54 vueltas por GP (tabla 3 y figura 3).

### 4.2 Diferencia de medianas poblacionales

En el caso de las muestras grandes, la mediana muestral de Verstappen es 58 vueltas por GP frente a 59.5 vueltas por GP de Alonso (tabla 9), mientras que con las muestras pequeñas la mediana muestral de Verstappen es 67.5 vueltas por GP frente a 58 vueltas por GP de Alonso. A partir de estos datos, las medianas muestrales apuntan en sentidos distintos según la muestra utilizada, por lo que se ha comprobado mediante un contraste de hipótesis si hay una diferencia significativa entre las medianas poblacionales.

Al realizar un contraste sobre la diferencia de medianas poblacionales, planteando la hipótesis nula (H0) de que ambas medianas son iguales, frente a la hipótesis alternativa (HA) de que son diferentes, se ha obtenido un p-valor = 0.706 con muestras grandes y un p-valor = 0.109 con muestras pequeñas (tabla 9), siendo en ambos casos superior al nivel de significación 0.05, por lo que no se rechaza la hipótesis nula de igualdad de medianas.

Se obtiene la misma conclusión con la región de aceptación de la hipótesis nula, ya que el valor observado del estadístico de contraste, tanto con las muestras grandes (Zo = 0.38) como con las muestras pequeñas (Zo = 1.61), está dentro de la región de aceptación (-1.96, 1.96).

Resaltar que se ha planteado un contraste de la suma de rangos de Mann-Whitney-Wilcoxon para la diferencia de medianas poblacionales, que no exige que los datos tengan distribución Normal, y que es especialmente adecuado en este caso porque los datos de las muestras grandes presentan asimetría. Para comparar los resultados, se ha realizado tanto con muestras grandes (65 GP de Verstappen y 32 GP de Alonso) como con muestras pequeñas (20 GP de cada piloto) y, en ambos casos, como el tamaño es superior a 10, se ha realizado una aproximación Normal para el estadístico de contraste (Baron, 2014).

Como conclusión, no se puede afirmar, con una confianza del 95%, que la mediana poblacional del número de vueltas de los GP ganados por Verstappen sea diferente de la de los GP ganados por Alonso.

### 4.3 Diferencia de proporciones poblacionales

En relación con las proporciones de GP cortos (menos de 55 vueltas), medios (de 55 a menos de 65 vueltas) y largos (65 vueltas o más), en el caso de los GP cortos la proporción muestral es del 26% de los GP ganados por Verstappen frente al 16% de los GP ganados por Alonso (tabla 6), y en la figura 5 se observa un solapamiento entre los intervalos de confianza de ambos pilotos. Para comprobar si se puede afirmar que las proporciones son similares, se ha calculado el intervalo de confianza para la diferencia de proporciones, y se ha verificado que el valor 0 está dentro del intervalo (tabla 7 y figura 6), por lo que la diferencia no es significativa. Además, se ha planteado un contraste de hipótesis, con una hipótesis alternativa (HA) de que existen diferencias, que se puede rechazar porque el p-valor obtenido (p-valor = 0.21) es superior al nivel de significación 0.05 (tabla 10), con un valor observado del estadístico de contraste (Zo = 1.25) dentro de la región de aceptación (-1.96, 1.96). Por tanto, no hay diferencia significativa entre la proporción poblacional de GP cortos de Verstappen y la de Alonso.

En relación con los intervalos de confianza, puede afirmarse, con un nivel de confianza del 95%, que el porcentaje de GP cortos entre los ganados por Verstappen está entre el 15% y el 37% del total de sus GP ganados, mientras que el porcentaje de GP cortos entre los ganados por Alonso está entre el 3% y el 28% del total de sus GP ganados (tabla 6 y figura 5).

En el caso de los GP medios, la proporción muestral es del 32% de los GP ganados por Verstappen frente al 50% de los GP ganados por Alonso (tabla 6). Es el caso en que las proporciones muestrales están más alejadas y, aunque los intervalos de confianza de ambos pilotos se solapan parcialmente (figura 5), el intervalo para la diferencia de proporciones (tabla 7 y figura 6) incluye el valor 0 por muy poco, ya que su límite superior es 0.03. Se ha planteado un contraste de hipótesis, con una hipótesis alternativa (HA) de que existen diferencias, que se puede rechazar porque el p-valor obtenido (p-valor = 0.09) es superior al nivel de significación 0.05 (tabla 10), con un valor observado del estadístico de contraste (Zo = -1.67) dentro de la región de aceptación (-1.96, 1.96). Por tanto, no hay diferencia significativa entre la proporción poblacional de GP medios de Verstappen y la de Alonso, aunque es el caso que más se aproxima a serlo.

En relación con los intervalos de confianza, puede afirmarse, con un nivel de confianza del 95%, que el porcentaje de GP medios entre los ganados por Verstappen está entre el 21% y el 44% del total de sus GP ganados, mientras que el porcentaje de GP medios entre los ganados por Alonso está entre el 33% y el 67% del total de sus GP ganados (tabla 6 y figura 5).

Por último, los porcentajes muestrales de GP largos son parecidos: un 42% de los GP ganados por Verstappen frente a un 34% de los GP ganados por Alonso (tabla 6). Esto también se observa en la figura 5, donde se aprecia un gran solapamiento entre los intervalos de confianza. El intervalo de confianza para la diferencia de proporciones incluye el valor 0 (tabla 7 y figura 6), por lo que la diferencia no es significativa, y el contraste de hipótesis lo confirma, ya que el p-valor obtenido (p-valor = 0.49) es superior al nivel de significación 0.05 (tabla 10), con un valor observado del estadístico de contraste (Zo = 0.69) dentro de la región de aceptación (-1.96, 1.96). Por tanto, no hay diferencia significativa entre la proporción poblacional de GP largos de Verstappen y la de Alonso.

En relación con los intervalos de confianza, puede afirmarse, con un nivel de confianza del 95%, que el porcentaje de GP largos entre los ganados por Verstappen está entre el 30% y el 54% del total de sus GP ganados, mientras que el porcentaje de GP largos entre los ganados por Alonso está entre el 18% y el 51% del total de sus GP ganados (tabla 6 y figura 5).

## 5. Conclusiones

A partir del análisis de los resultados obtenidos, puede concluirse que no existen evidencias significativas de que haya diferencias entre los Grandes Premios ganados por Max Verstappen y los ganados por Fernando Alonso en cuanto al número de vueltas. No se han encontrado diferencias significativas ni en la media ni en la mediana del número de vueltas, ni en la proporción de Grandes Premios cortos, medios o largos, por lo que no se ha podido demostrar ninguna de las hipótesis planteadas sobre la existencia de diferencias entre ambas poblaciones.

Se ha comprobado además que los resultados con muestras pequeñas son menos precisos que con muestras grandes, ya que los intervalos de confianza son más amplios y las diferencias entre las muestras de cada tamaño pueden apuntar en sentidos distintos, aunque la conclusión final sea la misma. La proporción de Grandes Premios de duración media es la que más se aproxima a una diferencia significativa entre ambos pilotos, sin llegar a serlo.

Estos resultados son coherentes con el hecho de que el número de vueltas de un Gran Premio depende principalmente del circuito en el que se celebra y no del piloto que lo gana.

## 6. Referencias

Baron, M. (2014). *Probability and statistics for computer scientists*, 2nd ed. CRC Press.

Bloise, J. (s. f.). *Winners Formula 1 1950 to 2025* [Conjunto de datos]. Kaggle. Obtenido de https://www.kaggle.com/datasets/julianbloise/winners-formula-1-1950-to-2025

Wikipedia. (2020). *Gráfico Q-Q*. Obtenido de https://es.wikipedia.org/wiki/Gr%C3%A1fico_Q-Q

Wikipedia. (2022). *Prueba de Levene*. Obtenido de https://es.wikipedia.org/wiki/Prueba_de_Levene

Wikipedia. (2024). *Prueba de Shapiro-Wilk*. Obtenido de https://es.wikipedia.org/wiki/Prueba_de_Shapiro-Wilk

## Anexo. Actividad extra

Como actividad extra, el informe se ha publicado en GitHub en formato Markdown (este documento), junto con el código en R, los datos y las figuras. Además, se han generado versiones interactivas de los diagramas de intervalos de confianza (figuras 3 a 6) y un diagrama adicional que representa el número de vueltas de cada GP ganado por cada piloto en función del año, utilizando el paquete «plotly». Al pasar el ratón por encima de los elementos de estos diagramas se muestran sus valores y, en el diagrama adicional, el nombre del GP.

- Versiones interactivas: [Figura 3](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura3_interactiva.html) · [Figura 4](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura4_interactiva.html) · [Figura 5](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura5_interactiva.html) · [Figura 6](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura6_interactiva.html) · [Diagrama adicional](https://ALVARORET21.github.io/pl2-formula1/interactivos/figura7_interactiva.html)
- Código en R: carpeta [`codigo/`](codigo/) (`PL2_F1.R` y `PL2_muestras_pequenas.R`).
- Datos: carpeta [`datos/`](datos/).
