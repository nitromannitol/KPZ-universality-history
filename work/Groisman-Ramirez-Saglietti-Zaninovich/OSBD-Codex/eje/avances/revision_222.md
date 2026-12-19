# Revisión independiente de [222] · Tasa del átomo de coincidencia

**14 de diciembre de 2026. Dictamen favorable a (1) y (2) tomando [221, (1)] como lema.** Revisé [222](222_atomo_con_tasa.md), versión 6e2e5492bab73e25. No encontré una brecha en la deducción. El resultado es por escala, en la ley ordinaria, para listas deterministas que pueden variar y crecer dentro de las cotas de §1. La tasa en (2) es absoluta, incluso para un bloque vacío tras redondear o de una sola columna.

## 1. Orden de parámetros y ley de la salida

Fijo el grado usado en [214, §§1–2](214_evolucion_estacionaria_y_trayectorias.md), e8362fb6030059d2, y uso su mismo $R=K^\epsilon$ de [209, (2)](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec. Para [213, (1)](213_dos_caminos_disjuntos_en_un_tubo.md), 36039550c9df71a6, fijo el grado $4\nu+10$. Basta tomar
$$
 100\kappa<\min(1,\rho,3\epsilon/2,3\delta_0/2).
$$
Los factores constantes en $K=(n/2)^{3/2}$ se absorben por la desigualdad estricta. Para $0<\alpha<1/100$, $h^{12}\le t\le2h^{12}$ eventualmente, $K'=Kt\le\ell^{4\nu+10}$ y $Q^{-1}\le t\le Q$. Se puede reducir $\alpha$ después de fijar el grado polinómico del lema de contacto. El costo de las colas de potencia arbitraria en $h^{-1}$ se evalúa al final.

Incluyendo las ampliaciones deterministas de §5 hay a lo sumo $5B$ índices y $8B$ ternas, ambos menores que $Q$, con índices y posiciones de módulo $\le2h$. Una sola aplicación de [214] da perfiles, cuatro trayectorias por consulta y comparación de semillas en el mismo paisaje. Para $m=Kt$ entero se tiene $j(t,y)=m+\lfloor ny\rfloor$. En la malla $y=j/n$, $U_\xi(t,y)-U_\xi(t,0)$ es exactamente el perfil discreto trasladado, incluido el centro $rj$. Por [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md) la ley conjunta de los gradientes es estacionaria en ambos parámetros de traslación. La ley conjunta de las salidas continuas reancladas es la del horizonte por el [teorema 2.1 de BSS](https://arxiv.org/pdf/2203.13242#page=7), con entrada independiente del paisaje futuro como en [214].

El error nodal reanclado es $\le 2 Q^{-50}$. En las celdas que cortan $[-B,B]$, el costo de que falle el módulo browniano de §2 es $\le C n B^2 e^{-c n^{1/3}}$ por reflexión, usando varianza dos e incluyendo la deriva por $4h/n$. Los nodos vecinos también están en la ventana. La suma $2Q^{-50}+n^{-1/3}+4h/n$ es $o(B^{-10})$.

La independencia posterior se obtiene conservando la ley de la pareja de salidas y adjuntando relojes frescos desde el corte. Esto importa porque los aciertos auxiliares de [214, §3] sí pueden usar relojes posteriores a $Tt$. Tras proyectar, (1) sólo depende de las salidas. Se puede conservar también el pasado discreto hasta el corte, pues los nuevos relojes independientes prolongan esa ley.

## 2. Signo y dos cruces

Escribo $j_a=j(t,a)$, $j_b=j(t,b)$. Con $r_\xi\ge r_\eta$ y gradientes tomados en $Tt$,
$$
 D[U_\xi(t,a)+U_\eta(t,b)-U_\xi(t,b)-U_\eta(t,a)]
     =\sum_{j_a<i\le j_b}(\eta_i^{r_\xi}-\eta_i^{r_\eta})\ge0 .
$$
La anulación equivale a $I_n=1$. Se comparan los cuatro valores **sin interpolar** en $a,b$, por lo que con $I_n=1,I=0$ el incremento continuo está en $(0,4Q^{-50}]$ en el acierto. Por [215, (4)](215_igualdad_exacta_de_dos_equilibrios.md), 6aad5ec8b4fae4f6, y $\Delta=\eta-\xi>0$, su ley es $2(M-X)^+$ como en §2. Dado $M$, se pide que $X$ esté en un intervalo de longitud $\le2Q^{-50}$. Su densidad está acotada por $2\Delta$. Esto cuesta $O(hQ^{-50})$ sin condicionar en el acierto del acoplamiento.

En el sentido opuesto, para una consulta separada, (4) se obtiene en cada corte determinista por [214, (4)] y [215, (2)], con el término lineal de signo positivo $+\zeta v$. En la prueba de momentos de $\mathcal Z$, los anillos de radio $2^j$ para el browniano cuestan $C\exp(-c u^2 2^{j/2})$. En el éxito y con la constante de [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) acotada por $u$, para $|x|\ge u$ los errores son $O(u(1+|x|^{3/4}+\log^{2/3}(2+|x|)))=o(x^2)$ uniformemente. Se puede comparar con cero.

Los centros de los orígenes tienen módulo $O(h^{13})$ y la escala de error es $O(h^8)$. En el corte medio el centro de $p_{\eta,a}-p_{\xi,b}$ es al menos $t/(2h)-4h\ge c h^{11}$ frente a fluctuaciones de escala $O(h^8)$. A distancia $h^{-12}$ del final el centro de la diferencia contraria es al menos $h^{-1}-4h^{-11}$ con fluctuación a escala $h^{-8}$. Las colas marginales bastan para las tres conclusiones simultáneas de §3. Por continuidad hay encuentro de los interiores entre esos cortes. Con $I=1$, el intercambio conserva la suma de acciones y entradas y alcanza la suma de los máximos exteriores. Las pérdidas individuales son nulas. La unicidad de [214, §4] obliga al encuentro de los exteriores en la misma junta.

En [221, (1)](221_contacto_breve_del_paisaje.md), versión ae531f966aac0676, tomo $g=G_\xi$, $f=G_\eta$ en $[-h^{16},h^{16}]$ y $-\infty$ afuera. Son semicontinuas superiores con máximo finito alcanzado. En la localización de los cuatro orígenes se conservan las cuatro curvas únicas. El evento adverso está contenido en el del lema para las entradas restringidas, que se evalúa condicionando sólo en ellas, independientes del paisaje. Se tiene
$$
 1+\log(1/q)\le A=h^{17}\le q^{-1},\qquad
 A^{-1}\le t\le A,\qquad \lambda=h^{-12}\le t/2,\qquad \lambda^{-1}\le A .
$$
Para exponente $C_*$ en $A^{C_*}$ basta $17\alpha C_*<1$ para el costo $O(q)$. No se exige unicidad de las consultas restringidas en el complemento de la localización.

## 3. Tramo elegido y premios en las dos escalas

Detallo el módulo usado en §4 para verificar que el grado se puede fijar antes de $\alpha$. Con extremos de módulo $\le h^{16}$, $t\asymp h^{12}$ y la constante de [183, (2)] a lo sumo $h$, una posición $z$ sobre una geodésica cumple por [183, (3)]
$$
 |z-\operatorname{lin}(u)|^2
   \le C h^{17}\log^{2/3}(C(h^{16}+|z|)).
$$
Aquí $\operatorname{lin}$ es la recta de las puntas y se usó la acotación de $v^{1/3}|\log v|^{2/3}$ cerca de cero. Resulta $|z|\le 2h^{16}$ para $h$ grande. En un tramo diádico relativo de duración $v$ la desviación en el punto medio es $\le C h^{1/2}v^{2/3}\log^{1/3}(Ch^{32}/v)$. La suma de [183, (6)] con pendiente inicial $O(h^4)$ da, a distancias $\le d=q^3$, una oscilación
$$
 \le C h^4d+C h^{1/2}d^{2/3}\log^{1/3}(Ch^{32}/d)
 \le C h^4 q^2 .
$$
Estas cotas son simultáneas para las curvas localizadas.

Si $I_n=0$, la suma discreta de §2 es estrictamente positiva. Un cobro común de los dos exteriores permitiría intercambiar sufijos justo después, dando la desigualdad opuesta. Entre ganadores se puede tomar el origen mínimo y el desempate boreliano fijo de [213] por pareja. Los orígenes son de módulo $\le n(h^{16}+CQ^{-1})$ y los destinos de módulo $\le K'+2nh+1$, dentro de $(K')^2$. [214, (2)] cubre todas esas elecciones.

En tiempo de [214] todo intervalo de longitud $d$ contiene un tramo de longitud $d/2$ de la malla de paso $d/4$. Para [213] se divide el tiempo por $t$. Entonces $l\asymp q^{3+12\alpha}\gg(K')^{-\delta_0}$ y $\log^2 K'\le J\le2q^{-4}\le(K')^{\delta_0}$. La unión sobre $O(tq^{-3})$ tramos cuesta $O(q^{1997-12\alpha})$. Ya están cubiertas todas las parejas. La elección del tramo después de ver las curvas es válida. La desviación es $O(nh^{16})=o(W'(K')^{\delta_0})$ y la distancia mutua es $O(nQ^{-1})=o(W'(l/J)^{2/3})$, pues $W'=nt^{2/3}$ y el último radio es de orden $n q^{14/3}$.

El rival restringido maximiza entre sus propias columnas $i,j$ por sustitución. Los cortes deterministas no contienen marcas casi seguramente. En [209] las coordenadas exactas son $(i-Ku)/n$ y $(j-K(u+d/2))/n$, con separación espacial $O(h^4q^2+Q^{-1})$. La duración $d/2$ supera $2/R$ y tanto los tiempos como el radio espacial caben en $\mathcal D_{R/2}$. Por la parábola, [183, (2)] y la aproximación simultánea de [209], el premio centrado dividido por $D$ es al menos
$$
 -C\left(h^8q+hq\log^{2/3}(Ch^{32}/d)+R^{-4}\right)\ge -C' h^8q .
$$
El centro en ambas pruebas es el mismo, con términos $-T(d/2)v(r)+r(j-i)$ añadidos al premio. [213] exige una cota estricta superior de $-d_0 S'l^{1/3}J^{2/3}\le-cD q^{-5/3}$ antes de dividir, incompatible. No se condicionó en la selección del rival.

## 4. Intervalos pequeños y alcance

Los pisos preservan la inclusión de bloques. La desigualdad de incrementos para las pendientes continuas vale simultáneamente en la lista finita por [215, (4)]. Por tanto la coincidencia ampliada fuerza la original en ambos modelos. Si se amplió un intervalo, el producto $z$ de §5 es a lo sumo $C h^{-1}B^{1/2}$ o $CB h^{-1/2}$ según se amplió el de índices o el espacial. Ambos son $O(h^{-3/8})$. Por [215, (5)] y reflexión, $1-S_*(z^2)\le C(z+z^2)$ para $z\le1$. La unión cuesta $O(Bh^{-3/8})=O(B^{-11})$. Sumando $O(Q^{-2}+R^{-100}+q^2+B(h^{-10}+q+hQ^{-50}))$ y el fallo del módulo browniano se obtiene el margen de (1). Si algún par de extremos coincide, los indicadores originales ya valen uno. (2) sigue por las marginales.

El insumo suplementario es [221, (1)], cuya prueba corresponde a la revisión separada. Cotejé la referencia al [tomo VIII, cap. 175](../../avances/objetivo_2/manuscrito_saltos.md), 9566b0e75bf78ac0, y los [dictámenes §§4–5 y 14](../../avances/objetivo_2/saltos/revision.md), c6c8b8635ce08111, favorables. [221, §5] explicita la sustitución de la localización de la línea superior mediante [215, (2)] y [183]. La deducción de [222] no importa la estimación discreta de intercambio del cap. 177 ni presupone una tasa anterior de igualdad de gradientes.
