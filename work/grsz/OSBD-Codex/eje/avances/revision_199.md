# Revisión adversarial de [199] · Paquetes seleccionados en las primeras líneas

**14 de diciembre de 2026. Dictamen favorable.** Revisé [199](199_paquetes_seleccionados_en_las_primeras_lineas.md), SHA-256 94468700aa5428c3284ef8d8ac2e15a4edb9cfc25525f542a9c45fcf065cc36d. No encuentro una laguna en (2) ni en (3). Tomo como entrada [198, (2)](198_repulsion_condicional_en_puentes_de_muchas_lineas.md) y compruebo abajo la extensión al techo. El resultado conserva $\Pr(\mathcal F)$ para cada sublista determinista de interiores disjuntos. La elección que se permite hacer después de observar las formas es la del bloque auxiliar. Queda fuera de (3) una sublista elegida arbitrariamente con los datos interiores.

## 1. Colas para $J$ creciente y ocupación

En $I+[-8W,8W]$ el cociente $t/(n\lambda)$ difiere de uno en $O((L^A+8)n^{-1/3})=o(1)$. Por tanto $t\ge n$ y $s_t=\sqrt t\,n^{-1/6}\asymp S$ con constantes absolutas para $L$ grande según $A$. Se tiene $|E'(t)-\mu|\le C L^A/S$.

La segunda cota en [113, (1)](113_colas_de_charlier_por_el_semigrupo.md) sólo está enunciada con constantes dependientes de $J$. En el uso de [199, (4)] basta el primer régimen de [113, §5]. Para $y'=yS/s_t$ se tiene $y'\asymp y\to\infty$ y $y'=o(n^{2/3})$ uniformemente. El intervalo de sitios entre $E(t)-3yS/4$ y $E(t)-yS/2$ tiene cuenta de media $m\ge c y^{3/2}$ por [113, (8)]. Como $y\ge L^3$, resulta $m\ge2J$. Si $Z_J(t)<E(t)-yS$, la cuenta es menor que $J$. Por [113, (4)] el costo es a lo sumo
$$
                 e^{J-(1-e^{-1})m}\le e^{-(1/2-e^{-1})m}.
$$
Para el exceso superior sólo se usa $Z_1$ y la primera cota de [113, (1)]. Así se evita toda constante de cola de orden creciente.

Para $|q-E(t)|\le y S$ se tiene $q\ge t$ pues $yS=o(\sqrt{nt})$. En [113, (6)] escribo $f_\theta=1-e^{-\theta}+(1-e^{-\theta})^2/2$. La recta de apoyo de $D$ en $E(t)$ da, **a ambos lados**,
$$
 n\theta-D(q)f_\theta
 \le Cn\theta^3+C|q-E(t)|\sqrt{n/t}\,\theta=O(1),
 \qquad \theta=n^{-1/3}/y.
$$
Se usa $f_\theta\le\theta$ y $\theta-f_\theta=O(\theta^3)$. El prefactor es $O(\sqrt y/S)$. Esto verifica (5) teniendo en cuenta el cambio de signo del desplazamiento respecto del régimen de [113, (9)]. En un conjunto de $k$ sitios la probabilidad de ocupación completa es el coeficiente de grado $k$ en [113, (4)], o sea el determinante de la compresión. Hadamard da la potencia $k$ requerida, sin costo adicional por $k$.

## 2. Desintegración y secantes

Por la biyección de [69, §2](69_bordes_colas_superiores.md), una trayectoria admisible de formas fija el tableau de registro. Cada palabra con tiempos ordenados tiene densidad $e^{-nT}$ en el horizonte $T$, de modo que la multiplicidad depende sólo de la forma final. Fijar el exterior de un bloque incluye las puntas y por tanto el número de saltos de cada línea. Al ordenar los tiempos de todas las líneas, cada región de ordenamiento tiene jacobiano uno. La densidad en los símplices de tiempos ordenados por línea es constante restringida a la admisibilidad. Ésta sólo exige orden interno y las barreras vecinas. Los incrementos positivos desde la escalera garantizan longitudes no negativas.

Para ventanas de interiores disjuntos y bloques prefijados el dominio restringido es producto, incluso si coinciden puntas de ventanas, pues se fijan esas formas y casi seguramente no hay saltos en tiempos prefijados. La identidad condicional se extiende al exterior infinito por clase monótona desde los horizontes finitos. El exterior pertinente es el de las **formas**.

Para las primeras $j$ líneas falta el techo. Antes de imponer el piso, la palabra interna admisible de etiquetas es independiente de los estadísticos de orden de los $N$ tiempos. En el acoplamiento de las dos listas, pasar de $k$ a $k+1$ sustituye un tiempo derecho por uno izquierdo. Todos los tiempos ordenados disminuyen débilmente. En cada instante se lee un prefijo al menos tan largo de la misma palabra y ninguna altura baja. Para la palabra y las listas fijas la aceptación por el piso selecciona un segmento final de valores de $k$. Si es vacío su contribución a la ley condicionada es nula. En los demás casos el binomial truncado domina al original, y la cota inferior de $k$ subsiste al mezclar. No hay división por una probabilidad de aceptación pequeña.

En la mitad izquierda de longitud $a$ se compara $\sqrt{k/a}$ con $\sqrt{N/(2a)}$ y en la derecha $\sqrt{(N-k)/a}$ con la misma raíz. Para $N>0$ el denominador al racionalizar es al menos $\sqrt{N/(2a)}$. Se obtienen respectivamente minoración y mayoración con error $C\sqrt{u/a}$, uniformes en $j$. Para $N=0$ son identidades. En las ampliaciones sucesivas a cada lado el error se suma geométricamente y los intervalos finales siguen en $I+[-4W,4W]$. Por (4) sus secantes difieren de $j\mu$ en $O(j(L^A+L^3+u)/S)=o(j)$, aun para $u=(\log n)^2$. Al elevar al cuadrado, el término cruzado tiene costo $O(\sqrt{j a u})$ en el incremento. Para la cota inferior se usa $(x-b)_+^2\ge x^2-2xb$ con $x,b\ge0$. Esto da (6), uniendo fallos de intervalos deterministas sin condicionar en los demás aciertos.

## 3. Uniformidad del módulo y de los ensayos

La profundidad diádica es $O_A(\log n)$ porque $W\le n^{A+2/3}$. Por ello $u_m=C'(PL+m)\le(\log n)^2$ para $L$ suficientemente grande. El costo de la unión es a lo sumo
$$
 C L^{A+3}e^{-c C'P L}
       \sum_{m\ge0}(1+m)2^m e^{-c C'm}=O_{A,P}(e^{-2P L})
$$
con $C'$ grande. Para restar secantes se toma $F_0=0$. Los dos bordes incompletos se controlan por monotonía en las celdas finales. Esto cubre límites laterales y distancia cero. Los términos aditivos de todos los niveles cuestan un polinomio en $L,\log n$, uniformemente $o(S e^{-2PL})$ porque $L\le(\log n)^{1/14}$. Para $a'\ge1$ se suma desde el nivel $\lceil\log_2(W/a')\rceil$ con cantidad acotada de celdas por nivel. Las sumas geométricas dan los dos productos de §3. Ambos son crecientes en $a'\le W$ por la monotonía de $a'(1+\log(W/a'))$. Dividir en $W e^{-4PL}$ da (2) con $C_1$ fijado antes de elegir $C_0$.

Con $y=L^4$ hay $O(y S)$ sitios relevantes y $O(S e^{-5PL})$ posibles vecinos cercanos de cada uno. (5) da $O(y^2e^{-5PL})$ por punta. En el centro, $H=JL^{-20}S\gg1$ y $k=\lfloor J/3\rfloor\asymp L^3$. El cubrimiento por intervalos de longitud $2H$ cuesta $O(1+y L^{20}/J)$ y la probabilidad en cada uno a lo sumo $(C L^{-15})^k$. Estas pérdidas y $O(e^{-cL^6})$ por sección de (4) admiten la unión sobre la lista completa. El error de $\mathcal R$ se paga una vez.

## 4. Selección y eliminación del bloque

Si $l_v<D_\rho$ y se cumple la prueba, el componente de brechas $<D_\rho$ incluye ambas líneas. Si alcanzara $J$ contendría ya entre las primeras $J$ al menos $k$ líneas consecutivas en un intervalo de longitud $\le JD_\rho\le H$, porque $i_v\le J/2$. Por la misma exclusión su tamaño es menor que $k$. La vecina inferior y la superior cuando existe están cubiertas por (2).

Se tiene $S e^{-2PL}/\sqrt U\le L^{C_0}e^{-PL}=o(1)$ y $\log U\ge(2/3)\log n-2PL-2C_0\log L\ge L^{12}$. La cuerda de cada línea de borde se aparta de su recta central a lo sumo $2L^{C_1}\sqrt U$ por interpolación en los extremos. La vecina cuesta lo mismo por (2). La separación es al menos $(L^{C_1+20}-4L^{C_1})\sqrt U\ge L^6\sqrt U$. El ancho en cada punta es $\le JD_\rho+4L^{C_1}\sqrt U$, el error de incremento es $\le4L^{C_1}\sqrt U$ y las brechas en las puntas superan o igualan $\sqrt U e^{-5PL}$. Así valen [198, (1)] con $A'=C_0+10$, $P'=5P$ y $\mu\in[1/2,2]$. Por [198, (8)] tocar cualquiera de las dos barreras bajo los puentes libres cuesta a lo sumo $8e^{-cL^{12}}$, despreciable frente a la probabilidad de orden $P_o\ge e^{-L^{15/2}}/2$. Se conserva la aceptación $\ge P_o/2$ y el numerador de [198, §5] permite descartar ambas barreras.

Para cada elección fija de índices quedan sólo condiciones sobre puntas y líneas vecinas, $\mathcal F$ y los ensayos centrales. Se pierde la regla de conectividad, incluidas las brechas de borde en el centro, y se elimina la regularidad interior. Condicionalmente al exterior conjunto las pruebas centrales cuestan el producto de [198, (2)]. Al integrar el indicador exterior está dominado por el de $\mathcal F$. Se suma sobre a lo sumo $J^2$ bloques por ventana, absorbibles con $C_2\ge6+\max(0,C_{A'})$. Esta elección es determinista. Se pueden descartar previamente los factores saturados, incluidos los de $l_v\ge D_\rho$, pues el exterior se agranda al descartar ventanas. Esto confirma los mínimos en (3), incluso para sublistas de longitud creciente.
