# Segunda lectura de las estimaciones de mezcla y actividad

14 de diciembre de 2026, Santiago, UTC−03. Revisión independiente de [N082](../prueba/28_mezcla.md) y [N083](../alternativas/actividad.md).

**Dictamen favorable sobre ambas implicaciones.** Admitidos los enunciados previos indicados abajo, las pruebas dan en la ley ordinaria, localmente uniforme en $r$, el control de dos entradas, la mezcla con el exterior completo, la covarianza a distancia y el refinamiento multiescala para funciones Lipschitz deterministas. En particular queda activado el resto de la identidad para $cV_n/n$ sin (CU). La convergencia de las medias de masas sigue siendo una pregunta separada.

## Versiones

Verifiqué los SHA-256 contra [VERSIONES.tsv](../VERSIONES.tsv). Las horas son locales del 14 de diciembre. Los prefijos identifican las versiones de los insumos. En N061 sólo se admiten §§4–5.

| Versión | Hora | Líneas | SHA-256 o prefijo |
|---|---|---|---|
| N082 | 21:00:53 | 1–81 | 820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7 |
| N083 | 21:02:16 | 1–94 | 34db20e33012a29c2ca72d57b3f1dd114837101f3865b6c2881f4b5c080a6b69 |
| N017 | 18:43:33 | 5–31 | 93ea5f5cd5d0 |
| N019 | 18:43:54 | 5–28, 67 | cf6eb30e13fe |
| N031 | 18:56:41 | 88–92 | 2bdf74abb146 |
| N055 | 19:30:53 | 3–9 | 035086319a91 |
| N059 | 20:30:07 | 36–40 | 054ba929901b |
| N061 | 20:36:03 | 61–145 | 9237c76d9610 |
| N062 | 20:38:10 | 3–12 | f982a5dbf48a |
| N063 | 20:39:29 | 100–111 | fc1d77cac1e6 |
| N068 | 20:46:50 | 31–52 | c4a38a55157c |
| N076 | 20:56:07 | 15–40 | adf0a143f346 |

## N082, líneas 7–23. Dos entradas

Es esencial emplear los mismos dos comparadores para ambos originales. La ventana de alturas incluye la fila anterior a la primera de gradientes. Tras una traslación entera cabe en la ventana final de N076 con $D$ fijo. Para el precio alto hacia la fila $i$ el origen queda estrictamente a la izquierda del original hacia $i-1$, con la orientación contraria para el precio bajo. El intercambio de colas conserva la suma con las entradas y da $\eta_i^{z_-}\le\eta_i^k\le\eta_i^{z_+}$ para $k=1,2$. Los extremos bastan incluso con empates por el orden de los orígenes mínimos y máximos. El factor $A\gtrsim a^\alpha$ permite pedir el costo $C_q a^{-q}$ para todo orden fijo, aumentando el orden solicitado a N068.

En un éxito, la suma de módulos queda dominada por la diferencia de las sumas de los comparadores. Para $a_j=2^j a_0$ hasta el último $a_J\le B_T^\delta$, la contribución a la norma $p$ del primer éxito en $j>0$ cuesta a lo sumo $C_p B_T(1+a_j) C_q^{1/(2p)}a_{j-1}^{-q/(2p)}$. El fallo total cuesta $C_{p,q}B_T^2a_J^{-q/(2p)}$. Basta $q>2p/\delta$ con $0<\delta<1/2$, porque $a_J>B_T^\delta/2$. No hace falta independencia entre ensayos. Para $T$ acotado basta N031. La estimación puntual $C/B_T$ en primera norma requiere invariancia espacial conjunta y se usa sólo en ese caso.

## N082, líneas 27–58. Exterior infinito

En cada diferencia, la pareja interna usa entradas auxiliares independientes del pasado real y conserva un futuro común sobre la duración más corta. Los relojes externos al tubo se reemplazan por una misma copia para esa pareja. Para el exterior se usan el pasado real en $-s$, los relojes reales externos y una segunda copia privada interna. Las dos familias son independientes por las restricciones de Poisson en conjuntos deterministas disjuntos. Cada familia conserva su ley conjunta respectiva. Esto anula la esperanza del producto con el test exterior centrado.

Al trasladar por $0\le x\le\lfloor R_s\rfloor$, la distancia al eje del tubo de una altura interna, con margen de trayectoria incluido, es a lo sumo $l/4+l/32+1+l/10<l/2$ a $l$ grande. La de las fronteras externas es al menos $l-l/32-1-l/10>l/2$. Con desempate por predecesor, dos caminos que coinciden tienen el mismo pasado desde el encuentro. Los saltos unitarios impiden invertir el orden sin encuentro. Por tanto en cada semirrecta el camino más cercano al tubo protege a todos los demás en su propio ambiente. En ambos sentidos de comparación los premios, incluidas las permanencias, se preservan sobre los caminos seleccionados. Controlar sólo el ambiente original dejaría abierta la posibilidad de una nueva opción mejor en la copia.

El fallo común a todas las traslaciones tiene probabilidad $\le C_q(R_s/l)^{2q}$ por un número acotado de consultas. Para cada $i$ la suma en $x$ de los módulos de las discrepancias internas cuesta $C B_s$ en norma dos, por N082, líneas 7–23, con el futuro común de duración $s/2$. Para $s=1$ se usan los momentos locales. Tras Cauchy–Schwarz y división por $\lfloor R_s\rfloor+1$ resulta $C_q Lm B_s^{-1}(R_s/l)^q$. Con $q=2$ se suma usando $R_s/R_T\le C(s/T)^{2\theta}$ y $R_T\asymp l$. El costo inicial de sustituir el interior por $Y_T$ es $O(Lm/B_T)$ por invariancia espacial. El argumento admite todo test exterior medible acotado por uno, incluso la elección del signo para la dualidad.

## N082, líneas 62–81. Covarianza

Tómese $0<\gamma<\min(\delta,1/8)$ y $a=B^\gamma$. Los comparadores son independientes del pasado en la entrada y usan el mismo futuro que el original. Sus actividades tienen esperanza condicional $v(z_\pm)$. En la excepción del encierro, Jensen seguido de Hölder da en norma dos $C\,\mathbb P(\mathrm{fallo})^{1/4}$, despreciable frente a $a/B$. La cota es una norma sobre el pasado, sin afirmar uniformidad para cada pasado.

En la comparación del producto los dos tubos de radio $d/4$ conservan conjuntos disjuntos de relojes reales. Las reposiciones privadas aseguran independencia dada $\mathcal F_{-T}$, con las medias condicionales inalteradas. El error del producto se paga en esperanza ordinaria con cuartas normas y raíz de la probabilidad de excepción, de todo orden pues $d/R_T=d^{2\gamma}$. El producto de medias centradas cuesta por Cauchy–Schwarz $C(a/B)^2=C d^{-1+3\gamma-2\gamma^2}$. Esto da la cota de intervalo eligiendo $3\gamma<2\epsilon$.

## N083, líneas 13–57. Proyección y localización

Se entiende $J$ como **intervalo** y $2\le p<\infty$ fijo. Podemos reducir $h_0$ a lo sumo a uno en N068 para que $R_s\ge1$. La copia inicial fresca de §1 tiene suma centrada de media cero dado $\mathcal F_{-s}$. Los relojes comunes permiten usar la discrepancia de dos entradas. La desigualdad de suma se obtiene integrando la cota de segunda derivada con peso $1-u$, que da el factor $p-1$. Para $p=2$ hay igualdad por ortogonalidad.

Escribamos $U=\mathcal F_{-s}$ e identifiquemos por $I,O,V$ los relojes internos y externos de la primera mitad y todos los de la segunda, respectivamente. A instantes de corte deterministas no hay marcas casi seguramente. Si $X=\Phi(U,I,O,V)$, el sustituto es $X'=\Phi(U,I,O',V)$, con $O'$ fresco. La pareja $(O',V)$ es independiente de $(U,I,O)$ y tiene la ley de $(O,V)$. Por tanto
$$
 \mathbb E[X'\mid U,I,O]=\mathbb E[X\mid U,I],
 \qquad D(A)=\mathbb E[X\mid U,I]-\mathbb E[X\mid U].
$$
Conservar $V$ en ambos cálculos no perjudica esta identidad. Es decisivo para la norma del error. A mitad de losa las dos entradas son ordinarias, posiblemente dependientes entre sí e independientes juntas de $V$. Por dos entradas a duración $s/2$, $\|X-X'\|_{2p}\le C_p B_s$. Los dos destinos extremos de alturas de $J$ distan del centro a lo sumo $R_s/2+1$. Un margen adicional $A R_s/2$ basta para el confinamiento cuando $A\ge4$. Por orden y comparación en los dos ambientes resulta $\mathbb P(X\ne X')\le C_m A^{-m}$. Jensen y Hölder, sin condicionar el fallo, dan $C_{p,m}B_s A^{-m/(2p)}$. Para $s=1$ se toma $V$ vacío y se usan los momentos de una cantidad acotada de sitios.

## N083, líneas 61–75. Suma

Las proyecciones y sus diferencias están centradas dado $U$ por torre. Las diferencias entre radios $A$ y $2A$ dependen, dado $U$, sólo del tubo ancho de la primera mitad. En una clase módulo $K=\lceil16A+16\rceil$ la separación mínima entre centros es al menos $(K-1)\lfloor R_s\rfloor>4A R_s$, aun con resto final. Revelar los tubos de la clase sucesivamente permite usar la desigualdad de suma sin exigir independencia incondicional. La cota por clase es $C_{p,q}\sqrt m B_s A^{-q}$ y sumar las $K$ clases basta incluso cuando $K>m$. La serie en $A$ diádico converge para $q>1$. El límite en norma para cada partición finita sigue de la cota de localización.

Para el menor $T$ diádico con $R_T\ge n$ vale $R_T\le Cn$ por N068, también si $T=1$ con una constante local. Luego $m B_s^2\le Cn$. La suma temporal contiene una sola diferencia terminal $X_I-P_1X_I$. Desde $P_TX_I$ hasta esa diferencia hay $O(\log(2+n))$ incrementos de martingala por la cota inferior de (Reloj). Al sumar los cuadrados queda $C_p n\log(2+n)$.

## N083, líneas 79–94. Varianza

Por traslación, el $Z_i(t)$ de N061 tiene la ley del tránsito de N062, con el mismo signo de $r\lfloor ct\rfloor$. N068 da la norma $O((1+t)^\Theta)$ y N063 permite $\Theta=1/3$ bajo (CU). Las dos sumas de actividad de longitud $m$ en N061, línea 118, cuestan tras dividir por $m$ a lo sumo $C\sqrt{\log(2+n)/m}$ por N083. El error de bordes $O(m/n)$ usa N061, líneas 87 y 126–128.

Con $u=5/(2(3-\Theta))$, los exponentes en $n$ son
$$
 \tfrac12-u(1-\Theta)=u\Theta-(1-\delta)/2=-\delta .
$$
Las potencias del logaritmo son $b(1-\Theta)=1/2-b\Theta-e/2=e$. Tanto $u$ como $1-\delta$ están en $(0,1)$, de modo que los cortes son admisibles y el techo sólo agrega $O(1/n)$ al borde. N061, líneas 69–87, da exactamente $\mathbb E X_nY_n=2\sum_{k=1}^n M_k-C_n$, con $C_n$ acotado. Se verifica el error $O(n^{-\delta}\log^e(2+n))$ y, bajo (CU), $O(n^{-1/8}\log^{1/4}(2+n))$. El argumento no intercambia el límite en $n$ con el de un exponente de momento.
