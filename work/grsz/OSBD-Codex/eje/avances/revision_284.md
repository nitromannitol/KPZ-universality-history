# Revisión independiente de [284] · Curvatura relativa a escala mayor

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [284](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), SHA-256 abreviado c4a94a736373f5e1. Se sostienen (1)–(2) y el criterio condicional de §5. No encontré una brecha. El criterio requiere la aproximación de (4) con una misma amplitud en la caja de precios desplazados. La amplitud puede cambiar al pasar a otra escala. La parte de la tasa demostrada que sólo depende de $M$ sigue impidiendo concluir un equivalente absoluto a todos los radios por suma diádica.

## 1. Entradas y orden de las elecciones

Usé [279, (2) y §3](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, con [la precisión de orientación](revision_279.md), y [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, con [dictamen favorable](revision_282.md). De [283, (2)](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md) cotejé tanto la versión 01d226b9681188ca de [su revisión](revision_283.md) como la 194247a162f267fe. La última explicita en (6) las celdas deterministas y mantiene el mismo enunciado de (2). La velocidad reducida se mantiene acotada y separada de cero por [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb.

En sólo lectura comparé [III.102, §§1–4](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, y [el control de ese capítulo](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a. Aquí se usa el argumento de la medida positiva y se comprueban de nuevo sus hipótesis en unidades reducidas. El control de la entrada viene de [279] y [283] sin invocar (PerfilLibre), (VarianzaLibre) ni la conclusión de III.102. La presente deducción tampoco necesita una tasa de aproximación del perfil a precio fijo cuando la distancia tiende a infinito.

Primero se fija una ampliación compacta de los precios negativos, después $\alpha,\beta$ de [283] y los órdenes finitos de [282] suficientes en función de $\beta$. Los umbrales de $M$ para esos órdenes se toman en toda la ampliación. Se elige $\rho$ menor que una constante fija suficientemente pequeña. Si $h^{1/4}\le\rho$, entonces para $h$ pequeño
$$
 \rho^2/h^2\ge h^{-3/2},\qquad n\ge h^{-1},\qquad
 H\le\sqrt h,\qquad \rho/2\le h/H=h\sqrt n\le\rho .
$$
En particular $H$ pertenece al rango de [283] y la caja $[p-H,p+H]$ a la ampliación, aunque $H$ pueda ser mucho mayor que $h$. La elección efectiva de §5 satisface estas condiciones, como se comprueba abajo.

## 2. Media, tiempo y radio

Escribo $r_z=p+Hz$ para un precio **reducido**, con precio físico $M r_z$, y $m_z=\lfloor C_M(r_z)T\rfloor$. La duración física es $M^2 T$ y el costo de una marca en $A_i$ es $1/(MB)$. Como $B^2=n$ y $B/n=H$, la entrada de $S_{r_z}$ en $B X(z)$ suma $r_z i$ y la corrección lineal resta $Hz i$. Junto a $p(m-i)$ queda $pm$. Por la evolución con el mismo anclaje,
$$
 B X(z)=H_m^{r_z}(T)-H_0^{r_z}(0)+p m-T V_M(p).
$$
La media de la diferencia de alturas es $TV_M(r_z)-r_zm$ en las unidades de [282]. Por tanto
$$
 \mathbb E X(z)
   =\frac{T}{B}(V_M(r_z)-V_M(p))-\frac{zm}{n}
   = Q(z)-\frac{z(m-c'T)}{n}.
$$
Se usó $T/B=1/(H w_H(p))$. Esto confirma el signo en (3), con costo de redondeo $\le 1/(4n)$. La convexidad y la monotonía de $C_M$ dan $0\le Q(z)\le |z|\le1/4$ al integrar la diferencia de velocidades. El dominio del máximo utiliza los premios crudos, incluidos los $-\infty$ sin acceso. La vertical garantiza que el máximo sin restricción es finito en el cono a horizonte fijo.

En [282, (4)] se toma el paso $H$ con centro $p$. Se tiene $Tw_H(p)=n=H^{-2}$ y $|r_z-p|\le H/4$. Así se aplica al equilibrio a precio $r_z$ hacia el destino determinista $m$. No se requiere nueva escala de tiempo centrada en $r_z$. Por monotonía
$$
 |m-C_M(r_z)T|\le n+1,\qquad |m-m_z|\le n+1.
$$
Para los momentos se resta la media de $B X(z)$. Queda $X_{r_z}(T)$ de [282] más
$$
 H_m^{r_z}(T)-H_{m_z}^{r_z}(T)+r_z(m-m_z).
$$
Sus normas son $\le C_q B$ y $\le C_q\sqrt{n+1}$ respectivamente. Para el confinamiento, fuera del fallo de [282, (4)] a parámetro $L/2$, el origen de cada óptimo dista de cero a lo sumo $nL/2+n+1\le nL$ para $L\ge4$. La probabilidad del fallo es $\le C_q L^{-q}$. El máximo que define $X(z)$ tiene los mismos ganadores que ese equilibrio. Cada uso es a $z$ determinista y se conservan constantes comunes.

## 3. Sustitución del perfil

Recortar a $|i|\le nL$ y tomar piso $-L$ cuesta como máximo $|X(z)|+L$ sobre el fallo anterior o $X(z)<-L$, y nada en los restantes casos. Si se desea un error $O(L^{-q})$, basta pedir probabilidad $O(L^{-2q-2})$ para la unión por momentos y confinamiento, y aplicar Cauchy–Schwarz usando $\|X(z)\|_2\le C$. Se puede fijar $q>4(\beta+5)$, con lo que el costo es $O(\rho^{\beta+5})$.

Para $U(x)=S_{r_z}(nLx,0)/\sqrt{nL}$ en $[-1,1]$ la entrada en $i/n$ es exactamente $\sqrt L\,U(i/(nL))$. Así (4) y la propiedad de Lipschitz de $F$ dan costo
$$
 C\sqrt L\,\rho^{\beta+8}\le C'\rho^{\beta+8-1/8}.
$$
La dilatación del browniano conserva la amplitud $\gamma$. Se acopla para cada $z$ independientemente de la losa que produce los $A_i$. Aunque los acoplamientos puedan ser distintos, la ley producto de los $A_i$ con el browniano de amplitud común es la misma para todo $z$. Hay por tanto una sola función $f$ en (5). No se necesita un suceso de éxito común para todos los equilibrios. El piso da integrabilidad inferior y el máximo afín a precio $p$, dividido por $B$, tiene primera norma acotada por [282, (4)]. La oscilación media del browniano en el intervalo finito y la recta de pendiente $-z$ dan integrabilidad superior. Con $1/n\le C\rho^{\beta+5}$ esto prueba (5).

## 4. Medida positiva, diferencias y secantes

Para $Z=\gamma\mathcal B$, la independencia de ambos semiejes da $\operatorname{Var}(N)=\gamma^2/(2L)$ y $\operatorname{Cov}(Z(u),N)=\gamma^2 u/(2L)$ también para $u<0$, por el signo de $-Z(-L)$ en $N$. El proceso $Z_0$ es independiente de $N$ por gaussianidad. La independencia respecto de la losa permite escribir $f(z)=\mathbb E\phi(z-N)$. El piso aporta una función afín constante y las entradas finitas tienen pendiente $-i/n$ de módulo $\le L$. Por tanto $\phi$ es convexa, de crecimiento a lo sumo lineal y segunda derivada distribucional positiva de masa $\le2L$. La convolución con la gaussiana de precisión $V=2L/\gamma^2\asymp L$ da la fórmula puntual de §4.

Para el núcleo $G_V$, el logaritmo del cociente es $V(zu-z^2/2)$. Su módulo en $|u|\le L$, $|z|\le4\rho$ es $\le C L^2\rho\le C'\rho^{1/2}$. La integral en $|u|>L$ cuesta $\le C L^{3/2}e^{-d L^3}$ para cada uno de los dos núcleos, usando $|u-z|\ge L/2$. La positividad da (6) con factor $a=f''(0)$ sin presuponerlo positivo.

Para $\rho/4\le b\le\rho$, [283, (2)] da $w_u(p)\ge C^{-1}w_H(p)(u/H)^\beta$ en $[Hb/2,Hb]$. Por integración,
$$
 \Delta_b Q=\frac{H}{w_H(p)}D_{Hb}(p)
    =\frac{1}{H b^2w_H(p)}\int_0^{Hb}w_u(p)\,du
    \ge d b^{\beta-1}\ge d'\rho^{\beta-1}.
$$
Las tres evaluaciones de $Q$ cuestan $\le4C\rho^{\beta+5}/b^2$ al reemplazar por $f$. La diferencia simétrica de $f$ promedia $f''$ contra $(b-|u|)_+/b^2$, de masa uno. El resto exponencial de (6) es menor que toda potencia fija de $\rho$. Resulta
$$
 |\Delta_b Q-a|\le C\rho^{1/2}a+C\rho^{\beta+3}.
$$
La última cantidad aditiva es $O(\rho^4\Delta_b Q)$ por el piso obtenido. Se deduce $a\ge d''\rho^{\beta-1}$, y después $\Delta_b Q/a=1+O(\rho^{1/2})$. El mismo $a$ sirve para $b=s/H$ con $h/2\le s\le h$. Al dividir por la relación en $h/H$ se cancela $H/w_H(p)$ y se puede tomar el logaritmo.

Para $\tau=\rho^{3/2}$ y $|z|\le2\rho$ se tiene $|z\pm\tau|\le 3\rho\le 1/4$ al fijar $\rho$ pequeño. La convexidad y diferenciabilidad de $Q$ encierran $Q'(z)$ entre las secantes de paso $\tau$. Usando (5) y (6) se obtiene
$$
 |Q'(z)-f'(z)|\le C\tau a+C\rho^{\beta+5}/\tau\le C'\tau a .
$$
En efecto el error aditivo dividido por $\tau a$ es $O(\rho^3)$. Aplicando también la cota en cero y usando $Q'(0)=0$ se obtiene $|Q'(z)-az|\le C\rho^{3/2}a$ por integración de (6). Ahora $a w_H(p)=H D_h(p)(1+O(\rho^{1/2}))$ y $H\rho\le2h$. En $|s|\le2h$ el error de reemplazar $z$ por $s/H$ y volver a $C_M$ queda acotado por
$$
 C\big(H\rho^{3/2}+|s|\rho^{1/2}\big)D_h(p)\le C' h\rho^{1/2}D_h(p).
$$
Esto confirma la escala absoluta de la primera comparación. No se divide por $s$ cerca de cero.

## 5. Elección efectiva y criterio condicional

El parámetro de [279] es $M_z=M/\sqrt{C_M(r_z)}$ y su precio físico es exactamente $M r_z$. La versión bilateral anclada en cero en $[-1,1]$ a tamaño entero $nL$ coincide con la de (4) tras multiplicar por $M_z/M$, por el signo del término $+r_z i$ en [282]. Se puede reducir el exponente de la tasa de [279] para absorber la potencia $1/8$ de $\epsilon_{M_z}$ y la comparación $M_z\asymp M$. La amplitud obtenida $C_M(r_z)^{-1/2}$ difiere de $\gamma=C_M(p)^{-1/2}$ a lo sumo en $CH^\alpha$ por [283] y el piso uniforme de velocidades. Usando un mismo browniano para comparar esas dos amplitudes se paga $CH^\alpha$ en distancia de primer orden.

La $\rho$ de §5 domina $h^{1/4}$ para todo $M$ suficientemente grande y $h$ suficientemente pequeño, pues su segundo sumando antes de tomar la raíz decrece más lentamente que toda potencia de $h$. Lo mismo da $h^{\alpha/2}\le C\rho^{\beta+8}$ y $h\le C\rho^{\beta+5}$. Por ello $H^\alpha$ y $1/n$ caben en sus respectivos presupuestos. Los otros dos errores del perfil se absorben por $d_6<d_5$ y $nL\ge1/h$. Las condiciones de pequeñez se alcanzan con umbrales separados de $h$ y $M$, sin restricción entre ellos. La subaditividad de la potencia $1/(2\beta+16)$ da $\rho^{1/2}\le E(M,h)$ con el $d$ indicado.

Para $K$ fijo se toma $J\ge0$ fijo con $2^{J+1}\ge K$. En los pasos $2^j h$ hasta $j=J$, $E(M,2^j h)\le C_K E(M,h)$ por la diferencia acotada de los logaritmos. Tras sumar las comparaciones logarítmicas, $D_{2^J h}/D_h=1+O_K(E(M,h))$. La estimación de velocidad a radio $2^Jh$ prueba la primera de (2) y su integral desde cero hasta $u$ la segunda, también para $u<0$. Esto vale para toda sucesión determinista con ambos límites y $p$ variable en el compacto.

Como comprobación de la frase final, supóngase el control de (4) en su norma y con una amplitud común en la caja, con error $\le C(\log(2+nL))^{-A}$ a los tamaños requeridos, uniforme en las escalas restantes. Basta $A>2(\beta+8)$. Se puede escoger $2<r<A/(\beta+8)$ y $\rho=(\log(2+1/h))^{-r}$. Entonces $\log(2+nL)\asymp\log(2+1/h)$ y se cumplen los costos de (4) y del redondeo. El error $\rho^{1/2}$ es sumable en radios diádicos. Esta es una implicación condicional. En (1) con la tasa efectivamente disponible, el segundo sumando permanece constante en esos radios para $M$ fijo. No se ha demostrado por esa suma ni la convergencia uniforme de las curvaturas a radio cero ni el equivalente $2/|p|^3$ en toda sucesión.
