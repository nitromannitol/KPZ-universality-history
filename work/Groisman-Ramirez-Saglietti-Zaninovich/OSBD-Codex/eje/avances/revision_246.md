# Revisión independiente de [246] · Ley por sitio y pruebas locales del libre

**14 de diciembre de 2026. Dictamen favorable para (1)–(5).** Revisé [246](246_pruebas_alrededor_de_un_sitio_del_libre.md), SHA-256 9b558e8b3d8616ec, usando [243, §§1–4](243_dos_perfiles_geometricos_en_el_libre.md), versión 136a7227baa848b6. Las leyes y estimaciones se refieren a un corte determinista del libre. La elección adaptativa en (4) concierne a $E$ dentro de $I$. Preciso abajo este alcance y un factor constante en la expansión de (3).

## 1. Reconstrucción de las dos ramas

La involución de [243, §2] se aplica con las medias $b,a$ en ese orden. El estado $Q_{i-1}$ es función de las entradas hasta $i-1$, con razón geométrica $\rho=z_a/z_b$. En un bloque $[-n,-1]$ se parte de $Q_{-n-1}$ independiente de las entradas del bloque. Tras cada paso, las salidas acumuladas, el estado actualizado y las entradas restantes tienen ley producto. Así las salidas $(D_i,R_i)$ hasta $-1$ son conjuntamente independientes de $Q_{-1}$, primero por bloques y luego por cilindros. Todo ello es independiente de las entradas desde cero.

El sitio cero está ocupado exactamente si $B_0>Q_{-1}$. Para $q,k\ge0$ la probabilidad ordinaria de $Q_{-1}=q$ y $B_0-Q_{-1}=1+k$ es
$$
 (1-\rho)\rho^q(1-z_b)z_b^{q+1+k}.
$$
Su suma es $(1-\rho)z_b/(1-z_a)=p_*$. Tras dividir por $p_*$ queda $(1-z_a)z_a^q(1-z_b)z_b^k$. Esto da el estado izquierdo fresco de tipo $A$ y el exceso desplazado independiente. El peso del condicionamiento deja intactas las salidas anteriores, $A_0$ y las entradas posteriores. La condición estricta explica la unidad en cero. El estado derecho inicial es el mismo $A_0=g_0^+$, de modo que esa rama comparte este dato con el origen.

La inversión exacta da
$$
 A_i=\min(D_i,Q_i),\qquad
 D_i-Q_i=B_i-Q_{i-1},\qquad
 Q_{i-1}=R_i+(Q_i-D_i)^+ .
$$
En particular el test de ocupación a la izquierda usa $D_i>Q_i$ y la actualización avanza de $i$ a $i-1$. La igualdad entre los dos argumentos produce discrepancia cero. Se recuperan (1) y (2) para ambas listas completas de gradientes.

## 2. Independencia de los ciclos completos

La convención $[S_j,S_{j+1})$ es esencial. Al fijar $S_{j+1}=i>0$, las entradas hasta $i-1$ determinan los éxitos previos y todos los gradientes ya registrados. En el índice $i$ sólo se exige $B_i>Q_{i-1}$. Para cualquier pasado admisible, la ley residual de $B_i-Q_{i-1}$ es $1+\mathcal G(b)$, independiente de $A_i$ y del futuro estricto. Además $Q_i=A_i$. Por tanto la ley del segmento desde $i$ incluido se reinicia como en cero y es la misma para cada valor de $i$ y cada historia de ciclos completados. Sumando en $i$ y usando la finitud de las distancias se obtiene independencia con idéntica ley de los ciclos de índices no negativos, incluidos sus largos y todos sus pares internos.

Para una prueba acotada $\psi$ de la pareja completa de gradientes $g$, la estacionariedad espacial da
$$
 \mathbb E_*^\circ\psi(\theta_{S_1}g)
 =\sum_{k\ge1}\mathbb E_*^\circ
       [\mathbf1_{\{S_{-1}=-k\}}\psi(g)]
 =\mathbb E_*^\circ\psi(g).
$$
En cada sumando se trasladan el éxito en cero, el éxito en $k$ y la ausencia de otros entre ambos. La partición es exhaustiva por [243, §4]. Este traslado corre en uno los índices de los ciclos. Cualquier lista finita de índices puede llevarse a índices no negativos, lo que prueba la afirmación bilateral. Se usa la ley por sitio ocupado, sin ponderar por longitud ni por masa.

## 3. Segundo momento y selección de intervalos

Escribiendo $\alpha=\mathbb E_*^\circ f_0$, en ley ordinaria $\mathbb E Y_i=p_*\alpha-\alpha(b-a)/(1+b)=0$. Bajo la ley por sitio,
$$
 V_j=f_{S_j}-\alpha\,\xi_{S_j}/(1+b),\qquad
 \mathbb E_*^\circ\frac{\xi_{S_j}^2}{(1+b)^2}
               =1+\frac{b}{1+b}\le2 .
$$
Así $V_j$ está centrada con segunda norma uniforme, incluso si $p_*$ es muy pequeño. Sus datos locales se reconstruyen a partir de los ciclos $j-w,\ldots,j+w$, contando posiciones relativas al comienzo del ciclo $j$. La longitud mínima uno cubre también el caso en que la última posición de la ventana es un éxito.

En la expansión del cuadrado, cada fila anclada en $i$ se anula cuando $\xi_i=0$. En presencia se traslada a cero y se paga $p_*$. Los sitios a la derecha dentro de $I$ se enumeran exactamente por $j\ge1$ con $S_j\le d=\max I-i$. El corte en $|I|$ basta. Los primeros $2w$ términos cuestan $O(w)$ por Cauchy–Schwarz. Para $j>2w$, tanto $V_0$ como $S_{j-w}$ son medibles con los ciclos de índice $<j-w$. Su independencia de $V_j$ centrada justifica reemplazar el indicador por el de $S_{j-w}\le d$ para anular esa esperanza.

La diferencia exige $D_j=\{S_{j-w}\le d<S_j\}$, medible con los ciclos de índice $<j$. Aunque $V_j$ puede depender de ellos, su mayorante $1+\xi_{S_j}/(1+b)$ tiene media dos y es independiente de ellos. Si $S_l\le d<S_{l+1}$, la diferencia sólo puede ocurrir para $l<j\le l+w$. Por tanto
$$
 \sum_{j>2w}\mathbb E_*^\circ
     [|V_0V_j|\mathbf1_{D_j}]
 \le 2\,\mathbb E_*^\circ\!\left[|V_0|\sum_{j>2w}\mathbf1_{D_j}\right]
 \le 2w\mathbb E_*^\circ|V_0|.
$$
La cota $2w$ del texto se entiende antes del factor dos de los términos cruzados. Con ese factor se usa $4w\mathbb E_*^\circ|V_0|$. Para $w=0$ la diferencia es vacía. Sumando las filas se obtiene (3).

Para cada nivel diádico hay a lo sumo dos bloques maximales por componente de $E$, pues los hermanos contenidos en ella se fusionan. Cauchy–Schwarz controla la suma en valor absoluto en ese nivel por
$$
 \left(2k\sum_{Q\subset I\text{ del nivel}}
                    \left|\sum_{i\in Q}Y_i\right|^2\right)^{1/2}.
$$
La familia de la derecha es determinista, disjunta y de largo total $\le m$. Jensen, (3) y los $1+\lfloor\log_2 m\rfloor$ niveles dan (4), incluso sin que $m$ sea potencia de dos.

**Precisión de alcance.** Escribiría en §3 que $I$ es determinista y la prueba real $f$ se fija antes de observar los datos. La constante es uniforme en esas elecciones. En (4) la unión $E\subset I$ puede elegirse con todos los datos. Permitir un traslado arbitrario de $I$ dependiente del ambiente sería falso. Con $w=0$, $f=1$ y $m=k=1$, se podría elegir como único punto el primer sitio positivo con $\xi_i\ge R$, finito casi seguramente por [243, §4]. Entonces $|Y_i|\ge R/(1+b)-1$ para $R$ arbitrario a parámetros fijos.

## 4. Acoplamiento en radio creciente

Para una exponencial unitaria $X$, la cola de $\lfloor X/\log(1+1/u)\rfloor$ en $k\ge0$ es $z_u^k$. La construcción independiente en todas las coordenadas frescas realiza las dos leyes en una sola pareja de listas. Para radio $w$ bastan $4w+3$ exponenciales. El costo de exceder $L$ es a lo sumo $(4w+3)e^{-L}$. Por $u\le1/\log(1+1/u)\le u+1$, dentro del recorte cada dato escalado cuesta a lo sumo $(1+L)\eta$, salvo un factor constante al sumar la unidad en cero.

En ambos sentidos el error de estado después de $s$ pasos es a lo sumo $(1+2s)(1+L)\eta$ por la propiedad Lipschitz de la parte positiva. La lectura de los dos gradientes agrega a lo sumo un múltiplo fijo de esa cota. Para los indicadores se compara la exponencial de $B_i$ a la derecha o de $D_i$ a la izquierda con el estado de referencia anterior al paso. Son independientes antes de imponer el recorte, incluso para la actualización inversa que usa los índices mayores que $i$. La densidad acotada por uno da costo $\le 2r$ por comparación a distancia $\le r=C(w+1)(1+L)\eta$, incluidos los posibles empates discretos. Se suma sobre $2w$ pruebas. Cero está ocupado casi seguramente en ambas leyes. Queda (5) con los dos costos indicados, para cada $w,L$ y simultáneamente en la ventana.

Como control del régimen de [244, §1], allí $\eta=2m^{-1/2+2\beta}+1/M$ y $M^{-1}\le K^{-1000}$. Para $w=\lceil m^{1/50}\rceil$ y $L=2\log m$ ambos costos tienden a cero con potencia, incluido el segundo, de orden $O(m^{-1/2+2\beta+1/25}\log m)$. La comparación es de gradientes escalados e indicadores y no exige uniformidad en el tiempo de observación dentro de una misma realización.
