# Revisión independiente de [231] · Dos pagos vecinos

**14 de diciembre de 2026. Dictamen favorable para (1)–(7) de [231](231_dos_contactos_vecinos.md), versión 8bfc356345854c63.** No encontré una brecha. La precisión incorporada en §4 respecto de la versión 2d62e589a923a624 asegura que los auxiliares nuevos sean independientes de toda la realización estacionaria original. Es la elección adecuada para separar el suceso del pasado de la pareja geométrica. El comparador usa en las columnas interiores los mismos relojes que la evolución original.

La estimación es para cada duración determinista $1\le u\le\ell$, con constantes uniformes. Los controles de trayectorias dentro de esa ventana sí son simultáneos en los instantes de pago. El muestreo es el ordinario bilateral, sin ponderación por masas o eventos.

## 1. Producto geométrico y representación

Los avances gratuitos en columnas hacia la derecha hacen que el valor en cada destino sea el máximo de los valores alcanzables hasta esa columna inclusive. En una marca de la columna $i$, se gana una unidad en $i$ y, por máximos sucesivos hacia la derecha, suben exactamente los valores de la meseta que comienza allí. Si el valor siguiente es estrictamente superior antes del empuje, una unidad basta a lo sumo para empatarlo por integralidad, y no se lo sube. El mismo razonamiento vale desde la fuente. La representación por caminos resulta al procesar toda la lista de marcas, permitiendo desplazamientos gratuitos antes y después de cada una. Esto también describe la inicialización de $F^I$ por las entradas de $I$, con envolvente de máximos a la derecha aunque los precios dados en $I$ no estén ordenados.

Para $d=-b$, numeremos los huecos $1,\ldots,d$ con fuente de índice $0$. Cada reloj interior $i$ añade una unidad al hueco $i$ y retira una del primer hueco positivo posterior, si existe. La fuente sólo efectúa la retirada. Dado el vector final $y$, se pueden enumerar todas las flechas entrantes por la coordenada $k$ de retirada. Para $k\le d$ el causante $i$ es el último positivo de $y$ antes de $k$, con valor auxiliar $0$ si no lo hay. El predecesor es $y+e_k-\mathbf1_{\{i>0\}}e_i$, entendiendo que para la fuente sólo se suma $e_k$. La masa relativa es $1$ si $i>0$ y $z$ si $i=0$. Multiplicando por la tasa del causante queda uno. Cada elección da una flecha admisible porque las coordenadas entre $i$ y $k$ son nulas. Para $k=d+1$ se omite $e_k$ y se usa el último positivo de todo $y$. La masa relativa por la tasa es $1/z$ incluso en $y=0$, donde se incluye la transición nula de la fuente. La suma entrante dividida por la masa de $y$ es $d+1/z$, que coincide con la tasa total de los relojes. Al mirar la cadena en marcas de esa tasa constante y mezclar por el número de marcas hasta el tiempo determinista, se conserva la ley producto.

Concuerda con [M, lema 5.2(a)](../notas/osbd_revised.md) y el comparador de [05, §4](05_conteo_interior.md). Basta el producto de los huecos en el instante cero tras una duración $T$. No se usa su independencia de la cuenta de la fuente ni de los demás sucesos de la losa.

## 2. Localización y control del peso en el fallo

Se usa $m_0=1$ y $A_0\le C_\nu$ por [227, (1)](227_bloque_corto_en_el_eje.md), cf15b28e0d68f1c8. En [226, (2)–(4)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, tomé $x=y=0$, $s=u$, $t=0$. El orden da $V_u=\{Z_0(0)>Z_0(u)\}$. Con $A=\ell/u$, $B=B_0 A^\alpha$, $D=B$, $K=B^4$, $T=\ell K$ y $W=2K^{2/3}$,
$$
       DW/K=2B^{-1/3},\qquad
       L=u/\ell+DW+K/\sqrt N\le C K .
$$
Basta $B_0\ge16^3$ y aumentarlo por constantes fijas. Se tiene $K\le B_0^4\ell^{4\alpha}$ y $2\ell\le T/10$. La ampliación al número fijo de destinos de la pendiente mayor es la del primer párrafo de [228, §2](228_momentos_relativos.md), e43b28b87d36042f, con $m=1$ y $C_0=2$. Allí se permite conservar el factor de presencia de los dos puntos de $V_u$ al exigir las localizaciones adicionales. Se usa esa ampliación con los parámetros actuales de [226]. El evento $U$ procede del intervalo determinista de masa en $-T$ y es medible por los gradientes de ese corte. Resultan
$$
       V_u\cap G\subset U,\qquad
       \Pr(U)\le C B^2/\sqrt N,\qquad
       \Pr(V_u\cap G^c)\le C_q B^{-q}/\sqrt N ,
$$
usando el orden $q+2$ para absorber $B^2$. El cálculo admite $K>N$.

Para $c'$ de la pendiente mayor se tiene $c'/c=1+O(N^{-1/2})$ por [218, (3)](218_transporte_en_la_escala_de_euler.md). Así los centros $j-c'(T+s)$ para $j=-2,-1,0$ y $s=0,u$, incluso ampliados en $K/8$, se encuentran en $[-3K,-K/3]$ para $N,B_0$ grandes. La extensión de estos dos tiempos a todos los intermedios es determinista. Si un origen ganador al tiempo anterior es estrictamente menor que uno al posterior hacia la misma columna, sus caminos se encuentran a más tardar al tiempo anterior. En ese instante el segundo está a lo sumo en la columna de destino y las diferencias de posiciones cambian a lo sumo una unidad por marca. Intercambiar prefijos en un estado común da ambos orígenes óptimos en ambas consultas, pues los prefijos maximizan con la misma entrada. Aplicando este hecho a los mínimos y después a los máximos se obtiene que ambos son no crecientes. Cada trayectoria hasta un instante intermedio puede prolongarse permaneciendo en el sitio, así que el cono de orígenes posibles hasta el tiempo final basta para todo el intervalo. Es finito casi seguramente. Se lee la junta después del cobro si ya se procesó la marca. Los límites izquierdos se obtienen con los estados anteriores, por finitud local.

Para (3) de [231], en la notación de [229, §§1–2](229_intervalos_temporales_cortos.md), 427fcfe431c6c163, sea $\rho=r+\delta$. Se tiene
$$
 R_0(u)\le R_0(2\ell)
       =R^\rho(0,2\ell)+2\ell(v(\rho)-1)-(P_0(0,2\ell]-2\ell).
$$
El primer término usa [228, (1)] con la misma ventana y el mismo $V_u$. El segundo es $O(M)$ por [208, (4)](208_forma_dual_y_curvatura_media.md) y la comparabilidad de las direcciones. Para el último pongo $X=|P_0(0,2\ell]-2\ell|/M$. La cola ordinaria es $\le C_a z^{-a}$ a cualquier orden fijo. Con $K$ constante grande, $D=1$, la última línea de [226, (2)] aplicada a ese ensayo de relojes futuros da
$$
       \Pr(V_u,\ X>z)
           \le C_a (z^{-a/2}+N^{-a})/\sqrt N,\qquad 1\le z\le N .
$$
La longitud $L$ está acotada en esta aplicación. Integrando contra $qz^{q-1}$ y usando la cola ordinaria para $z>N$ queda $O_q(N^{-1/2})$ si $a>4q+10$. Por debajo de uno basta [227, (2)]. Esto demuestra (3) para todo orden fijo, incluido $2p$, sin independencia entre $V_u$ y la cuenta de cero.

## 3. Comparación en la caja hasta tiempos variables

Se tiene $b=-\lceil4K\rceil-1<\min I\le\max I<-2$, $d=-b=O(K)$ y $\lambda=B^2/M\le B_0^2\ell^{2\alpha-1/2}\le1$ eventualmente, uniformemente en $u$. Verifiqué los tres componentes del evento $J$.

**Fuente.** Un camino puede permanecer en la fuente toda la duración y desplazarse gratis al destino en el corte final. Su premio es $\ge T+\lambda T/2$ salvo costo $C e^{-c\lambda^2T}=C e^{-c B^8}$. Por la cola geométrica, $\|Y\|_a\le C_a/\lambda$ para $a\ge1$. La máxima altura inicial interior tiene norma $\le C_a d/\lambda\le C_a M B^2$. Su probabilidad de superar $\lambda T/8=M B^6/8$ es $\le C_a B^{-4a}$. Los caminos que no parten de la fuente no pueden volver a ella. Su premio sin entrada se acota simultáneamente por el libre en las $d$ columnas interiores, de ley de la mayor longitud de palabra débilmente creciente. En [113, (1)](113_colas_de_charlier_por_el_semigrupo.md), 46a233703d175e83, es admisible $T\ge d$. El centro $T+2\sqrt{Td}$ tiene exceso $O(MB^4)$ y la escala es $\sqrt T\,d^{-1/6}\le M B^2$. Por tanto el nivel $T+\lambda T/4$ supera al centro en al menos $c B^4$ escalas, incluso contando la diferencia de uno al pasar de la primera partícula a la longitud. En el acierto todo camino interior tiene valor $\le T+3\lambda T/8$, estrictamente por debajo del candidato de fuente. Quedan cubiertos los tres destinos con la misma prueba.

**Libre y semilla.** Para $l=\log^2(2+\ell)$ hay un número polinómico en $\ell$ de celdas de longitud $l$ en las columnas de la caja hasta $u$. En las completas, la falta de marca y el exceso de $3l$ cuestan $\le C e^{-c l}$, y en la última parcial sirve el mismo techo por dominación. La unión es menor que toda potencia prescrita de $\ell^{-1}$ y por tanto $\le C_q B^{-q}$. Cualquier intervalo de longitud $3l$ contiene una celda completa en su interior y en uno de longitud $h$ entran a lo sumo $C(h+l)$ marcas por columna.

Para $i\in I$ y un destino $j$ sean $n=j-i+1\le3K+1$ y $h=T+s$. Un camino libre reparte el tiempo entre las columnas en orden débil. Se pueden incluir tramos vacíos y asignar las marcas de las juntas al tramo que las cobró. Mezclar los cortes con los de la partición uniforme en proporción $3ln/h=O(l/\ell)<1$ mueve cada corte en $\le3ln$ y deja todos los tramos de longitud al menos $3l$. En cada columna sólo se pierden cobros a distancia $\le3ln$ de los dos cortes originales, contando los que se descarten en las nuevas juntas. La pérdida es $\le C ln$ por columna y $\le C l n^2$ en total. Al cobrar las marcas estrictamente interiores, cada columna tiene al menos una y la primera de cada columna posterior permite el avance exigido por [59, §2](59_transferencia_osbd.md). Esto incluye el caso de una marca en el tiempo final, que se puede desechar en la minoración. La cota opuesta resulta de permitir el avance libre. El argumento funciona en una misma malla para todas las puntas temporales, incluso elegidas con los relojes.

Por localización en $G$, al maximizar con los precios originales en $I$ se conservan los valores de OSBD. La comparación anterior vale a precios arbitrarios por ser uniforme entre puntas. Da exactamente $F_j^I(s)-E\le h_j^\rho(s)\le F_j^I(s)$ con $E=C K^2 l$ para todos los tiempos indicados. El acierto de comparación de semillas sólo depende de los relojes. Las alturas de entrada de $F^I$ pueden depender de las anclas posteriores porque en este paso las dos evoluciones se comparan trayectoria a trayectoria y nunca se condiciona en esas alturas.

**Incrementos.** La norma de orden $a>1$ del máximo absoluto de un Poisson compensado en $[0,u]$ es $\le C_a\sqrt u$ por Doob y $u\ge1$. La unión sobre $O(B^4)$ columnas se absorbe tomando $a>q+4$. A tiempo cero cada prefijo de un competidor de $F_j^I(s)$ vale a lo sumo $F_j^I(0)$ por la libertad de avance. Cada permanencia posterior de duración $h'$ aporta a lo sumo $h'+2B\sqrt u+2$ por diferencia de cuentas. Hay $O(K)$ permanencias y sus duraciones suman $s$. De aquí sale el techo de (5) con un único $E$. El piso se obtiene cobrando en la propia columna todas sus marcas desde cero. Además
$$
  E+C K B\sqrt u
     \le C B^8\log^2(2+\ell)+C B^5\sqrt u
     \le C_\alpha B^9\sqrt u
$$
por $\log^2(2+\ell)\le C_\alpha\ell^\alpha\le C_\alpha A^\alpha\sqrt u$. Se conservan los límites a izquierda. Así $\Pr(J^c)\le C_q B^{-q}$ a todo orden fijo y el control de (5) es simultáneo en $s$ para cada ventana determinista.

## 4. Sentido del intercambio y dos huecos

Fijemos $i=-1$ o $0$. En el acierto de fuente, un ganador de $F_i(0)$ parte de $b$ y uno de $F^I_{i-1}(0)$ parte de $k\in I$ con $b<k\le i-1$. Se pueden representar los caminos en capas antes y después de cada marca de la caja, permitiendo en cada capa movimientos de una columna a la derecha sin premio. Los extremos están cruzados y las cadenas tienen un vértice común en columna $\ge k$. En esa representación los cobros están en los pasos de tiempo y el intercambio de sufijos en el vértice conserva su suma, incluso si una marca la cobran ambas cadenas. A partir de ese vértice los dos modelos usan idénticos relojes y el sufijo del primer camino ya no puede visitar $b$. Por tanto
$$
         F_i(0)+F^I_{i-1}(0)\le F_{i-1}(0)+F^I_i(0).
$$
Es el signo de (6). Permite deducir pequeños huecos de la fuente a partir de pequeños incrementos del libre con precios originales.

En $V_u$ hubo al menos una marca en cero con gradiente previo de la pendiente mayor positivo, ya que la caída de $Z_0$ es la diferencia de las partes positivas de los gradientes en el orden mayor menos menor. En $R_{-1}(u)>0$ hubo una marca con el mismo requisito en $-1$. Para cada índice $i$ llamemos $s_i$ a cualquiera de esas horas. Si $\Delta_j(s)=h_j^\rho(s)-h_j^\rho(0)-s$, la positividad previa implica
$$
    h_i^\rho(0)-h_{i-1}^\rho(0)
       <\Delta_{i-1}(s_i-)-\Delta_i(s_i-)\le 2C_\alpha B^9\sqrt u .
$$
Por (4), el incremento de $F^I$ en las mismas columnas excede al de $h^\rho$ a lo sumo en $E$. De (6) se sigue que los dos huecos de $F$ están en $[0,v_*]$ con $v_*=C'_\alpha B^9\sqrt u$. No se comparan los dos tiempos entre sí. Además $R_0(u)\le C''_\alpha B^9\sqrt u$ por (5) y la tercera prueba de $J$.

Para cada hueco $Y$, $\Pr(Y\le v_*)=1-z^{\lfloor v_*\rfloor+1}\le(1+v_*)\lambda$. Por el producto al tiempo determinista cero, el evento $H_*$ de los dos huecos en ese intervalo tiene probabilidad
$$
       \Pr(H_*)\le C_\alpha B^{18}u\lambda^2=C_\alpha B^{22}/A .
$$
La cota sigue siendo válida si el miembro derecho supera uno.

## 5. Conservación del factor raro

En la versión actual, fuente y huecos iniciales se eligen independientes de toda la realización original. Los relojes interiores desde $-T$ son independientes del pasado estacionario en ese corte. Tanto $H_*$ como $J$ se leen en esos relojes y en los auxiliares. Así $U$ es independiente de la pareja de sucesos, aunque $H_*$ y $J$ puedan depender entre sí. El acierto $G$ puede depender del pasado y del futuro. En $G\cap J$ se usa la inclusión del suceso de dos pagos en $U\cap H_*$ y se retiran todas las otras restricciones antes de multiplicar. El costo con peso es
$$
        C_{\alpha,p}B^{9p}\Pr(U)\Pr(H_*)
          \le C_{\alpha,p,\nu}\frac{B^{24+9p}}{A\sqrt N}.
$$
Para el fallo se tiene
$$
 \Pr(V_u\cap(G^c\cup J^c))
     \le \Pr(V_u\cap G^c)+\Pr(U)\Pr(J^c)
     \le C_q B^{-q}/\sqrt N ,
$$
aumentando el orden en la cota de $J^c$. Como $1+R_0/\sqrt u\le\sqrt A(1+R_0/M)$, Cauchy–Schwarz con (3) a orden $2p$ cuesta $C_q A^{p/2} B^{-q/2}/\sqrt N$. Es esencial mantener el indicador de $V_u$ en ambos factores de Cauchy–Schwarz. Se elige $0<\alpha<\min(1/100,\epsilon/(24+9p))$ y después $q>(p+2-2\epsilon)/\alpha$. Los dos términos son entonces $\le C_{p,\epsilon,\nu}A^{-1+\epsilon}/\sqrt N$, también en los extremos $u=1,\ell$.

Como comprobación finita adicional enumeré los predecesores de 363 vectores de huecos en dimensiones uno a cinco, entradas finales de cero a dos, con $z=2/3$. Verifiqué el balance exacto. Para cinco columnas enumeré las palabras de hasta seis marcas y comprobé 78 124 comparaciones de los incrementos de semilla libre desde el origen izquierdo frente a otros dos orígenes interiores, con el signo de (6). El balance y el intercambio de arriba justifican la generalidad en tamaño.

El resultado controla también la cantidad de marcas de transferencia porque en cada una hay al menos una unidad de exceso. Por [229, (1)] el costo condicionado sólo en presencia de una transferencia en la ventana es $O((u/\ell)^{1/2-\epsilon})$ con el mismo peso. Es una observación en la ley ordinaria condicionada en presencia. La prueba no da independencia de los dos pagos ni una ley geométrica para los gradientes de OSBD.
