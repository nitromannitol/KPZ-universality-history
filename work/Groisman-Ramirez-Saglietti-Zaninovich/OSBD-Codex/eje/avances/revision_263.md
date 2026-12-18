# Revisión independiente de [263] · Interacciones macroscópicas y cola de envolventes

**14 de diciembre de 2026. Dictamen favorable a (1)–(7).** Revisé [263](263_interacciones_macroscopicas_y_cola_de_envolventes_lejanas.md), SHA-256 abreviado 41ad5b4b060a6a98, con [259, §§1 y 4](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), 91c48856a014aab1, y [262, (1)](262_redistribucion_de_duraciones_y_termino_de_orden_cinco_medios.md), 2f0802e6ef0ddaa0. Se verifica el signo $+\kappa^2$ en la pérdida ponderada y $-\kappa^2$ al despejar la forma. Hay una precisión de cuantificadores en la frase sobre convergencia al área de §1. Debe mantenerse la condición de raíz grande, como detallo en §2. El coeficiente total de orden $5/2$ sigue abierto.

## 1. Diferencias exactas y ley

Se usan los mismos $m$ relojes de tasa uno durante $m\ell$ en **todos** los máximos. Para cada requisito $U$ se aplica el piso a su propio máximo, incluso en inviabilidad. Poner $U=I$ para un intervalo recortado de la partición deja disponibles todas las filas de la raíz fuera de $I$. La inversión de [259, (1)] da directamente (1) de [263] porque todo intervalo que contiene ambas puntas de un conjunto contiene también todas sus filas interiores.

Con $A<B$ y $S$ el intervalo completo de filas entre ellos, por la segunda línea de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) con los pisos actuales,
$$
 -\delta(A,B\mid S)
    =D_{A\cup S\cup B}+D_S-D_{A\cup S}-D_{S\cup B}.
$$
En cada una de estas cuatro pérdidas se aplica (1), tomando $D_\varnothing=0$. Los términos individuales se cancelan, al igual que toda envolvente que no toque ambos intervalos. Las que sobreviven tienen primera punta en $A$ y última en $B$. Esto da exactamente la primera línea de (2), aun con $S=\varnothing$ si $A,B$ son contiguos.

Para intervalos separados, sustituir el fondo por el vacío conserva la estimación de la segunda línea. Extender también la primera igualdad sería falso. En la palabra viable $1\,2\,3\,4\,1^5$, con $A=\{2\},B=\{4\}$, exigir cualquier subconjunto no vacío de $\{2,3,4\}$ cuesta dos. Entonces $T_{24}=0$ y $-\delta(2,4\mid\varnothing)=-2$. [263] restringe correctamente esa sustitución.

## 2. Uniformidad y régimen de los rectángulos

Pongo $H=\kappa^2\ell^{-5/2}$ y uso $M_\ell\ge1$ igual a uno más el supremo del error absoluto de [262, (1)] dividido por su paréntesis, en la ventana de grado fijo. Por ese resultado y [su dictamen, §3](revision_262.md), para cualquier $\epsilon>0$ se tiene $\mathbb E M_\ell\le C_\epsilon\ell^\epsilon$ y $M_\ell\le C_{\epsilon,A}\ell^\epsilon$ salvo probabilidad $O_A(\ell^{-A})$ para cada $A>0$ fijo. Las constantes pueden depender del grado y de la ventana. Para $\alpha=|U|/m$,
$$
 D_U=|U|(v-H)+H|U|^2/m+e_U,\qquad
 |e_U|\le M_\ell\big(m\alpha(1-\alpha)\ell^{-3}
                +\sqrt\ell\,m^{1/3}J^{2/3}\big).
$$
El signo del cuadrado se debe a que la ganancia por redistribuir las duraciones se resta en la pérdida, como en [262, (4)]. Con fondo $S$ los cuatro indicadores tienen $J\le3$. Con fondo vacío $A\cup B$ puede alcanzar $J=5$. Se obtiene así (3) para los conjuntos usados. Con $s$ el tamaño del fondo se cancela la parte lineal y
$$
 (s+a+b)^2+s^2-(s+a)^2-(s+b)^2=2ab .
$$
Esto prueba la segunda línea de (2) en ambos casos sin unión sobre ubicaciones. La estimación en media se refiere al supremo de los errores con su normalización, también en elecciones medibles.

En concreto, para la suma de puntas el máximo en $A<B$ de
$$
 \left|\frac{\ell^{5/2}}m\sum_{i\in A,j\in B} T_{ij}
                    -2\kappa^2\frac{ab}{m^2}\right|
       \le C M_\ell\big(\ell^{-1/2}+\ell^3m^{-2/3}\big)
$$
tiende a cero en probabilidad y en primera media si $m\ge\ell^{9/2+\xi}$ para $\xi>0$ fijo, tomando $\epsilon<\min(1/2,2\xi/3)$. Aquí el área se mide por celdas de longitud $1/m$. Usar los segmentos entre los puntos extremos sólo cambia el área en $O(1/m)$. El error es absoluto para todos los largos. Para $a,b\ge c_0m$ se obtiene además el equivalente relativo y el signo negativo de $\delta$ en el acierto común. En media para $m$ determinista y largos aleatorios en ese rango el término principal de $\mathbb E\delta$ usa $\mathbb E[ab]$.

**Precisión de alcance.** Conviene repetir «para $m\ge\ell^{9/2+\xi}$» antes de la conclusión sobre el área. La remisión a «esos rectángulos» es válida si conserva esa hipótesis. Si se leyera con la sola cota $m\le\ell^P$, considérese $m=2\lfloor\ell^2/2\rfloor$ y $A,B$ sus mitades. La suma normalizada es un múltiplo entero de $\ell^{5/2}/m\to\infty$ y no puede aproximar la constante $\kappa^2/2$. La clase de prueba consta de un rectángulo $A\times B$ con proyecciones ordenadas disjuntas. La cota uniforme no implica control de variación total ni suma de errores sobre una cantidad arbitraria de rectángulos.

## 3. Promedio en desplazamientos y piezas de borde

Para $1\le r\le m$ se puede colocar una frontera inmediatamente después de cada entero de residuo $u$ módulo $r$. Para $i<j$ la separación ocurre si hay una frontera tras alguno de $i,\ldots,j-1$. Estos enteros cubren precisamente $\min(r,j-i)$ residuos, incluso al tocar $1$ o $m$. La restricción de la partición a la raíz no cambia la separación de filas interiores. En cada partición la resta de $\sum_I D_I$ elimina cada término individual y cada envolvente contenida en un bloque exactamente una vez. Una envolvente que cruza varias fronteras queda con coeficiente uno. Esto da (5), con promedio aritmético ajeno a la ley de los relojes.

En la fórmula de §2 de este dictamen usemos $U=[m]$ y cada parte $I$, con $J\le3$. Sea $\alpha_I=|I|/m$. Al dividir por $m$ desaparece toda contribución lineal. La principal es $H(1-\sum_I\alpha_I^2)$. El error de forma es a lo sumo $M_\ell\ell^{-3}\sum_I\alpha_I(1-\alpha_I)\le M_\ell\ell^{-3}$. Es crucial conservar aquí la fracción de [262], pues usar sólo (3) de [263] en cada pieza cobraría de más. Con las dos piezas de borde hay a lo sumo $m/r+2$ partes. Incluyendo la raíz, el error restante es
$$
 C M_\ell \sqrt\ell\,m^{-2/3}(m/r+3)
         \le C' M_\ell\sqrt\ell\,m^{1/3}/r.
$$
Estas cotas son simultáneas antes de promediar. En particular se conserva la primera media del máximo del error dividido por la escala que corresponde a cada $R$.

Como control exacto de fronteras, contar pares ordenados en el mismo bloque da
$$
 \operatorname{prom}_{\mathcal P}\sum_I |I|^2
     =m+2\sum_{d=1}^{r-1}(m-d)(1-d/r)
     =mr-(r^2-1)/3 .
$$
Por ello la parte principal de $2F(2R)-F(R)$ es
$$
 H\left(1-\frac{3R}m+\frac{7R^2-1}{3m^2}\right).
$$
El cambio a $H$ cuesta $O(HR/m)$ para $2R\le m$, como en (4). El peso vale cero en $d=R$ y uno en $d=2R$. Si $m=2R$ la diferencia respecto de $H$ puede ser comparable con $H$ y el término de borde lo permite. La cota (4) no afirma un equivalente uniforme para todo radio.

## 4. Especialización y signo en la forma

Se fija $p\ge6$ y para aplicar [262] se puede elegir $P=p+1$, ampliando la ventana de tiempos para cubrir $m\ell$. Los techos de §3 de [263] dan $2R\le m$ para $\ell$ grande y $R/m=O(\ell^{-1/2})$. Las potencias del error de fluctuación y del error al pasar del total a $v$ son, respectivamente,
$$
 \frac12+\frac{p+1/2}{3}-p=\frac23-\frac{2p}{3}\le-\frac{10}3,
 \qquad
 \frac12-\frac23(p+1/2)=\frac16-\frac{2p}3\le-\frac{23}6 .
$$
El borde cuesta $O(\ell^{-3})$. Queda (6), con pérdida elegible menor que $1/2$ para aislar el término. Además, palabra por palabra,
$$
 \sum_{i<j}\psi_R(j-i)T_{ij}\le\sum_{j-i>R}|T_{ij}|.
$$
La integrabilidad se sigue de [259, (3)]. Tomar esperanzas da el minorante declarado, sin imponer signo a cada grupo ni inferir el valor de una cola con corte abrupto.

Finalmente $T_{i,i+1}=-Z_i$ y $\psi_R(1)=0$. Los términos de distancia al menos dos quedan repartidos por los dos pesos complementarios. Así
$$
 m^{-1}\mathbb E D_{[m]}=C_m-Z_m+I_{m,R}
              +m^{-1}\mathbb E\sum_{i<j}\psi_R(j-i)T_{ij}.
$$
Sustituyendo (6) y $g=a-v$ resulta precisamente (7). El alcance es una suma ponderada con la raíz creciendo junto con $R$, para cada exponente fijado previamente. La contribución de las otras tres cantidades a la misma potencia todavía puede cambiar el coeficiente total.

## 5. Verificación finita auxiliar

Enumeré en memoria todas las subsucesiones en las palabras de longitud hasta cinco con una a cinco filas y de longitudes seis y siete con una a cuatro filas. De 29294 palabras, 2787 eran viables. Con el piso de cada requisito comprobé 297493 identidades de intervalo (1), 481040 rectángulos de la primera línea de (2), la cuenta de (5) y 55037 combinaciones de radios para el peso de (4). También comprobé el polinomio de borde para $2\le m\le119$ y todos los radios admisibles. No hubo discrepancias. Las estimaciones uniformes proceden de los argumentos anteriores.
