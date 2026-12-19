# Revisión independiente de [227] · Presencia en un bloque corto

**14 de diciembre de 2026. Dictamen favorable para (1)–(5) de [227](227_bloque_corto_en_el_eje.md), versión db5e91ab9f4a92f9.** Tomé como entrada [226, (1)–(3)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, con [dictamen favorable separado](revision_226.md). No encontré una brecha. El promedio permite obtener una constante uniforme incluso cuando $m$ queda fijo. El costo de la tolerancia de casi empate sólo interviene en el sumando libre de la absorción. Preciso abajo cómo usar las anclas al condicionar y qué uniformidad da la continuidad absoluta.

## 1. Orden de constantes y accesos

La ley es la del equilibrio ordinario bilateral de [219, §1](219_soportes_y_cuatro_esperas.md) y [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), con relojes comunes. Fijé $\nu$ y usé el grado $P=2\nu+2$ en las aplicaciones de los lemas de losa, aumentando el grado en sus entradas internas si corresponde. Para $W=Lm\le N$,
$$
 K=(W/2)^{3/2}\le \ell^{3\nu/2},\qquad
 W=2K^{2/3},\qquad S=\sqrt\ell K^{1/3},\qquad
 K/\sqrt N\le 2^{-3/2} W .
$$
Como $|c'/c-1|\le C_\nu N^{-1/2}$ en [218, (3)](218_transporte_en_la_escala_de_euler.md), los centros $x-c'T$ y $x+m-cT$ para $0\le x<W$ quedan a distancia $\le C_\nu' W$ de $-K$. Se elige $C_0$ antes de $D$ para incluir con sus radios $DW$ todos esos intervalos en la misma $I$. La amplitud de la ventana no depende de los relojes. Para $D$ grande se cumple $DW/K=2^{3/2}D/\sqrt W\le C D^{-24}$, lo que da tanto $DW\le K/8$ como $|C_0DW-2W|\le K/2$. En particular se puede aplicar [226, (1)] con $i_0=-K,j_0=0$.

Por [209, (2)](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec, se tiene acceso simultáneo desde toda $I$ hasta todos los destinos indicados con el costo requerido al hacer grande $K$ a $D$ fijo. Basta considerar las semillas y representar las columnas enteras exactamente después de trasladar por el entero más cercano a $-K$. Las coordenadas de posición cambian en $\le1/W$ y el centrado usa el avance real. El campo de semilla vale $-\infty$ si no hay acceso, lo que excluye esa posibilidad en el acierto. Un óptimo con entrada arbitraria maximiza entre su origen y su destino y en cada subtramo entre sus propias puntas. Por tanto [226, (1)] se aplica a todos a la vez, pagando
$$
                C_{100,P}(J+1)D^{-100}\le C D^{-94}.
$$
Queda $C_1$ independiente de $D$. Para el tercio medio basta el campo en duración relativa $1/3$, con las dos posiciones en radio $C_1D+1$. La parábola cuesta a lo sumo $C D^2$ y el residuo de [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), con su constante aleatoria $\le D$, cuesta $C D\log^{2/3}(2+D)\le C' D^2$. La cola de dicha constante es $\le C e^{-cD^{3/2}}$. Así $C_2$ también es independiente de $D$. La condición resultante de localización y piso puede enunciarse para todas las semillas y sus óptimos mediante sólo los relojes. Nunca se condiciona en su éxito para probar una estimación de la losa restante.

## 2. Desempate y orden

En un volumen determinista finito se tienen casi seguramente finitas marcas, con tiempos distintos y fuera de los cortes prefijados. El certificado consta del sitio inicial y la lista cronológica de marcas cobradas. Por [59, §2](59_transferencia_osbd.md) los avances son de una unidad y exigen la marca de llegada. La lista factible determina las posiciones y el premio, y se pueden omitir las marcas ajenas.

Para dos óptimos de la misma consulta los prefijos hasta un estado común, incluyendo el precio inicial, tienen el mismo valor óptimo. Si se usa un estado posterior a una marca, esa marca se computa en el prefijo en la cadena que la cobró. Si se usa el estado anterior, se computa en el sufijo. Un intercambio en un estado común conserva factibilidad y valor. Para dos trayectorias la diferencia de columnas cambia a lo sumo en una unidad en cada marca. Todo cambio de orden estricto pasa por igualdad. Intercambiando en esas igualdades se realiza el mínimo punto a punto, que sigue siendo óptimo. Se itera sobre la familia finita. Si el mínimo hacia el destino menor estuviera estrictamente por encima del mínimo hacia el mayor en un corte, se encontrarían después de ese corte. Sus prefijos tendrían el mismo valor en el encuentro por compartir entrada. Cambiarlos daría un óptimo hacia el destino menor más bajo en el corte, contradicción. Esto da monotonía en el destino para la entrada fija $f$.

Se puede formalizar la prioridad entre trayectorias por el orden lexicográfico de las posiciones continuas a derecha en una enumeración densa de tiempos con ambos extremos. Es boreliano, elige al mínimo existente y se completa con un orden fijo boreliano de los certificados de igual posición. Al retirar marcas ajenas al certificado elegido, éste continúa viable y todo competidor restante ya lo era, con el mismo premio y prioridad. El mínimo se conserva. Las comparaciones son medibles conjuntamente en los precios porque a tamaño fijo se comparan listas finitas de valores afines en esos precios. Esto verifica las hipótesis de [213, §5](213_dos_caminos_disjuntos_en_un_tubo.md), 36039550c9df71a6, incluida la elección global sobre los orígenes.

## 3. Un destino fijo y precios arbitrarios

En el problema hacia $x$, sea $\pi_g$ el elegido de $g$. La diferencia entre el óptimo de $f$ y el valor con entrada $f$ de $\pi_g$ es $\le\operatorname{osc}_I(f-g)$, al comparar ambos caminos con entrada $g$. Vale para todos los desempates. Si los dos caminos están en el radio del corte y se separan en más de $bW$, dan dos posiciones con pérdida $\le\theta S$ para la consulta de $f$ restringida al radio. Optimizar prefijo y sufijo en la posición de $\pi_g$ sólo puede mejorar su valor.

Fijado el corte relativo $u_i$, revelo el prefijo de relojes sin exigir los controles de §3 de [227]. Sea $P_j$ el óptimo crudo desde $f$ hasta el sitio $j$ en ese corte. Se descartan los $-\infty$ y si no hay dos candidatos finitos el ensayo falla. Al sumar
$$
        \frac{P_j-vTu_i+rj}{S}
         +\frac{H_{u_i,1}(j,x)-vT(1-u_i)+r(x-j)}{S}
$$
el centro total es independiente de $j$, donde $H_{u_i,1}$ es la semilla en la duración física restante. Los precios del primer sumando están fijados y los relojes del segundo son frescos. Se puede completar hacia atrás con relojes independientes hasta duración $T$ para aplicar [209, (2)] con la escala completa. Ese acoplamiento condicional se usa por separado en cada prueba, sin exigir que el paisaje esté acoplado con el prefijo original. Un error $\le 2R^{-4}$ por posición aumenta la tolerancia frente al máximo en $\le4R^{-4}$. Para $4R^{-4}\le\theta$ queda tolerancia $2\theta$.

Verifiqué la [proposición 4.1 de Corwin y Hammond, pp. 20–21](https://arxiv.org/pdf/1108.2291#page=20). Su primera afirmación se aplica a los incrementos reanclados de la primera línea del conjunto de Airy estacionario en cualquier intervalo compacto fijo, con referencia browniana de varianza dos por unidad. Aquí se usa la primera línea parabólica de [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md) tras restituir la parábola. La corrección determinista se absorbe en los precios. La varianza se preserva porque para $\tau=1-u_i$ los factores de escala satisfacen $(\tau^{1/3})^2/\tau^{2/3}=1$. Invertir el intervalo y reanclar los incrementos en el nuevo extremo izquierdo conserva la ley browniana. Por estacionariedad del residuo, un intervalo fijo que contenga todo el radio ampliado en dos sirve uniformemente en $x$, los redondeos y el tamaño de la lista. Para cada $D$ sólo hay $J+1$ duraciones.

En la ley browniana, dos posiciones separadas por más de $b$ en ese intervalo encierran una celda completa de longitud $b/4$ de una malla determinista de $O(1+D/b)$ celdas. Para una celda $[s,t]$ comparemos los máximos de los candidatos de posición $\le s$ y de posición $\ge t$. Cuando ambas partes contienen los casi óptimos esos máximos están cada uno entre el máximo global menos $2\theta$ y el máximo global. Su diferencia es de módulo $\le2\theta$. Al restar el valor browniano en $s$ a la parte izquierda y en $t$ a la derecha queda en la diferencia un único incremento independiente $B(t)-B(s)$ de varianza $b/2$. Se han omitido los competidores interiores al hueco, de modo que no se condiciona en ellos ni en el valor del máximo global. Una parte vacía no da ensayo. Por densidad y unión el costo es
$$
                 C(1+D/b)\theta/\sqrt b .
$$
Es uniforme incluso con precios repetidos, muy grandes o sobre listas sin separación mínima entre vecinos.

Para cada duración la ley de los incrementos tiene una densidad integrable respecto de la ley browniana en el compacto fijado. Truncando las $J+1$ densidades a un nivel común $H_D$ se puede dejar masa de exceso $\le D^{-90}/2$ para cada una. Basta después elegir $\theta>0$ con $H_D C(1+D/b)\theta/\sqrt b\le D^{-90}/2$. Esto justifica la uniformidad en cualquier lista prefijada de posiciones y precios, incluida su elección según el pasado. No se pide una sola realización buena para todas las listas a la vez. Después de escoger $\theta$ se hace $4R^{-4}\le\theta$ y el costo del acoplamiento $\le D^{-90}$. La unión sobre cortes aporta $O(D^{-84})$ para ese $x$. Ni el número de destinos ni la cantidad de sitios del radio multiplican esta cota.

## 4. Promedio y exclusión del rival

En la realización con acceso y localización para todos los extremos, sean $a_x$ las posiciones de $f$ en un corte. Como $W=Lm$ es entero y $W-1+m\le2W$, la monotonía da
$$
     0\le\sum_{x=0}^{W-1}(a_{x+m}-a_x)
        =\sum_{x=W}^{W+m-1}a_x-\sum_{x=0}^{m-1}a_x
        \le 2m C_1DW .
$$
La fracción que supera $bW$ en algún corte es a lo sumo $2C_1D(J+1)/(Lb)$. Con $b=\lambda_0(3J)^{-2/3}/4$, $J=\lceil D^6\rceil$, $L=\lceil D^{50}\rceil$ el orden es $D^{1+6+4-50}=D^{-39}$. La excepción del destino único se promedia tomando esperanzas de indicadores. No se requiere independencia entre destinos ni una unión de $W$ fallos. En el resto la distancia de $g$ hacia $x$ a $f$ hacia $x+m$ es $\le2bW$ en los cortes.

### Dependencia de la prueba de [213] en $D$

Tomé al elegido de $f$ hacia $x+m$ como certificado y al de $g$ hacia $x$ como rival en el tercio medio. A paso $q=1/(3J)$ las unidades son $W_q=Wq^{2/3}$ y $S_q=S q^{1/3}$. La banda admisible tiene radio $\lambda_0 W_q=4bW$. La exigencia de premio del rival para contradecir [213, (1)] queda satisfecha, pues
$$
     d_0 J S_q=d_0\,3^{-1/3}J^{2/3} S>C_2 D^2 S
$$
para $D$ grande. El control de premio ya probado es para el tramo entre las posiciones efectivas de la cadena, sin el precio inicial.

No sería válido sustituir directamente $J$ fijo al crecer $K$ en el enunciado simultáneo de [213, §1], que exige $J\ge\log^2 K$. Verifiqué la variante de §§2–5 con un solo certificado por destino y la modificación de [227]. En la prueba de la media negativa, el supremo del residuo parabólico en el cuadrado de lado $2\lambda_0$ tiene la misma ley bajo las traslaciones independientes de las dos posiciones, y el paisaje está por debajo de ese residuo. Así $\lambda_0$, el recorte inferior y $d_0$ se eligen sin dependencia en $D$. El segundo momento recortado se controla de igual modo. En el fallo de la aproximación basta el precio recortado por ambos extremos. Para $D,J$ fijos el costo de ese fallo multiplicado por $1+J^{4/5}$ tiende a cero con $K$. La prueba exponencial sobre pasos independientes usa sólo $J$ suficientemente grande y da $\exp(-d_0J^{3/5})$.

Para el tope superior simultáneo se cubren las posiciones de los elegidos en banda y los dos radios del paso para el rival. En las unidades del paso el radio es $\le C(1+C_1D)J^{2/3}$ incluidos los redondeos. Con $R'=(qK)^{\epsilon'}$ del campo a esa escala, para $K$ grande según $D$ el costo sumado sobre los pasos es a lo sumo
$$
    C J (R')^{-100}
    + C J\exp\left(-c\,\frac{J^{3/5}}{\log(2+C_1DJ)}\right).
$$
En efecto [183, (2)] controla todo el radio a duración uno y se pide el tope $J^{2/5}/2$ para ese residuo. El segundo sumando es $O(D^{-80})$ al crecer $D$ y el primero puede hacerse menor a $D^{-80}$ fijando antes $D$. Se evita así una constante sin control procedente de la versión a compacto fijo de [213, (4)].

Para una lista de inserciones fijada, el evento de elección exacta en el fondo más la lista es decreciente en el fondo por §2 de esta revisión. El ensayo de suma de máximos recortados con centros de esa lista es creciente en el fondo **sin** la lista. Si el rival no tiene cobros comunes, permanece viable al retirar la lista. En el éxito del tope en la muestra original cada premio de paso del rival es menor o igual al tope. Los máximos recortados en el fondo dominan esos premios y los centros del rival suman el centro del tramo. Se elimina el indicador del éxito del tope antes de aplicar asociación. La integración de Mecke de la masa de elección, sumando también sobre el sitio inicial, está acotada por uno porque se elige un único certificado hacia el destino y se enumera en orden cronológico. No aparece un factor $|I|$. Estos cálculos dan (3) con constante independiente de $D$.

## 5. Condicionamiento y absorción

Por estacionariedad $p_m$ es la media de $\Pr(V_x)$ sobre $0\le x<W$, con $V_x=\{Z_{x+m}(0)>Z_x(0)\}$. En [226, (2)] se toma $s=t=0$, $y=x+m$, con longitud de comparación $m+DW+K/\sqrt N\le C DW$. Se cumple $W\ge m_0$. Con $G_x$ el éxito de localización, la segunda desigualdad da
$$
       \Pr(V_x\cap G_x^c)
          \le C D^{-80} A_0\sqrt{DW/N}.
$$
Se conserva el factor de rareza de la intersección. En $V_x\cap G_x$ la cadena de desigualdades de [226, (3)] exige un incremento estricto dentro de $I$ a tiempo $-T$. Los dos máximos restringidos alcanzan los valores completos al conservar orígenes ganadores. En consecuencia cualquier par de óptimos restringidos en esas consultas da óptimos completos. Si compartieran un cobro, se podrían intercambiar sus sufijos justo después de la marca. La suma
$$
         h_x^{r+\delta}(0)+h_{x+m}^{r}(0)
              >h_x^{r}(0)+h_{x+m}^{r+\delta}(0)
$$
quedaría acotada por el miembro derecho, contradicción. Es la parte determinista de [215, §3](215_igualdad_exacta_de_dos_equilibrios.md).

**Precisión sobre las anclas.** Al fijar el pasado hasta $-T$ se deben leer las entradas módulo constantes individuales. Por ejemplo, para $i_*\in I$ determinista se usa $f_i=h_i^r(-T)-h_{i_*}^r(-T)$ y la misma resta para $g$ con su propia pendiente. Estos datos y los sucesos $U,V'$ son medibles por los gradientes del corte. Las alturas absolutas ancladas en $(0,0)$ pueden contener información de los relojes posteriores a $-T$. El reanclaje permitido en [227, §5] basta, porque ni los elegidos, ni las oscilaciones, ni las comparaciones entre dos destinos cambian al restar esas constantes. Así se condiciona sólo en información independiente de la losa fresca.

Sea $R_x$ el ensayo de acceso y ausencia de cobros comunes del problema restringido. Con $\mathcal F_{-T}$ el pasado, en $U\setminus V'$ vale
$$
       \frac1W\sum_{x=0}^{W-1}\Pr(R_x\mid\mathcal F_{-T})
                      \le C D^{-39}.
$$
La pareja de precios y el suceso del pasado son los mismos para todos los $x$. Se usó $V_x\cap G_x\subset U\cap R_x$ antes de condicionar. Esto permite integrar el promedio pagando $C D^{-39}\Pr(U)$ sin imponer $G_x$ como condición. La longitud en diferencias del intervalo $I$ es al menos $m_0$ y a lo sumo $2C_0DW+1$. De la definición de $A_0$ y la media de cada incremento se obtienen
$$
     \Pr(U)\le C A_0\sqrt{DW/N},\qquad
     \Pr(V')\le (2C_0DW+1)\delta/(\theta S)
                  \le C\theta^{-1}D\sqrt{W/N}.
$$
Aquí $W\delta/S=2\sqrt{W/N}$. El costo de $V'$ no contiene $A_0$.

Al dividir por $\sqrt{m/N}$ sale (5). El coeficiente de $A_0$ está acotado por $C(D^{-109/2}+D^{-27/2})$. Se fija primero $D$ para que sea menor que $1/2$ y se satisfagan los márgenes del tercio medio. Se fija después $\theta$ y por último un $m_0=m_0(D,\nu)$ y un umbral de $\ell$ para todos los usos del campo. Esto es uniforme para $m\ge m_0$ con $Lm\le N$, ya que $K$ crece con $m$ y el grado $P$ es fijo. La cota de [226] es independiente de $m_0$. El sumando libre $C\theta^{-1}D\sqrt L$ puede ser grande pero queda fijo. Si $Lm>N$, el cociente es $\le\sqrt L$. Como $A_0$ es finito a cada tamaño, el supremo en $m\ge m_0$ se absorbe. Para $m<m_0$ basta $p_m\le p_{m_0}$ con pérdida fija $\sqrt{m_0}$. Esto prueba (1) para todos los enteros sin pagar un factor $\sqrt\ell$.

## 6. Tiempo y alcance

Con (1) ya establecido, $m_0=1$ da $A_0\le C_\nu$. Para $0\le u\le\ell N$ se pueden usar $D=1$ y $K=C_3(1+u/\ell)$ con $C_3\ge16^3$, pues $2K^{2/3}\le K/8$, $u\le T/10$ y $K\le\ell^{2\nu+2}$ eventualmente. Con $x=y=0$, $s=u$, $t=0$, la longitud de [226] es
$$
          u/\ell+2K^{2/3}+K/\sqrt N\le C(1+u/\ell).
$$
El evento es $Z_0(0)>Z_0(u)$, equivalente a una caída en $(0,u]$ por monotonía y finitud local. Para el pasado se traslada el intervalo y se usa que no hay marcas a tiempos deterministas. Para $u>\ell N$ basta la cota uno. Se obtiene (2) sin exigir uniformidad de un evento bueno simultáneo en todo $u$. Cuando $u<\ell$ esta cota conserva el piso de escala $N^{-1/2}$.

Cotejé el [tomo II de densidad fija, cap. 35 §§2–3](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, y el [dictamen global §14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, consulta del 14 de diciembre. Allí se revisó favorablemente la absorción bajo sus hipótesis interiores. Aquí se adapta la descomposición del pasado y el promedio, sin importar el número de ramas ni las constantes interiores al acercarse al eje. La prohibición de cobros comunes es algebraica y el único uso de [219] es la ley y la notación iniciales. No se requiere la tasa de visibilidad de [222], una cota previa de [224] ni una ley de Palm.
