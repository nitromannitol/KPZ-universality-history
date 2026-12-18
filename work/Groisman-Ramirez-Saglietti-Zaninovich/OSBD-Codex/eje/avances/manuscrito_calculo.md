# Escalas y cálculo de los centros

**Potencias, intervalos de confianza y estimación por tres semillas**

**Manuscrito de investigación · Tomo XIV · 15 de diciembre de 2026**

## Resumen

Los equivalentes de las escalas del tomo XIII tienen errores relativos de potencia al acercarse al eje. Para la forma y la pendiente se dan dos métodos de cálculo. Uno invierte máximos afines y produce intervalos con probabilidad de fallo prefijada. El otro usa trayectorias restringidas a una franja de ancho aleatorio. Aprovecha la ley límite del tomo XIII y reduce el número esperado de marcas, con garantía asintótica.

## Modelo y unidades

Cada columna $i$ tiene su reloj independiente de Poisson de tasa uno. En una marca la altura pasa a $1+\max(h_i,h_{i-1})$. La forma por columna es $g(\ell)$, con $\ell$ el tiempo físico por columna, $c=1/\ell$ y $M=\sqrt\ell$. El flujo $v(r)$ usa la media $r$ de $h_{i-1}-h_i$. En la dirección $c=v'(r)$ los dos centros de [326] usan $b_\ell=g'(\ell)=v(r)$ y $c_\ell=g(\ell)-\ell b_\ell=-r$. Se conserva el avance efectivo del camino en los cortes físicos. En el campo se observan $K$ unidades de tiempo reducido y la altura se divide por $M K^{1/3}$.

## Alcances

El recambio de cuatro filas de [327] conserva dos desigualdades de premios, suficientes bajo la ley ordinaria de dos destinos deterministas distintos en el orden de [327, §1]. De allí [328] obtiene una potencia para la curvatura, la varianza y el cambio de escala. La revisión es interna. Se mantienen el límite en ley sin tasa general de [326] y las hipótesis del empalme interior de su §4.

## Precios

Para calcular $g$ se observa el máximo sobre orígenes, sumando el precio $s$ por avance. La contracción de gradientes y el cambio de tiempo en [329] controlan el sesgo y ambos signos de la fluctuación. La inversión en [330] usa la misma muestra en toda la malla de precios y da un intervalo en cada dirección de una banda continua. El muestreo a bits finitos de [331] incluye en el costo de probabilidad los redondeos de la ley de Poisson.

## Todas las escalas

Para $s\le-1$, [332] reduce el costo logarítmico del sesgo a $\log(16(1+t/s^2))$ en tiempo físico $t$. Se usan dos precios para el sesgo. Con una malla y un criterio observable se puede calibrar el campo para cualquier sucesión $K,\ell\to\infty$. Con bits ideales se conoce una cota de fallo antes del muestreo. Los anchos se comprueban después en la muestra.

## Franjas y semillas

[333] acota en toda norma fija el costo de restringir los premios con piso cero a una franja de ancho transversal. Para [334] se usan tres filas iniciales y un destino común, con dos tamaños de observación para cancelar el sesgo principal en esperanza. Con $m=\lceil K\rceil$, $K,\ell\to\infty$, y $R_K$ repeticiones independientes, donde $R_K$ diverge arbitrariamente despacio, se estiman los centros de [326] con error despreciable en toda norma fija en la escala $M K^{1/3}$ y costo esperado de $O(\ell K^{5/3}R_K)$ marcas.

## Programas

[335] da dos cotas adicionales para la inversión y documenta los programas de las dos recetas. Los intervalos de confianza requieren bits uniformes independientes. Los modos deterministas de prueba sirven para reproducir controles finitos. Las fuentes y los ejemplos acompañan al manuscrito en el mismo directorio.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

* **[Pareja]** *El logaritmo de dos visitas vecinas. Cálculo de la forma de OSBD cerca del eje*. Tomo XI de la investigación cerca del eje, diciembre de 2026.

* **[Ramas]** *Ramas y contactos cerca del eje. Caminos y transporte en el equilibrio de OSBD*. Tomo XII de la investigación cerca del eje, diciembre de 2026.

* **[Empalme]** *OSBD hasta el eje. Tracy–Widom GUE y directed landscape con centro exacto*. Tomo XIII de la investigación cerca del eje, diciembre de 2026.

* **[C]** *OSBD a densidad fija. De los cumulantes a las covarianzas de intervalos*. Nota C, §2, versión 980be04acc11db79. La adaptación del cambio de tiempo está en [329].

## Índice de la demostración

### I. Potencias para las escalas físicas

- [327 · Reemplazo en cuatro filas y exceso de contacto de potencia](#capitulo-327)
- [328 · Tasas de potencia para las escalas físicas](#capitulo-328)

### II. Inversión de máximos afines

- [329 · Máximo afín con constantes explícitas uniformes a la izquierda](#capitulo-329)
- [330 · Inversión de una sola lista con probabilidad de error prefijada](#capitulo-330)
- [331 · Muestreo de la lista afín con un número finito de bits](#capitulo-331)

### III. Todos los regímenes de crecimiento

- [332 · El sesgo afín depende del número efectivo de filas](#capitulo-332)
- [333 · Restricción a una franja de ancho transversal con momentos](#capitulo-333)

### IV. Tres semillas y cálculo finito

- [334 · Tres semillas y bandas aleatorias para los dos centros](#capitulo-334)
- [335 · Dos cotas de respaldo y programas para los centros](#capitulo-335)

---

<a id="capitulo-327"></a>

## [327] Reemplazo en cuatro filas y exceso de contacto de potencia

La palabra de [254] se comprime en menos de una unidad para conservar todo el estado al final de la modificación. Ello cuesta $\exp(C L\log L)$ al cortar los incrementos en $L$. Mostramos que basta conservar dos desigualdades de premios. Podemos entonces utilizar una duración de orden $L$ con costo $\exp(C L)$.

### 1. Resultado

Tomamos la ley ordinaria, el parámetro $M=c^{-1/2}$, las dos puntas deterministas distintas $a=(x,t),b=(y,0)$ con $t\ge0$, $x\le y$, y los pesos $D,B,E$ de [276, §§1 y 3]. Existen $C,\alpha>0$ absolutos tales que, para $M$ grande, uniformemente en las dos puntas,
$$
                    \boxed{\displaystyle
                      \int D\,d\lambda\le C M^{-\alpha}.}            \tag{1}
$$
La integración es en tiempo **físico** $u<0$, todas las aristas $i,j=i+1$ y el ambiente ordinario sin las inserciones. Basta la masa de $B-E$ en [276, (2)], la representación por cortes de [254, §§1–3], [272]–[275] y los insumos previos de esas notas sobre equilibrio a cada precio. La prueba no usa los resultados posteriores al tomo IX.

### 2. Crecimiento reciente en la medida de candidatos

Sea $\mu_z$ de [272, (1)] con los datos de [273, §1] en $-N<u<0$, $N>0$ arbitrario. Por [275, (1)] se dispone de $A\le C$ para el peso $w(z)$ allí indicado, con $\log w(z)=o(z)$. Para $L$ entero grande, $k=i,i-1$, afirmamos
$$
          \mu_L\{h_k(u)-h_k(u-L)>C_0 L\}\le C e^{-d L}.             \tag{2}
$$
Escribimos $\mu_z$ de un evento por su indicadora y anclamos antes del tramo necesario. La constante es uniforme en $M$ grande.

La cantidad máxima de marcas cobrables en un camino hacia $k$ durante las últimas $L$ unidades es a lo sumo $16L$ salvo probabilidad ordinaria $C e^{-d L}$ por la cuenta de palabras de [255, §2]. Es un ensayo de relojes, trasladable por [272, (2)] a costo $C\exp(-d' L)$ pues $\log w(L)+C\log^{100}(2+L)=o(L)$. En el acierto basta controlar, para $1\le m\le16L$,
$$
                  h_{k-m}(u-L)-h_k(u-L)\le C_1 L .                 \tag{3}
$$
En efecto se suma a esa altura anterior el máximo de cobros y cada avance usa una marca.

Damos los ensayos de relojes para (3). Por orden en los mismos relojes la diferencia está acotada por la misma diferencia del equilibrio a un precio físico fijo $r_0$ negativo interior mayor que todos los precios $r(c)$ considerados. Fijemos $d_*=v'(r_0)$ y $\delta>0$ tales que $[d_*,d_*+2\delta]$ corresponde a precios en un compacto fijo del interior. Tomamos
$$
 d_j=d_*+\frac{\delta}{j+1},\qquad
 \lambda_j=\frac{\delta}{(j+1)(j+2)},\qquad
 T_j=2^j C_2 L,\qquad j=0,1,\ldots .
$$
Elegimos $C_2$ para que $16L\le T_j\lambda_j/4$ en todos los niveles. Sea $Y_j$ el incremento izquierda menos derecha de las dos filas en (3) al evolucionar una recta de precio $r(d_j)$ durante $T_j$ hasta $u-L$.

Se tiene $Y_{j+1}\le Y_j$ salvo un ensayo de los relojes de las últimas $T_{j+1}$ unidades anteriores a $u-L$, con probabilidad
$$
                       \le C\exp(-d\,2^{j/2}L).                    \tag{4}
$$
En efecto es el cruce de [272, §3] al separar velocidades por $\lambda_j$. En el tramo común de duración $T_j$ el avance del óptimo del precio menor hacia la fila izquierda debe ser a lo sumo $T_j(d_{j+1}+\lambda_j/3)$ y el del mayor hacia la derecha al menos $T_j(d_j-\lambda_j/3)$. Esto invierte el orden inicial de sus filas y permite intercambiar colas. Para imponer las dos cotas de avance se comparan los precios respectivos con $r(d_{j+1}+\lambda_j/4)$ y $r(d_j-\lambda_j/4)$. Por [268, (1)] en el compacto ambas diferencias de precio en módulo superan $\exp[-C\log^2(C/\lambda_j)]$ aumentando $C$. Para las rectas completas, la parte anterior en las filas intermedias posibles y las dos losas auxiliares, basta pedir los errores afines de [223, (2)] a lo sumo
$$
       T_j \epsilon_j,\qquad \epsilon_j=\exp[-C_3\log^2(C_3/\lambda_j)] .
$$
En efecto elegimos $3\epsilon_j$ menor que $\lambda_j/12$ por cada diferencia de precio como en [272, §3]. Las filas intermedias están en radio $3T_j$ salvo fallo $C e^{-dT_j}$ por el cono. Como $T_{j+1}=2T_j$ el fallo total se acota por
$C(1+T_j)^2\exp(-dT_j\epsilon_j^2)$. Aquí $\inf_{j\ge0}2^{j/2}\epsilon_j^2>0$ porque $\log^2(C_3/\lambda_j)=O(\log^2(2+j))$, lo que prueba (4).

Por (Desde-recta) al precio fijo $r_0$ y el orden de las evoluciones de rectas, $Y_j$ tiende en primera norma a la diferencia ordinaria al precio $r_0$. El costo del precio perturbado es exactamente $m|r(d_j)-r_0|$ en primera norma, por orden y medias de las diferencias de rectas. Se usa la misma fuente de [272, §1], capítulo 07 de la auditoría de densidad fija, versión 2bdf74abb1464766 y lectura c8c9a1f144bbe9ea. Se toma una subsucesión de convergencia casi segura a $m,L$ fijos. Resulta (3) salvo nulo, los ensayos de (4) y el ensayo $Y_0>C_1 L$ cuya probabilidad es $C e^{-dL}$ por [223, (2)] en ambas filas con $C_1$ suficientemente grande respecto de $C_2$ y el compacto. En este ensayo el precio es $r(v'(r_0)+\delta)$.

Todos los ensayos se trasladan por [272, (2)] con duración $L+T_{j+1}$, o $L+T_0$ para el de la primera recta. La suma sobre $j$ y los $16L$ valores de $m$ cuesta $C e^{-d' L}$, pues
$$
   \sup_{j\ge0}
   \frac{\log w(L)+C\log^{100}(2+L+T_{j+1})}{2^{j/2}L}
                                                          \to0 .
$$
Los nulos se eliminan por Tonelli como en [272, §3]. Esto prueba (2).

### 3. Cambiar cuatro filas en lugar de contraer el cono

Fijemos $i,u$ y escribamos $j=i+1$ de nuevo. Sobre $D>0$ usamos las alturas originales $h$ a tiempo $u$ y los premios desde ese corte $P_k,Q_k$ hacia $a,b$ respectivamente. Sean
$$
    H=1+h_{i-1}=h_i+f_i,\qquad t_0=d_a+1 .
$$
Por [254, (4)–(5)] válidas para estas puntas según [276, §3], se tiene
$$
 \begin{gathered}
   h_i\le H-2,\quad h_j\le H-1,\quad 1\le t_0\le d_b\le f_i,\\
   F=\max_k(h_k+P_k)\le H+P_i-1,\qquad
   G=\max_k(h_k+Q_k)\le H+1+Q_j-d_b,\\
   P_i+t_0\ge P_j+2,\qquad Q_i+t_0\le Q_j+1 .
 \end{gathered}                                                     \tag{5}
$$
$P_i,Q_j$ son finitos. En la primera desigualdad del último renglón basta $t_0=1+(1+P_j-P_i)^+$. El evento exige $J_i$ de [273] y, si $f_i\le L$, está en el soporte de $\mu_L$ por [275, §7].

Llamemos bueno al contacto $D>0$ que cumple
$$
      f_i\le L,\qquad h_{i-2}\le h_{i-1}+L,\qquad
      h_k-h_k^0\le C_0 L\quad (k=i-1,i),
      \qquad h_k^0=h_k(u-L).
$$
La integral de $D$ sobre el resto es $\le C e^{-dL}$. En efecto se usa primero [275, (2)] con $D\le f_i^2$, luego [272, (3)] con $z=L$ y la fila $i-1$ a antigüedad cero, y (2) de esta nota, con $D\le L^2$ en los dos últimos pagos. Se absorben $L^2w(L)$ en los costos exponenciales. La cota es independiente de $N$.

Para un contacto bueno reponemos sólo los relojes de $i-1,i,j,j+1$ en el intervalo físico $(u-L,u)$. Se fija el exterior, incluidas las alturas iniciales con una misma ancla. Sólo se usarán las cuatro fases siguientes de longitud $L/4$ y se dejan vacías en las cuatro filas todas las marcas que no se especifiquen.

1. En la primera fase se piden $m=\lceil(C_0+3)L\rceil$ marcas de $i-1$. Denotemos por $\widehat H-1$ la altura alcanzada allí.
2. En la segunda se piden $l=\widehat H-1-\max(h_i^0,h_j^0)$ marcas de $j$.
3. En la tercera se pide una marca de $j$.
4. En la cuarta se piden $t_0$ marcas de $i$.

El ensayo de contacto nuevo se hace en $u'=u-L/2$, entre las fases segunda y tercera. Los valores de los conteos son admisibles. En efecto la evolución de $i-2$ es la original durante todo el intervalo por unilateralidad y es no decreciente. Por tanto
$$
 h_{i-1}^0+m\le\widehat H-1
       \le\max(h_{i-1}^0,h_{i-2})+m
       \le H-1+L+m .
$$
El extremo izquierdo es $\ge H-1+3L$. Así $\widehat H\ge H$ y $l\ge1$ por (5) y monotonía de las alturas. A la vez $h_i^0\ge H-L-C_0 L$ de modo que $l\le C_4 L$. En $u'$ se llega entonces a alturas $\widehat H-1,h_i^0,\widehat H-1$ en las filas $i-1,i,j$ con $h_i^0<\widehat H-1$. Luego $E(i,u')=0$.

Para las tres pruebas de inserción en $u'$, en el ambiente repuesto, la tabla de [254, §3] al llegar a $u$ da
$$
 \begin{array}{c|cc}
   &i&j\\ \hline
    j   &\widehat H+t_0-1&\widehat H+1\\
    j,i &\widehat H+t_0  &\widehat H+1\\
    i,j &\widehat H+t_0  &\widehat H+2
 \end{array}
$$
En efecto la marca de la tercera fase añade uno en $j$ en las tres variantes. La primera de las marcas de la cuarta sube $i$ a $\widehat H$ en la primera variante y en las otras parte de $\widehat H$. Las demás filas cumplen en las tres variantes
$$
          \widehat h_k(u)\le h_k(u)+\widehat H-H,\qquad k\ne i,j .
                                                                    \tag{6}
$$
Para $k=i-1$ hay igualdad. Hacia la izquierda nada cambia. La fila $j+1$ ha quedado quieta, de modo que allí y en todas las siguientes las alturas sólo pueden haber disminuido respecto al ambiente original. Esta observación es la que evita preservar la totalidad del estado.

Por (6) y (5) en el destino $a$ las otras filas dan a lo sumo $\widehat H+P_i-1$ y en $b$ a lo sumo $\widehat H+1+Q_j-d_b$. Con las dos comparaciones de los premios cruzados en (5), la columna $i$ de la tabla realiza los tres máximos hacia $a$ y la columna $j$ los tres hacia $b$. En el nuevo ensayo se obtiene
$$
      X_a=1,\quad X_b=0,\quad d_a=0,\quad d_b=1,\quad B-E=1 .
$$
Sólo se requieren las desigualdades de valor, admitiendo empates. La condición $h_i^0<\widehat H-1$ ya impide la separación elegida al probar solamente $j$.

### 4. Precio del cambio y suma

Para cada $i,u$ tomamos una segunda muestra ordinaria de esos cuatro relojes en el intervalo indicado, independiente de la primera y de todo el exterior. En la ley conjunta, dada la muestra original completa con contacto bueno, se tiene probabilidad al menos $e^{-C_5 L}$ de satisfacer las cuatro fases en la segunda muestra. Para cada celda de fila y fase, el costo de imponer un conteo prefijado entre cero y $C_6 L$ es por lo menos $e^{-C_7 L}$ en probabilidad, por la masa de Poisson de media $L/4$ y $n!\le n^n$ para $n\ge1$. La segunda fase se pide una vez vistas las posiciones de la primera. La cota es uniforme en ellas. La cuarta puede depender de los datos originales. No se necesita recuperar la palabra que se ha borrado.

Sin condiciones de éxito el ambiente repuesto tiene la ley original, con el mismo perfil al inicio de las fases. Puede trabajarse desde un corte determinista anterior a $-N-L$, con entrada ordinaria independiente de todos los relojes posteriores. La magnitud $B-E$ es no negativa por [276, (2)]. Resulta para cada $i,u$
$$
  \Pr\{D(i,u)>0\text{ bueno}\}
              \le e^{C_5 L}\mathbb E[(B-E)(i,u-L/2)] .
$$
Como $D\le L^2$ en el acierto, se integra el lado derecho en un subintervalo de los tiempos negativos y se aplica [276, (2)]. Con las excepciones ya pagadas,
$$
        \int_{-N}^0\mathbb E\sum_i D(i,u)\,du
                 \le C e^{-dL}+L^2 e^{C_5 L}(v(r(c))-1)
                 \le C e^{-dL}+C e^{C_8 L}/M .
$$
Se envía $N$ a infinito por monotonía. Basta $L=\lfloor(\log M)/(2C_8)\rfloor$ para (1) con $\alpha=\min(1/2,d/(2C_8))$. $\square$

No se cambia con esto el precio de forzar una separación con altura fijada en toda la construcción de [306]. Aquí el cobro de $B-E$ tolera el descenso de las alturas a la derecha y el aumento de una altura común de referencia en (6). En otros traslados pueden importar los ganadores mismos. La cota de potencia de (1) se refiere al exceso *integrado* en la orientación declarada.

---

<a id="capitulo-328"></a>

## [328] Tasas de potencia para las escalas físicas

Propagamos la estimación de [327] hasta la curvatura y la normalización. No se presupone una tasa para la identificación de un límite subsecuencial.

### 1. Enunciado

Sea $\alpha\in(0,1/2]$ de [327, (1)]. Hay $\delta>0$, uniforme en un compacto de precios reducidos negativos y admisible con $\delta=\alpha/2000$, para el que las conclusiones de [325] se precisan de la manera siguiente. Con sus unidades, sea
$$
       A_M=\log M,\qquad \omega_M^*(l)=l^{1/5}+\min(l,A_M).
$$
En [325, (2)] y en la segunda línea de [325, (3)] se puede usar $\omega_M^*$ en vez de $\omega_M$, ajustando $d>0$. En la primera línea y en el reloj se tiene
$$
 \boxed{\begin{aligned}
      \left|V_M''(p)-2/|p|^3\right|&\le C M^{-\delta},\\
      \left|B_p(K)/K^{1/3}-1/|p|\right|
            &\le C(K^{-2/3}+M^{-\delta}).
 \end{aligned}}                                                    \tag{1}
$$
Los umbrales de $M,K$ son constantes separadas. En $M=c^{-1/2}$, $p_M=r(c)/M$, las cinco equivalencias de curvatura y escalas y la de $\chi$ en [325, (9)] tienen error relativo $O(c^{\delta/2})$. Para la última se dispone de la precisión mayor
$$
          0\le c\chi(r(c))-v(r(c))\le C c^{\alpha/2}.               \tag{2}
$$
La potencia es existencial, también para $\alpha$.

### 2. Llegar al perfil

En [277, (1)] el costo de todos los tramos entre lecturas es $\int D_{ab}$ por coordenada, con la orientación precisa de [327, (1)]. El costo de pasar cada lectura temprana sigue siendo $O(M^{-1/2})$ por [277, §4]. Así se puede sustituir $\epsilon_M$ por $M^{-\alpha}$ en la desigualdad, con la constante exterior. Se mantienen la ley ordinaria y la uniformidad en el número y separación de las lecturas. Para evitar cualquier cambio en las dependencias, conservamos los resultados de momentos ya establecidos, en particular [278, (1)]. La sustitución en su §3 da $C M^{-\alpha}m T D^{-2}H_2$ en (4) de esa nota. La interpolación con $D=\sqrt T$, $b=M^{-\alpha}+T^{-1/2}$, $m=\lceil b^{-1/2}\rceil$ y desviación $b^{3/8}$ cuando $b\le1$ cuesta $C b^{1/8}$ por su §4. El factor $\sqrt j$ cuesta $O(1/M)$ y para $b>1$ bastan los momentos.

Por [325, (1)] se tiene $c\chi=2\mathfrak m_\infty$. Con $\mathfrak m_n=\int D_{0n}+v(r)/2$ de [304, §1], [327] en los dos destinos simultáneos da (2) directamente. En precios $r=Mp$ usamos $M_r=c^{-1/2}\asymp M$, con $c=v'(Mp)$, como en [325, §2]. Se deduce
$$
            |\Gamma_M(p)-1/\sqrt{C_M(p)}|\le C M^{-\alpha}.
$$
En la comparación de [325, §3] con la corriente, el error de la malla es $O(n^{-1/20})$ y el de la interpolación a $2M_r^2 n$ es ahora $O(M^{-\alpha/8}+n^{-1/16})$. Así el error en (7) de esa nota se reduce a
$$
                     C(M^{-\alpha/8}+n^{-1/20}).                   \tag{3}
$$
Por separado sigue vigente el error $C e^{-d(\log n)^{1/5}}$ de [325, (6)] para $n\ge M^{80}$. Vale también por (3) si $n<M^{80}$ al ajustar $d$. Pasar a $|z-p|\le n^{-1/4}$ aplicando la comparación en $m=\lfloor n^{1/4}\rfloor$ y sumando $O(n^{-1/8})$ como en [325, §3] conserva simultáneamente
$$
         C e^{-d_1(\log n)^{1/5}},\qquad
         C(M^{-\alpha/8}+n^{-1/80})
              \le C'\exp[-(\alpha/40)\min(\log n,\log M)] .
$$
Tomando la media geométrica se obtiene [325, (2)] con el nuevo módulo y más precisamente con costo
$$
      C\exp[-d_2(\log n)^{1/5}
                     -(\alpha/80)\min(\log n,\log M)] .             \tag{4}
$$

### 3. Sumar sin perder la potencia

Volvemos al argumento de [325, §4] a $l=\log(1/h)$, cambiando únicamente
$$
              \rho=
         \exp[-d_3 l^{1/5}-(\alpha/800)\min(l,\log M)] .
$$
Tomamos $d_3$ pequeño, con $10 d_3<d_2$. Entonces $\rho\ge h^{1/8}$ para $h$ pequeño. Los tamaños de malla $m=\lfloor\rho^2/h^2\rfloor$ y $L=\lceil\rho^{-1/4}\rceil$ allí indicados verifican los requisitos de redondeo y de precios. Con $\log(mL)\ge l$, la cota (4) da el costo $O(\rho^{\beta+8})$ requerido por [284] con $\beta=3/2$. En [325, (8)] la comparación es por tanto a costo
$$
             C\rho^{1/2}=C\exp[-(d_3/2)l^{1/5}
                                  -(\alpha/1600)\min(l,\log M)] .
$$
Al sumar en $l+k\log2$ se conserva por monotonía el factor entero que contiene a $\alpha$ y se paga la serie de $\exp[-(d_3/4)(k\log2)^{1/5}]$. Como en [325, §4] se obtiene el control de $D_h$ frente a $V_M''$ y del módulo de esta derivada con los dos factores en el exponente, cambiando $d_3/2$ a $d_3/4$. A $h=M^{-1}$ el error es $\le C M^{-\alpha/1600}$. Se suma la diferencia $O(M^{-2})$ de [285, §1] para el equivalente de $D_h$. Esto demuestra la primera línea de (1), y el promedio simétrico e inversión de [325, §§4–5] dan la segunda línea y las consecuencias para $p_M=-1+O(M^{-3})$. El error de la evaluación a ese precio queda absorbido.

Para el eje en [326], (6) de esa nota se refuerza a
$$
    \lambda_K=1+O(K^{-2/3}+\ell^{-\delta/2}) .
$$
Esto cuantifica el cambio de coordenadas del campo adaptado al usual. Todos los centros siguen siendo los efectivos. No se infiere una potencia para la distancia de las leyes al directed landscape de [326, §3], porque la identificación de [290] utiliza allí un argumento de unicidad de límites. $\square$

---

<a id="capitulo-329"></a>

## [329] Máximo afín con constantes explícitas uniformes a la izquierda

Para calcular por azar la forma a una precisión dada se necesitan desigualdades a tamaño finito con constantes conocidas. Obtenemos un sesgo explícito y concentración de los dos signos sin factor de pérdida cuando el precio tiende a menos infinito. La prueba también da intervalos deterministas en términos de esperanzas.

### 1. Enunciado

Consideremos la semilla en las convenciones de [208, (1)] con relojes ordinarios de tasa uno. Para $r\in\mathbb R$, $t>0$, sean
$$
 \begin{aligned}
     W_t(r)&=\max_{n\ge0}\{H_{0,t}(-n,0)+rn\},&
     m_r(t)&=\mathbb E W_t(r),\\
     L&=5+r^+,&
     U&=3+r^+,\qquad A_t=\log(t+2).
 \end{aligned}
$$
Los premios inviables valen $-\infty$ y el término de la vertical es no negativo. Denotemos por $v$ el flujo de [208], de modo que $m_r(t)/t\to v(r)$ a $r$ fijo. Entonces
$$
 \boxed{\displaystyle
     m_r(t)\le t v(r)\le \left(\sqrt{m_r(t)}+\sqrt{L A_t}\right)^2,
             \qquad 1\le v(r)\le U .}                              \tag{1}
$$
Para $u>0$, cada una de las desigualdades siguientes falla con probabilidad a lo sumo $e^{-u}$,
$$
 \begin{aligned}
        W_t(r)&\le m_r(t)+\sqrt{2L m_r(t) u}+(L/2)u,\\
        W_t(r)&\ge m_r(t)-\sqrt{2L m_r(t)u}.
 \end{aligned}                                                     \tag{2}
$$
En particular a costo de excepción $2e^{-u}$,
$$
          |W_t(r)-t v(r)|
           \le 2\sqrt{L U t}\,(\sqrt{A_t}+\sqrt u)+L(A_t+u).
                                                                    \tag{3}
$$
En (1)–(3) se pueden aumentar $L,U$. Son cotas puntuales con constantes comunes en todo $r\le r_*$ para $r_*$ finito arbitrario.

Adaptamos el cambio de tiempo del texto C de densidad fija [C], SHA-256 abreviado 980be04acc11db79, §2, líneas 95–187, cotejado el 15 de diciembre. El resultado (Gauss) figura como [223, (2)] con las referencias de revisión de su §2, incluido el dictamen 02cb90f8783215c3 de la edición del tomo III. Aquí demostramos de nuevo las desigualdades en unidades físicas. La estimación de la actividad usa el perfil plano comparado con una copia de edad distinta. No se necesita un equilibrio con constantes conocidas.

### 2. Cota de actividad

Sea $h$ la evolución desde $h_i(0)=-ri$. Por traslación $h_i(t)+ri$ tiene la ley de $W_t(r)$. Los conos son finitos y la cantidad máxima de marcas cobrables desde un destino en una duración $t$ tiene cola a nivel $k\ge1$ a lo sumo $(2t)^k/k!$ por enumeración de permanencias y avances hacia atrás. Estas cotas valen para cualquier precio ya que contamos independientemente de la optimización. En particular los incrementos absolutos de una altura en un compacto temporal desde la inicial tienen todas las normas finitas, con constante que en este paso puede depender de $r$. Para $\eta_i=h_{i-1}-h_i$ y $f(x)=1+x^+$, por compensación
$$
               m_r'(t)=\mathbb E f(\eta_i(t)),\qquad
               \mathbb E\eta_i(t)=r.
$$
La derivada es continua por dominación a horizonte fijo y ausencia de marcas en un instante determinista. En una marca de $i$, el gradiente $\eta_i$ se transforma en $g_0(\eta_i)=\min(0,\eta_i)-1$, y $\eta_{i+1}$ recibe $f(\eta_i)$. Ambas funciones son no decrecientes y $g_0+f$ es la identidad. Se conserva por ello el orden de dos perfiles de gradientes.

Para dos evoluciones con relojes comunes, con inicialización conjuntamente invariante por traslación en los gradientes y del tipo descrito en la frase siguiente, escribamos $\Delta$ para sus diferencias. En las aplicaciones siguientes las dos entradas son deterministas o una procede de evolucionar una recta durante un tiempo fijo anterior, independientemente de los relojes futuros. Por compensación, casi en todo tiempo
$$
   \frac{d}{dt}\mathbb E|\Delta\eta_i|
       \le \mathbb E\{|\Delta g_0(\eta_i)|-|\Delta\eta_i|
                          +|\Delta f(\eta_{i-1})|\}=0.
$$
Se usa la desigualdad triangular en la recepción y luego traslación y monotonía. Los momentos para integrar se obtienen por la cuenta de palabras en el horizonte total. Se sigue contracción en primera norma y, entre las rectas de pendientes $r$ y cero, $m'_r(t)\le m'_0(t)+r^+$ por orden, cambio de media y la propiedad 1-Lipschitz de $f$.

En el perfil plano sea $b(t)=\mathbb E|\eta_i(t)|=2(m'_0(t)-1)$. Acoplamos con otra evolución plana que ya tiene edad $s$ al inicio de la primera. Por la contracción y la desigualdad triangular,
$$
               b(t)\le b(t+s)+b(s).
$$
Promediando en $0\le s\le R$ y enviando $R$ a infinito, ambos términos de la derecha dan $2(v(0)-1)$ por [208, (2)]. Así $m'_0(t)\le1+2(v(0)-1)\le5$, pues $G(c)\le1+2\sqrt c$ por [67]. En general $1\le v(r)\le3+r^+$ por [208] y su definición. Además $m_r$ es superaditiva, por concatenar en un origen óptimo de la última losa y usar la independencia de la primera, con la media de la recta trasladada. Se deduce
$$
             1\le m'_r(t)\le L,\qquad t\le m_r(t)\le tv(r) .       \tag{4}
$$

### 3. Semigrupo y cambio de tiempo

Abreviamos $m=m_r$. Para una lista $A$ finita de premios enteros en soporte no vacío, con $-\infty$ fuera del soporte, sea
$$
        F_A(h)=\max_i(A_i+h_i),\qquad V_s(A)=\mathbb E F_A(h(s)).
$$
El operador $R_i$ antepone una marca de $i$. Reemplaza $A_i$ por $A_i+1$ y $A_{i-1}$ por $\max(A_{i-1},A_i+1)$ con los valores anteriores. Los demás valores no cambian. $F_{R_i A}(h)$ es el funcional $F_A$ tras actualizar $i$ en $h$. Con $p_i(s,A)=V_s(R_i A)-V_s(A)$, por crecimiento de la altura y compensación,
$$
       0\le p_i(s,A)\le m'(s),\qquad \sum_i p_i(s,A)=\partial_s V_s(A).
                                                                    \tag{5}
$$
Es una suma finita en el soporte. La variación de $F_A$ no supera el incremento de la fila actualizada. La derivación se justifica como en §2.

Sea $\theta\ne0$. Definimos
$$
     c_s=\frac{e^{\theta m'(s)}-1}{\theta m'(s)},\qquad
     \tau(s)=\int_0^s\frac{da}{c_a}.
$$
$\tau$ es una biyección creciente de $[0,\infty)$ por (4). Para el generador $\mathcal A$ de las actualizaciones $R_i$ de tasa uno, la convexidad de $e^{\theta x}$ en $0\le x\le m'(s)$ y (5) dan en ambos signos
$$
      \mathcal A e^{\theta V_s}(A)
          \le e^{\theta V_s(A)}\frac{e^{\theta m'(s)}-1}{m'(s)}
                            \partial_s V_s(A)
          = c_s\,\partial_s e^{\theta V_s(A)} .
$$
Partimos de la lista $A_0$ con el único premio cero en la fila cero. Leemos los relojes hacia atrás durante $t$ unidades, obteniendo las listas $A_u$, $0\le u\le t$. La deriva de $\exp\{\theta V_{\tau^{-1}(t-u)}(A_u)\}$ es no positiva. Se detiene al alcanzar un número fijo de marcas en el soporte activo. Las listas anteriores a la parada están en un conjunto finito y se aplica compensación. Hay casi seguramente sólo un número finito de marcas activas a horizonte fijo, pues el alcance máximo es finito por la cuenta de palabras y los relojes son localmente finitos. Retirando la parada por Fatou y usando $V_0(A_t)=W_t(r)$, $V_s(A_0)=m(s)$, se obtiene
$$
                 \mathbb E e^{\theta W_t(r)}
                                 \le e^{\theta m(\tau^{-1}(t))}.    \tag{6}
$$

Para $x>0$ tenemos $1-x/2\le x/(e^x-1)\le1$. La primera cota se deduce de $(x/2)\coth(x/2)\ge1$. Con $s=\tau^{-1}(t)$, en $\theta>0$ se sigue $0\le s-t\le\theta m(s)/2$. De (4) se deduce $m(s)-m(t)\le (\theta L/2)m(s)$. Así
$$
 \log\mathbb E e^{\theta(W_t(r)-m(t))}
                   \le \frac{L m(t)\theta^2}{2-L\theta},
                     \qquad 0<\theta<2/L.                         \tag{7}
$$
Para $\theta=-a<0$ tenemos $s\le t$. Cuando $aL<2$ usamos
$$
       0\le\frac{x}{1-e^{-x}}-1\le\frac{x}{2-x},\qquad 0<x<2,
$$
pues $1-e^{-x}\ge x-x^2/2$. Resulta $t-s\le a m(s)/(2-aL)$ y $m(t)-m(s)\le a L m(s)/(2-aL)$. Despejando, $m(t)-m(s)\le (aL/2)m(t)$, válido también para $aL\ge2$ por no negatividad. Por tanto
$$
      \log\mathbb E e^{-a(W_t(r)-m(t))}
                    \le L m(t)a^2/2,\qquad a>0.                   \tag{8}
$$
Para (2) aplicamos Markov a (7) con $\theta=z/(1+Lz/2)$ y a (8) con $a=z$, donde $z=\sqrt{2u/(L m(t))}$. Los dos exponentes resultan $-u$.

### 4. Sesgo

Sea $D_t$ la cantidad máxima de avances de un camino hacia el destino en la lectura inversa. Tiene ley Poisson de media $t$ por [208, §1]. Para $\theta>0$ sea
$$
       Z_t=\mathbb E\sum_{n\ge0} e^{\theta(H_{0,t}(-n,0)+rn)} .
$$
Es finito por la cuenta del número de marcas y Cauchy–Schwarz, pues se suman a lo sumo $1+D_t$ términos no nulos y el máximo del exponente está controlado por la cuenta factorial de §2. Al cortar en épocas deterministas, sustituir el máximo de productos sobre la fila intermedia por la suma y usar traslación e independencia, se obtiene $Z_{jt}\le Z_t^j$ para todo entero $j\ge1$. Por Jensen $Z_{jt}\ge\exp(\theta m(jt))$. Enviando $j\to\infty$ y usando Cauchy–Schwarz,
$$
       e^{\theta t v(r)}\le Z_t\le
             (t+2)(\mathbb E e^{2\theta W_t(r)})^{1/2}
$$
por $\|1+D_t\|_2\le t+2$. Aplicando (7) con $2\theta<2/L$ queda
$$
             tv(r)-m(t)\le A_t/\theta+
                               \frac{L m(t)\theta}{1-L\theta}.
$$
Con $\theta=1/(L+\sqrt{L m(t)/A_t})$ la derecha es $L A_t+2\sqrt{L m(t) A_t}$. Esto prueba (1) y por (2) también (3). $\square$

La cota (3) a precio fijo negativo es uniforme hasta $-\infty$ sin suponer régimen alguno de $t$ respecto de $|r|$. Al evaluar en precios elegidos por la realización se necesita controlar la selección. En particular no se puede insertar el minimizador empírico en esa cota puntual.

---

<a id="capitulo-330"></a>

## [330] Inversión de una sola lista con probabilidad de error prefijada

Damos un procedimiento aleatorio con intervalos simultáneos para la forma y todos los apoyos en un intervalo de razones. La evaluación usa una lista de premios de semilla. La cantidad de marcas requerida cerca del eje se reduce cortando los orígenes lejanos con otra pendiente. La probabilidad de error concierne al azar auxiliar. Los intervalos deterministas de [261] y [267] conservan sus garantías propias.

### 1. Datos de una muestra

Fijemos $A\ge4$, $t>0$, $d\ge1$ entero y $u>0$. Usamos una losa de tiempo físico $t$ en $d$ filas de relojes independientes ordinarios. Fijemos como destino la fila cero y leamos
$$
       H_n=H_{0,t}(-n,0),\quad 0\le n<d,\qquad
       W^d(s)=\max_{0\le n<d}(H_n+sn) .
$$
El premio es crudo, con $-\infty$ sin acceso. La vertical pertenece a la lista. Ningún camino de esta lista puede usar una fila anterior a $-d+1$. En el modelo ampliado a la izquierda sea $W(s)=W_t(s)$ de [329]. Usamos los siguientes parámetros, fijados antes de la muestra,
$$
 \begin{aligned}
 R&=\lceil\sqrt A\rceil,\qquad a=\lfloor\sqrt A\rfloor/3,\qquad
 h>0,\qquad Q=t+\sqrt{2tu}+u/3,\\
 \mathcal S&\subset[-4R,2],\quad
             -4R,-2a,-a,2\in\mathcal S,\quad
             \text{hueco máximo}\le h,\\
 \mathcal S^+&=\mathcal S\cup\{3\},\qquad
             L_s=5+s^+,\qquad
 U_s=\begin{cases}
        \min(3,1-1/s),&s<0,\\
        3+s,&s\ge0.
     \end{cases}
 \end{aligned}
$$
La malla es finita. Se puede tomar la progresión desde $-4R$ de paso $h$ hasta antes de 2 y agregar los puntos requeridos. Escribimos $l_t=\log(t+2)$ y para $s\in\mathcal S$
$$
 \begin{aligned}
     E_s&= 2\sqrt{L_s U_s t l_t}+L_s l_t+\sqrt{2L_s U_s t u},\\
     V_s&=\max\left\{W^d(s),\
        \min_{\rho\in\{-a,3\},\ \rho>s}
                   \{U_\rho Q-(\rho-s)d\}\right\}.
 \end{aligned}                                                      \tag{1}
$$
Definimos para $\lambda\in[A,4A]$
$$
 \begin{aligned}
  l(\lambda)&=\min_{s\in\mathcal S}
                     \{\lambda W^d(s)/Q-s\}-h,\\
  b(\lambda)&=\min_{s\in\mathcal S}
                     \{\lambda(V_s+E_s)/t-s\}.
 \end{aligned}                                                      \tag{2}
$$
En esta nota $b(\lambda)$ es una **cota superior de valor** en el suceso adecuado. Para los apoyos usamos siempre el subíndice $b_\lambda$.

**Garantía.** Excepto con probabilidad a lo sumo $2|\mathcal S^+|e^{-u}$, simultáneamente para todos esos $\lambda$,
$$
 \boxed{\displaystyle g(\lambda)\in
      [l(\lambda),b(\lambda)]\cap[\lambda,\lambda+2\sqrt\lambda].}   \tag{3}
$$
Para $0<y\le\min(\lambda-A,4A-\lambda)$, si $l_*,b_*$ son los extremos tras intersecar, en el mismo acierto
$$
 \boxed{\displaystyle
  \frac{l_*(\lambda+y)-b_*(\lambda)}y\le b_\lambda\le
                 \frac{b_*(\lambda)-l_*(\lambda-y)}y .}             \tag{4}
$$
Se puede intersecar (4) con $[1,1+2\sqrt\lambda/(\lambda-1)]$ y entre varias elecciones de $y$, aun dependientes de la muestra. Si un intervalo sale vacío se puede devolver la banda determinista correspondiente y registrar el fallo observado. No se justifica repetir hasta el primer éxito a un mismo presupuesto de error por ensayo.

### 2. Prueba de cobertura

Para cualquier precio $s$ vale $v(s)\le U_s$. En $s<0$ se toma el supremo sobre $c>0$ de $1+2\sqrt c+sc$, además de la cota por 3 para $c<1$. Por [267, (1)] se tiene
$$
                     \Pr\{ W(s)>v(s)Q\}\le e^{-u}.                 \tag{5}
$$
En efecto $W(s)/v(s)-t$ tiene logaritmo del momento exponencial de parámetro $\theta>0$ a lo sumo $t(e^\theta-1-\theta)$. Para $0<\theta<3$ éste es $\le t\theta^2/(2(1-\theta/3))$, por la serie desde el orden dos y las razones sucesivas. Basta Markov con $\theta=z/(1+z/3)$, $z=\sqrt{2u/t}$. Por [329, (1)–(2)] se tiene asimismo $\Pr\{W(s)<t v(s)-E_s\}\le e^{-u}$ para $s$ de la malla. Usamos ambos controles simultáneamente en los precios indicados, con la unión del enunciado.

Para $s\in\mathcal S$ y $n\ge d$, cada $\rho$ de (1) da
$$
       H_n+sn\le W(\rho)-(\rho-s)d\le U_\rho Q-(\rho-s)d .
$$
Así $W^d(s)\le W(s)\le V_s$, y en particular
$$
               W^d(s)/Q\le v(s)\le (V_s+E_s)/t .                   \tag{6}
$$
El argumento se ha dado en el espacio ampliado. (3)–(4) sólo dependen de las filas observadas, por lo que conservan la probabilidad en su marginal.

Por [208, (3)], $g(\lambda)=\inf_s\{\lambda v(s)-s\}$ y para cualquier apoyo $b_\lambda$ se alcanza el mínimo en $s_*=\lambda b_\lambda-g(\lambda)$. Por concavidad, (1) de [261] y los límites elementales de [267, §2],
$$
       -2\sqrt\lambda\le s_*\le
         \frac{g(\lambda)-\lambda}{\lambda-1}
            \le\frac{2\sqrt\lambda}{\lambda-1}\le4/3 .
$$
Para el lado superior de (3) se usa la cota superior de (6) en cada punto de la malla. Para el inferior, para cada $\lambda$ elegimos un punto $s$ de la malla con $s_*-h\le s\le s_*$. Por monotonía $v(s)\le v(s_*)$. Aplicando (6) queda $l(\lambda)\le g(\lambda)$. Sólo se paga $h$, sin multiplicar por $\lambda$. La concavidad prueba (4). El acierto depende de un evento finito de precios, lo que asegura la simultaneidad sin condicionar en el minimizador empírico.

### 3. Ancho y cantidad de filas

En el mismo evento, si $d\ge 6Q$, entonces $V_s=W^d(s)$ para todo precio de la malla por el término de $\rho=3$ en (1). En este caso el ancho de (3) está acotado por
$$
           h+4A\max_{s\in\mathcal S}
                        \{ E_s/t+ U_s(Q/t-1)\}.                    \tag{7}
$$
En efecto se prueba la cota superior del valor en un minimizador del primer renglón de (2), y se usa $W^d(s)\le U_s Q$. Más generalmente, para aplicar (7) basta que $V_s=W^d(s)$ en algún minimizador para esa $\lambda$. Esto último se comprueba en la muestra.

Para el régimen del eje probaremos que sigue rigiendo (7), simultáneamente en $\lambda\in[A,4A]$, para $A$ suficientemente grande en toda sucesión
$$
       A\to\infty,\qquad
       \frac{A(u+\log(t+2))}{t}\to0,\qquad
       h=o(\sqrt A),\qquad d\ge16t/A .                              \tag{8}
$$
Es una afirmación de tamaño bajo las condiciones del acierto. La cobertura explícita (3) nunca necesita verificar un umbral asintótico.

Para $z=-2a$ y para todo $s\le z$ de la malla, la cota en (1) procedente de $-a$ está acotada por
$$
      (1+1/a)Q-a d\le t-(7/3+o(1))t/\sqrt A .
$$
En efecto $a/\sqrt A\to1/3$, $Q/t-1=o(A^{-1/2})$. En el acierto $W(s)\ge tv(s)-E_s\ge t-o(t/\sqrt A)$, de donde $W^d(s)=W(s)=V_s$ simultáneamente allí.

En el punto $z$ se tiene, por [208, (5)], $v(z)=1+1/(2a)+O(a^{-4})$. Uniformemente para $A\le\lambda\le4A$,
$$
 \lambda v(z)-z-g(\lambda)\ge
       \frac{\lambda}{2a}+2a-2\sqrt\lambda-O(A^{-1})
                     \ge (1/6+o(1))\sqrt A .
$$
La última desigualdad se obtiene con $w=\sqrt{\lambda/A}\in[1,2]$ pues $3w^2/2+2/3-2w$ tiene mínimo $1/6$ allí. La función convexa $f(s)=\lambda W^d(s)/Q-s$ satisface en consecuencia
$$
          f(z)\ge g(\lambda)+(1/6+o(1))\sqrt A
$$
por la cota inferior sobre $W(z)$ y (8). En cambio $s_*=-\sqrt\lambda+O(\lambda^{-1})$ por [208, (4)] y la malla tiene un $s\le s_*<z$ con $f(s)\le g(\lambda)+h$ como en §2. Por convexidad todo minimizador de la malla se encuentra a la izquierda de $z$. Esto comprueba (7).

### 4. Orden arbitrario y apoyos de campo

Sea $q>0$ fijo, $A\to\infty$. Tomemos confianza con presupuesto $2^{-b_0}$, $b_0\ge1$ entero. Como ejemplo tomamos $h=A/\sqrt t$ y para $t$ la potencia de cuatro siguiente o igual a
$$
                   A^{2q+2}(b_0+\log_2 A).
$$
Para la malla por progresión del §1 tomamos
$$
       u=b_0+2+\lceil\log_2 |\mathcal S^+|\rceil,\qquad
       d=\text{menor potencia de dos mayor o igual a }16t/A .
$$
Así $u+\log(t+2)=O_q(b_0+\log A)$ incluso al variar $b_0$. La condición (8) se verifica y (7) es $O_q(A^{-q})$. El presupuesto gastado por la losa ideal es a lo sumo $2^{-b_0-1}$, dejando la mitad para una aproximación por bits aleatorios. Los redondeos de $t$ pueden hacerse con cualquier factor constante adicional al prescrito. En (1), (2) sirven $Q,E_s$ redondeados por exceso, y si el error aditivo en cada cantidad es $\le1$ se conservan el argumento y las tasas de (7)–(8) con esos valores. En la afirmación con $d\ge6Q$ se toma el $Q$ que se utilice efectivamente.

Para $\ell=2A$ usemos (4) con $y\asymp A^{3/4-q/2}$. Está dentro de la banda para $A$ grande. Las dos secantes de la forma difieren en $O(A^{-3/2}y)$ por [325, (9)], o por [64, (2)] en esta escala de potencia fija. Los errores en los tres valores cuestan $O_q(A^{-q}/y)$. Por tanto en el mismo acierto el ancho para la pendiente es
$$
                   O_q(A^{-3/4-q/2}) .                             \tag{9}
$$
Los dos anchos se pueden verificar directamente en la entrada dada. Esta prueba no diferencia ninguna estimación de resto.

Si se usan los puntos medios en lugar de $g,b_\ell$ y $b_0\to\infty$, la altura y los tres campos de [326] conservan sus límites siempre que $K^{2/3}\ell^{-q-1/2}\to0$ (o $k$ en la observación puntual). En efecto el cociente adicional del error de pendiente en compactos es del orden de
$$
        \sqrt\ell\,K^{1/3}\ell^{-3/4-q/2}
               = (K^{2/3}\ell^{-q-1/2})^{1/2} .
$$
En el centro físico se escribe el aproximado como $\widehat b_\ell T(t-s)+(\widehat g-\ell\widehat b_\ell)(j-i)$ usando el avance efectivo. El error de pendiente se multiplica por $T(t-s)-\ell(j-i)=O_{\mathcal C}(\ell K^{2/3})$. En las visitas se paga con $(v-u)-\ell(j-i)$ y en los perfiles con $\widehat w(y-x)$ de [326]. En cada caso el error de valor cuesta $O_{\mathcal C}(K^{2/3}\ell^{-q-1/2})$ en las unidades del eje. No se pide independencia entre la muestra auxiliar y el campo si se conservan las leyes marginales requeridas. El fallo se descarta en probabilidad. Se obtiene de nuevo el rango suficiente $a_*<(6q+3)/(6q+7)$ para $k=T^{a_*+o(1)}$, en particular $a_*<9/11$ con $q=5/2$. Esto no determina corrimientos en la igualdad ni da por sí solo convergencia de momentos con los centros aleatorios.

La garantía estadística de (3)–(4) se refiere a una muestra y parámetros fijados de antemano, y es distinta de la aproximación por medias deterministas de [260]. El trabajo medio en marcas es $td=O_q(A^{4q+3}(b_0+\log A)^2)$ en esta elección. El costo en bits y la realización finita se estudian por separado. $\square$

---

<a id="capitulo-331"></a>

## [331] Muestreo de la lista afín con un número finito de bits

Damos la realización de [330] con una cinta de bits uniformes independientes. Los cálculos racionales y las cotas por exceso permiten usar la misma garantía incluso en muestras cortas. Con los tamaños de [330, §4] se obtiene tiempo polinómico para cada orden fijo, en la magnitud numérica de la razón de aspecto y en el parámetro logarítmico de confianza. La garantía determinista de [280] sigue siendo separada.

### 1. La ley de la palabra

El programa `forma_afin.py` toma $\ell=2A$ racional, $A\ge4$, tiempo $t\ge1$ entero, número de filas $d$ potencia de dos, presupuesto $2^{-b_0}$ con $b_0\ge1$ entero y $y$ racional en $(0,A]$. Usar $h=A/\lceil\sqrt t\rceil$ o un paso racional positivo fijado. Fijar todo antes de la muestra. La rutina de inversión acepta también otros argumentos de las secantes como en [330, (4)].

Por superposición, el número ideal $Y$ de marcas tiene ley de Poisson de media $\mu=td$. Dado $Y$, la palabra en orden temporal inverso es uniforme en $\{0,\ldots,d-1\}^Y$, con letra $i$ para la fila $-i$. Sólo interesa el orden. Para sustituir la ley de $Y$, definir
$$
 \begin{aligned}
 k&=b_0+5,\qquad R=\lceil\sqrt{2\mu k}\rceil+k,\\
 J&=[\max(0,\mu-R),\mu+R]\cap\mathbb Z,\qquad n=|J|,\\
 p&=k+2\lceil\log_2 n\rceil .
 \end{aligned}
$$
Los pesos enteros se calculan desde el centro hacia afuera por
$$
 w_\mu=2^p,\quad
 w_{j-1}=\lfloor w_j j/\mu\rfloor\quad(j\le\mu),\qquad
 w_{j+1}=\lfloor w_j\mu/(j+1)\rfloor\quad(j\ge\mu).
$$
Si $S_j$ es la suma acumulada hasta $j$, $S$ la suma total y $Z$ un entero uniforme de $p$ bits, usar el menor $j$ con $S_j>\lfloor ZS/2^p\rfloor$.

**Control del error.** Usamos variación total igual a la mitad de la norma de suma absoluta. El descarte de las colas y la renormalización cuestan a lo sumo $2e^{-k}$ por la cuenta de [330, (5)] para Poisson y, a la izquierda, $e^{-z}-1+z\le z^2/2$ para $z\ge0$, con $z=\sqrt{2k/\mu}$. Sin los pisos, los pesos serían $2^p\Pr(Y=j)/\Pr(Y=\mu)$. Cada factor de recursión es a lo sumo uno, por lo cual el error de cada peso es a lo sumo $n$. El error total de pesos es $\le n^2$ y ambas sumas son $\ge2^p$. Al normalizar, la variación total es a lo sumo $n^2/2^p$ por la desigualdad triangular. Finalmente la probabilidad acumulada tras discretizar es
$$
                 2^{-p}\lceil 2^p S_j/S\rceil .
$$
La variación total adicional es $\le n2^{-p}$ por diferencias. Toda la pérdida es a lo sumo $4\cdot2^{-k}\le2^{-b_0-1}$.

Se leen después bloques de $\lceil(\log_2 d)/8\rceil$ bytes independientes, quedándose con los $\log_2 d$ bits bajos por letra. Si $d=1$ basta el número total. El error en variación total de la palabra sigue con la misma cota. Por [330, §4], con
$$
                     u=b_0+2+\lceil\log_2(|\mathcal S|+1)\rceil ,
$$
el riesgo conjunto para todos los valores y apoyos de [330, (3)–(4)] queda acotado por $2^{-b_0}$. Esta afirmación incluye la aproximación de Poisson.

### 2. Recurrencia y envolvente

Al leer hacia el pasado, $D_i$ contiene el mejor premio desde la fila $-i$ en el corte corriente hasta el destino. Al final se parte de $D_0=0$ y de inaccesibilidad en los otros índices. En una marca $i$ sólo pueden terminar en ella, desde el corte anterior inmediato, las semillas $i$ e $i+1$. Por la regla física, si $D_i$ es accesible se lo incrementa en uno y luego, si $i+1<d$, se maximiza $D_{i+1}$ con ese valor nuevo. Si es inaccesible no hay cambio. En particular el valor previo de $D_{i+1}$ se conserva como opción. Se usa $-1$ como indicador de inaccesibilidad, sin incrementarlo jamás. Esto prueba por inducción la identidad con la lista $H_n$ de [330], bajo la conversión del indicador a $-\infty$. Los premios accesibles son enteros entre cero y la longitud de la palabra.

Para evaluar el máximo de las rectas $D_i+is$ de índices accesibles, se insertan en orden creciente de pendiente. Si la nueva recta alcanza a la última a un precio anterior o igual al comienzo de su tramo de máximo, se elimina esa última y se vuelve a comparar. En efecto la última está dominada antes del comienzo por las rectas previas y después por la nueva. En otro caso hasta ese cruce la nueva no supera a la última y desde allí domina a todas. Así los cruces retenidos aumentan estrictamente y la búsqueda binaria usa el valor exacto aun en empates. Cada recta se extrae a lo sumo una vez.

El bucle opcional de C usa la representación nativa de enteros de 64 bits, $d\le 2^{32}$ y menos de $2^{63}$ letras. El programa comprueba la anchura, transmite la longitud de los bytes de cada bloque y acota a $2^{19}$ las letras por bloque. La construcción del índice usa desplazamientos sin signo de a lo sumo 24 bits. El incremento es seguro por la cota del párrafo anterior. La versión general con enteros de Python prescinde de estos límites del bucle rápido.

### 3. Redondeos y costo

La progresión desde $-4\lceil\sqrt A\rceil$ hasta antes de 2, los puntos de [330, §1], el máximo y las demás operaciones lineales se calculan con racionales. Para $Q,E_s$ de [330] se usa la precisión
$$
 B=48+2\,\operatorname{bits}(t+u),\qquad
 \operatorname{bits}(r)=1+\lfloor\log_2 r\rfloor\quad(r\ge1).
$$
La raíz redondeada hacia arriba por raíz entera tiene error $\le2^{-B}$. Para el logaritmo natural de $t+2$ se usa [280] con $k_0=\lfloor\log_2(t+2)\rfloor$ y precisión $P=B+\operatorname{bits}(k_0)+4$. El número $(t+2)/2^{k_0}$ ya es diádico a precisión $P$. En él y en 2, la serie de $2\operatorname{arctanh}((z-1)/(z+1))$ con cola geométrica $\le2^{-P}$, redondeada a esa misma malla, da anchura $\le3\cdot2^{-P}$. El factor total $1+k_0$ deja error $\le2^{-B}$. Como $L_s\le7$ y $U_s\le5$ en la malla, el error por exceso en $E_s$ es a lo sumo
$$
             3\cdot 2^{-B}+2\sqrt{35t\,2^{-B}}+7\cdot 2^{-B}<1.
$$
El de $Q$ es a lo sumo $2^{-B}$. Las bandas elementales usadas para intersecar se redondean sólo por exceso en la raíz superior, lo que no aumenta el ancho respecto a la cota previa a intersecar en el acierto. Si la intersección detecta una contradicción se indica en la salida y se devuelven bandas elementales. Que no detecte contradicción no certifica el acierto. Los órdenes asintóticos se refieren a los intervalos **racionales** que devuelve la rutina `forma_apoyo`. Los doce decimales hacia afuera de la salida de ejemplo son sólo para lectura.

En el resto de esta sección, para los anchos y las cotas de trabajo, tomamos $h=A/\lceil\sqrt t\rceil$. Para paso racional libre se conserva la cobertura, pero el trabajo depende también de $|\mathcal S|$, que puede ser exponencial en el tamaño binario del denominador del paso. Para $q>0$ racional fijo, `parametros` calcula la primera potencia de cuatro $t$ al menos $A^{2q+2}(b_0+\lceil\log_2 A\rceil)$ y la primera potencia de dos $d\ge16t/A$ por comparaciones exactas. Para [330, (9)] elegir $y$ dentro de un factor dos de $A^{3/4-q/2}$ para $A$ grande, por ejemplo una potencia de dos obtenida elevando ambas partes al denominador del exponente. El modo `--orden` sólo planifica tamaños y la secante por defecto de la interfaz es $\ell/4$, que debe ajustarse para (9).

Con estos parámetros $\mu=O_q(A^{4q+3}(b_0+\log A)^2)$ y $\mu\ge b_0+5$ para $A\ge4$. La cinta utiliza a lo sumo
$$
               p+7+(\mu+R)\,8\lceil(\log_2 d)/8\rceil
$$
bits. Son $O_q(\mu(1+\log d))$ aun en el peor caso. La tabla de recuento requiere $O(n)$ enteros de $O(p+\log n)$ bits. La lista, la envolvente y la malla ocupan $O(d+|\mathcal S|)$ números. El recuento y las letras se procesan una sola vez, sin guardar la cinta. La cantidad de precios es $O(1+\sqrt{t/A})$. Los cálculos por precio tienen costo polinómico en las longitudes binarias de los parámetros, de $\mu+R$ y en $B$. En particular se necesitan $O(P)$ términos de la serie anterior por ser $|(z-1)/(z+1)|\le1/3$, con tamaños de racionales polinómicos incluso multiplicando todos los denominadores de esos términos. Los tamaños por precio no se acumulan al minimizar. Esto da costo total polinómico en $A,b_0$ y el tamaño binario de la entrada, con $q$ fijo, en el modelo de bits con memoria suficiente. No se afirma un polinomio en $\log A$.

### 4. Pruebas y una muestra

En `avances/` las versiones quedan identificadas por los primeros 16 dígitos hexadecimales del SHA-256.

* `forma_afin.py` (`c1ff09090a19a81d`) y `cajas_forma.py` (`e3703ec270a445c1`) para la versión de Python.
* `lista_afin.c` (`30c7eeb3dab23475`) para el bucle opcional, que se compila como biblioteca compartida `compilacion/lista_afin.so` en la plataforma de prueba.
* `verificar_forma_afin.py` (`0ed706af0d6ed2ed`). Se ejecutó con y sin `--rapida`. Compara el barrido inverso con la evolución directa desde cada semilla, y la envolvente con la búsqueda completa en los cruces y once precios. Pasaron las 27549 palabras hasta longitudes 9, 7 y 4 sobre 2, 4 y 8 letras respectivamente. También se comprobaron 24 tablas por el solapamiento con la distribución de Poisson encerrada por intervalos, palabras de 554321 letras procesadas en dos bloques para $d>1$, variantes de anchura de lectura y la reconstrucción de los intervalos.
* `muestra_afin_64.json` (`aef3ca8dc75766c2`). Para $\ell=64$, $t=131072$, $d=8192$, $b_0=12$, $y=24$, $h=32/363$, se procesaron 1073735467 marcas, con 298 precios y $u=23$. La lista almacenada permite repetir la inversión con `invertir` usando $A=32$, el tiempo, los bits de error, la lista y el paso del archivo. Se usó una única cinta del sistema, de la que se conserva el resumen criptográfico. El resultado redondeado fue
$$
 \begin{aligned}
         g(64)&\in [78.489671683445,\ 80],\\
         b_{64}&\in [1.036270057933,\ 1.180713095076].
 \end{aligned}
$$
Con $y=32$ en esa misma lista, el segundo intervalo se reduce a $[1.051282624582,1.172470072511]$. [330, (4)] admite esa consulta sin costo de confianza adicional. Aquí $d<16t/A$, situación permitida para la cobertura. El extremo 80 es la cota libre y el intervalo de valor no resuelve los términos pequeños de la expansión.

La afirmación de confianza de este ejemplo tiene riesgo a lo sumo $2^{-12}$ **bajo la hipótesis** de que los bytes provistos por el sistema tienen la ley ideal. No verificamos esa hipótesis mediante pruebas estadísticas ni mediante el resumen criptográfico. El modo de semilla determinista sólo sirve para ensayos sin asignación de confianza. Las comprobaciones finitas no intervienen en la prueba asintótica. $\square$

---

<a id="capitulo-332"></a>

## [332] El sesgo afín depende del número efectivo de filas

Para aplicar el método de [330] simultáneamente a todas las sucesiones de [326], interesa pagar un logaritmo de $t/\ell$, aunque $\ell$ crezca mucho más que cualquier función prefijada de ese cociente. Reducimos el costo de los orígenes lejanos dentro de la desigualdad submultiplicativa, antes de estimar la concentración.

### 1. Dos precios en la suma exponencial

Para $p\ge1$ y precio $s=-p$ consideramos el máximo de semilla $W_t(s)$ de [329], $m_s(t)=\mathbb E W_t(s)$, $t>0$, y definimos
$$
    U(p)=1+1/p,\qquad D(p,t)=\log(16(1+t/p^2)),\qquad
    C(p)=5(1+2/p)/2 .
$$
Se tiene
$$
 \boxed{\displaystyle 0\le tv(-p)-m_{-p}(t)
       \le 2\sqrt{C(p)tD(p,t)}+(5/2)D(p,t).}                       \tag{1}
$$
En la cota superior puede aumentarse $D$. La cota análoga en [329, (1)] usa el logaritmo del número de filas al que puede acceder algún camino, sin condición de ganancia.

En efecto, sea $Z_t$ la suma con esperanza de [329, §4] a precio $-p$ y parámetro $0<\theta<2/5$. Para cada origen $-n$,
$$
 H_{0,t}(-n,0)-pn\le
          \min\{W_t(-p), W_t(-p/2)-pn/2\}.
$$
Por [329, (4)], $m_{-p}(t)\ge t$ y $m_{-p/2}(t)\le t(1+2/p)$, usando la cota libre de [330, §2]. De [329, (7)] en ambos precios, al tomar el menor de los dos mayorantes de la esperanza exponencial, resulta
$$
 \begin{aligned}
  e^{\theta tv(-p)}\le Z_t &\le
   \exp\left(\theta m_{-p}(t)+
                 \frac{C(p)t\theta^2}{1-5\theta/2}\right)
          \sum_{n\ge0}\min\{1,e^{\theta(2t/p-pn/2)}\},\\
  \sum_{n\ge0}\min\{1,e^{\theta(2t/p-pn/2)}\}
       &\le 1+4t/p^2+2/(\theta p).
 \end{aligned}
$$
Se sumó el primer término más la integral de una función decreciente. La primera desigualdad es la consecuencia de concatenación e independencia ya probada en [329, §4]. Elegimos
$$
                  1/\theta=5/2+\sqrt{C(p)t/D},\qquad D=D(p,t).
$$
Con $x=t/p^2$, la última suma es $\le6+4x+\sqrt{30x}\le16(1+x)$ pues $D\ge1$. Al tomar logaritmos y dividir por $\theta$ obtenemos (1). El otro signo proviene de superaditividad.

En particular para $u>0$, cada una de las dos afirmaciones
$$
 \begin{aligned}
   W_t(-p)&\le v(-p) Q,\qquad Q=t+\sqrt{2tu}+u/3,\\
   W_t(-p)&\ge tv(-p)-E(p),\\
   E(p)&=2\sqrt{C(p)tD(p,t)}+(5/2)D(p,t)+\sqrt{10 U(p)tu}
 \end{aligned}                                                     \tag{2}
$$
falla con probabilidad a lo sumo $e^{-u}$, por [330, (5)] y [329, (2)]. Son cotas a precio determinista.

### 2. Inversión con comprobación del extremo

Para $A\ge4$ sea $R=\lceil\sqrt A\rceil$, $a=\lfloor\sqrt A\rfloor/3$, $z=-2a$. Usamos una malla finita determinista $\mathcal S$ en $[-4R,z]$ con ambos extremos incluidos y paso máximo $h>0$. Así $p=-s\ge1$ en toda la malla. Observamos la lista de $d\ge1$ filas de [330, §1]. Definimos
$$
 \begin{aligned}
  V_s&=\max\{W^d(s),(1+1/a)Q-(-a-s)d\},\\
  L(\lambda)&=\min_{s\in\mathcal S}\{\lambda W^d(s)/Q-s\}-h,\\
  B(\lambda)&=\min_{s\in\mathcal S}
                     \{\lambda(V_s+E(-s))/t-s\},\\
  F(\lambda)&=\lambda W^d(z)/Q-z,\qquad A\le\lambda\le4A.
 \end{aligned}                                                     \tag{3}
$$
Cuando $B(\lambda)<F(\lambda)$, se usa el intervalo $[L(\lambda),B(\lambda)]$ intersecado con la banda elemental $[\lambda,\lambda+2\sqrt\lambda]$. De lo contrario se usa la banda elemental sola. Para intersecciones vacías se aplica la convención de [330]. Los apoyos se calculan por [330, (4)] con los intervalos efectivamente usados, **intersecando siempre** con $[1,1+2\sqrt\lambda/(\lambda-1)]$, o con la versión redondeada hacia afuera del §3. Si la intersección es vacía se devuelve la banda elemental.

**Cobertura.** La probabilidad de que falle alguna de las cotas de valor o apoyo es a lo sumo $2(|\mathcal S|+1)e^{-u}$ con la lista ideal. En efecto se usa (2) en la malla junto con la primera línea para el precio $-a$ según [330, (5)], aplicable también a $a<1$. En el acierto, como en [330, §2], simultáneamente
$$
       W^d(s)/Q\le v(s)\le(V_s+E(-s))/t,\qquad
              W^d(s)\le W_t(s)\le V_s .
$$
En particular $g(\lambda)\le B(\lambda)$. El criterio estricto asegura que en algún punto de la malla $\lambda v(s)-s$ es menor que su valor en $z$. Por convexidad, todos sus minimizadores están a la izquierda de $z$. El minimizador procedente de un apoyo satisface además $s_*\ge-2\sqrt\lambda$ como en [330, §2]. Basta usar un precio de la malla entre $s_*-h$ y $s_*$ para obtener $L(\lambda)\le g(\lambda)$. La concavidad de $g$ da las secantes. Así la decisión de usar la malla restringida se toma con la misma muestra, sin hipótesis sobre un umbral de validez de la expansión.

### 3. Ancho sin logaritmos de la razón de aspecto

Supongamos ahora que $A$ es racional. Tomemos $m,b_0$ enteros positivos, $t=\lceil Am\rceil$, $d$ la primera potencia de dos al menos $16t/A$, $h=A/\lceil\sqrt t\rceil$, la progresión desde $-4R$ de paso $h$ hasta antes de $z$ completada con $z$, y $u=b_0+2+\lceil\log_2(|\mathcal S|+1)\rceil$. Al simular por [331] el riesgo es $\le2^{-b_0}$. Podemos aumentar $D$ hasta $\lceil\log_2(16(1+t/p^2))\rceil$ en (1)–(3). Con este cambio sólo se necesitan raíces cuadradas y racionales. Se puede redondear $Q,E$ por exceso a error absoluto a lo sumo uno, como en [330, §4].

Escribamos
$$
           \eta=\frac{b_0+\log(2+m)}m .
$$
En toda sucesión $A,m\to\infty$, $\eta\to0$, en el acierto de §2 se cumple el criterio de (3) simultáneamente para toda $\lambda$ en la banda, a partir de cierto índice. Los anchos en valor de toda la banda y en apoyo en $\ell=2A$, este último con $y\asymp A\eta^{1/4}$, son respectivamente
$$
               O(\sqrt A\,\eta^{1/2}),\qquad
               O(A^{-1/2}\eta^{1/4}).                              \tag{4}
$$
Al hablar del acierto para una cinta finita se toma un acoplamiento de la palabra ideal con la simulada en que coinciden salvo el presupuesto de variación de [331]. El acierto incluye esa coincidencia.

En efecto, $|\mathcal S|=O(1+\sqrt m)$, $p\ge2a\asymp\sqrt A$, $t/p^2=O(m)$. Resulta
$$
         \max_{s\in\mathcal S} E(-s)/t+Q/t-1
                                      =O(\sqrt{\eta/A}) .
$$
De aquí que el segundo término del máximo en $V_s$ sea a lo sumo $t-(7/3+o(1))t/\sqrt A$ por la cuenta de [330, §3]. En la malla $W_t(s)\ge t-o(t/\sqrt A)$ y así $W^d(s)=W_t(s)=V_s$. Como $W_t(s)/Q\le v(s)\le1+1/(-s)$, se sigue
$$
       0\le B(\lambda)-L(\lambda)
          \le h+4A\max_{s\in\mathcal S}
               \{E(-s)/t+U(-s)(Q/t-1)\}
          =O(\sqrt{A\eta}).
$$
Además $s_*=-\sqrt\lambda+O(\lambda^{-1})<z$ por [208, (4)], y por tanto $L(\lambda)\le g(\lambda)$ sin necesidad de usar el criterio. Se tiene $F(\lambda)\ge\lambda v(z)-z-O(\sqrt{A\eta})\ge g(\lambda)+(1/6+o(1))\sqrt A$ por [330, §3]. Esto prueba la afirmación uniforme del criterio y el primer ancho. Para el segundo se usa [325, (9)] y la concavidad como en [330, §4], con costo $O(yA^{-3/2}+\sqrt{A\eta}/y)$. Se puede aumentar hacia afuera la raíz de la banda elemental, como en [331]. Su uso para intersecar no ensancha estas cotas.

### 4. Calibración para todas las sucesiones

Sea $K\to\infty$ real, $\ell=2A\to\infty$ racional sin ninguna relación, y para $K\ge2$ hagamos la elección entera
$$
 \begin{aligned}
 j&=\lceil\log_2 K\rceil,\quad J=2^{\lceil j/3\rceil},\quad
 b_0=j^2,\qquad m=J^4 j^4,\qquad
 y=\frac A{J\lceil\sqrt j\rceil}.
 \end{aligned}                                                     \tag{5}
$$
Sean $\widehat g,\widehat b$ los puntos medios racionales para $\ell$, con la banda de emergencia de §2 ante intersecciones vacías. Entonces
$$
 \boxed{\displaystyle
    \frac{K^{2/3}}{\sqrt\ell}|\widehat g-g(\ell)|
        =O_{L^r}(1/j),\qquad
    \sqrt\ell\,K^{1/3}|\widehat b-b_\ell|
        =O_{L^r}(1/\sqrt j) \quad(1\le r<\infty).}                 \tag{6}
$$
Se usan cotas superiores racionales de las raíces de las bandas elementales, exactas cuando sean racionales y en los demás casos con error de hasta uno **en la raíz**. También $Q,E$ se redondean a racionales como en §3. Se intersecan tanto los valores como los apoyos con sus respectivas bandas según §2. De (5) se obtiene $\eta\asymp J^{-4}j^{-2}$, $J\asymp K^{1/3}$, por lo que en el acierto basta aplicar (4). Aun en el fallo se tiene $|\widehat g-g|\le C\sqrt\ell$ y $|\widehat b-b_\ell|\le C/\sqrt\ell$. El presupuesto $2^{-j^2}$ absorbe en cada norma fija las potencias de $K$. Esto prueba (6).

En particular, con $K=k$ para la altura y con los parámetros de [326] para el campo, se pueden sustituir $g,b_\ell$ por las estimaciones y $c_\ell$ por $\widehat g-\ell\widehat b$ en [326, (1)–(5)], usando en (4) de esa nota el avance efectivo. Se conservan las conclusiones en probabilidad y con piso las de momentos. El argumento de [330, §4] acota el cambio de centro en el supremo por la suma de los dos miembros izquierdos de (6) multiplicada por una constante del compacto. Se puede extender el acoplamiento de [326] muestreando la cinta auxiliar condicionalmente a los relojes de cada índice, si se especificó dependencia entre ellos con las marginales prescritas. El resultado de [326] con centro exacto interviene como entrada de este corolario.

Para $\ell$ real basta suministrar al algoritmo un racional $\ell'$ con $|\ell'-\ell|\le 2^{-2j}$ y hacer la calibración en $\ell'$. Basta también que el parámetro entero positivo $j$ satisfaga $j=\log_2 K+O(1)$. Se conservan los tiempos y escalas reales de observación. Por [267, §2] y [325, (9)], los desplazamientos de $g$ y de $b$ por el cambio de argumento son $O(2^{-2j})$ y $O(\ell^{-3/2}2^{-2j})$, respectivamente. No afectan (6). Incluso usando el intercepto racional $\widehat g-\ell'\widehat b$, la diferencia con $\widehat g-\ell\widehat b$ se paga en compactos a costo $O(K^{2/3}2^{-2j}/\sqrt\ell)$ en las unidades del campo, por la banda de apoyos. Los intervalos consultados sólo en $\ell'$ dan cobertura allí. Para el encierro finito en $\ell$, cuando $\ell'\pm2^{-2j}$ admiten las secantes en la banda, se pueden consultar estos dos racionales en la misma lista. Se toma el extremo inferior de valor a izquierda y el superior a derecha por monotonía, y en los apoyos se invierte el orden por concavidad. Se usa el mismo presupuesto de fallo.

Con (5) la cantidad máxima de marcas procesadas es
$$
                 O(\ell K^{8/3}(\log K)^8)
$$
por [331, §3], y el número de filas es $O(K^{4/3}(\log K)^4)$. El costo en bits por marca depende del número de filas, y los índices y contadores físicos pueden necesitar también $\log\ell$ bits. No se requiere $\log\ell$ en los anchos relativos (4). La confianza en tamaño finito se refiere a los intervalos observados, sin asignar una constante efectiva a los términos asintóticos de (6). $\square$

---

<a id="capitulo-333"></a>

## [333] Restricción a una franja de ancho transversal con momentos

Una franja de un número grande de anchos transversales contiene con alta probabilidad las trayectorias relevantes. Para aproximar medias hay que controlar también los premios en el complemento, aun si el ancho permanece fijo en esas unidades. Damos ese control simultáneamente en un compacto y con constantes uniformes al tender la dirección a cero.

### 1. Formulación

Sean $m,\ell\to\infty$ sin otra condición, $M=\sqrt\ell$, $s_m=M m^{1/3}$. Medimos el tiempo en unidades de $\ell$ y las filas en enteros. Dados $D\ge1$, $0<\delta<1$, consideramos
$$
 \mathcal Q_m=\{(i,a;j,b):\,0\le a<b\le m,\ b-a\ge\delta m,\
                   |i-a|,|j-b|\le Dm^{2/3}\}.
$$
Para $m$ grande es $i<j$. En tiempos físicos $\ell a,\ell b$ sea $H$ cualquiera de los premios crudos de [326, §1], con perfil entre semilla y plano en $[i,j]$, o visitas en $(i,j]$. La trayectoria de visitas se espera en $i$ hasta la primera marca elegida en $i+1$, sin cobrar en $i$, y se espera en $j$ después de la última. Los puntajes de perfil incluyen su valor inicial. Centremos con
$$
           C_{ij}(a,b)=\ell b_\ell(b-a)+c_\ell(j-i),
              \qquad c_\ell=g(\ell)-\ell b_\ell .
$$
Sea $H^{\mathcal F}$ el premio restringiendo a las trayectorias cuyas filas $k$ a todo tiempo reducido $v$ de su intervalo, incluidos los dos lados de un salto, pertenecen a una región determinista $\mathcal F$ que contiene
$$
            |k-v|\le (D+u)m^{2/3},\qquad 0\le v\le m,\quad u\ge1.
                                                                    \tag{1}
$$
Admitimos por ejemplo la franja de (1) y las ampliaciones escalonadas que usaremos para muestrear. En discontinuidades de la región se piden ambos lados, siempre conservando la franja. Puede tomarse probabilidad y norma exterior. El superíndice $+$ aplica piso cero al premio, antes de centrar. Para perfiles la restricción es al camino desde la fila efectivamente elegida para empezar. Se maximiza sobre todos los caminos de flechas permitidas en la región. Sus elecciones intermedias de predecesor pueden diferir de las óptimas para el problema irrestricto.

**Proposición.** Fijados $r,N\ge1$ y $E\ge0$, con constantes y umbrales que pueden depender de ellos, de $D$ y de $\delta$, se cumple
$$
 \begin{aligned}
  \left\|\sup_{\mathcal Q_m,H}
           \frac{|(H^{\mathcal F})^+-C_{ij}(a,b)|}{s_m}\right\|_r
       &\le C_r,\\
  \left\|\sup_{\mathcal Q_m,H}
           \frac{|(H^{\mathcal F})^+-H^+|}{s_m}\right\|_r
       &\le C_{r,N}u^{-N}.
 \end{aligned}                                                     \tag{2}
$$
Con probabilidad al menos $1-C_{E,N}u^{-N}$, para todos los extremos y perfiles, **toda** trayectoria de puntaje finito a distancia a lo sumo $E s_m$ del máximo crudo irrestricto permanece en (1). En particular los premios crudos coinciden simultáneamente en ese suceso, admitiendo igualdad por inviabilidad. Además
$$
    \Pr\{\text{alguna falta de acceso con la restricción}\}
                   \le C\exp(-d\ell\sqrt m) .                      \tag{3}
$$
Para las trayectorias usamos las elecciones de visitas y de predecesores de la dinámica física, con tiempos deterministas o elegidos en el compacto. Las marcas en las puntas se pueden incluir o excluir como en [326].

### 2. Estimaciones para una caja

En una escala $n\to\infty$ usamos la misma clase de extremos que en $\mathcal Q_n$, admitiendo tiempos entre $-C n$ y $C n$, separación al menos $\delta' n$ y distancias transversales acotadas por $D'n^{2/3}$ para constantes fijas. Se permiten traslaciones deterministas del marco en tiempo y en filas. El supremo de
$$
                   |H^+-C_{ij}(a,b)|/(M n^{1/3})
$$
en esa caja tiene todas las normas fijas acotadas uniformemente. Para los perfiles se aplica [326, (4)–(5)] a $K=n$, con coordenadas temporales $a/n,b/n$ y espaciales $(i-a)/(2n^{2/3}),(j-b)/(2n^{2/3})$. Para visitas se toman $i/n,j/n$ y $(a-i)/(2n^{2/3}),(b-j)/(2n^{2/3})$ en [326, (3)]. La separación de las dos coordenadas temporales queda $\ge\delta'/2$ para $n$ grande. Se trabaja en compactos ampliados fijos. Los índices y centros se recuperan exactamente y las normas están acotadas por esa convergencia con piso y los momentos del paisaje.

La probabilidad de falta de acceso en alguna pareja es $\le C e^{-d\ell n}$. Basta el premio de visitas. En cada pareja se retraen los tiempos a enteros reducidos estrictamente interiores a distancia a lo sumo dos de cada punta. Para cada elección de las filas y esos dos enteros se necesitan $O(n)$ esperas exponenciales de media uno con una duración disponible $\ge \delta'\ell n/2$ física. La cota exponencial, por ejemplo a parámetro $1/2$, absorbe la unión de $O(n^4)$ posibilidades.

Sea $\pi$ una trayectoria con puntaje finito $P(\pi)$ y extremo efectivo inicial $i'\ge i$. En visitas se usa $i'=i$. Por [286, (1)] en su versión de trayectoria y [326, (6)] a escala comparable con $n$, simultáneamente
$$
  \frac{P(\pi)-C_{ij}(a,b)}{M n^{1/3}}
      \le Z-d_0\,\frac{\operatorname{osc}(\pi(v)-v)}{n^{2/3}}
                  -\frac{c_\ell(i'-i)}{M n^{1/3}} .                \tag{4}
$$
Aquí $d_0>0$ y $Z$ tiene todas las normas fijas acotadas, siempre con umbrales según el orden. Se usa $p=p_M$ de [325, §5] con $C_M(p_M)=1$, y una traslación determinista si hay tiempos negativos. En [286] el peso del extremo final queda acotado. El término inicial del perfil es no positivo y $c_\ell>0$ para $\ell$ grande. En visitas, esperar sin cobrar en $i$ sólo disminuye el puntaje respecto de cobrar todas las marcas verticales de esa espera en la misma trayectoria. La afirmación vale también para puntos extremos en marcas. Se puede tomar un intervalo ligeramente ampliado en las puntas que se cobran o retraído en las que se excluyen, manteniendo las mismas marcas del camino y pasando al límite en los tiempos. Para cada camino finito se usan la ausencia de simultaneidades y la finitud local en el rango finito de filas.

En la comparación entre perfil y visitas de este párrafo y de §3 se eligen para las visitas las mismas convenciones de puntas que para el premio comparado. También se puede usar como minorante el premio auxiliar de visitas con ambas puntas estrictamente excluidas. Con convenciones comunes, el máximo de perfil es al menos el de visitas. Si este último es viable, se puede cobrar en $i$ antes del salto inicial para realizar en la semilla al menos ese valor. Si no es viable, una trayectoria de perfil finita tiene puntaje posiblemente negativo. Para controlar el lado inferior **crudo** en ese caso observamos que, si existe una trayectoria desde la semilla $i$, su cadena de saltos visita todas las filas y sirve para visitas. La falta de acceso en visitas es, pues, el único caso en que puede faltar ese control. Para cualquier trayectoria de la caja, por monotonía de sus filas y las cotas de las puntas,
$$
                \operatorname{osc}(\pi(v)-v)\le C n .
$$
En la excepción de probabilidad $Ce^{-d\ell n}$ esa cota da todas las normas de la oscilación dividida por $n^{2/3}$. En el resto, (4) y el control de premios con piso acotan en las mismas normas el supremo de esas oscilaciones normalizadas sobre las trayectorias a distancia $\le E M n^{1/3}$ del máximo. Esto prueba la afirmación sobre trayectorias de §1 por Markov con $n=m$, usando que la punta final ya está dentro de $Dm^{2/3}$ de la diagonal.

### 3. Concatenación de puentes dentro de la franja

Para dominar el lado inferior del premio restringido tomemos $l=1,2,4,\ldots,l_*$, con $\sqrt m\le l_*<2\sqrt m$ y $n=m/l$. Entre las puntas dadas interpolamos linealmente los tiempos en $l$ partes iguales y las filas tomando pisos de la interpolación. Los tiempos consecutivos están a distancia entre $\delta n$ y $n$ y las diferencias de filas son positivas para $m$ grande. Cada extremo intermedio tiene desviación respecto a su tiempo a lo sumo $Dm^{2/3}+1$. En cada una de las $l$ parejas sucesivas la diferencia de desviaciones es a lo sumo
$$
              2Dm^{2/3}/l+2\le (2D+2)n^{2/3}.
$$
Simultáneamente para todos los extremos originales, las parejas sucesivas quedan cubiertas por $C l^{5/3}$ cajas de §2 a escala $n$. En efecto se divide el tiempo inicial en unidades de $n$ y la desviación inicial en unidades de $n^{2/3}$. Hay $O(l)$ y $O(l^{2/3})$ opciones. Trasladando por el borde de tiempo y por la fila entera más cercana a ese tiempo más el borde de desviación, ambas puntas entran en una caja ampliada por constantes fijas.

Sea $G_l$ el suceso de acceso para todas las parejas de esta construcción en visitas y de permanencia de sus óptimos de visitas en (1). Basta que la oscilación de cada uno no supere $m^{2/3}/2$, por la posición de la punta final. Por §2 con $E=0$ y la unión en las cajas tenemos, para todo $P>0$,
$$
              \Pr(G_l^c)\le C_P l^{-P} .                           \tag{5}
$$
En efecto el umbral en las unidades de la caja es $l^{2/3}/2$ y $n\ge\sqrt m/2$. En $l=l_*$ la oscilación es determinísticamente a lo sumo $Cn\le C\sqrt m$ por monotonía, suficiente para la permanencia. La excepción de acceso en ese nivel tiene probabilidad $\le C e^{-d\ell\sqrt m}$ después de pagar las cajas. En $G_l$ podemos concatenar las visitas de los tramos, pues se empieza cada trayectoria siguiente en la última fila anterior y se cobra sólo desde la siguiente fila. Se evitan duplicaciones en los cortes, por ejemplo excluyendo sus instantes en los dos lados. Las convenciones externas se mantienen. El concatenado es admisible en visitas y su puntaje es alcanzado o superado con la semilla en la misma franja. Esto da (3) por $G_{l_*}$.

Sea $Z_l$ el máximo de los controles absolutos de premios con piso de las cajas a escala $n$, en las unidades $Mn^{1/3}$. Para cada $q\ge1$, $\|Z_l\|_q\le C_q l^{5/(3q)}$. En $G_l$, por suma exacta de los centros, el supremo de los déficits positivos de los premios restringidos con piso, dividido por $s_m$, es a lo sumo
$$
                         l^{2/3} Z_l .
$$
El piso en los tramos viables de visitas no cambia nada. Usamos el primer nivel con $G_l$ cierto. En norma $r$ el costo total se acota por
$$
   \|Z_1\|_r+
   \sum_{2\le l\le l_*}^{\text{diádicos}}
       l^{2/3}\|Z_l\|_{2r}\Pr(G_{l/2}^c)^{1/(2r)}
       + C M m^{2/3}\Pr(G_{l_*}^c)^{1/r}.
$$
El último término paga el centro con el piso cero y usa la excepción exponencial. La suma es acotada por (5) con $P$ grande según $r$. Para el exceso basta el premio irrestricto con piso, de §2. Esto prueba la primera línea de (2) incluso para $u=1$. Para la segunda línea se usa la desigualdad de Hölder con el orden $2r$ y la probabilidad de salida de §2 con potencia $2rN$. No se supuso que la elección del nivel, del perfil o de una trayectoria óptima fuese independiente de los relojes. $\square$

En particular una franja cuyo múltiplo de $m^{2/3}$ tienda a infinito a cualquier velocidad basta para recuperar los campos de [326] en las mismas normas y los mismos relojes, tomando una traslación y ampliación fijas del marco para cada compacto. Para las puntas en tiempo de visitas o de perfiles, la franja se mide después de transformar el tiempo físico a tiempo reducido. Para un múltiplo fijo (2) es una estimación cuantitativa del error, sin afirmar que la ley resultante coincida con la ley irrestricta.

---

<a id="capitulo-334"></a>

## [334] Tres semillas y bandas aleatorias para los dos centros

Usamos [326] y [333] para reducir el costo medio en marcas. La entrada son tres semillas con destino común y una segunda escala para anular el sesgo principal en esperanza. Esta aplicación asintótica es posterior al teorema de límite con centro exacto. Para intervalos computables con riesgo asignado a tamaño fijo se mantienen [330] y [332].

### 1. Dos contrastes con el mismo destino

Sean $m\ge64$ entero, $\ell\ge4$, $t=\lceil m\ell\rceil$, $\lambda=t/m$, $M=\sqrt\lambda$, $h=\lfloor 2m^{2/3}\rfloor$. Para $e=-1,0,1$ sea $X_e$ el premio de semilla con piso desde la fila $-eh$ hasta $m$ entre tiempos físicos 0 y $t$, en los mismos relojes. El índice $e$ positivo indica **más** avances. Ponemos
$$
  G_m=\frac{X_0}m,\qquad
  C_m=\frac{X_1-X_{-1}}{2h},\qquad
  B_m=\frac{G_m-C_m}{\lambda}.
                                                                    \tag{1}
$$
Aquí $B_m$ denota la estimación de la pendiente y no el reloj de [285]. En el tamaño $8m$ se repite la definición con su propio redondeo de tiempo. Definimos la pareja
$$
                  A_m=(4G_{8m}-G_m)/3,\qquad B_m.                  \tag{2}
$$
No se necesita independencia entre los dos tamaños para las siguientes cotas. Para $m,\ell\to\infty$ en cualquier relación se obtiene
$$
 \begin{aligned}
   \|A_m-g(\ell)\|_r&=O_r(\sqrt\ell\, m^{-2/3}),&
   \|B_m-b_\ell\|_r&=O_r(\ell^{-1/2}m^{-1/3}),\\
   |\mathbb E A_m-g(\ell)|&=o(\sqrt\ell\, m^{-2/3}),&
   |\mathbb E B_m-b_\ell|&=o(\ell^{-1/2}m^{-1/3})
                             &&(1\le r<\infty).
 \end{aligned}                                                     \tag{3}
$$

En efecto, por [326, (4)–(5)] para $K=m$ con razón $\lambda$,
$$
    Z_e=\frac{X_e-mg(\lambda)-ehc_\lambda}{M m^{1/3}}
              \ \Longrightarrow\  \mathcal L(e,0;0,1)
                                                                    \tag{4}
$$
conjuntamente y en todos los momentos fijos. Se toman las abscisas $-eh/(2m^{2/3})$ y cero con la reflexión de [326], usando continuidad y momentos del supremo en un compacto fijo. Como $c_\lambda=g(\lambda)-\lambda b_\lambda$,
$$
 \begin{aligned}
   \frac{m^{2/3}}{M}(G_m-g(\lambda))&=Z_0,\\
   M m^{1/3}(B_m-b_\lambda)&=
                m^{-1/3}Z_0-\frac{m^{2/3}}{2h}(Z_1-Z_{-1}).
 \end{aligned}
$$
Las dos últimas variables del contraste tienen la misma media límite por reflexión, [291, §2]. La media de $Z_0$ tiende en las dos escalas al mismo número, la media de Tracy–Widom GUE. Se cancela en (2) pues $4\cdot8^{-2/3}=1$. Sustituir $\lambda$ por $\ell$ en las magnitudes deterministas de comparación cuesta $O(1/m)$ en el valor y $O(\ell^{-3/2}/m)$ en el apoyo por [267, §2] y [325, (9)]. También $M/\sqrt\ell\to1$. Esto prueba (3). El cálculo utiliza $m+eh$ avances, sin introducir el número de columnas en el lugar de ese desplazamiento.

### 2. Costo medio de una banda de ancho aleatorio

Para calcular (1) no hace falta procesar usualmente una losa de $m+h+1$ filas de duración $t$. Damos estimaciones $\widetilde X_e$, insesgadas para $X_e$ condicionalmente al ambiente ideal, con las cotas de (3) al sustituir las tres entradas, y con costo esperado de orden a lo sumo $\ell m^{5/3}$ marcas por tamaño.

Tomemos $w$ la primera potencia de dos al menos $8m^{2/3}$, $w_k=2^k w$, y $k_*$ el menor $k\ge0$ con $w_k\ge m+h+2$. Entre los tiempos enteros físicos
$$
      t_j=\lfloor jt/m\rfloor,\quad t_{j+1},
       \qquad 0\le j<m,
$$
la banda de nivel $k$ conserva las $2w_k$ filas desde $j-w_k$ hasta $j+w_k-1$. Se exige permanencia en la banda, con ambos bloques en los cortes y el bloque contiguo en las puntas externas. Los cortes son deterministas y sin marcas casi seguramente. La banda contiene (1) de [333] con $D=3$, $u=2^k$, pues el tiempo reducido $v$ dista de $j$ a lo sumo dos. En $k_*$ contiene todas las filas de las tres semillas en todo instante. Escribamos $X_e^k$ para el premio con piso restringido a esa banda y, para $1\le k\le k_*$, $\Delta_e^k=X_e^k-X_e^{k-1}$. En todos los niveles se usan los mismos relojes en los solapamientos. Por [333, (2)] se tiene para todo $r,N\ge1$ fijos
$$
       \|\Delta_e^k\|_r
                 \le C_{r,N} M m^{1/3} 2^{-kN}.                    \tag{5}
$$

Tomamos $L$ independiente del ambiente, en $0,\ldots,k_*$ con $\Pr(L\ge k)=4^{-k}$ para $0\le k\le k_*$. Se obtiene con pares de bits, avanzando un nivel si ambos son cero y deteniéndose al alcanzar el tope. Usamos
$$
            \widetilde X_e=X_e^0+\sum_{k=1}^L4^k\Delta_e^k .       \tag{6}
$$
La esperanza condicional en los relojes es exactamente $X_e$ por telescopado finito. La norma $r$ de la diferencia con $X_e$ es $O_r(Mm^{1/3})$ por (5), aun acotando cada factor en valor absoluto por $1+4^k$ y tomando $N>2$. Por tanto (3) se conserva. En (4) se usaron las variables irrestrictas y no se afirma esa convergencia en ley para el estimador (6).

Elegido $L$, basta generar los relojes de la banda mayor y filtrar por fila para cada banda menor. El número de marcas tiene media condicional $2w_L t$. Aun contando $L+1$ procesamientos de cada marca el costo medio es $O(wt)$, pues $\sum_{k\ge0}(k+1)2^k4^{-k}<\infty$. Se pueden leer las palabras hacia atrás desde el destino común, como en [331, §2]. Dentro de cada bloque se retienen las marcas del nivel y se usa su recurrencia, descartando cualquier transmisión fuera de las filas activas. En un corte se retienen sólo los estados de la intersección de los dos bloques y se ponen en inaccesibles las filas que entran en el barrido. En efecto una trayectoria admisible debe estar en la intersección al cruzar el corte. Esto prueba que la lista obtenida corresponde a la restricción de trayectoria, incluidas las esperas entre marcas. Al inicio físico se leen las tres entradas y se aplica el piso. El costo extra de recorrer las listas en los cortes es a lo sumo $O(m w_L)$ por la suma geométrica de los anchos. No se requieren los tiempos individuales de las marcas.

### 3. Estimación con cinta finita

Dados el nivel elegido y el bloque $j$, el número ideal de letras es de Poisson de media entera $\mu_j=2w_L(t_{j+1}-t_j)$. Dado ese número, se leen en orden inverso letras uniformes de un alfabeto de $2w_L$ elementos. Las filtraciones para los niveles menores usan esta misma palabra. Por ejemplo la letra cero puede indicar la fila $j+w_L-1$ y se resta el índice de letra para obtener su fila. Se usa la tabla de [331, §1] para cada longitud, con
$$
                 b_0=\big\lceil\log_2(2+t)\big\rceil^2 .
$$
El nivel $L$ se sortea exactamente como en §2. Para cada bloque se usan bits uniformes independientes nuevos. La variación total de todas las palabras con $L$ respecto de su ley ideal es a lo sumo $m2^{-b_0-1}$ por condicionamiento y unión en un acoplamiento. Al disponer de una cinta común se pueden leer los bits de modo sucesivo, pues sólo se usa un prefijo de longitud determinada por los bits ya leídos para decidir el comienzo de la parte siguiente.

Esta realización conserva (3) asintóticamente, aunque la igualdad de la media condicional de (6) se afirmó sólo para las palabras ideales. Para comprobarlo, uniformemente en $j,L$,
$$
      c\ell m^{2/3}\le\mu_j\le C\ell m,\qquad
          b_0+5=O(\mu_j),\qquad 4^{k_*}\le C m^{2/3}.
$$
La segunda cuenta usa $\log^2(2+t)=O(\ell m^{2/3})$ y la última la definición del tope. La tabla corta el número de letras a lo sumo en $C\mu_j$, incluso en el peor caso. Así el valor absoluto de (6) calculado es a lo sumo $C m^{2/3}\ell m^2$, por suma geométrica y conteo de todas las marcas. Para la contraparte ideal se obtiene la misma cota en cualquier norma fija usando el total Poisson condicional en $L$. Al acoplar las palabras, la norma $r$ de la diferencia entre los dos estimadores, dividida por $M m^{1/3}$, es entonces a lo sumo
$$
          C_r \sqrt\ell\,m^{7/3}
                           (m2^{-b_0-1})^{1/(2r)} .
$$
Esta cota por Hölder decrece más rápido que cualquier potencia de $1/t$. El reemplazo afecta menos que los errores permitidos en ambas líneas de (3).

El número esperado de letras procesadas, incluso repitiendo las de cada banda menor como en §2, sigue siendo $O(\ell m^{5/3})$. La tabla de cada bloque cuesta $O(\mu_j)$ operaciones enteras o menos, con $O(\log^2(2+t))$ bits por entero, por [331]. Las letras cuestan $O(1+\log m)$ bits aleatorios cada una. Se usan además $O(m\log^2(2+t))$ bits para las longitudes y $O(1+\log m)$ para el nivel. El costo esperado en bits de operación, en memoria de acceso directo con costo polinómico en el tamaño de los enteros y direcciones, queda acotado por $\ell m^{5/3}$ por un polinomio en $\log(2+t)$, una vez dado el entero $t$. En el peor nivel se pueden requerir $O(\ell m^2)$ letras generadas y un factor adicional $O(1+\log m)$ si se recorren todos los niveles para cada letra. No se pretende un costo determinista de orden $5/3$ en $m$ con esta elección.

### 4. Aproximaciones y centros

Sea $(\mathsf A_m,\mathsf B_m)$ la versión con cinta finita de (1)–(2), con la sustitución de (6). Sus esperanzas son sumas finitas reproducibles, pues todos los números de bits tienen cotas deterministas, se puede completar la cinta a esa longitud y se usa sólo aritmética racional una vez fijados los tiempos enteros y los anchos. En particular, para $q>0$ fijo,
$$
      m\asymp\ell^{3q/2+3/4}\quad\Longrightarrow\quad
      \begin{cases}
        \mathbb E\mathsf A_m=g(\ell)+o(\ell^{-q}),\\
        \mathbb E\mathsf B_m=b_\ell+o(\ell^{-3/4-q/2}).
      \end{cases}                                                   \tag{7}
$$
Se usa (3), que no requiere una tasa de aproximación a la media de Tracy–Widom. Una sola realización da las dos estimaciones con $O_{L^r}$ en vez de $o$ y costo medio de orden a lo sumo $\ell^{5q/2+9/4}$ en letras. El costo de calcular exactamente las esperanzas por enumeración puede ser mucho mayor. Se obtiene el rango usual $a_*<(6q+3)/(6q+7)$ para el centro de altura y los de campo por [330, §4]. Con las esperanzas en (7) se admite incluso $K^{2/3}\ell^{-q-1/2}=O(1)$ por los dos restos pequeños. Así para $q=5/2$ se cubre $K=O(\ell^{9/2})$ con las esperanzas. No se obtiene la cancelación en el borde con una única realización del mismo tamaño.

Para todo $K,\ell\to\infty$ y $m=\lceil K\rceil$ tenemos dos opciones.

* Usar las esperanzas deterministas de (3) o su versión de cinta finita. En las unidades de centro de [332, (6)], ambos errores tienden a cero.
* Tomar promedios de $R_K\to\infty$ realizaciones independientes entre sí de la pareja con cinta finita. El costo esperado es $O(R_K\ell K^{5/3})$ letras. Ambos errores en las mismas unidades tienden a cero en toda norma fija. En efecto cada variable centrada en su propia media y reescalada tiene momentos uniformes por (3). En la potencia par $2l$ de la suma de $R_K$ copias centradas sólo aparecen en esperanza términos sin índices de multiplicidad uno. Hay $O_l(R_K^l)$, acotados por los momentos de orden $2l$. El error aleatorio del promedio es $O_{L^{2l}}(R_K^{-1/2})$. El sesgo restante es $o(1)$, sin tasa asignada.

Alternativamente basta una realización con $m/K\to\infty$ por la primera línea de (3). En todas estas afirmaciones no se requieren constantes uniformes en $r$ al tender $r$ a infinito. Como en [332, §4] se conservan las conclusiones de [326, (1)–(5)], tomando el intercepto de la forma como la estimación de $g$ menos $\ell$ veces la de $b_\ell$, con el avance efectivo en la carta física. Para las observaciones puntuales se usa $K=k$. Los experimentos auxiliares pueden acoplarse con los relojes de los campos siempre que se conserve su ley conjunta requerida. $\square$

---

<a id="capitulo-335"></a>

## [335] Dos cotas de respaldo y programas para los centros

Implementamos las recetas de [332] y [334]. El criterio estricto de [332, §2] puede fallar en la dirección central incluso al observarse un premio útil para acotar la forma. Damos una cota simultánea por convexidad y otra para una terna determinista mediante interpolación de premios. Se conserva el presupuesto de fallo de [332].

### 1. Mantener información cuando el criterio no se cumple

Usamos la malla $\mathcal S$ y las variables $z,\lambda,A$ de [332, (3)], con $Q,E$ posiblemente redondeados por exceso como en su §3. Sean
$$
      l_s=W^d(s)/Q,\qquad b_s=(V_s+E(-s))/t,\qquad
      d_*=\max\left(0,\max_{s\in\mathcal S,\ s<z}
                                    \frac{l_z-b_s}{z-s}\right).
$$
Aquí $b_s$ es una cota de precio y no un apoyo de $g$. Con $L,B,F$ de [332, (3)] ponemos
$$
        J(\lambda)=F(\lambda)
               +\min(0,\lambda d_*-1)
                       \left(\frac{2\sqrt\lambda}{\lambda-1}-z\right).
$$
Si $B(\lambda)<F(\lambda)$ conservamos el intervalo de [332]. En otro caso usamos
$$
            [\min(L(\lambda),J(\lambda)), B(\lambda)]              \tag{1}
$$
y en ambos casos intersecamos con la banda elemental.

En efecto en el acierto de [332] siempre tenemos $g(\lambda)\le B(\lambda)$. Si un precio minimizador de $\lambda v(s)-s$ procedente de un apoyo de $g$ está en $[-4\lceil\sqrt A\rceil,z]$, el argumento de la malla da $g(\lambda)\ge L(\lambda)$. Si está a la derecha, por monotonía y convexidad se tiene $v(s)\ge l_z+d_*(s-z)$ allí. El precio minimizador elegido no supera $2\sqrt\lambda/(\lambda-1)$ por [330, §2], y de aquí $g(\lambda)\ge J(\lambda)$. La misma cota sigue valiendo con la raíz redondeada hacia arriba en $J$. Esto prueba (1) sin nueva excepción, simultáneamente para todas las consultas en la banda, incluso escogidas con los relojes. La fórmula de secantes [330, (4)] se conserva. Ante intersecciones vacías se devuelven las bandas elementales de valor y apoyo.

### 2. Interpolar en el número de avances

Fijemos **antes** del muestreo una terna $\lambda-y,\lambda,\lambda+y$ admisible para [330, (4)]. Para $x$ en esa terna tomamos un minimizador determinista $s_x$ de $xv(s)-s$ como en §1. No se necesita conocerlo para evaluar la cota. Sea
$$
 \begin{aligned}
       u_0&=\min\{j\in\mathbb N:\ j\ge1,\ 12\cdot 2^{b_0}(3/8)^j\le1\},\\
       Q_0&=t+\sqrt{2tu_0}+u_0/3,\qquad n_x=Q_0/x .
 \end{aligned}
$$
Podemos redondear $Q_0$ por exceso. Sea $P$ la envolvente cóncava superior de los puntos finitos $(n,H_n)$ de la lista de [330], definida entre los índices accesibles extremos inclusive. Siempre que $n_x$ esté en su dominio, se añade la cota
$$
               \boxed{\displaystyle g(x)\ge xP(n_x)/Q_0.}         \tag{2}
$$
En efecto con probabilidad de fallo a lo sumo $e^{-u_0}$ para ese $x$ se tiene $W^d(s_x)\le Q_0 v(s_x)$ por [330, (5)]. Para cualquier combinación convexa de puntos de abscisa media $n_x$ y premio medio $P_0$,
$$
        Q_0v(s_x)\ge W^d(s_x)\ge P_0+n_x s_x .
$$
Multiplicar por $x/Q_0$ y restar $s_x$ prueba (2). La envolvente se calcula con los mismos índices obtenidos al construir las rectas de [331, §2]. En efecto el cruce de dos rectas consecutivas corresponde a la pendiente cambiada de signo de la cuerda. Cada recta eliminada tiene su punto por debajo o sobre la cuerda entre los nuevos vecinos, como se ve al evaluar en el cruce de éstos. Las pendientes restantes son decrecientes para los puntos. Así basta interpolar linealmente los dos puntos consecutivos correspondientes, incluyendo el posible dominio de un solo punto.

Con $S=|\mathcal S|$ y $u=b_0+2+\lceil\log_2(S+1)\rceil$ de [332] se tiene
$$
       (2S+1)e^{-u}+3e^{-u_0}\le 2^{-b_0-1}.
$$
En efecto $e^{-1}\le3/8$, $u\ge5$ y $(3/4)^u\le1/2$. El primer término paga los dos signos de la malla y un signo de $-a$, el segundo paga la terna completa, cada uno con a lo sumo $2^{-b_0-2}$. La otra mitad del presupuesto corresponde a [331, §1]. Se obtiene así cobertura simultánea de (1) en la banda y de (2) sólo en esa terna, con riesgo $\le2^{-b_0}$ en el modelo de bits uniformes independientes. Usar el refuerzo en varias ternas exigiría presupuestar sus consultas adicionales. La cota (1) y el método original de [332] no tienen esa limitación de selección.

### 3. Los dos cálculos

En `centros_eje.py`, versión 647c58d8e7865bc7, se puede planificar con `--K` la inversión de precios de [332, §4] para la razón racional dada o con `--m` la estimación de [334] en los tamaños $m,8m$. Para muestrear hay que agregar `--muestrear`. Los tamaños del modo de planificación se refieren a las medias de marcas de Poisson antes de la aproximación por bits. En [334] la media **generada** antes de filtrar es $2wt(3/2-2^{-k_*-1})$ por $\mathbb E 2^L=1+\sum_{k=1}^{k_*}2^{k-1}4^{-k}$. Los tiempos físicos y los tamaños se redondean con enteros y racionales. El modo de semilla de prueba conserva su carácter determinista.

En el primer cálculo se usa el muestreo de [331] y se sustituyen la malla y los intervalos por [332] con (1). Los techos logarítmicos binarios sobre $r\ge1$ se obtienen contando los bits de $\lceil r\rceil-1$, contando cero bits para cero. Los $E$ de [332] admiten el redondeo con $D$ aumentado a ese techo logarítmico. Se redondean las raíces de $E,Q,Q_0$ por exceso como en [331] a $48+2\operatorname{bits}(t+u)$ bits fraccionarios, por lo que cada uno de esos tres errores adicionales es menor que uno. Para las raíces racionales se usa su valor exacto. En el resto de las bandas elementales basta el redondeo hacia arriba a 80 bits. El método `secante` da extremos racionales y usa (2) sólo si se pide la opción de terna prefijada. La ejecución desde la línea de órdenes con $K$ usa esa opción al fijar el paso con [332, (5)]. Se imprimen los extremos y puntos medios racionales, y para lectura los decimales redondeados hacia afuera. La tasa de [332, (6)] corresponde a los primeros, sin redondeo final a precisión fija. El indicador del criterio registra $B<F$ en cada argumento y el de ausencia de contradicción sólo indica que las intersecciones se pudieron realizar.

Para el segundo cálculo se generan las palabras de [334, §§2–3] en orden inverso por bloques. Se leen los dos bits bajos de un byte nuevo en cada decisión de subir de nivel, descartando el resto. En el bloque de índice $j$, para el nivel de semiancho $a$ la fila $i$ ocupa la posición $j+a-1-i$. En particular el destino al comenzar el barrido ocupa $a-2$ y al terminar las semillas ocupan $a-1+eh$. Una letra de la palabra mayor de índice $x$ en el nivel elegido $L$ se transmite al índice $x-(w_L-a)$ si está en $[0,2a)$. Al pasar de $j$ a $j-1$ el índice de cada fila común se reduce en uno. Se quita la primera entrada y se agrega un indicador de inaccesibilidad al final. Esto realiza la intersección de filas y la recurrencia de [334] sin mezclar tiempos ni generar relojes nuevos en los niveles menores. Sólo se aplica el piso al leer las tres entradas finales. Los $4^k$ de [334, (6)] son enteros y el resultado de los dos contrastes es racional. La impresión de esa pareja no lleva un nivel de confianza a tamaño fijo.

### 4. Verificaciones

El archivo `verificar_centros_eje.py`, versión d994fffd3299aae7, compara el cálculo inverso con la evolución directa de cada semilla, recortando el conjunto de filas en cada bloque. Para detectar cambios de nivel se usaron tamaños artificialmente pequeños. Se contrastaron 66969 pares de palabra y partición. Se usaron las 4681 palabras de longitud hasta cuatro sobre ocho letras con todas las particiones ordenadas en tres bloques, admitiendo bloques vacíos, semianchos 2 y 4 y desplazamientos iniciales de una fila. En 3435 casos cambió la terna al ensanchar. Se verificaron por enumeración las probabilidades del nivel y el telescopado hasta seis niveles, y 8750 comparaciones de la interpolación con todas las cuerdas aplicables, además de controles de parámetros y reconstrucción.

La lista de [331] da para [332] con $\ell=64,y=24$ la malla de 236 precios, $u=22$, y sólo en el argumento 88 se cumple $B<F$. La nueva regla de §1 da
$$
         [78.518368090847,80],\qquad [1.037906969847,1.179940795313].
$$
Si se calcula también el refuerzo de §2 en la terna original, $u_0=12$, se obtiene
$$
         [78.940326936325,80],\qquad [1.060691833175,1.167351282962].
$$
Se trata de una comprobación retrospectiva sobre la misma lista. No asignamos un nuevo nivel de confianza a la selección entre métodos después de mirar esa realización. En particular ni siquiera el último ancho permite distinguir la corrección de orden cinco medios. $\square$
