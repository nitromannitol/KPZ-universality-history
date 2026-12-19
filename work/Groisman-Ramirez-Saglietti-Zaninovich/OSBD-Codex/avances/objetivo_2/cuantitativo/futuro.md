# Comparación del tramo posterior desde un ancla

## 1. Una sola comparación para muchos destinos

Sea $S$ grande y $t\ge S$ una duración física posterior. Se miden las filas en el origen del corte de empalme y se toma una familia de destinos
$$
                   |j-ct|\le A t^{2/3},\qquad A\ge1.
$$
Con $r_0,c,\sigma,\tau$ como en [entrada](entrada.md), para $y=i/(\tau S^{2/3})$ escribimos
$$
              G_j(y)=
        \frac{H_{0,t}(i,j)+r_0(j-i)-t v(r_0)}{\sigma S^{1/3}} .
$$
La división usa $S$, aunque el tramo tiene duración $t$. Fijemos $\epsilon>0$. Hay $C_\epsilon,d_\epsilon>0$ tales que si
$$
           C_\epsilon A\le D\le d_\epsilon S^{1/3},
$$
salvo probabilidad $\le C_\epsilon e^{-d_\epsilon D^3}$ se tiene acceso desde cero a todos esos destinos y simultáneamente para todos ellos y todas las filas $i\in\mathbb Z$
$$
          G_j(y)-G_j(0)\le D^2+\epsilon D|y|.
 \tag{Futuro}
$$
Sólo se usa este régimen de $D$ grande frente a $A$. Las constantes son locales uniformes para direcciones interiores.

## 2. Inversión y orden en el ancla

Adaptamos [C, §§13.1–13.2, (Rev) y (Anc)](../../../notas/C/OSBD_covarianzas_KPZ.md) al equilibrio ordinario y a las dos duraciones. Sea $B(p,q)$ el premio en los relojes reflejados en tiempo y espacio de la lista más larga de marcas en orden temporal, empezando en $p$, terminando en $q$ y visitando las filas en pasos cero o uno, con valor $-\infty$ sin lista. Es una semilla que nace en la primera marca de $p$ con premio uno. Por inversión de las palabras,
$$
                     H_{0,t}(i,j)=\max_{q=0,-1} B(-j,q-i)
                           \qquad (i<j).
$$
En efecto la primera marca puede cobrarse en $i$ o en $i+1$ y la última está en $j$. Las listas permiten completar cobros verticales. Para $i>j$ ambos lados son $-\infty$. Para $i=j$ la igualdad vale salvo que no haya ninguna marca en la fila. Con costo $\le C e^{-dt}$ podemos suponer al menos una marca en cada fila $j$ consultada y acceso de $-j$ a $q=0,-1$ para $B$, pues $A t^{2/3}\le(d_\epsilon/C_\epsilon)t$ y se mantiene un margen interior al elegir estas constantes. Se requieren a lo sumo $(1-\nu)t$ anillos sucesivos con esperas exponenciales independientes de media uno para algún $\nu>0$. Basta unión sobre $O(t)$ filas.

Tomamos en los relojes reflejados dos equilibrios ordinarios a pendientes $r_\pm=r_0\pm a$, con $a=\gamma D S^{-1/3}$ y $\gamma>0$ pequeño fijo según $\epsilon$. Escribimos $h^\pm$ para las alturas finales. Las entradas son independientes de los relojes. Con probabilidad de fallo $\le C_\epsilon e^{-d_\epsilon D^3}$, para $q=0,-1$ cada óptimo de $h^+$ en $q$ parte estrictamente a la izquierda de **todos** los $-j$, y cada óptimo de $h^-$ en $q$ parte estrictamente a la derecha de todos ellos.

En efecto (CU) da $|v'(r_\pm)-c|t\ge \kappa a t$. Por (TuboLosa) de [losa](../tasas/losa.md) en cada dirección propia y $y=(b a t^{1/3})^2$ con $b>0$ fijo suficientemente pequeño, los orígenes respectivos distan de $q-v'(r_\pm)t$ a lo sumo $\kappa a t/3$, incluyendo el redondeo, salvo costo $C e^{-d b^3 a^3t}$. Se usa $a t^{1/3}=\gamma D(t/S)^{1/3}$ grande frente a $A$ y $a$ pequeño en el compacto ampliado. Sólo se han controlado cuatro ganadores o familias de ganadores. La estimación no requiere unión sobre los $j$ a este costo.


## 3. Incrementos estacionarios después del cruce

Si $i\ge0$ y $B(-j,q-i)$ es finito, cruzamos uno de sus caminos con el del equilibrio $+$ hacia $q$. El camino de equilibrio se origina a la izquierda de $-j$ y termina a la derecha en sentido amplio del destino de la semilla. No puede entrar en $-j$ antes de la primera marca de esa fila. En el nacimiento está a la izquierda o coincide con la semilla, y desde allí hay un encuentro. Para $i\le0$ se cruza con el equilibrio $-$, que empieza estrictamente a la derecha de la semilla y sigue a su derecha al nacimiento. El intercambio en el encuentro da
$$
       B(-j,q-i)-B(-j,q)\le h^\pm_{q-i}-h^\pm_q
$$
con el signo correspondiente. Se conserva el convenio de la marca natal aun si el encuentro ocurre en esa misma marca, intercambiando los tramos posteriores. La desigualdad vale también si el primer precio es $-\infty$.

Para cada una de estas dos pendientes y cada ancla $q$, por estacionariedad y (Ventanas) de [coeficiente §2](../coeficiente.md), con el mismo tipo de excepción,
$$
          h^\pm_{q-i}-h^\pm_q-r_\pm i
                      \le \sigma D^2 S^{1/3}+a |i|
                 \qquad\text{para todo }i .
$$
En efecto $a \sigma D^2 S^{1/3}=\gamma\sigma D^3$. Restar $r_0 i$ en la comparación de los precios deja a lo sumo $\sigma D^2 S^{1/3}+2a|i|$. La desigualdad se conserva al tomar el máximo en $q$ en los dos miembros de la diferencia de precios de listas. Al dividir por $\sigma S^{1/3}$ se obtiene (Futuro) eligiendo $2\gamma\tau/\sigma\le\epsilon$ uniformemente. Así se evita cualquier hipótesis adicional de [C] sobre la ley de un perfil inclinado.

