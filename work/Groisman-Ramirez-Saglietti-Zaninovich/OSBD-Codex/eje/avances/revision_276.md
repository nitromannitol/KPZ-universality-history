# Revisión independiente del exceso de contacto espacial y temporal

**14 de diciembre de 2026. Dictamen favorable.** Revisé [276](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), SHA-256 abreviado 98a3861602aec07f. Se sostienen (2)–(3) para las puntas deterministas de (1), incluidas las de una misma fila en distintas épocas, las de filas distintas en una misma época y el caso mixto. Se sostiene (4) **bajo la identificación interior puntual** precisada en §5 de este dictamen. No encontré una brecha en la prueba. Conviene conservar explícitamente el orden de los índices y la hipótesis adicional de (4).

## 1. Entradas y cortes

Usé [269, §§1–2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, con su [dictamen](revision_269.md), y [254, §§1–4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, con su [dictamen](revision_254.md). En [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md) cotejé la versión 6c8a137b772a906a de la [revisión favorable](revision_275.md) y la actual 8cf7e13da53c7a22, que explicita en §6 los controles de banda y gradientes al forzar el crecimiento. Se mantiene la misma entrada exponencial sobre todas las edades, con el cono de dos puntas y las dos actividades, para el evento $X_F>0,\ d_G>d_F$ en este orden de las coordenadas. El evento se evalúa en el fondo sin las dos marcas de prueba.

En la auditoría de densidad fija consulté [08, desempate y proyección](../../avances/auditoria_kpz/prueba/08_umbral.md), 9b95059957277a42, [09, (Potenciales) y (Rutas)](../../avances/auditoria_kpz/prueba/09_intercambio.md), e22f03afb8a2c047, y [17, (Mitad) y (Unidad)](../../avances/auditoria_kpz/prueba/17_contactos.md), 054ba929901b8b99. Las lecturas [diádica](../../avances/auditoria_kpz/lecturas/diadica.md), 7e6344a04a5c7e4e, y [flujo, §§3–4](../../avances/auditoria_kpz/lecturas/flujo.md), 9e7821466d55b431, verifican las respectivas deducciones dadas sus entradas. El capítulo 17 se refiere a un corte simultáneo. A continuación reviso el cálculo para los dos tiempos.

La ley es el equilibrio entero ordinario en la recta. Para $-T<u<0$ se toma una misma ancla anterior a $-T-1$, con los relojes posteriores independientes de la entrada. El costo en $d\lambda$ es conteo de filas por Lebesgue temporal por probabilidad ordinaria. Los cálculos de Mecke conservan la entrada fijada antes de las operaciones. Se usan premios crudos y la lectura terminal incluye la marca de prueba si coincide con el corte. Las épocas deterministas ordinarias carecen de marcas casi seguramente.

## 2. Los dos órdenes de inserción y la masa de $B$

Escribo $\mathcal P(V)=(V_b-V_a)^+$. Al mover la marca virtual de $j$ hacia adelante cruzando una real de $i$, el incremento en el fondo sin ellas es $\mathcal P(U+d)-\mathcal P(U)$. Al mover la de $i$ cruzando una de $j$ es $\mathcal P(X)-\mathcal P(X+d)$. No hay otro tipo de contribución, pues actualizaciones no vecinas conmutan y en una misma fila coinciden. Se suman las dos variaciones con tasa uno. Para justificar los intercambios a horizonte fijo basta que $X,d,U$ estén acotados por $f_i+f_j$ y que una contribución en una fila distante requiera acceso al menos desde $i$ o $j$ a alguno de los destinos en duración $\le T+t$. Se suma por la cola del cono de Poisson y Cauchy–Schwarz con [269, (2)]. Esto también permite agotar por cajas finitas.

Para $H=h^{ji}=h^i\vee h^j$ el techo de cada $d_k$ es $\Delta=(1+h'_i-h'_j)^+$, con $h'_i,h'_j$ las dos alturas simples en el corte. Si $U_k>0$, en $H_k$ gana la opción de $j$ y $d_k=\Delta$. Si ambas coordenadas de $U$ son positivas entonces $d_a=d_b$. Si sólo $U_b>0$, ambas diferencias de coordenadas son no negativas y si sólo $U_a>0$ son no positivas. Junto con $U=0$ esto prueba $\mathcal P(U+d)=\mathcal P(U)+\mathcal P(d)$.

Para el orden entre destinos, supóngase $d_a>0$, $X_b>0$. Existen caminos $j\to a$, $i\to b$. En el tiempo cero el primero está en una fila $\le x\le y$ y el segundo en $y$, mientras que al salir se tenía $j>i$. Hay encuentro en el tramo común, incluido un posible encuentro en cero. El intercambio conserva el premio total, da los dos accesos restantes y
$$
 P_j+Q_i\le P_i+Q_j .
$$
La opción de $i$ gana en $H_b$ por $X_b>0$. Comparando en $H_a$ con esa misma opción,
$$
 d_a\le(1+P_j-P_i)^+\le(1+Q_j-Q_i)^+=d_b .
$$
Así $d_a>d_b$ obliga a $X_b=0$. Para $s=d_b-d_a$, $q=X_b-X_a$ el costo neto es $s^++q^+-(q+s)^+$. Si $s<0$ se tiene $q\le0$ y el costo vale cero. Si $s\ge0$ vale $\min(s,(-q)^+)=B$. La identidad es para la diferencia con signo de los dos recorridos.

**Precisión de orientación.** Para $x=y$ la lectura tardía debe ocupar la coordenada $a$. Para $t=0$ la coordenada $a$ es la izquierda. Si se permutan literalmente las coordenadas en las definiciones de $B,D$ sin restaurar la orientación de (1), ambos integrandos invertidos son cero, pues sólo podrían contribuir con $d_a>d_b$ y $X_b>0$. La fórmula de masa de (2) corresponde al orden indicado. La estimación de [275, (2)] permite ambos órdenes de consulta. La identificación exacta del potencial con $B$ usa además el cruce anterior.

En $-T$ la media inicial está entre cero y $CM(|x-y|+t)(1+T)^{-1/4}$ por [269, (3)], que tiende a cero a puntas y precio fijos. Para $u\uparrow0$, en una misma realización basta el cono hacia $b$ en la última unidad para limitar los índices de la suma. En un intervalo final sin marcas de las filas relevantes sólo responde $b$ a la inserción en $y$, con aumento $f_y(0)$. Para esa inserción la respuesta en $a$ es $R$ por la convención terminal y la evolución común desde cero. La segunda norma de la suma para $-1<u<0$ queda acotada uniformemente por la del total de respuestas en $b$, por [269, (3)]. El borde es $\mathbb E(f_y(0)-R)^+=v-\mathbb E R$ por monotonía y contracción, que dan $0\le R\le f_y(0)$. Enviando $T$ a infinito por monotonía del integrando se obtiene la masa indicada.

Si $x<y$, la orientación excluye $y$ como origen y como fila de influencia en $a$. Si $x=y$ y se elige el origen $y$, la opción ganadora desde él gana $f_y(0)\ge1$ al incluir la marca. Así $\mathbb E R\ge p$. Esta comparación unilateral basta aun si alguna inserción también beneficia un destino cuyo origen elegido fue otro.

## 3. Separaciones elegidas y empates

Cotejé I.14, (Borrar), en el [tomo I](../../avances/objetivo_2/manuscrito_equilibrio.md), 2e10e3e000ea06df. Para este uso basta el argumento determinista con entrada entera. El desempate por el predecesor izquierdo realiza el menor origen en cada corte. En efecto las etiquetas iniciales de fila se mantienen ordenadas al copiar la propia o la anterior y, en un empate de alturas, la segunda etiqueta es siempre menor o igual. La misma regla sirve justo antes y después de cada marca.

En la configuración con la única inserción en $j$ que separa, $h_i\ge h_j$ por el predecesor elegido. Las alturas finales son $h_i+P_i$ y $1+h_i+Q_j$. Por optimalidad en $a$ y por minimalidad de la fila elegida inmediatamente después de la marca en $b$,
$$
 P_i\ge1+P_j,\qquad Q_i<1+Q_j.
$$
Se admiten $P_j=-\infty$ o $Q_i=-\infty$. La primera relación puede ser igualdad. Si existe $Q_i$, la segunda implica $1+Q_j-Q_i\ge1$. En la comparación con los dos órdenes de inserción se obtiene exactamente
$$
 X_a=f_i,\quad d_a=0,\quad
 X_b=(f_i-(1+Q_j-Q_i))^+\le f_i-1,\quad d_b=f_i-X_b .
$$
Cuando $Q_i=-\infty$ directamente $X_b=0$. Así $B=f_i-X_b\ge1$ en $E$.

Sea $Z$ la fila elegida en cero hacia $a$. Se tiene $Z\le x\le y$. Si $Z=y$ las historias anteriores coinciden por consistencia. Si $Z<y$ y los orígenes en $-T$ coinciden, hay exactamente una separación por una marca de llegada a la fila siguiente en $(-T,0)$. Si difieren en $-T$ no hay separación en ese intervalo, pues todo encuentro fuerza coincidencia hacia atrás. La fórmula de Mecke a horizonte finito da por tanto
$$
 \int_{-T}^0 \mathbb E\sum_i E(i,u)\,du
 =\Pr\{Z<y,\ \text{los dos orígenes en }-T\text{ coinciden}\}.
$$
La probabilidad de desacuerdo se acota, para $K$ entero positivo, por
$$
 \Pr\{\mathrm{Pois}(t)>K\}+(y-x+K)\lambda_1(T).
$$
Se piden los pares vecinos en el intervalo determinista $[x-K,y]$, sin condicionar en $Z$. Por [269, §2] se envía $T\to\infty$ a $K$ fijo y luego $K\to\infty$. Se concluye
$$
 \int E\,d\lambda=1-p,\qquad
 \int(B-E)\,d\lambda=(v-1)-(\mathbb E R-p)\in[0,v-1].
$$

Como contraste finito independiente calculé las alturas y etiquetas mínimas para cinco filas con datos $(0,a,0,b,0)$, $a,b\in\{-2,-1,0,1,2\}$ y arista $(2,3)$. Usé todas las palabras de tres marcas en filas de uno a cuatro antes de cero y, después, la palabra vacía, las cuatro de una letra o una de $(1,2),(3,3),(3,4),(4,3)$. Para $y=2,3,4$ y $1\le x\le y$ con destinos distintos resultaron 9600 casos simultáneos, 38400 temporales en la misma fila y 76800 mixtos. Verifiqué la variación igual a $B$, la implicación $d_a>d_b\Rightarrow X_b=0$ y $B\ge E$ en todos ellos. Este control en memoria sólo examina signos y empates.

## 4. Palabra local y cola de todas las edades

Recalculé [254, (4)–(5)] para un par de precios futuros por destino, sin identificar sus épocas. Escribiendo $H_*=h_i+f_i$ y $J_*=1+\max(h_i,h_j)$, en $D>0$ se tiene
$$
 F\le H_*+P_i-1,\quad G\le H_*+1+Q_j-d_b,\quad
 d_a=(1+P_j-P_i)^+,\quad d_b\le1+Q_j-Q_i .
$$
En efecto $X_a>0$ fuerza la victoria estricta de la opción $H_*+P_i$ frente a la inserción simple en $j$, y $d_b>d_a$ exige que gane $H_*+1+Q_j$ en el orden $ij$. Comparar con $J_*+Q_j$ da $1\le d_b\le H_*+1-J_*\le f_i$ y $X_b\le H_*+1-J_*-d_b$. Por ello $X_b+q\le H_*-J_*-d_a$ en la suma que define $D$. En particular $\ell=H_*-J_*\ge1$, $f_i\ge2$, $h_{i-1}=H_*-1$, $h_i\le H_*-2$ y $h_j\le H_*-1$.

En $k_i\le L$ el cambio de tiempos de [254, §4] con $\tau=1/(L+1)$ tiene costo de densidad $\le e$ en la medida restringida. Preserva el orden en filas iguales o contiguas, de modo que el cono es recuperable y el perfil en $u$ no cambia. Las cuatro filas de guarda y prueba están vacías en la última fracción $\tau$. Bajo la ley ordinaria con ese vacío, los datos para elegir la palabra se determinan por el exterior. La primera mitad con $\ell$ marcas de $j$ deja $h_j=H_*-1>h_i$, lo que excluye la separación en $u'=u-\tau/2$. En la segunda mitad se exige una marca de $j$ y luego $s=d_a+1$ marcas de $i$. Con las pruebas $j,ji,ij$ en $u'$ se llega en $u$ respectivamente a
$$
 (H_*+s-1,H_*+1),\qquad (H_*+s,H_*+1),\qquad
 (H_*+s,H_*+2).
$$
El resto del perfil queda intacto por las guardas. Por $s\ge2+P_j-P_i$ y $s\le1+Q_j-Q_i$ estas tres opciones dan $(X_a,X_b,d_a,d_b)=(1,0,0,1)$ en el nuevo ensayo. Los dos destinos sólo leen los precios desde $u$, posteriores a toda la palabra. Se obtiene $B-E=1$.

La razón de probabilidad de palabra frente a vacío es $(\tau/2)^{\ell+1+s}/(\ell!(1+s)!)$, al menos $[2(L+1)^2]^{-(2L+1)}$ para $f_i\le L$. Combinando con la densidad de la contracción y $D\le f_i^2$, el costo truncado está acotado por
$$
 e L^2[2(L+1)^2]^{2L+1}\int(B-E)\,d\lambda .
$$
La traslación de $u$ a $u'$ preserva Lebesgue y sólo amplía la cota al integrar en todo el pasado, por positividad. Esto explica por qué el procedimiento sigue siendo válido con los dos tiempos terminales.

En el complemento usamos directamente [275, (2)]. Si $f_i>L$ o $k_i>L$, entonces $w_*=f_i+f_j+k_i>L$ y $f_i^2\le C e^{-d_0 L/2}e^{d_0 w_*}$. En el soporte de $D$ se cumple el indicador exacto de [275]. Resulta
$$
 0\le\int D\,d\lambda\le (CL)^{CL}(v-1)+C e^{-d_0 L/2}.
$$
Por [208, (4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, $v-1\sim 1/M$. Para $L=\lfloor c_*\log M/\log\log M\rfloor$ se tiene $CL\log(CL)\le(1/2)\log M$ si $c_*$ es suficientemente pequeño y luego $M$ grande. El redondeo permite $L\ge(c_*/2)\log M/\log\log M$. Se obtiene (3) con constantes comunes para todos los pares deterministas admitidos. Los límites puntuales en los bordes de §§2–3 no dejan restos que uniformar.

## 5. Identificación condicional de la varianza

Cotejé I.3 §1 e I.19 (VarLim) del tomo I citado, y III.90 §2, III.100 §1 y III.101 (VarianzaLibre) del [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb. Los controles de [equilibrio](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, y [forma, apartado 101](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a, son favorables en sus respectivos alcances. El tomo I formula su ruta bajo (CU). El enunciado de III.101 usado aquí es anterior al cierre de (CU). En el [dictamen integral de densidad fija](../../avances/auditoria_kpz/DICTAMEN.md), c9eacc9f12d95a16, la identificación de la difusión todavía figura pendiente. Tomo (VarianzaLibre) como entrada puntual adicional para (4), sin auditar aquí todo III.61–101.

En la ley ordinaria a tiempo fijo se tiene $S_n=h_0-h_n$. Los parámetros $c=v'(\rho)$ y $\rho=r(c)$ están en los dominios interiores a cada $c>0$ considerado. Para $a=(0,0)$ y $b=(n,0)$ la definición de $I$ en esas fuentes es
$$
 I=\int_0^{r_0}\min(X_a,X_b+s)\,ds .
$$
Por integralidad la función es afín por intervalos unitarios. La diferencia entre la integral y la suma izquierda es la mitad del crecimiento total, exactamente $B/2$. En este caso $p=R=0$, luego
$$
 M_n=\int I\,d\lambda=\frac v2+\int D\,d\lambda .
$$
Así (3) da una cota del exceso válida para **todo** $n\ge1$ después de integrar todas las edades. Se supera la restricción de [258, (2) y §4](258_exceso_uniforme_hasta_edades_exponenciales.md), cfa9d1877ead9625. Por (VarianzaLibre), a $\rho$ fijo,
$$
 c\chi(\rho)-v=2\lim_{n\to\infty}(M_n-v/2),
 \qquad \chi(\rho)=\lim_{n\to\infty}n^{-1}\operatorname{Var}_{\mu_\rho}(S_n).
$$
El factor dos sólo cambia la constante de (3). Al hacer después $c\downarrow0$, $v\to1$ da el equivalente de (4). No se aplica la tasa en $n$ de un compacto interior móvil, ni se usa la existencia de $\chi$ en (2) o (3). Esta conclusión identifica la escala de varianza bajo la entrada indicada, sin afirmar por sí sola la convergencia conjunta del perfil ni del paisaje.
