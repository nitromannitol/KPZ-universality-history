# Segunda lectura de N192 · Tres filas y localización del contacto

15 de diciembre de 2026, America/Santiago. Numeración de líneas y versiones al final. 01–51 remiten a los archivos de `prueba/`. Es una revisión matemática interna independiente.

**Dictamen.** Verifico (Antes), (Tres-filas) y (Zona-potencia) de [N192](../alternativas/tres_filas.md), L5–136, con el sorteo de L75 independiente también de los auxiliares conservados. Para esas conclusiones sólo uso lemas de 01–34, sin (CU), (IB), presión ni resultados posteriores. El §5 registra consecuencias y el §6 comprueba el alcance para los pasos posteriores. El §6 es una propuesta de sustitución, separada de la prueba de N192. Hay que cambiar la ventana en 44 L45,68,121. Una mera invocación del nuevo cambio de ley en esas líneas no alcanza.

## 1. Qué se integra

Fijo un compacto interior de precios y sus ampliaciones, $r=-G'(c)$, $0<c=v'(r)<1$, $j=v(r)>1$ y $n\ge1$. La uniformidad vale para cualquier sucesión determinista de esos precios y distancias. No exijo nulos comunes para un continuo de pendientes. El equilibrio tiene gradientes enteros $\eta_i=h_{i-1}-h_i$, actividad $f_i=1+\eta_i^+$, entrada independiente de todos los relojes futuros y versión causal bilateral por 03 L5–28,62–69. Equivalentemente, en un corte racional, dos entradas independientes propagadas por el mismo último segmento de relojes permiten acotar la esperanza de la varianza condicional de cada indicador de gradiente por la probabilidad de discrepancia de 10 L63–76. Por convergencia de martingalas el gradiente es función de los relojes anteriores. Basta usar cortes racionales, filas enteras y evolución en conos finitos. En una comparación se toma ancla común anterior a toda modificación.

Escribo $d\lambda=du\,\#(di)\,d\mathbb P$ para $u<0$, donde $\mathbb P$ es la ley ordinaria sin inserciones. Con $m_i=f_i+f_{i+1}$, las inserciones de cálculo en 09 L19–33,53–58 determinan el peso
$$
 I=\int_0^{(d_n-d_0)^+}\min(X_0,X_n+z)\,dz\le f_i^2\le m_i^2,
 \qquad I>0\iff X_0>0,\ d_n>d_0 .
$$
Por 17 L3–18,100–106, $d\nu_n=I\,d\lambda/M_n$, $1/2\le j/2\le M_n\le C$. Los auxiliares se agregan por producto tanto en $\lambda$ como en $\nu_n$. Los premios de composición siempre son $H$, con $-\infty$ sin acceso. Poner el piso de $H^+$ en una opción inaccesible alteraría la prueba.

Por 33 L48–50,68–79 y 34 L15–19 hay una separación ordinaria única $(b,s)$, con $b$ la fila inferior y $s$ una marca de $b+1$. En efecto, por extensión de máximos y mínimo puntual, la elección inferior desde el perfil de cualquier corte coincide con el sufijo de la elección desde un corte previo. Dos elegidos que se tocan comparten su prefijo. La probabilidad de no haber coincidido a edad $T\ge1$ es $\le C\min(1,n/R_T)$, que tiende a cero a $n$ fijo. Al recorrer hacia adelante desde un encuentro sólo hay finitas marcas relevantes hasta el presente. La última cara común precede al salto de la rama superior.

## 2. El incremento bajo área, L28–59

Pongo $a=i+1$, $b_z=h_z(u-)$, $b'_i=1+\max(b_i,b_{i-1})$, $b'_a=1+\max(b_a,b_i)$. Denoto por $P_z,Q_z$ los premios futuros desde $z$ hacia $0,n$. Si $I>0$, entonces $b'_i+P_i=H_0>h_0^a$ y $1+b'_i+Q_a=H_n+d_n>H_n$, donde $H_y=h_y^i\vee h_y^a$. De aquí $P_i,Q_a$ son finitos,
$$
 (1+P_a-P_i)^+=d_0<d_n\le(1+Q_a-Q_i)^+ .
$$
Si ambos accesos cruzados existen, esto implica $P_i+Q_a>P_a+Q_i$. La desigualdad estricta es automática si falta alguno. Las alturas ordinarias $F,G$ en los destinos cumplen $F-P_i<b'_i$ y $G-Q_a<1+b'_i$, por tanto $G-Q_a\le b'_i$ por integralidad de diferencias. Esto da exactamente $J_i$ y $D_i\le f_i$ de 15 L3–19,179–186, en el ambiente de partida.

Por (Contacto) en 15 L171–186, $\nu_n(m_i>l)\le C e^{-dl}$ absorbiendo $m_i^2$. Para $m_i\le l$ uso primero $-N\le u<0$, con $N$ fijo. Si $E_{i,u}$ sólo mira relojes de las últimas $U\ge1$ unidades anteriores a $u$ y a punto fijo cuesta $\le p$, la misma cota rige dados los relojes posteriores a $u$ y la historia hasta $u-U$. Es justamente el condicionamiento previo de (Consulta), 14 L7–30. Con $B=100$, (Aristas) en 15 L13–19,165–169 y $I/M_n\le2l^2$, al retirar $N$ por monotonía obtengo
$$
 \nu_n(m_i\le l,E_{i,u})\le C l^2\sqrt p\,
       \exp\{(\log(2+l))^{100}+C(\log(2+U))^{100}\}.
 \tag{1}
$$
El cálculo es integrado. Condicionar los relojes en la presencia de la arista y usar allí el costo ordinario de $E_{i,u}$ carecería de fundamento.

Por 01 L7–22, a punto determinista el máximo de cobros hacia $i$ en esas $l$ unidades supera $C_1l$ con probabilidad $\le C e^{-d l}$ para $C_1>2\mathrm e$ entero. Aplicar (1) con $U=l$ preserva ese tipo de error. Cada avance cobra una marca. Por ello
$$
 b_i-h_i(u-l)\le C_1l+\max_{0\le k\le C_1l}(h_{i-k}(u-l)-h_i(u-l)).
$$
Para $k\ge1$ se traslada la fila cero de 07 L46–65 a $i-k$, al tiempo $u-l$. Se requiere el lado superior del encaje. Tomo $\delta$ pequeño **fijo** en las ampliaciones compactas, $z=(v')^{-1}(c+\delta)$, $P$ de 07 L49 y $T=C_2l$ con $C_2\ge\max(P,10C_1/\delta,1)$. El precio $z$ queda acotado por 06 L198–204. La diferencia de rectas vale $zk$ más la diferencia de dos máximos afines trasladados de igual media. Por 01 L93–99, aplicado con umbral $l/[2(1+|z|)]$, el exceso sobre $zk+l$ cuesta $C(1+T)e^{-d_K l^2/T}\le C'e^{-d'l}$. Para (1) basta $U=l+T$.

El encaje puede fallar. Por 07 L59–78 cada excepción está cubierta salvo nulo por ensayos de relojes, con $x=T_q/T=P^{(3/2)^q-1}$, costo ordinario $\le C e^{-d P^{-7/12}T x^{5/12}}$ y duración de consulta $U_q=l+T P^{1/2}x^{3/2}$. La primera desigualdad de 07 L61 es esencial para esta cuenta. En la raíz del costo subsiste un múltiplo fijo de $T x^{5/12}$ en el exponente negativo. Para absorber la pérdida de (1) basta
$$
 \sup_{x\ge1}\frac{(1+\log T+\log x)^{100}}{T x^{5/12}}
 \le \frac{C}{T}\left((1+\log T)^{100}+\sup_{y\ge0}y^{100}e^{-5y/12}\right)\longrightarrow0 .
$$
Como $x\ge P^{q/2}$ se suma en $q$ a costo $Ce^{-d' l}$ y se absorben las $O(l)$ filas. Los nulos para cada consulta determinista siguen siendo nulos por Tonelli y $\nu_n\ll\lambda$. Finalmente $b'_i-b_i=f_i\le l$. Esto verifica (Antes), p. ej. con $C_0>C_1(1+\sup |z|)+2$, aumentando las constantes para $l$ acotado.

También se puede añadir a (Antes) la condición
$$
 \sum_{z=i}^{i+2} N_z(u-l,u)\le C_4 l \tag{2}
$$
en el **original**, con el mismo tipo de error. A punto fijo se usa una Poisson de media $3l$, $C_4>3$ y (1). Será útil al comparar pruebas interiores.

## 3. La tabla y el regreso a la ley ordinaria, L64–121

En $I>0$ se tiene $1+b'_i>b'_a$ porque $d_n>0$ y $H_n\ge b'_a+Q_a$. Así $b'_i>\max(b_a,b_{i-1})$. La cota $0\le d_0<d_n\le f_i$ permite requerir exactamente $d_0$ marcas en el último tercio, incluso ninguna. Dado todo el original con sus auxiliares, la probabilidad de los nueve conteos de la tabla de N192 L77–81 es
$$
 e^{-3l}\frac{(l/3)^{K+1+d_0}}{K!\,d_0!}\ge e^{-C_3l},\qquad K=\lceil C_0l\rceil .
$$
En efecto $K/l\le C_0+1$ y $d_0!\le l^{d_0}$. No se condiciona en un orden adicional dentro de un tercio.

La fila $i-1$ conserva su historia. El nivel $B$ de $i$ tras el primer tercio es $\ge h_i(u-l)+K\ge b'_i$. Al sonar la única marca de $a$ la altura previa de esa fila es $\le b_a<B$. Se elige $i$ estrictamente. Después las $d_0$ marcas de $i$ leen la propia fila porque $h_{i-1}(t)\le b_{i-1}<B$ hasta $u$. En $u$ quedan $B+d_0$ y $1+B$. La fila congelada $i+2$ está a lo sumo a su nivel previo en cada corte del intervalo. La comparación se propaga fila a fila hacia la derecha por monotonía. Más a la izquierda nada se ha movido.

Con $\Delta=B-b'_i\ge0$, las opciones en $u$ quedan acotadas así.

| Destino | Por $i$ | Por $a$ | Por el resto |
|---|---|---|---|
| $0$ | $H_0+d_0+\Delta$ | $\le H_0+d_0+\Delta$ | $\le h_0^a<H_0$ |
| $n$ | $\le H_n+d_0+\Delta$ | $H_n+d_n+\Delta$ | $\le H_n$ |

Si $d_0>0$ hay empate en la primera fila de la tabla. Es indispensable elegir el menor ganador. La prueba admite $P_a=-\infty$ o $Q_i=-\infty$. Los elegidos de llegada, distintos en el corte, no pueden reencontrarse después. Al retroceder hasta la única marca de $a$ ambos quedan en $i$ en su cara anterior, de donde $b=i$ y $l/3<u-s<2l/3$.

Sea $K_{i,u}$ el núcleo que reemplaza el rectángulo por Poisson fresco, **sin imponer** la tabla. Para $(i,u)$ determinista conserva $\mathbb P$ con todos los auxiliares, pues la ley de los relojes es producto dentro y fuera y los auxiliares se conservan independientemente de los nuevos relojes. Por causalidad la misma entrada al tiempo $u-l$ y la evolución con el reemplazo realizan el perfil de llegada. Se puede anclar antes de $-N-l$ y retirar $N$ al final. Supongo que, en la parte buena de $E\cap\{I>0\}$, el éxito de la tabla produce casi seguramente un mismo evento ordinario $A$ para todos los puntos, sin acceso al argumento original. Entonces en esa parte
$$
 K_{i,u}(\omega,A\cap\{b=i,\ u-l<s<u\})\ge e^{-C_3l}.
$$
Multiplico por $I/M_n$, acoto por $2l^2$ donde corresponde y quito las restricciones de partida sólo en el mayorante. La marginal ordinaria y Tonelli dan, si $E\subset\{-u<t\}$ con $t\le\infty$,
$$
 \nu_n(E)\le C e^{-dl}
   +2l^2 e^{C_3l}\,\mathbb E\left[\mathbf1_A
       \left|(s,s+l)\cap(-t,0)\right|\right]
 \le C e^{-dl}+2 l^2 e^{C_3l}\min(t,l)\mathbb P(A).
 \tag{3}
$$
La fila no se suma dos veces porque la separación es única. (3) sigue valiendo si la implicación a $A$ se pide sólo con (2). No se ha asignado la ley ordinaria a la imagen condicionada en éxito. Si el sorteo se reutilizara como auxiliar, la invariancia conjunta fallaría. Por ejemplo un auxiliar con la diferencia exacta entre dos épocas sorteadas de la fila $i$ permitiría detectar un par de marcas separado por esa distancia, evento nulo para un auxiliar independiente en la ley ordinaria.

## 4. Los bordes de la zona, L126–136

Usando 22 L29–52 se tiene $R_{T_n}\asymp n$, $dT_n^{2\theta}\le n\le CT_n^{2\Theta}$ con $0<\theta<1/3<\Theta<1/2$, incluidos los $n$ acotados con $T_n=1$. No uso una potencia exacta para el reloj. Para $L$ grande sean $t=T_n/L$ y $l=\lfloor a_0\log L\rfloor\ge2$. En cada caso el suceso ordinario depende sólo de la llegada y de parámetros deterministas.

1. Si $-u>LT_n$, la separación de llegada es más antigua que $LT_n$. A esa edad los orígenes difieren. Por 33 L68–79 se paga $C n/R_{LT_n}\le C L^{-2\theta}$.
2. Si $-u\le LT_n$ y $|i-cu|>Ln$, entonces $-s<2LT_n$ y $|b-cs|>Ln/2$ por $cl\le l=o(L)$. El elegido hacia cero estaba en $b$ a la fecha $s$. Para su excursión completa en $2LT_n$ el umbral dividido por $R_{2LT_n}$ es $\ge d L^{1-2\Theta}$. Por 22 L52 se paga $C_pL^{-p}$ para cualquier $p$ fijo. No se hace una consulta puntual en el tiempo aleatorio $s$.
3. Si $-u<t$ y $t\ge l$, entonces $-s<2t$. A edad $2t$ ambos orígenes coinciden y por tanto al menos uno dista $\ge n/2$ de su característica. Como $R_{2t}\le C n L^{-2\theta}$, se obtiene de nuevo $C_p L^{-p}$ a orden arbitrario.
4. Si $-u<t<l$, a edad $2l$ hay un origen común, necesariamente no positivo. El alcance desde $n$ tiene ley $\mathrm{Pois}(2l)$ por 01 L9, luego el costo ordinario es $\le 2l/n$. Para $1\le t<l$ se tiene $n\ge d L^{2\theta}$. Si $t<1$, con el factor de (3) el costo es $\le2lt/n\le C l T_n^{1-2\theta}/L\le C l L^{-2\theta}$. Este último factor de longitud evita una pérdida para $n$ fijo, incluso $n=1$.

La suma de los costos en (3) es $\le C e^{-dl}+C l^4 e^{C_3l}L^{-2\theta}$. Basta $C_3 a_0<\theta$, con cualquier exponente común $0<\alpha<\min(da_0,\theta)$ tras ajustar el intervalo acotado de $L$. Esto verifica (Zona-potencia).

## 5. Alcance cuantitativo adicional y prueba de obstrucciones

**Antigüedad grande.** Con $T\ge1$ y $x=\min(1,n/R_T)$, la misma prueba de 4.1 y (3) con $l=\lfloor a\log(1/x)\rfloor$ para $x$ chico dan, para algún $0<\gamma<1$,
$$
 d x\le \nu_n(-u>T)\le C x^\gamma.
 \tag{4}
$$
Para la derecha elijo $C_3a<1$ y $\gamma<\min(da,1-C_3a)$. Para la izquierda, que **sí** usa 37 L26–37, el borrado da $2M_n\nu_n(-u>T)\ge\mathbb P(-s>T)=\mathbb P(I_0(T)\ne I_n(T))\ge d x$ por 33 L68–79. El borde fijo carece de marcas. En particular la cola a $T=LT_n$ es al menos $dL^{-2\Theta}$ y a lo sumo $CL^{-2\theta\gamma}$. El momento positivo de orden $p$ de $(-u)/T_n$ es uniformemente finito para $p<2\theta\gamma$ y diverge para $p\ge2\Theta$, incluida la media. El intervalo intermedio queda abierto con estos cálculos.

**Antigüedad pequeña.** Para todo entero $m\ge1$ y todos los $n\ge m$ se obtiene
$$
 \nu_n(-u<T_n/L)\le C_m L^{-m},\qquad L\ge2 .
 \tag{5}
$$
En 4.3 tomo ahora $l=\lceil a\log L\rceil$ con $da>m$ y luego un orden de momento suficientemente grande según $a,m$. En 4.4 con $1\le t<l$ uso directamente la cola de Poisson, $\mathbb P(D_{2l}\ge n)\le(2\mathrm e l/n)^n$, menor que toda potencia inversa de $L$ por $n\ge dL^{2\theta}$. Para $0<t<1$ compruebo el argumento del cono de N190 L295–302. A edad $v$ el contacto exige $i\le0$ y alcance hacia atrás desde $n$ al menos $n-i-1$. Los gradientes en $i$ son independientes de esos relojes futuros en la ley de partida sin peso. Usando $I\le f_i^2$, 07 L88–92 y el momento factorial de la Poisson,
$$
 \nu_n(-u<t)\le C\int_0^t\sum_{j\ge n-1}v^j/j!\,dv
 \le C t^n/n!\le C L^{-m}T_n^m/n!\le C_m L^{-m} .
$$
Aquí $T_n\le C n^{1/(2\theta)}$. La constante en (5) depende de $m$.

A $n$ fijo el orden $t^n$ en $t\downarrow0$ no se puede reducir. En $i=0$ se puede imponer $b_0\ge\max_{1\le j\le n}b_j$ con probabilidad uniformemente positiva a ese $n$. En la unidad anterior se parte de diferencias acotadas con probabilidad al menos $1/2$ por 07 L88–92, se congelan $1,\ldots,n$ y se piden suficientes marcas en cero. En el futuro de duración $v$ se pide sólo una marca de cada fila $2,\ldots,n$ en ese orden y ninguna más en $0,\ldots,n$. Su costo es $e^{-(n+1)v}v^{n-1}/(n-1)!$, también para $n=1$ con lista vacía. Quedan $d_n=f_0$, $d_0=0$, $X_0=f_0$, $X_n=0$, luego $I=f_0^2/2\ge1/2$. Al integrar resulta $\nu_n(-u<t)\ge d_n' t^n$ para $0<t\le1$ con $d_n'>0$ dependiente del tamaño. En particular el exponente uniforme uno para $n\ge1$ es óptimo. Esta comprobación de las cotas de orden de N190 L281–321 deja aparte la identificación de su constante principal y no necesita su §8.

**Desvío transversal.** Para $T\ge1$, $H\ge2$ y todo $p>0$ fijo,
$$
 \nu_n(-u\le T,\ |i-cu|>H R_T)\le C_p H^{-p}.
 \tag{6}
$$
Se repite 4.2 con $l=\lceil a\log H\rceil$, $da>p$, en el horizonte $T+l$. El radio de llegada es $\le C(1+l)^{2\Theta}R_T$, de modo que el umbral en esas unidades supera $dH^{1/2}$ para $H$ grande. Se aumenta el orden ordinario después de elegir $a$. (6) es una cota de intersección, sin condicionar en la antigüedad.

## 6. Dónde se puede retirar (Palabra) de la ruta central

Consulté las líneas posteriores sólo para identificar qué se les debe suministrar. Las siguientes sustituciones dejan a cargo de sus capítulos las cotas ordinarias y la construcción de los acoplamientos. No se usan como premisas en §§1–5.

### 6.1. Localización y exteriores de la marca

En 42 L33–45 se estima el volumen de una **separación ordinaria**. Se pueden usar directamente los sucesos ordinarios de §4 con $s,b$ en vez de $u,i$ y sin cambio de ley. En 51 L12–16 se estima una marca bajo $\nu_n$. (Zona-potencia) da $O(n^{-\alpha\epsilon'})$ para $L=n^{\epsilon'}$. Esto sustituye (Zona) en esos usos.

En 44 L45,68,121 se necesita una modificación efectiva. La afirmación $s\in(u-1,u)$ es imposible para la nueva tabla si $l\ge3$, pues $u-s>l/3$. Para $N=\log_2 n$ y $l=\lfloor a\log n\rfloor$ hay que estimar el fallo exterior ordinario simultáneamente en la fila $b$ durante $[s,s+l]$. En 44 L68 sustituyo las candidatas por las celdas que pueden contener la fila del centro entero a alguna fecha de $[\lfloor s\rfloor,\lfloor s\rfloor+l+1]$. Para cada centro entero predeterminado y cada $j\in[N/4,N/2]$ hay a lo sumo cuatro. En efecto la longitud de tiempo es $l+1<S=2^j/c$ y el desplazamiento transversal $c(l+1)<d_j$ por $d_j\ge R_S/2\ge d n^{\theta/2}$. Las fronteras semiabiertas no agregan una tercera celda por coordenada.

Los centros ahora distan a lo sumo $S/2+l+1$ en tiempo y $R_S/2+l+1$ en transversal. El corte $2$ sigue al menos $3S/2-1\ge 2^j$ después de $s$ y el corte $3$ es anterior a $s+4S$. Se mantiene el margen al presente por el volumen ordinario. La ampliación fija en 44 L74 y 41 L110 absorbe los dos corrimientos. El uso de la monotonía del déficit en 44 L68–72 sólo emplea el borde temporal inferior. En 44 L102–111 los candidatos ampliados siguen siendo deterministas a centro dado y de cardinal acotado. Cada variable de fallo por corona usa los mismos relojes de esa corona, permitiendo la misma unión y la misma independencia entre coronas. En 44 L113–119, la separación de las opciones sigue permitiendo descartar a lo sumo una cerca del centro entero por candidato. Los grupos laterales de 41 L79–90 conservan razones de distancias acotadas y positivas. Esto conserva un costo ordinario $O(n^{-\kappa})$ para algún $\kappa>0$ si se dispone de las pruebas ordinarias de esos capítulos. Se fija, por ejemplo, $a\le1$ durante esta preparación para obtener un exponente independiente de su disminución posterior.

Para cada celda del punto original, el rectángulo renovado entero está dentro de $U_C$. Sus desplazamientos respecto del punto son a lo sumo $l$ en tiempo y $2+cl$ en transversal, frente a los márgenes $3S/2$ y $(W-1/2)R_S$. Las listas ancladas de 44 L36–41, las cotas de caminos que evitan $U_C$ y las probabilidades por integración del interior son funciones del exterior. El fallo original en más de la cantidad permitida de índices implica el mismo fallo en las candidatas ampliadas de llegada, simultáneamente para todos esos índices, por $b=i$ y $u\in[s,s+l]$. Con $C_3a<\kappa$ la cota (3) da $C n^{-\kappa'}$ para algún $\kappa'>0$ en lugar de la pérdida de 44 L121. La ampliación se aplica a todas las condiciones exteriores conjuntamente, manteniendo el mismo presupuesto de índices. La independencia de las coronas se utilizó sólo en la ley ordinaria.

### 6.2. Pruebas interiores de la hija

Queda una aplicación de (Palabra) en la variante de N136 L49–63. En 49 L53–94 el núcleo actual usa en cambio (Niveles-evento). Doy una alternativa para **ambas** con (3), sin suponer conservación de los cobros viejos.

Sean $k$ grande, $q=2^{-k}$ y $j,j-k$ en la banda de 44 L3–14. Escribo $S=2^j/c$, $B=B_S$, $R=B^2$. Para toda madre determinista $C$ defino $m_C$ por 49 L16–21, integrando el interior de $U_C$ con Poisson ordinario dado su exterior. Es exterior, no negativa y $\sum_C\mathbb E m_C=M_n$ por Tonelli. Para cada hija determinista pido las pruebas reforzadas de 49 L62 en su losa de longitud $4qS$. La superior conserva el mismo descuento $k_2 q^{-\theta}D'$ y reduce la tolerancia a $q^{\theta/4}/10$ en radio tres. La inferior pide enlace hacia todo sitio de radio uno en cada subintervalo, en radio dos, con pérdida $\le q^{\theta/4}/10$ y oscilación $\le q^{\theta/2}/10$. Todas las unidades son de la madre.

A partir de 24 L3–19, en un intervalo determinista de longitud $S$ que cubre la losa, $V\le q^{-\theta/4}$ salvo error $C_h q^h$ de orden arbitrario. Se usa $\delta\le5q$ y el peso en la punta prescrita. El término positivo tiene orden $O(q^{\theta/2})$, con un descuento $\ge k_2 q^{-\theta}D'$ si $k_2$ es suficientemente pequeño. La suma de ambos signos sobre el enlace da $D'=O(q^{3\theta/2})$, garantizando su contención. Así el fallo de cada refuerzo cuesta $C_h q^h$. Sólo se retienen pruebas en radio tres, interiores a $U_C$ por $W>3$ y por el margen temporal de la hija para $q$ pequeño. Son simultáneas en los cortes y admiten las dos caras de las marcas. Se pueden medir enumerando en el recinto finito las secuencias de saltos y separando los intervalos de cortes por las marcas. Para cada secuencia los cobros por permanencia quedan fijados al separar esas caras y las desigualdades en los cortes son afines por partes.

Sea $A$ el fallo reforzado en alguna hija de alguna madre con $m_C\ge b_0>0$, en el nivel $j$ fijado. Cada refuerzo es independiente del exterior de su madre en la ley ordinaria. El número de hijas es $2^k d_j/d_{j-k}\le C q^{-1-2\Theta}$ por (Reloj), de donde
$$
 \mathbb P(A)\le C_h q^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
 \le C_h q^{h-1-2\Theta} M_n/b_0.
 \tag{7}
$$

Tomo $l=\lceil A_0 k\rceil$ para $A_0$ fijo y exijo (2) en la partida. El rectángulo cabe en el recinto materno y en la losa temporal de la hija, pues $qS\ge n^{1/4}$, $k=O(\log n)$ y la marca está en la celda hija. Sobrevive $m_C$. Si en la llegada se cumplen los refuerzos de esa hija, compruebo en el original las condiciones simples de 45 L30–42.

* **Techo.** En cualquier camino viejo de un subintervalo en radio dos, considero las marcas cobradas en el rectángulo renovado. Si no cobró ninguna, sigue siendo admisible en la llegada, acaso con cobros adicionales por permanencia. En otro caso parto antes de la primera y después de la última de esas marcas, en las caras correspondientes. Los tramos de los extremos siguen siendo admisibles en la llegada y sus cobros viejos no exceden los nuevos. En el tramo central todas las marcas cobradas pertenecen al rectángulo por monotonía de la fila y orden de los tiempos. Hay a lo sumo $C_4l$ por (2). Se hacen a lo sumo tres avances, incluyendo el primero desde $i-1$, y transcurren a lo sumo $l$ unidades. Su premio centrado en unidades de la madre está acotado por $C l/B$ y su oscilación por $(3+cl)/R$. Como la suma de las oscilaciones domina la total, en el original resulta
$$
 U+k_2q^{-\theta}D'\le q^{\theta/4}/5+C l/B+k_2 q^{-\theta}(3+cl)/R .
$$
* **Enlace.** Desde la salida prescrita en radio $1/2$ uso el enlace de llegada hacia atrás hasta $u$. Permanezco en la fila alcanzada durante $[u-l,u]$ en el original y uso el otro enlace hacia ese sitio al tiempo $u-l$. Las porciones exteriores a ese intervalo no cambiaron. La segunda salida tiene radio $\le 1/2+q^{\theta/2}/10+cl/R<1$. El camino concatenado permanece en radio dos, con pérdida $\le q^{\theta/4}/5+v(r)l/B$, y oscilación $\le q^{\theta/2}/5+cl/R$.

En ambos cálculos $B\ge d S^\theta\ge d q^{-\theta}$ y $R=B^2$, luego los extras son $O((1+k)q^\theta)$ o menores. Quedan dentro del margen para $k$ grande según $A_0$. Esto prueba la implicación hacia el único $A$ de (7). Para cualquier $p>0$ tomo primero $d A_0>p\log 2$ en el error de (3), luego $h>p+1+2\Theta+C_3 A_0/\log 2$ en (7). Resulta
$$
 \nu_n(m_{C_j}\ge b_0,\ F_j)\le C_{p,b_0} q^p
$$
para el fallo original de las dos pruebas de la hija en 49 L55. La diferencia con un argumento de simple inserción es el control de los cobros borrados por (2). El suceso de llegada no intenta localizarlos.

### 6.3. Test exterior y límites de la sustitución

En 51 L12–27 basta la potencia de (Zona-potencia) y una desigualdad directa. Para $V=\{n\le-u\le n^{A'},\ |i-cu|\le n^{3/2}\}$ y un suceso ordinario $D$ sin consultar el punto,
$$
 \nu_n(V\cap D)\le C n^{A'+3/2}\mathbb P(D)^{1/2}.
$$
En efecto se integra a punto fijo $I\le f_i^2$ y se aplica Cauchy–Schwarz con el momento cuarto de 07 L88–92. Si $D$ es la unión de fallos de la lista polinómica de 51 L20–23, su costo ordinario es de todo orden inverso. Para comprobarlo bastan el alcance de 01 L9 y, en cada fila, la cota $C_h(1+4S)$ de la norma $h$ del incremento ordinario. Esta última se obtiene también de 01 L9–22, 07 L88–92 y la independencia del alcance futuro respecto del perfil. En efecto el incremento es a lo sumo el máximo de cobros más la suma de $|\eta|$ sobre el intervalo inicial cubierto por el alcance, cuya norma condicional a ese alcance es a lo sumo una constante por su longitud. Con $4S=O(n^{2/5})$ y umbral $n^{9/20}$ basta subir el orden antes de unir. Así se puede usar la misma omisión de la losa que en 51 L18,27, con error $O(n^{-\epsilon''})$ para algún $\epsilon''>0$. No se necesita trasladar por monotonía un fallo del incremento al ambiente renovado.

Hay dos limitaciones concretas.

* En N192 L140 la advertencia sobre otras alturas es indispensable. Para $n=1,i=0$ impóngase al comienzo $h_0\ge\max(h_{-1},h_1)$ con diferencias acotadas. Tiene probabilidad positiva congelando $-1,1$ en una unidad anterior y forzando un número fijo suficientemente grande de marcas en cero desde un evento de diferencias acotadas. En $(u-l,u)$ se congelan $-1,0,1$ y se hace sonar $2$ una vez. Después hasta el presente se congelan $0,1,2$. Con $l$ suficientemente grande valen (Antes) e $I=1/2$ por la cuenta de §5. Tras un éxito, la fila dos no recibió su marca y quedó estrictamente más baja, también al presente con ancla previa común. Este ejemplo tiene probabilidad positiva para cada $u$ en un intervalo acotado negativo y masa positiva bajo $\nu_1$. Tampoco se pueden trasladar sin justificación los valores marcados de $I$, $B_{0n}$ o las etiquetas.
* En 49 L35–51, aplicando sólo (3) al evento $m_{C_j}>t$ se obtendría un factor $C l^3 e^{C_3 l}/t$ frente a la probabilidad a absorber. Con $l$ de orden $t^{1/3}$ diverge. Tomar $l$ de orden $\log t$ sólo da una potencia inversa de $t$ por esa vía. Para conservar (Masa-excesiva) hace falta el costo polinómico de (Exterior-directo) o un argumento adicional. La tasa común de 50 L38–79 no mejora automáticamente al reducir las pérdidas en 44, 49 para la hija y 51 para el test. El borrado y el empalme exacto continúan teniendo funciones distintas.

## 7. Versiones

Fechas de modificación en America/Santiago, UTC−03. Las líneas del texto se refieren a estas versiones. Los archivos posteriores a 37 sólo se consultaron para ubicar las hipótesis por sustituir. N190 y N136 se usaron para el contraste y las variantes indicadas.

| Archivo | Líneas pertinentes | Fecha local | SHA-256 |
|---|---|---|---|
| [N192 · tres_filas](../alternativas/tres_filas.md) | 5–140 | 2026-12-14 23:53:32 | `ac5fcbeaf2b047af25ba6d3110380ff0242691e9b9e8e3bcbc4d32bf656de8c1` |
| [N017 · 01_modelo](../prueba/01_modelo.md) | 5–31,93–103 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N019 · 03_equilibrio](../prueba/03_equilibrio.md) | 5–28,62–69 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [N173 · 06_velocidad](../prueba/06_velocidad.md) | 198–204 | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [N031 · 07_encaje](../prueba/07_encaje.md) | 3–20,44–98 | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [N036 · 09_intercambio](../prueba/09_intercambio.md) | 19–33,51–58 | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| [N037 · 10_ruido](../prueba/10_ruido.md) | 61–76 | 2026-12-14 19:05:08 | `b82efe7e6875045f731137608df3de772fb11b0df95e1aec03d9aaaabf4e1dba` |
| [N053 · 14_testigos](../prueba/14_testigos.md) | 7–30,47–64 | 2026-12-14 19:27:32 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| [N058 · 15_aristas](../prueba/15_aristas.md) | 3–19,165–186 | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| [N059 · 17_contactos](../prueba/17_contactos.md) | 3–18,100–106 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| [N068 · 22_escalas](../prueba/22_escalas.md) | 5–52 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| [N071 · 24_tramos](../prueba/24_tramos.md) | 3–19,65–67 | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| [N107 · 33_ramas](../prueba/33_ramas.md) | 46–50,66–79 | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| [N111 · 34_palabra](../prueba/34_palabra.md) | 3–71 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| [N116 · 37_borrar](../prueba/37_borrar.md) | 3–37 | 2026-12-14 21:46:18 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| [N122 · 41_coronas](../prueba/41_coronas.md) | 79–90,110 | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| [N126 · 42_cambio](../prueba/42_cambio.md) | 20–45 | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| [N129 · 44_datos](../prueba/44_datos.md) | 3–121 | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| [N131 · 45_sustitucion](../prueba/45_sustitucion.md) | 15–42 | 2026-12-14 22:12:13 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| [N141 · 49_masas](../prueba/49_masas.md) | 16–94 | 2026-12-14 22:24:46 | `4b9bcdcc6c613f54b101b03b781770b6de39805a38b8e9c1236970bdb6b88fca` |
| [N148 · 50_acoplar](../prueba/50_acoplar.md) | 38–79 | 2026-12-14 22:32:02 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| [N143 · 51_factorizar](../prueba/51_factorizar.md) | 2–27 | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| [N136 · hija](../lecturas/hija.md) | 49–63 | 2026-12-14 22:17:40 | `2f21842414f66c4ab1c5303cae125c50746adead0106ecae4c88bf96b552f771` |
| [N190 · integral_ramas](../lecturas/integral_ramas.md) | 205–279,281–321 | 2026-12-14 23:47:08 | `56bb950ab3b074c3dbd1b8b787e94afe841ab03035b592a56505193af8ffed7c` |
