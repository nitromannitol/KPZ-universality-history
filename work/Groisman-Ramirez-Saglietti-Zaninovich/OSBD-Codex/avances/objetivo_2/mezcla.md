# Aproximación de bloques enteros y mezcla con el exterior en variación total

**Hipótesis.** (CU) localmente en la pendiente $\rho$ de un compacto interior $K$. Se usa el equilibrio ordinario en tiempo cero visto desde filas fijas. En los dos ambientes se usa el desempate inferior consistente en todos los destinos. Esta prueba usa [cobertura](cobertura.md) y no necesita la identificación del paisaje. Es una extensión del problema de predicción de [G, §12](../../notas/G/OSBD_RepQ_mejora_polinomica.md). La observación del bloque incluye todos los gradientes enteros.

Sean $n,d\ge1$ enteros y
$$
     X=(\eta_1,\ldots,\eta_n),\qquad
     Y=(\eta_i:\ i\le-d\ \text{o}\ i\ge n+d).
$$
Con distancia de variación igual al supremo de la diferencia de probabilidades de sucesos,
$$
 \boxed{\quad
 d_{\rm TV}\big(\mathcal L(X,Y),\mathcal L(X)\otimes\mathcal L(Y)\big)
              \le C_K\min(1,\sqrt{n/d}).
 \quad}
 \tag{BloqueTV}
$$
La cota es para un bloque finito contra los dos semiejes completos. No implica que la distancia de variación entre las leyes de dos semiejes y su producto tenga esa tasa. La misma estimación vale para el error medio de predicción en variación total de la ley de $X$ dada $Y$, por desintegración sobre el alfabeto numerable de $X$.

## 1. Dos copias con un tubo común

Ponemos $c=v'(\rho)$, $M$ entero grande, $1\le n\le R\le M$, con $R$ entero. Tomamos dos ambientes de Poisson con sus equilibrios de pendiente $\rho$. Cada ambiente por separado tiene su ley ordinaria, y ambos coinciden en los relojes del tubo
$$
    \mathcal U_R=\{(i,s): -R^{3/2}\le s\le0,\ |i-cs|\le 4M\}.
$$
No se pide independencia de los relojes fuera del tubo entre los dos, ni independencia de sus pasados entre sí. Con $X_x$ el vector de gradientes en $(x,x+n]$ de la primera versión y $X'_x$ el de la segunda,
$$
 \boxed{\displaystyle
   \left\|\frac1M\sum_{x=0}^{M-1}\mathbf1_{\{X_x\ne X'_x\}}\right\|_p
          \le C_{K,p}\sqrt{n/R},\qquad 1\le p<\infty .}
 \tag{Copia}
$$

**Ensayo a una duración menor.** Basta probar la cota para grupos de $R$ comienzos consecutivos con primer sitio en $[0,M-1]$, dividiendo por $R$ en cada grupo y completando el último. Para completar sin acercarnos al borde del tubo también se puede usar como último grupo el de comienzos $M-R,\ldots,M-1$, superponiéndolo al anterior. Usaremos grupos contenidos en $[0,M-1]$.

En el primer ambiente construimos los dos equilibrios adicionales de pendientes $\rho\pm h$ en los mismos relojes. Sea $u\ge u_0$ grande y
$$
      u\le U=\min(h_0\sqrt R,R/n),\qquad
      r=R/u,\qquad t=r^{3/2},\qquad h=u/\sqrt R .
$$
Se fija $h_0>0$ suficientemente chico para permanecer en una ampliación interior de $K$. Se tiene $n\le r$, $h\sqrt r=\sqrt u$, $h t=R/\sqrt u$. Partimos el grupo en a lo sumo $C u$ subgrupos de $\le\lceil r\rceil$ comienzos. Para cada uno todos los extremos de altura usados en los incrementos de las ventanas están en un intervalo de filas $[a,b]\subset[0,2M]$ de largo $\le 3r$.

En $[-t,0]$ queremos lo siguiente para las tres entradas, las dos adicionales y la de pendiente $\rho$ en el segundo ambiente.

1. Las trayectorias elegidas hacia las dos filas extremas de cada subgrupo permanecen en $\mathcal U_R$.
2. El origen hacia $b$ de la pendiente $\rho+h$ queda a la izquierda del origen hacia $a$ de la copia de pendiente $\rho$. El origen hacia $b$ de esta última queda a la izquierda del origen hacia $a$ de la pendiente $\rho-h$.

Para obtener las dos condiciones basta que cada una de las trayectorias extremas esté en el tubo respecto de su **propia** característica de radio $\gamma\sqrt u\,r$, con $0<\gamma<\kappa_K/4$ en la ampliación. En efecto por (CU) las diferencias de las posiciones características al comienzo son de al menos $\kappa_K h t$ antes de incluir los desplazamientos de los destinos. Se absorbe $3r$ aumentando $u_0$. Para el confinamiento, la desviación adicional de las rectas respecto de las de pendiente $\rho$ es a lo sumo $\Gamma_K h t$, y $(\gamma+\Gamma_K)R/\sqrt u$ es menor que $M$ para $u_0$ grande. Por (TubM) de [G] a potencia tres y unión en los subgrupos, el fallo de este ensayo para el grupo entero cuesta $C_{K,q}u^{-q}$ para cada $q$. Se invocan sólo las probabilidades marginales. Si se usa la versión con restricción sobre el radio, basta reducir $h_0$, pues $\gamma\sqrt u\,r/t=\gamma h$.

**Intercambio.** En el éxito, por orden hacia los destinos, esas condiciones dan caminos en el tubo y orden de orígenes para todos los pares requeridos. Los elegidos a extremos interiores quedan entre las dos trayectorias extremas de su propia entrada. Para $a\le i<j\le b$ la trayectoria de $\rho+h$ hacia $j$ y la de la copia hacia $i$ se encuentran. Intercambiar las colas da
$$
           h^{\rho+h}_j(0)+h'^\rho_i(0)
                  \le h^{\rho+h}_i(0)+h'^\rho_j(0).
$$
La entrada anterior a $-t$ de cada camino se conserva en su ambiente. Todos los cobros usados en los sufijos se pueden transportar porque los dos trayectos se mantienen en los relojes compartidos. El encuentro se puede tomar justo antes o después de una marca. Con la otra comparación obtenemos para cada gradiente de las ventanas del grupo
$$
                        \eta^{\rho-h}\le\eta'^\rho\le\eta^{\rho+h}.
$$
El mismo encaje para $\eta^\rho$ en el primer ambiente vale por el acoplamiento ordinario incluso sin el ensayo. En consecuencia, en el éxito la cantidad de comienzos donde las dos listas difieren se mayora por la cuenta de discrepancias en ventanas deslizantes entre $\rho-h,\rho+h$. Según (Deslizante) de [cobertura](cobertura.md), la norma $2p$ de esa cuenta, dividida por $R$, es $\le C_{K,p}\sqrt{n/R}(1+u)$.

**Sumación.** Si $U<u_0$ basta la estimación trivial aumentando la constante, pues $R/n$ está acotado en función de $u_0,h_0$. En los demás casos usamos $u=u_0,2u_0,4u_0,\ldots$ hasta $U$. En el primer éxito posterior al ensayo inicial hubo un fallo en $u/2$. Por Hölder el costo en norma $p$ del término correspondiente es a lo sumo $C_{K,p,q}\sqrt{n/R}(1+u)u^{-q/(2p)}$. El primer ensayo no precisa ese factor de fallo. En ausencia de éxitos basta el costo del último fallo a potencia $1/p$, que es $\le C_{K,p}\sqrt{n/R}$ tomando $q$ grande, pues $U\ge\min(h_0,1)\sqrt{R/n}$. La suma diádica tiene el orden pedido. El argumento seguido de la desigualdad triangular sobre grupos demuestra (Copia). Reducir la duración en cada ensayo permite que los dos comparadores quepan en **el mismo tubo** incluso para $R=M$.

## 2. Un exterior común a todos los desplazamientos

Sea $M$ potencia de dos. Utilizamos como exterior auxiliar
$$
                      Y_*=(\eta_i: i\le-8M\ \text{o}\ i\ge8M).
$$
Para cada $R\le M$, sea $\mathcal A_R$ la información de los relojes en $\mathcal U_R$. Construimos $Y_*^{(R)}$ con el mismo ambiente salvo que se remuestrea $\mathcal U_R$ independientemente, manteniendo todos los relojes fuera. Tiene la ley de $Y_*$ y es independiente de $\mathcal A_R$. Para todo $q>0$,
$$
           \mathbb P(Y_*^{(R)}\ne Y_*)\le C_{K,q}(R/M)^q .
 \tag{Exterior}
$$
En efecto, para $R\ge1$ se pide (TubM) hacia las dos filas $-8M,8M-1$ con radio $2M$ en toda la duración $R^{3/2}$, en los dos ambientes. Se incluyen ambos lados de los saltos en el tubo. Por orden, todos los destinos más exteriores tienen caminos elegidos que no usan ningún reloj de $\mathcal U_R$. El perfil a la entrada de esa losa es el mismo. Evaluando cada trayectoria en ambos ambientes y en los dos sentidos se obtienen alturas idénticas en todas esas filas con ancla común, lo cual incluye los gradientes de $Y_*$. El costo de los cuatro ensayos es el indicado. Para $R=0$ usamos la información trivial y ponemos $Y_*^{(0)}=Y_*$.

Para $x=0,\ldots,M-1$ sea $\pi_{x,R}=\mathcal L(X_x\mid\mathcal A_R)$, con $\pi_{x,0}$ la ley ordinaria, y
$$
       B_R=\frac1M\sum_{x=0}^{M-1}d_{\rm TV}(\delta_{X_x},\pi_{x,R}).
$$
Tenemos para $R\ge n$ entero $\|B_R\|_2\le C_K\sqrt{n/R}$ por (Copia). En efecto podemos conservar $\mathcal U_R$ y tomar todos los demás relojes independientes del ambiente original. Condicionado en éste, la ley de cada lista nueva es $\pi_{x,R}$ y su probabilidad de diferir de la original es la distancia escrita. Se usa Jensen sobre el promedio. Para todo $R$ se tiene además $B_R\le1$.

## 3. Telescopio de las leyes condicionales

Para funciones borelianas arbitrarias $\phi_x$ con valores en $[0,1]$ de la lista interior y el exterior común queremos acotar
$$
 \frac1M\sum_x\mathbb E\int\phi_x(v,Y_*)\,(\delta_{X_x}-\pi_{x,0})(dv).
$$
Se separa primero $\delta_{X_x}-\pi_{x,M}$ al costo $\mathbb E B_M$. Para el resto usamos $R=M,M/2,\ldots,1$ y $R'=R/2$ si $R>1$, $R'=0$ al final. En cada diferencia $\pi_{x,R}-\pi_{x,R'}$ la esperanza es cero al probar con $\phi_x(v,Y_*^{(R)})$, por independencia de las dos leyes aleatorias respecto del exterior remuestreado y porque tienen la misma media. Por tanto la contribución en valor absoluto es a lo sumo
$$
   2\,\mathbb E\left[\mathbf1_{\{Y_*\ne Y_*^{(R)}\}}(B_R+B_{R'})\right]
       \le C_{K,q} (R/M)^q\sqrt{n/R}.
$$
Usamos (Exterior) a orden $2q$, Cauchy–Schwarz y la desigualdad triangular para las distancias. También vale si $R'<n$ aumentando la constante. La suma diádica para $q>1/2$ da $C_K\sqrt{n/M}$. El promedio sobre los comienzos fue necesario para multiplicar por la **misma** excepción del exterior.

Por último, si $d\ge32n$ elegimos $M$ la mayor potencia de dos $\le d/16$. Para cada $x$ del promedio, el exterior trasladado de la afirmación está contenido en $Y_*$. Usamos en $\phi_x$ la misma prueba de (BloqueTV) trasladada junto con el bloque y mirando sólo ese subvector de $Y_*$. Por estacionariedad todos los términos originales del promedio son la misma diferencia de esperanzas. Tomando supremo se obtiene (BloqueTV). Para $d<32n$ basta la cota trivial.

## 4. Dos distinciones

El argumento parte de la comparación por cruces y del telescopio de [G, §§12.1–12.2](../../notas/G/OSBD_RepQ_mejora_polinomica.md). Allí la cota para funciones Lipschitz en la distancia de suma da en particular $C_K n/\sqrt d$ para listas de $n$ gradientes. Para las listas **consecutivas**, (Copia) usa que el costo de una desigualdad entera en la lista se puede controlar por la presencia de una discrepancia en la ventana y por el segundo momento de su número de traslaciones. La cota $C_K\sqrt{n/d}$ de aquí es para funciones acotadas arbitrarias y no cuesta un factor por todas las coordenadas.

La aproximación de un bloque interior por una única losa de relojes independientes del exterior no bastaría para el exponente escrito. En (Exterior) a $R=M$ no hay una excepción pequeña. El telescopio preserva en cada paso el costo de comparación de las listas, incluidas las duraciones más largas. No se ha deducido aquí una ganancia $o(d^{-1/2})$ a longitud fija para todo test medible del exterior.
