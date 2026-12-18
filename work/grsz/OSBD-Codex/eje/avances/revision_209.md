# Revisión adversarial de [209] · Tiempo físico, índices y trayectorias

**14 de diciembre de 2026. Dictamen favorable.** Revisé [209](209_campo_en_tiempos_fisicos.md), SHA-256 de prefijo 48d20740160c4f65, tomando [208, (3)–(4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, como entrada en revisión separada. Se sostienen (1)–(5) y las tasas de las dos comparaciones de trayectorias. En §4 preciso la interpretación de las cotas de Hausdorff si las particiones cambian con la trayectoria y los cuantificadores de la cota puntual. Las estimaciones de distancia permanecen válidas en esa generalidad.

## 1. Signos, escalas y redondeos

De $K=cT$ y $\ell=1/c$ resulta
$$
 S=\sqrt\ell K^{1/3}=c^{-1/6}T^{1/3},\qquad
 W=2K^{2/3}=2c^{2/3}T^{2/3},\qquad w=\ell W .
$$
Los símbolos $i,j$ en la prueba deben representar los índices efectivos. Si $i=Ks+Wx+\eta_i$ entonces $|\eta_i|\le R+1$, también para posiciones negativas. Así
$$
  X=-x-\eta_i/W,\qquad s'-s=(Wx+\eta_i)/K .
$$
Las dos puntas transformadas distan de $(-x,s;-y,t)$ en $O(RK^{-1/3})=o(R^{-2000})$ por $K,\ell\ge R^{10000}$ de [184, §1](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md). El tiempo entre puntas pasa de al menos $2/R$ a más de $1/R$ y las coordenadas quedan en $[-R,R]$. Para $z\in\mathcal D_B$ fijo en alcance, $z'$ cae en $\mathcal D_{2B}$. En ambos dominios hay orden estricto de filas y de tiempos físicos para $K$ grande incluso tras las perturbaciones.

Los niveles en [59, (1)](59_transferencia_osbd.md) son exactamente $\lfloor K(i/K)\rfloor=i$ y su análogo en $j$. Con $\tau=w$ se tiene $Ts'+w X=Ts$, de donde
$$
 (j-i)g(\ell)+b_\ell w(Y-X)
  =T(t-s)b_\ell+(j-i)(g(\ell)-\ell b_\ell)
  =T(t-s)v(r)-r(j-i).
$$
Así el signo de $r(j-i)$ en el numerador de (1) es positivo, con $r$ negativo cerca del eje. Los extremos perturbados dejan intacto el centro nominal de [87, §1](87_tasa_del_campo_en_un_dominio_creciente.md). Al pasar al avance real sin redondeo se paga a lo sumo $2(R+1)|r|/S=O((R+1)K^{-1/3})$. La columna adicional de OSBD está ya incluida en [87]. Se usa el premio crudo en el acierto de acceso.

El fallo de [87, (1)] cubre todos los perfiles entre semilla y plano y las elecciones permitidas. El módulo de [87, (8)] agrega $o(R^{-5})$ al error $R^{-4}$ en la comparación con la consulta reflejada. No hay unión sobre las elecciones a posteriori. Cotejé [Dauvergne y Virág, proposición 14.1, (14.1), p. 108](https://arxiv.org/pdf/2104.08210#page=108). La reflexión espacial simultánea de ambas puntas preserva la ley del campo entero. En este acoplamiento el paisaje reflejado se obtiene del mismo $\mathcal L$.

## 2. Modificación de las puntas de una curva

En [87, §6 y (8)] puede usarse $U=R^{24}$ como parámetro del módulo del paisaje, sin pedir el acoplamiento discreto en un dominio de ese radio. Las posiciones originales son $O_{B,D}(R)$ sobre $M\le R$ por [183, (4)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md). Tras variar los extremos, los dos tramos cortos tienen duración al menos $R^{-24}-R^{-2000}>1/(5U)$ y todos los argumentos tienen módulo menor que $4U$. Los cambios de hasta $R^{-2000}$ caben en la escala $U^{-20}$. Los términos de (8) cuestan en conjunto a lo sumo
$$
 C\big(R^{24-2000/3}\log^{2/3}R+R^{24-1000}\log^{1/2}R+
         R^{96-2000}+R^{48-2000}\big)=o(R^{-120}).
$$
Basta intersectar los aciertos del paisaje al radio original y al ampliado. El costo de probabilidad cabe en $O(R^{-100})$.

Por [188, §2](188_cubrimiento_por_coeficientes_de_las_curvas.md) la pérdida de acción al reemplazar las dos partes extremas por geodésicas desde y hasta las puntas nuevas se acota superiormente por la suma de los dos errores locales anteriores. La variación del máximo global se paga una vez. Sale el déficit $\le d+R^{-6}$. El tramo central existe pues $t_0-s_0\ge1/(2B)$. Ambos módulos de [183, (6)] a escala $3R^{-24}$ cuestan $O_{B,D}(R^{-12}+R^{-31/2}\log^{1/3}R)=o(R^{-6})$. Para un mismo parámetro relativo los tiempos difieren en $\le R^{-2000}$. Si alguno está fuera del tramo común, ambos están a menos de $3R^{-24}$ de la misma junta. Esto prueba los dos sentidos sin regularidad de la elección de geodésicas.

## 3. Leer la columna para todo tiempo y todo corte

Se fija una cadena de déficit $d\le D+1$ y cualquier lista admisible de cortes. Por [184, §§1, 3–4] está visitado todo $(l,j]$ y hay al menos una marca. Si se empieza en la columna $p$, la primera marca puede quedarse en $p$ o efectuar un único avance. Por tanto $p\in\{l,l+1\}$.

Para el mayor índice $n\in[l,j-1]$ con $v_n\le T_b$, si $n>l$ ya se han cobrado las marcas hasta la fila $n$, con la posible excepción de una marca en el mismo instante en la lectura izquierda. Incluso si era la primera de la fila, se llegó al menos a $n-1$. Para $n=l$ basta $p\ge l$. Si $n+1<j$, entonces $v_{n+1}>T_b$ y ninguna marca de $n+2$ o posterior puede haberse cobrado. Para $n+1=j$ se usa la columna final. Esto prueba $|\pi(T_b)-n|\le1$ aun con cortes coincidentes, marcas en los extremos o $b=0,1$. La distinción de tiempos de marcas vale casi seguramente en todas las filas.

En [185, §1 y (1)](185_aproximacion_bilateral_de_las_curvas_por_accion.md) para $z'$ se tiene $e_{i-1}=X+1/W+(u-Ts)/w$ y $e_j=Y+(v_*-Tt)/w$. La corrección afín es $o(R^{-40})$. Con $M\le R$ el módulo de la curva próxima a $f$ para diferencias en parámetro $\le R^{-30}$ es $O_{B,D}(R^{-15}+R^{-39/2}\log^{1/3}R)$, absorbido por $E_R(0)$. Se obtiene (4) y la cota para $|e_{n+1}-e_n|$ porque $j-i+1\asymp_B K$.

La igualdad exacta $n/K=(1-b_n)(i-1)/K+b_nj/K$ da la segunda cota para $\theta$ en §3. La primera resulta de encerrar $T_b/T$ por $v_n/T,v_{n+1}/T$ y usar $\log(2+\ell)/T=O(K^{-1})$. Como $t-s\ge1/B$, se sigue $|b-b_n|\le C_{B,D,B_0}RK^{-1/3}<R^{-31}$. El signo del cambio de carta se ve directamente en
$$
 Z(b)+e_n=\frac{\pi(T_b)-n}{W}+\frac{v_n-T\theta_b}{w},
 \qquad \frac{v_{n+1}-v_n}{w}=\frac1W+e_{n+1}-e_n .
$$
Esto prueba $\|Z+f\|\le C E_R(d)$. Al interpolar $Z$ se combinan convexamente los errores en los dos nodos y se usa (4) para $f$, ya que $1/K\le R^{-30}$. Se permite cualquier partición finita de ese paso máximo.

El cambio de puntas de §2 cuesta $R^{-6}$ tanto en distancia como en déficit y cabe en ambas tolerancias. Para volver desde $L$ se refleja la curva, se cambian las puntas y se usa [185, (2)]. La cadena recuperada satisface $d\le a+C R^{-3}\le D+1$ y $E_R(d)\le E_R(a)+O(R^{-2})$. Puede visitar todas las columnas partiendo de la primera, incluso con extremos excluidos. Todas las implicaciones ocurren en un mismo acierto bajo la ley ordinaria de los relojes, con $d$ calculado respecto del propio perfil y dividido por $S$.

## 4. Alcance de los corolarios

* Para [206, (3)](206_grafo_de_todas_las_trayectorias.md) se mantienen el intervalo y la malla deterministas, la presencia de al menos una cadena admisible en cada nodo y el presupuesto de esa nota. Al mover la punta final se aplica [206, (1)–(2)] al paisaje $(x,s;y,t)\mapsto L(y,-t;x,-s)$, de la misma ley por la segunda simetría de [Dauvergne y Virág, (14.1)](https://arxiv.org/pdf/2104.08210#page=108). El cambio $b\mapsto1-b$ conserva las distancias y las sumas de cada partición invertida. No hace falta invertir la regla de OSBD. Los dos costos de aproximar por un nodo y el error $C E_R(q)$ se conservan, incluida la tasa $R^{-3/8}$ salvo logaritmos para $q=O(R^{-3})$.
* En [190, (3)–(4)](190_convergencia_variacional_y_de_subniveles.md) se usan los subniveles de las representaciones de (3), con sus valores efectivos en $b=0,1$. Imponer adicionalmente $Z(0)=x$, $Z(1)=y$ podría vaciarlos por redondeo. Para $z,q$ nominales deterministas se aplica [189, (1)–(2)](189_variacion_de_las_curvas_al_cambiar_el_deficit.md) en $L$ a los niveles $q+\eta$ y $(q-\eta)_+$, con $\eta=C R^{-3}$ y umbral superior fijo ampliado. Si $q<\eta$, la unicidad puntual y un óptimo discreto dan la comparación inversa con costo $2r$ como en [190, §3]. Esto evita aplicar [189] en las puntas transformadas adaptativas.
* La cota de [186, (5)](186_inclinaciones_y_diametro_de_incrementos.md) se lee con **umbral determinista** $d_0$ para todas las cadenas $d\le d_0$ en un par nominal determinista. Para $0<r_0\le1$, el exceso sobre $C E_R(d_0)+r_0$ en distancia a la geodésica única tiene probabilidad exterior a lo sumo
$$
 C R^{-100}+C\min\{1,(d_0+C R^{-3})r_0^{-2}\log^2(2/r_0)\}.
$$
Para $d_0+C R^{-3}>1$ basta la cota trivial aumentando la constante. No se reemplaza el umbral en la probabilidad por el déficit aleatorio observado.

**Precisión sobre compacidad.** Las cotas de Hausdorff son válidas para conjuntos acotados, pasando a cierres, también con la versión sin interpolar en norma uniforme. Para conservar además la compacidad discreta del grafo de [206] basta fijar una partición de interpolación común por escala. Si se permiten todas las particiones a la vez, la compacidad en cada escala no se sigue. Alrededor de un salto de columna interior se pueden elegir dos nodos cada vez más cercanos a ambos lados, con diferencia de valores de $Z$ tendiente a $1/W>0$ para $K$ fijo. Los interpolantes así obtenidos carecen de equicontinuidad. Esta salvedad no afecta las dos inclusiones métricas ni su simultaneidad.

## 5. Dependencia de densidad fija

Cotejé en sólo lectura las versiones del 14 de diciembre del [tomo II](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, preámbulo y caps. 31, 32 §4, y del [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, cap. 103 §§1, 3. Los dictámenes de [paisaje, §§3–4 y 14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, y [forma, §§36 y 39](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3, son favorables bajo las entradas respectivas. El tomo II mantiene (CU) en compactos interiores y el III lo verifica en ese alcance. La susceptibilidad corresponde al equilibrio ordinario. El centro de (1) usa el mismo signo y avance que allí. Los resultados de [209, §§1–3] se deducen de las estimaciones del eje y la simetría citada. No requieren la identificación interior de la ley de semilla ni constantes interiores uniformes al tender $c$ a cero. Las comparaciones del tomo III cap. 76 con [167–168] tampoco introducen una dependencia de [209].

Con las definiciones interiores y los factores positivos, si $p=\sigma/\sigma_0$ y $q=\tau/\tau_0$, se obtiene $p^3=A_c^2B_c$ y $q=p^2/A_c$. De ahí (5) y las inversas $A_c=p^2/q$, $B_c=q^2/p$. Sólo si se dispone de las equivalencias indicadas se recuperan las dos unidades interiores por un cambio que tiende a la identidad en compactos. En ese paso basta continuidad uniforme del paisaje y se conserva el avance entero efectivo. No se obtiene una tasa por mera equivalencia. Para las unidades propias la potencia en $T$ sigue de $R=T^{a\epsilon+o(1)}$ con $\nu\ge1$ fijo mayor que $a/(1-a)$. Las secantes de [208, (7)] no controlan por sí solas $B_c$ puntual ni $A_c$.
