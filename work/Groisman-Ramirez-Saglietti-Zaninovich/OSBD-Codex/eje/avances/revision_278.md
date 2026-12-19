# Revisión independiente de [278] · Corriente temporal

**15 de diciembre de 2026. Dictamen favorable.** Verifiqué [278](278_corriente_browniana_en_toda_duracion_divergente.md), SHA-256 abreviado 5fa9c61ca189ef26. Se sostienen (1) para todo $p\ge2$, (2) para $T\ge1$ real y las comparaciones (4)–(5) con el vector adicional de §3. No encontré una implicación inválida. El límite browniano resulta al divergir $M$ y $T$ a cualquier ritmo relativo. Las constantes son comunes para filas y orígenes temporales deterministas. El acoplamiento de (2) es en ley para la corriente de una fila.

## 1. Entradas y versiones

* Usé [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 8cf7e13da53c7a22, [276, §§1–3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f, y [277, §§1–4](277_capas_enteras_para_una_lista_espaciotemporal.md), 7a8765dc3f5fc850, con los dictámenes de [275](revision_275.md), [276](revision_276.md) y [277](revision_277.md). En [275] el cambio posterior al dictamen explicita los eventos buenos de §6. La orientación es la de la punta tardía $a=(x,t)$ y la anterior $b=(x,0)$. La extensión de (4) usa que cada otra lectura está a la derecha de $x$ o en $x$, y no es posterior al corte de prueba.
* [269, (2)–(3)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, da la cola uniforme de $f=1+\eta^+$, $\|f\|_p\le Cp$, la integrabilidad de las diferencias espaciales finitas y los momentos temporales crudos. [208, (4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, da $j=v(r(c))=1+O(M^{-1})$.
* Cotejé en sólo lectura [09, (Datos-arista), (Área) y (Niveles-peso)](../../avances/auditoria_kpz/prueba/09_intercambio.md), e22f03afb8a2c047, y [16, (Dos-pesos)](../../avances/auditoria_kpz/prueba/16_difusivo.md), 035086319a91b677, con las revisiones [diádica](../../avances/auditoria_kpz/lecturas/diadica.md), 7e6344a04a5c7e4e, y [flujo, §2](../../avances/auditoria_kpz/lecturas/flujo.md), 9e7821466d55b431. La interpolación de [03, orden convexo](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad, sirve de antecedente. En [278] se recalculan las constantes de orden creciente y la variación del test general en la recta. No se extrapola el $C_p$ de 16. Tampoco se necesita (VarianzaLibre) de [276, §4].

## 2. Recorte, dos pesos y momentos

Para $p$ par la función $\psi(y)=(y+1)^p-y^p$ tiene $|\psi'(y)|\le p(p-1)(|y|+1)^{p-2}$. Su recorte en valores es acotado y Lipschitz. El argumento de [277] primero se aplica a este test con $R,p,t,M$ fijos. Hace falta la variación por capas de [277, (3)] además de su cota global (1). Al comparar una capa de cada recorrido, la coordenada $a$ es idéntica y la suma de discrepancias en $b$ es $D_{ab}$. Como las alturas se desplazan en $[0,m_i]$ y $m_i\ge2$, se admite $|Y_t|+3m_i$ en toda la comparación, incluido el paso unitario. El recorte es una contracción. En $(0,t)$ la única otra lectura está retirada, luego la variación se anula.

Al pasar cero cambia la coordenada $b$ en $(f_b-w)^+$ en cada capa pertinente, con suma $\le f_b^2$, y la respuesta en $a$ también está acotada por $f_b$. Así vale el mayorante de borde. Se puede tomar primero el límite remoto con $R$ fijo y después quitar el recorte en los dos términos de los extremos, dominados usando $p f_a(|Y_t|+f_a+1)^{p-1}$ y $jp(|Y_t|+1)^{p-1}$. La dependencia en $p$ de estos dominadores sólo se usa a orden fijo para justificar el límite.

La medida $\nu$ integra en el fondo sin las marcas de prueba, antes de cero. Allí $K_i\le k_i$ por inclusión de conos. Se absorbe $f_i^2$ en la mitad del peso exponencial de [275, (2)] sobre $X_a>0,d'_b>d'_a$. Esto da la primera desigualdad de (3). Para la segunda, la suma izquierda $D_{ab}$ está dominada por el área $I_{ab}$. En $B_i\le l$ se cumplen los dos recortes $m_i,K_i\le l$. A horizonte finito se ancla antes de todas las unidades a contraer. La contracción conserva el estado en el corte y ambos destinos son posteriores. La doble inserción altera $Y_t$ a $Y'_t$ con $|Y'_t-Y_t|\le 2l$. Por tanto, **antes de quitar los recortes**, el peso se mayora por $(|Y'_t|+5l)^p$. A orden $p+2$ en 09 se pagan la densidad y el hueco $\mathrm e(l+1)$, el factor $l$ de $I_{ab}\le l X_a$ y los $2l+1$ niveles en la realización de llegada. El peso de llegada es común a todos los pares y su esperanza es ordinaria. El paso a todas las edades se hace por monotonía. No se usa independencia entre $Y_t$ y el contacto.

Para $x=\|Y_t\|_p$ y $p>2$, Hölder en la clase $B_i=l$ da
$$
 C e^{-2d_1l/p}l^{3(1-2/p)}(x+5l)^{p-2}.
$$
Si $x\ge5pl$ la última potencia es $\le\mathrm e\,x^{p-2}$. De lo contrario es $\le(10pl)^{p-2}$. Se usa
$$
 \sup_{l>0}l^{p-2}e^{-d_1l/p}
       =\left(\frac{p(p-2)}{\mathrm e d_1}\right)^{p-2},
 \qquad \sum_{l\ge1}l^3 e^{-d_1l/p}\le Cp^4 .
$$
Para $p=2$ basta la masa. En el borde se obtiene $Cp^2(x+Cp)^{p-2}$ antes del factor exterior $p^2$, y la misma separación en $x$ a escala $Cp^2$ lo cubre. En particular no aparece un factor exponencial en $p$ multiplicando a $x^{p-2}$.

La suma telescópica del test sin recorte da $(Y_t+f_a)^p-Y_t^p$. La compensación a tasa uno resta $pj\mathbb E Y_t^{p-1}$ por la deriva, y el término medio de [277] aporta $j\mathbb E\psi(Y_t)$. El resto unitario queda dominado por $jp^2(x+1)^{p-2}$ en esperanza. Así se obtiene el factor $Cp^6$ de §2. Poniendo $R_p=C_1p^3$,
$$
 \frac{d}{dt}(m_p+R_p^p)^{2/p}
 \le Cp^5\frac{m_p^{1-2/p}+R_p^{p-2}}{(m_p+R_p^p)^{1-2/p}}
 \le C'p^5
$$
casi en todas partes. La compensación integrada vale por los momentos crudos a horizonte finito. Con $m_p(0)=0$ resulta $\|Y_t\|_p\le(R_p^2+C'p^5t)^{1/2}$. El redondeo al par superior conserva (1) y el umbral de $M$ es independiente del orden.

## 3. Sustitución y datos anteriores

Para una partición determinista y $t_{i-1}<u<t_i$, se mantiene fijo el centro de **cada intervalo completo** y se promedia el futuro de Poisson independiente. La única duración que varía es $t_i-u$. Si $\Delta_i$ es la diferencia hacia delante de paso $1/D$ en la coordenada $i$, se obtiene $\partial_u F_u=-j\Delta_i F_u$. El salto real sólo afecta el incremento en curso, por $f_a/D$. Su compensador tiene tasa uno y se escribe como suma de $f_a$ diferencias $\Delta_i F_u$, desde el extremo izquierdo. Esto produce la diferencia con signo dentro de [277, (1)] con $\phi=\Delta_i F_u\circ w$. Basta su cota absoluta, sin exigir convexidad. No hay término adicional de deriva en esta parametrización.

La función de las alturas es invariante por traslación común. En cualquier dirección de argumento, una derivada de $\Delta_i F_u$ cuesta a lo sumo $H_2/D$. Cada incremento aporta a lo sumo $2/D$ a la suma de módulos de coeficientes de las alturas anteriores. Con $W$ el mismo conteo por diferencia da $\sum_b L_b\le2(m+l)H_2/D^2$, incluyendo las $l$ apariciones de $h_x(0)$ y agrupando lecturas repetidas. Todas preceden a $u$ y tienen fila $\ge x$. Se aplica [277] en la ley conjunta ordinaria. Condicionar allí en $W$ carecería de justificación. Los datos anteriores son observables del pasado del salto real. Su primera norma es finita para cada lista por [269]. El crecimiento lineal y las derivadas acotadas permiten compensar e integrar. En los cortes las dos definiciones coinciden en el límite por ausencia de anillos fijos. Las longitudes suman $T$, de modo que la única pérdida en dimensión es la anunciada en (4).

En (5) sí se puede fijar $W$ porque tanto el Poisson sustituto como el browniano se toman independientes de ese vector. El generador centrado del Poisson menos el gaussiano es
$$
 j\left(\Delta_i-D^{-1}\partial_i-(2D^2)^{-1}\partial_i^2\right).
$$
Su aplicación al test promediado cuesta $\le jH_3/(6D^3)$ por unidad de tiempo. Sólo se requieren terceras derivadas puras en los incrementos. No se introduce otro factor $m$. Con el vector adicional se entiende $F(U^{\rm P},W)$ y $F(U^{\rm G},W)$ en (5).

## 4. De incrementos a caminos

Con $D=\sqrt T$, reconstruir la poligonal de sumas parciales transforma un test 1-Lipschitz en norma uniforme en una función 1-Lipschitz en cada coordenada de incremento. Al añadir ruido gaussiano, el máximo de las sumas parciales tiene primera norma $\le 2\sigma\sqrt m$. Las derivadas débiles de primer orden del test por coordenada son acotadas por uno. Aplicando una o dos derivadas al núcleo producto para las restantes, las normas uno cuestan $C/\sigma$ y $C/\sigma^2$ sin dimensión adicional. Así valen (6) y la comparación con $\sqrt j B$ por escalamiento browniano desde la partición física. Sustituir $\sqrt j$ por uno cuesta $O(M^{-1})$.

La estacionariedad de incrementos de $Y$ y (1) a orden cuatro dan la cota de raíz para $\bar Y$. En una distancia $d<1$ se suman a lo sumo dos porciones con norma total $\le Cd$. Para $d\ge1$ se toman los extremos y el tramo entero. Tras normalizar, en cada celda de longitud $1/m$ el máximo de incrementos vecinos del nivel diádico $k$ cuesta en cuarta norma $C m^{-1/2}2^{-k/4}$. La suma converge y la continuidad permite pasar a todos los puntos. El máximo sobre las $m$ celdas cuesta $Cm^{-1/4}$. Esto sirve también para $B$ y no necesita independencia de las celdas.

La diferencia entre corriente real e interpolada en cada unidad se domina por el aumento sin centrar, pues la deriva es lineal y la altura es no decreciente. Hasta $\lceil T\rceil$ el máximo normalizado cuesta $CT^{-1/4}$ usando la cuarta norma. Esto cubre la última unidad incompleta y los nodos no enteros del test, pues interpolar los valores nodales no amplía el error máximo. Para $\delta\le1$ los tres términos de (6) son de órdenes $\delta^{1/8},\delta^{1/8},\delta^{1/4}$ respectivamente al sustituir los parámetros elegidos. Se tiene $m^{-1/4}\le\delta^{1/8}$, $T^{-1/4}\le\delta^{1/2}$ y $M^{-1}\le C\epsilon_M^{1/8}$. Para $\delta>1$ basta el mismo encadenamiento con una sola celda y el valor inicial cero.

La dualidad y el acoplamiento óptimo se usan en $C([0,1])$ con primeros momentos finitos. Se puede muestrear la segunda componente por su núcleo condicional dado $Z_T$ en el espacio original ampliado, preservando la ley del ambiente. El supremo frente a la trayectoria sin interpolar es medible por la continuidad por la derecha, usando tiempos racionales y el extremo uno. La cota de la última interpolación completa la transferencia sin necesitar separabilidad de las trayectorias con saltos en norma uniforme.

**Alcance que conviene conservar.** (4)–(5) comparan leyes conjuntas en tests suaves con lecturas previas deterministas. La prueba de (2) omite esas lecturas. El browniano del acoplamiento de caminos no queda declarado independiente del pasado original ni identificado con una aproximación del reloj de la fila. Tampoco se afirma una simultaneidad de acoplamientos en todas las duraciones. Ninguna de estas precisiones requiere alterar el resultado escrito.
