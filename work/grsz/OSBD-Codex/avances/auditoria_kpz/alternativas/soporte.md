# Soporte de la ley de áreas y pesos de contacto

## 1. Enunciado y necesidad

Se usa la convención de [34](../prueba/34_palabra.md), con dos destinos $0,n$ a tiempo cero en el equilibrio ordinario de precio $r$ y
$$
 d\lambda=dP\,\#(di)\,du,\quad u<0,\qquad
 d\nu_n=I\,d\lambda/M_n,\quad I=I_{0n},\quad B=B_{0n}.
$$
$B$ sin subíndice en esta nota es el peso entero. Reservamos $B_t$ para la escala de alturas. La etiqueta es $(I,B)$ y el cociente es $Z_*=B/(2I)$. Escribimos $\pi_{n,r}$ para la ley de la etiqueta en $\nu_n$ y $\pi_r$ para su límite en variación total de [JP1](potencia.md). Conservo $-\infty$ sin acceso. Las alturas, premios y déficits en la prueba están en unidades originales.

El soporte de las etiquetas en cada tamaño $n\ge1$ y en el límite es exactamente
$$
 \mathcal S=\{(pq-b^2/2,b):\ p,q\in\mathbb N_{\ge1},\
                            b\in\{0,\ldots,\min(p,q)\}\}.
 \tag{Soporte}
$$
Más precisamente, para cada $\varepsilon>0$ y compacto interior de precios se tiene
$$
 \inf_{r,\ n\ge1}\pi_{n,r}\{(pq-b^2/2,b)\}
          \ \ge\ \exp\!\big[-C_\varepsilon\{(p+q)\log(2+p+q)+\min(p,q)^{2+\varepsilon}\}\big].
 \tag{Cuota}
$$
La nueva parte usa (CU) ya establecida y el entorno de [JM3](../lecturas/masa_local.md) para controlar todos los tamaños. No interviene en las pruebas de (IB), (CU) o del paisaje. Los dos casos de [N195 §9](../lecturas/integral_factorizar.md), $(1,0)$ y $(p-1/2,1)$, cuentan con una prueba por palabras cortas del mismo orden en el exponente sin (CU).

Si $I>0$, por [Área](../prueba/09_intercambio.md) y [Mitad](../prueba/17_contactos.md) tenemos enteros $x=X_0\ge1$, $y=X_n\ge0$, $q=d_n-d_0\ge1$ y
$$
 I=\int_0^q\min(x,y+s)\,ds,\qquad b=B=\min(q,(x-y)^+).
$$
Tomando $p=\min(x,y+q)$ el integrando es $p-(b-s)^+$ para $0\le s\le q$. Esto incluye $b=0$ y $b=q$. Luego $b\le p$, $p\ge1$, $I=pq-b^2/2$. Al ser el conjunto discreto y cerrado, basta probar (Cuota).

## 2. Dos salidas a un corte dado

Fijados $p,q,b$ en (Soporte), supongamos $w\ge p+q$ entero. Fijemos un corte determinista $t\le0$ y dos filas $k<m$, $m-k\le w$. Sean $P_z,Q_z$ los premios crudos futuros desde $(z,t)$ hacia los dos destinos, con matriz identidad de máximo más suma a $t=0$. Pongo $a=k-1$ y $J=[a-2,m+1]\cap\mathbb Z$. Para los niveles terminales $F,G$ del fondo escribo
$$
 \Delta_F(z)=F-h_z(t)-P_z,\qquad
 \Delta_G(z)=G-h_z(t)-Q_z .
$$
Un infinito en estas diferencias se interpreta como $+\infty$. Consideramos el evento $E_{k,m,t}$ en el fondo ordinario con los siguientes requisitos, para una constante fija $C_0\ge1$.

1. $P_k,Q_m$ son finitos y $\Delta_F(k),\Delta_G(m)\le C_0w$.
2. Se tiene la separación
$$
          (P_k-P_m)+(Q_m-Q_k)\ge q .
 \tag{Salto}
$$
3. Todos los $h_z(t-2),h_z(t)$ de $J$ distan de $h_k(t)$ a lo sumo $C_0w$.

Escribo $E_{k,t}(w)$ para la unión sobre esas $m$. Las tres condiciones tienen sentido también si $1\le w<p+q$ y definen eventos crecientes al aumentar $w$, con el mismo $q$. Denoto por $D_{a,t-1}$ el evento de que el ensayo en la arista $(a,k)$ en $t-1$ tenga precisamente la etiqueta de (Cuota). Entonces
$$
             P(D_{a,t-1})\ge e^{-C w\log(2+w)}P(E_{k,t}(w)).
 \tag{Palabra}
$$
Sólo hay un factor $w$ para la unión, absorbido en el costo.

**Alturas deseadas.** Partimos de un fondo con $E_{k,m,t}$. Sustituiremos los relojes de $J$ en $(t-2,t]$, guardando sin anillos $a-2,m+1$. Anclamos antes de la sustitución y después expresamos todas las alturas restando el nivel original $h_k(t)$. Las tres versiones en $t-1$ se leen en el orden $k,ka,ak$, donde las letras indican la marca única o el orden de dos marcas de ensayo. Ponemos
$$
 d=p+q-b+1,\qquad
 L=(0,p,p+1),\qquad R=(0,p-b,d).
$$
Pretendemos niveles finales del recinto $A_L+L$ en $k$ y $A_R+R$ en $m$, con todas las demás opciones irrelevantes. Dado que $L-R=(0,b,b-q)$, bastará
$$
 Q_k-Q_m+b\le A_R-A_L\le P_k-P_m+b-q.
 \tag{Diferencia}
$$
El intervalo admite un entero por (Salto), incluidos los accesos faltantes. Además $Q_k-Q_m\le h_m(t)-h_k(t)+\Delta_G(m)$ y $P_k-P_m\ge h_m(t)-h_k(t)-\Delta_F(k)$. Así puede elegirse la diferencia de módulo $\le(2C_0+2)w$. Las dos bases se tomarán a distancia $O_{C_0}(w)$ del ancla y suficientemente altas.

**Palabras.** Usaremos $z^l$ para $l$ marcas de $z$ en el orden indicado, sin otras dentro de $J$. En la primera unidad se sube $a-1$ por repeticiones hasta $A-1$, con $A$ entero grande, por ejemplo $A=(4\lceil C_0\rceil+10)w$. Basta restar a $A-1$ el máximo inicial de $a-1,a-2$ para tener el número de marcas. Luego se toca $a$ una vez y $a-1$ otras $d$ veces. Se llega a alturas $A+d-1,A$ en $a-1,a$ y a la altura original de $t-2$ en $k$, menor que $A$. Justo después de los ensayos quedan
$$
 h_a=A+(0,d,d),\qquad h_k=A+1+(0,0,d).
$$

En la segunda unidad hacemos en este orden lo siguiente.

- Damos $q+1$ marcas a $k+1$, una a $k$ y otra a $k+1$. Antes de la última, la fila $k+1$ vale $A+q+2+(0,0,d)$ y la $k$ vale $A+2+(0,d-1,d)$, pues $d\ge2$. Después la fila $k+1$ vale $A+q+3+R$, usando $d-q-1=p-b\ge0$. Seguimos por $k+2,\ldots,m$ en orden creciente. Cada marca toma a la izquierda. Al llegar a $m$ su nivel es $A+q+3+(m-k-1)+R$, también si $m=k+1$. Repetir allí sube su base a $A_R$, pues el vecino izquierdo nunca supera la altura alcanzada. Terminamos así la fila $m$ **antes** de seguir con $k$.
- Fijo $j=2w+2$ y $T_0=A+2+j$. Damos $j$ marcas a $k$, dejándolo en $T_0+(0,d-1,d)$. Ahora damos $j+2-p$ marcas a $a$, lo que lo deja en $T_0+q-b+(0,1,1)$ por el nivel de $a-1$. La siguiente marca de $k$ lo deja en
$$
                      T_0+q-b+1+L.
$$
En la versión central usamos $p\ge1$, admitiendo empate. Por repeticiones en $k$ alcanzamos la base $A_L$.

En los dos sitios de salida podemos satisfacer (Diferencia) aumentando las bases a la vez. En el resto de $J$ las alturas producidas están acotadas superiormente por $C_1 w$ para cierta $C_1(C_0)$ independiente del aumento final. Fuera de $J$ ninguna altura supera la original en $t$ porque $m+1$ se congeló y las filas a la izquierda siguen los mismos relojes. Por la condición 3 y la optimalidad en el fondo, todo competidor distinto de $k,m$ vale a lo sumo $F+(C_1+C_0)w$ y $G+(C_1+C_0)w$ respectivamente. La condición 1 permite que las dos salidas los dominen con bases de orden $w$, todavía con (Diferencia). Así en las tres versiones los terminales son exactamente $A_L+L+P_k$ y $A_R+R+Q_m$ en el ancla indicada. Por [Datos-arista](../prueba/09_intercambio.md), en el nuevo fondo,
$$
            (X_0,X_n,d_0,d_n)=(p,p-b,1,q+1).
$$
El cálculo de §1 da la etiqueta requerida.

**Costo.** La suma de longitudes de las dos palabras es $\le C w$. A exterior fijo cada par de longitudes $f,g$ y cada elección prescrita de palabras tienen probabilidad $e^{-2|J|}/(f!g!)$. Para casi todo exterior con probabilidad condicional positiva de $E_{k,m,t}$ basta que exista un relleno con ese evento. Con él se construyen palabras que funcionan para todo relleno nuevo con esas palabras. Las guardas aseguran que no importen los tiempos individuales y el ancla usada en la construcción es una constante de la muestra testigo. El número de palabras posibles está acotado a $w$ fijo y se puede escoger la primera que funciona. Así se acota la probabilidad condicional de $D$ por abajo por la cuota indicada multiplicada por la probabilidad condicional de $E_{k,m,t}$. Se integra y se toma el máximo en $m$. Esto prueba (Palabra) sin condicionar los anillos nuevos en un evento del interior original.


## 3. Obtención del salto a una escala auxiliar

Para demostrar (Cuota) puedo intercambiar $p,q$ porque el átomo es simétrico en ellos. Elijo los nombres con $q\le p$. Elijo $0<\delta<\min(1/4,\varepsilon)$ y $K=\max(K_0,q)$ entero, con $K_0$ suficientemente grande según el compacto y $\delta$. Pongo
$$
                  w=\lceil K^{2+\delta}\rceil,\qquad
                  S=\lceil K^{3+\delta}\rceil .
$$
En §§3–4 $w$ sirve para preparar $E_{k,t}(w)$. Para aplicar (Palabra) uso $W=\max(w,p+q)$ y $E_{k,t}(w)\subset E_{k,t}(W)$. Es importante que (Salto) sólo requiera $q$. En particular $S^{2/3}/w\le C K^{-\delta/3}$. Para $n\le K^{2+\delta}$ usamos $k=0,m=n,t=0$. Los dos déficits son nulos y el salto es infinito. Por (Dos-puntos) de [61](../prueba/61_conversion.md), con probabilidad $\ge1/2$ vale la condición 3 con $C_0$ fijo grande. En efecto hay $O(w)$ filas y el error por fila tras quitar el plano es $O_l(\sqrt w)$ en norma de cada orden fijo $l$ de momentos. Elegir orden mayor que dos basta. La misma prueba en cada $-1<t<0$ usa este control entre $t-2,t$ junto con la ausencia de anillos en $[0,n]$ de $t$ a cero. Su costo adicional $e^{-(n+1)|t|}$ se absorbe en (Cuota). El futuro impuesto implica la condición 1 ya que para $0,n$ se congelaron sus propias filas, y la condición 2 por falta de acceso cruzado. Integramos (Palabra) en ese intervalo, con arista inicial $a=-1$.

Ahora supongamos $K^{2+\delta}<n\le K^A$ para cierto $A$ grande fijo que se elegirá en §4. Considero el evento marcado $E(i,u)$ de que $t=u+S<0$ y se cumplan las tres condiciones de $E_{k,m,t}$ a radio $w$ para algún $k,m$ con $|k-i|\le 3S$. Afirmo
$$
                       \nu_n(E)\ge c_0>0.
 \tag{Preparación}
$$
Se puede ampliar $C_0$ una vez en esta prueba. Por [61](../prueba/61_conversion.md) se usan después de (CU) $B_v\asymp (1+v)^{1/3}$, $R_v\asymp(1+v)^{2/3}$ y $T_n\asymp n^{3/2}$.

**Ensayo ordinario.** Tomo la separación $(i,u)$ de las dos trayectorias inferiores $X,Y$ de [34](../prueba/34_palabra.md), antes de borrar la marca. La pérdida $D$ de [42](../prueba/42_cambio.md) es la misma en alturas crudas, pues el plano determinista se cancela. Salvo probabilidad que tiende a cero uniformemente cuando crece $K$, se tiene
$$
                     u+S<0,\qquad D(u+S)\ge q .
$$
Para comprobarlo escribo $\rho=(\log n)/(\log K)\in[2+\delta,A]$. Se recubre ese compacto por finitos intervalos abiertos, en cada uno con dos exponentes $a_1,a_2$ fijos tales que
$$
             3<a_1\rho<a_2\rho<3+\delta,\qquad
                  0<a_1<a_2<3/2.
$$
Se puede fijar $\Theta=1/3+\delta/20$ en (Reloj), por (CU). Al centro $\rho_0$ de cada intervalo tomamos $a_2=(3+2\delta/3)/\rho_0$, $a_1=(3+\delta/3)/\rho_0$. Se cumple $2\Theta(3+2\delta/3)<2+\delta$ y así $a_2<1/(2\Theta)$ para aplicar (Cambio-destino). Se conservan los márgenes de las tres desigualdades en vecindades del centro por continuidad. Se toma $\eta<(a_2-a_1)/2$. Existe un índice bueno en la banda y en él $\delta' B_{2^j}\gtrsim K^{a_1\rho/3}\gg K$. Aplicamos monotonía de $D$. La afirmación temporal usa (Volumen) de 42 con exponente de pérdida suficientemente chico, pues $n^{3/2}/S\gtrsim K^{\delta/2}$. También por (Volumen) se acotan $|i|,|u|$ por un polinomio de $K$ para este intervalo de $n$.

Sean $k=X(t),m=Y(t)$ con $t=u+S$. Los elegidos permanecen separados, luego $k<m$. Por la igualdad de los premios sobre los dos caminos,
$$
   (P_k-P_m)+(Q_m-Q_k)=\Delta_F(m)+\Delta_G(k)\ge D(t)
$$
en el ambiente ordinario. Se permiten infinitos. En ese ambiente se tienen además, con probabilidad tendiente a uno,
$$
    |k-i-cS|,\ |m-i-cS|\le w/3,\qquad
    \sup_{z\in J,\ t'\in\{t-2,t\}} |h_z(t')-h_k(t)|\le C w,
       \qquad f_{i+1}(u-)\le w.
 \tag{Tamaño}
$$

Detallo el uso de las cotas en tiempos elegidos. Se amplía el recinto polinómico anterior para incluir todas las filas a distancia $10S+10$ y todas las fechas a distancia $S+10$. En cada intervalo entre enteros consecutivos y desde cada fila se exigen alcances hacia adelante y atrás y premios verticales $\le w/50$ con costo total despreciable por Poisson. Para completar $S$ se puede exigir además alcance hacia adelante $\le 2S$ en cada intervalo entero de duración $S+2$. Así ambos caminos permanecen en la ampliación, por monotonía de las filas y prolongación vertical. En cada intervalo determinista $[\lceil u\rceil,\lfloor t\rfloor]$ posible, para todos los destinos de la ampliación, se impone (Origen-E) con tolerancia $w/10$ en las filas. Los segmentos centrales son óptimos con la entrada de equilibrio de su corte. El costo por destino es $\le C_l(S^{2/3}/w)^l$ a orden $l$ elegido tras conocer el polinomio. Los dos tramos fraccionarios, la unidad de la separación y los redondeos caben en el resto del margen. Para la segunda conclusión se usa (Dos-puntos) en las fechas enteras vecinas sobre todos los pares de filas a distancia $\le w+5$, tiempos a distancia $\le4$. Tras quitar el plano el costo por par a umbral $w$ es $\le C_l w^{-l/2}$. Las fechas reales se encierran por monotonía temporal entre sus vecinas enteras. La última condición se deduce también de (Gradiente) y la inserción de Poisson para las marcas de la ampliación. Todas las uniones son polinómicas.

**Borrado.** Al borrar la separación en la fila $i+1$, cambia cada nivel posterior entre cero y $w$ en valor absoluto por (Tamaño) y contracción. En particular los déficits en $k,m$ hacia sus propios destinos, antes nulos, quedan a lo sumo $w$. Los premios futuros desde $t$ no cambiaron en absoluto. Por eso valen las condiciones de $E(i,u)$ en el fondo tras borrar, eligiendo $C_0$ grande. Por [Borrar](../prueba/37_borrar.md), la arista en el tiempo de la marca retirada tiene $I\ge1/2$. Al integrar por la fórmula de inserción, contando sólo la separación elegida, se obtiene
$$
                2M_n\nu_n(E)\ge 1-o(1).
$$
Esto da (Preparación) por el techo de (Masas). No se requiere que la arista siga siendo una separación en el fondo.

## 4. Transferencia y costo total

Fijo $\gamma>0$ como en [N205 §9](../lecturas/masa_local.md), con la banda inicial de [N201](continuar.md). Tomo $A$ de §3 tan grande que $A\gamma>3+\delta$ y $A>2+\delta$. La condición $E(i,u)$ es medible en $\Xi_{5S}$ de N205 para $K$ grande. En efecto, se usan alturas relativas y cuatro déficits. La diferencia de precios futuros se lee como
$$
     \Delta_F(m)-\Delta_F(k)+\Delta_G(k)-\Delta_G(m),
$$
con los dos términos sustraídos finitos. El requisito $t<0$ ya viene impuesto por esa finitud, pues el registro después de la fecha terminal y en ella usa déficits infinitos. Las fechas consultadas son desplazamientos enteros del punto.

Para $n_0=\lfloor K^A\rfloor$ la caja cabe dentro de $n_0^\gamma$. Por (Entorno-marcado) tras promediar en la ley **marcada** del dato inicial, la diferencia entre la probabilidad de este evento a tamaño $n_0$ y a cualquier tamaño $n\ge n_0$ es $\le C n_0^{-\epsilon'}$ por comparación con una misma ley $\mathcal Q_{r,5S}$. Se obtiene así (Preparación) con constante acaso menor en todo $n>K^{2+\delta}$. En esta transferencia se paga el error de comparación **antes** de imponer las palabras de probabilidad muy pequeña.

Como $M_n\ge1/2$ y la cola de $I$ bajo la marca es uniforme por JP1, el evento $E$ tiene $\lambda$-masa $\ge c_1>0$ restringiendo al rango $I\le C_*$ con $C_*$ fijo suficientemente grande. La unión sobre los desplazamientos de $k$ y el cambio de variables $t=u+S$ dan
$$
 c_1\le(6S+1)\int_{-\infty}^{0}\sum_{k\in\mathbb Z}P(E_{k,t}(w))\,dt.
$$
Aplicamos (Palabra) a radio $W$, trasladamos el índice y la fecha a $a=k-1,t-1$ y usamos Tonelli. En los éxitos la nueva área es $pq-b^2/2\ge1/2$, y $M_n\le C$. Resulta
$$
 \pi_{n,r}\{(pq-b^2/2,b)\}\ \ge\
                 c_2(6S+1)^{-1}\exp[-CW\log(2+W)].
$$
La cuenta para $n\le K^{2+\delta}$ de §3 da lo mismo. Como $\delta<\varepsilon$, se obtiene (Cuota) absorbiendo $K_0$ en la constante. Finalmente se toma el límite con la etiqueta fija.

## 5. Consecuencias para la prueba de factorización

El conjunto de átomos de $Z_*$ consta de cero y de todos los
$$
                    \frac{b}{2pq-b^2},
              \qquad 1\le b\le\min(p,q).
$$
Por ejemplo, para $b>0$ el valor es $\le1/b$. Si $b$ queda acotado y $pq$ diverge, el valor tiende a cero. El único punto de acumulación de los valores positivos es cero. Hay masas uniformemente positivas en cero y en uno. Esto impide reemplazar la etiqueta sin promediar por su media aun muy lejos de la diagonal, y separa en variación total las leyes con punto de densidades $I/M_n$ y $B/v(r)$ respecto de $\lambda$. J47 compara la media condicional de $Z_*$. J84 compara la ley condicional del par. En ambos casos se promedia sobre los exteriores. La estimación funciona aun cuando la etiqueta completa permanece aleatoria.

