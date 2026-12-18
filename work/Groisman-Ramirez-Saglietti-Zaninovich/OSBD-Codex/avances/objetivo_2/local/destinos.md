# Renovar el final de una entre varias observaciones

## 1. Datos y precisión

Trabajamos bajo (CU) en un compacto interior con margen. Usamos las coordenadas de [campo](campo.md) y los relojes ordinarios de Poisson a tiempos deterministas. Sean $R>1$, $\Delta>0$, $m\ge1$ fijos,
$$
 \begin{aligned}
     v_j&=(x_j,s_j;y_j,t_j)\in\mathcal K_R,\qquad t_1\le\cdots\le t_m,\\
     &\max(|y_i-y_j|,|t_i-t_j|)\ge\Delta\qquad(i\ne j).
 \end{aligned}
 \tag{Destinos}
$$
No hay restricción de separación en los orígenes. En particular se admiten una sola semilla y llegadas a un tiempo común. Sea $B=T^{1/3}$, $b_0=\sigma B$, $a_j=\lfloor cTs_j+\tau B^2 x_j\rfloor$, $d_j=\lfloor cTt_j+\tau B^2 y_j\rfloor$. Denotamos por $N_j=H^+_{Ts_j,Tt_j}(a_j,d_j)$ el entero, por $h_j=\rho(d_j-a_j)-T(t_j-s_j)v(\rho)$ su corrección y por $X_j=(N_j+h_j)/b_0=A_T(v_j)$ el valor visto en el campo crudo. Reservamos $\mathcal A_T$ para el campo interpolado. No se exige que los $v_j$ sean vértices de la red de interpolación.

Fijemos una observación $i$. Sean $W=W(X_1,\ldots,X_{i-1})$ un peso medible tal que
$$
               \mathbb E|W|\le C,\qquad \|W\|_\infty\le C Q^A
$$
para un $A<\infty$ fijo, y $F$ una función de $(\mathcal A_T,X_{i+1},\ldots,X_m)$ de módulo y constante Lipschitz a lo sumo uno para la máxima de las normas uniformes y absolutas. El peso se entiende definido en toda la red posible de valores, con esa cota puntual. Las funciones pueden depender de $T,Q$ y de los parámetros deterministas. Para $Q$ grande, $Q\le C_0 b_0$, usamos $K_Q$ de [bandas §1](bandas.md) con frecuencia en la escala $b_0$ y $c_2 Q<\pi b_0$, o $J_Q$ de esa nota con $B$ sustituido por $b_0$ y $\pi b_0/8\le Q<\pi b_0/4$. En el segundo caso pedimos $z\in(h_i+\mathbb Z)/b_0$. Para algún $\beta>0$ independiente de $A$,
$$
               \boxed{\displaystyle
                    |\mathbb E[W F K_Q(X_i-z)]|\le C_A Q^{-\beta}.}
 \tag{DetalleDestino}
$$
La misma notación engloba el último núcleo. La caja para el campo del test se puede ampliar de antemano. Las constantes admiten uniformidad en (Destinos). El umbral y la constante pueden depender de $A$.

## 2. Dos copias complementarias

Fijemos $d=3/2$, $\nu>3/4$ y los parámetros de [doble](doble.md) para este $d$, imponiendo además $\alpha<(1-\nu)/100$. Tomemos $\xi=1/32$ y $0<w<\xi/16$. Escribimos
$$
           S=TQ^{-3w},\quad B'=S^{1/3},\quad
           Q'=QB'/b_0=Q^{1-w}/\sigma.
$$
Se tiene $Q'\le C_0 B'$. Una banda de parámetro $Q$ en la unidad $b_0$ se convierte exactamente en una de parámetro $Q'$ en la unidad $B'$, con factor multiplicativo $b_0/B'$. Esto vale también para $J_Q$, pues ambos extremos de la integral se transforman en $\pm\pi B'$.

En la losa de tiempos $[Tt_i-S,Tt_i]$ usamos la región determinista
$$
        \mathcal D=\{(r,u):|r-d_i-c(u-Tt_i)|\le 4D(B')^2\},
           \qquad D=Q^{a}.
$$
Aquí $a>0$ es menor que $w$, suficientemente pequeño para que $D\le (Q')^{\alpha_0}$ en [observables §1](observables.md) con pérdida en (NormaBanda) menor que $\xi/4$. En particular $\alpha_0<\alpha$. Desdoblamos los relojes en dos muestras ordinarias e independientes de la losa. La primera, llamada activa, toma los originales en $\mathcal D$ y una copia independiente fuera de ella. La segunda toma dichos originales fuera y la copia dentro. Los relojes fuera de la losa se conservan. El exterior para la prueba será la segunda muestra y todo lo que cae fuera de la losa. Dado este exterior se recuperan los relojes globales originales combinándolo con la muestra activa. La segunda muestra prolongada por los relojes fuera de la losa también es un ambiente ordinario.

Sea $\widetilde W$ el peso anterior calculado en ese último ambiente. Es exterior y de la misma ley que $W$. Salvo costo rápido en $Q$, coinciden. En efecto los tiempos de llegada $\le Tt_i-S$ no se ven afectados. Para las otras llegadas anteriores se tiene $|y_j-y_i|\ge\Delta$ en cuanto $Q^{-3w}<\Delta$. En los dos ambientes aplicamos (Cuerdas) de [cuerdas §1](cuerdas.md) con duración $T(t_j-s_j)$, escala mínima $S$ y exponentes de radio y tolerancia $a/2$. Las hipótesis tienen margen porque $B\ge c_0 Q$ y $B'\ge c_0Q^{1-w}$. Las puntas son accesibles salvo costo rápido por (PisoCaja). En los últimos $S$ tiempos los ganadores quedan en el radio $C Q^{a/2}(B')^2$ de la recta de llegada de velocidad $c$, disjunto de $\mathcal D$ con un margen de más de dos filas. El cobro y la validez de cada uno de esos caminos se preservan al cambiar de muestra. Esto da la igualdad de valores en ambos sentidos. El argumento sirve aunque algunas fechas de llegada disten entre sí menos que $S/T$ en la escala macroscópica.

En el corte $u_0=Tt_i-S$, para $|r-d_i+cS|\le D(B')^2$ tomamos el dato
$$
        f_r=H_{Ts_i,u_0}(a_i,r)+\rho(r-a_i)-(u_0-Ts_i)v(\rho).
$$
Eliminamos los inaccesibles. Si la lista es vacía, fijamos en su lugar un precio con el mismo residuo, por ejemplo con cero en lugar de $H$ en la fila más próxima al centro. Este evento tiene costo rápido por (PisoCaja) aplicado a una pareja de puntas deterministas. El dato es exterior. En la activa consideramos
$$
         M=\max_r\{f_r+H_{u_0,Tt_i}(r,d_i)+\rho(d_i-r)-S v(\rho)\}.
$$
Tiene la forma de [valor](valor.md) y residuo $h_i$ módulo uno. En la muestra global original y en la prolongación completa de la activa, los ganadores para $v_i$ pasan por la ventana del corte y quedan en el interior de $\mathcal D$ en todo el tramo final, salvo costo rápido por el mismo argumento. La composición y el transporte entre esos dos ambientes dan $X_i=M/b_0$ en el éxito. Se toma prueba nula si $M=-\infty$. En las sustituciones de este apartado las excepciones se pagan **sin condicionar**, incluso multiplicadas por $C Q^{1+A}$, porque las pruebas geométricas admiten cualquier potencia de error.


## 3. Efecto de renovar sobre el campo original

En la muestra activa de duración $S$ introducimos las $K=O(\log Q')$ renovaciones completas de [doble §2](doble.md) para $Q'$. Son intervalos deterministas disjuntos de duración
$$
          s'=S(Q')^{-3\nu},\qquad b'=(s')^{1/3}
                           \asymp BQ^{-\ell},\qquad
               \ell=w+(1-w)\nu .
$$
Los subíndices $0,1$ corresponden a antes y después de estas renovaciones. En cada caso formamos los relojes globales con la región $\mathcal D$ de la activa y el resto del exterior como antes. Los dos ambientes globales son marginalmente ordinarios. Difieren sólo en parte de las franjas de renovación.

Para los tests $F_j$ evaluados en esos ambientes se tiene
$$
                    \mathbb P\{|F_0-F_1|>C Q^{-\xi}\}\le C_p Q^{-p}
                       \qquad(p>0).
 \tag{RenovarParte}
$$
Detallamos la aplicación de [campo §2](campo.md) porque cambia la duración de la renovación. Usamos (ModuloLocal) con $\omega=1/4$ en la caja ampliada para ambas muestras. Desplazamos los tiempos de la red de paso $Q^{-1/4}$ que entren a una de las renovaciones al extremo izquierdo de ésta. El desplazamiento es $O(Q^{-3\ell})$. En los intervalos largos de la red desplazada el número de franjas incluidas es a lo sumo $K$ y no hay franjas cortadas. Aplicamos (Cuerdas) a los pares de esos tiempos con escala mínima $s'$, exponentes de radio y tolerancia iguales a un $\lambda>0$ menor que $(1-\ell)/10$. En efecto $b'\ge c_1 Q^{1-\ell}$ y el cociente de duraciones es polinómico en $Q$. Para las dos muestras, salvo costo rápido, en cada franja utilizada los ganadores entre todas las puntas de la ventana pasan por pares de filas en radio transversal $C Q^\lambda B^2$ con incremento transversal de módulo $\le C Q^\lambda (b')^2$. El precio centrado entre tales filas en la franja completa está entre $\pm C Q^{2\lambda} b'$ en ambas muestras por la unión de celdas de [grupos §2](grupos.md), que ahora cuesta $O(1+Q^{\lambda+2\ell})$ celdas. En particular hay acceso en ambas. Se transporta en las dos direcciones el camino sustituyendo **todo** el tramo de cada franja por uno óptimo. No se intenta conectar en la frontera lateral de $\mathcal D$.

La diferencia de los valores en escala del campo cuesta a lo sumo $C K Q^{2\lambda-\ell}$. Al volver a tiempos arbitrarios en las dos muestras se agrega $C Q^{-1/16}$, también para los vértices de la interpolación. Esto controla simultáneamente el campo interpolado y los valores crudos de las consultas posteriores. Así se obtiene (RenovarParte).

## 4. Integrar en el orden adecuado

El par de la muestra activa y el exterior tiene la misma ley conjunta antes y después de renovar. Por §2 basta estimar
$$
   \frac{b_0}{B'}\mathbb E\left[
             \widetilde W F_1\, K_{Q'}((M_1-b_0z)/B')\right].
$$
En esta fórmula cambiamos primero $F_1$ por $F_0$. En la excepción de (RenovarParte) se usa la cota determinista $C Q^{A+1}$ y la probabilidad ordinaria. En el éxito se cobra $C Q^{-\xi}$ y se elimina el indicador. **Entonces** se condiciona en el exterior, contra el cual $\widetilde W$ es fijo. Por (NormaBanda) con pérdida $\xi/4$, la esperanza condicional del módulo del núcleo es $\le C (Q')^{\xi/4}$, uniformemente en los precios. El costo es $\le C Q^{w-\xi}(Q')^{\xi/4}\mathbb E|\widetilde W|$ más un costo rápido.

Para la esperanza con $F_0$ fijo en la muestra de fondo, se usa dentro de cada exterior la sustitución de $M_1$ por $Y$ de [doble](doble.md). Por (ErrorLocal) y el decaimiento del núcleo fuera del radio de error, su costo dentro de la esperanza condicional es $O((Q')^{1-d})$, exactamente como en [bandas §§1–2](bandas.md). Esto incluye la última banda porque $M_1-b_0 z$ e $Y-b_0z$ son enteros en sus valores finitos cuando se usa $J_{Q'}$. En la expresión restante $F_0$ está fijo al condicionar además en el fondo. La prueba por el producto de los **módulos** de [doble §2](doble.md) sigue dando costo $O((Q')^{1-p})$ para el orden $p$ elegido antes de fijar la constante de $K$. Aquí basta tomar $p=4$ y fijar esa constante una sola vez. Esta estimación se vuelve a integrar contra $|\widetilde W|$, que tiene primera norma acotada.

Así, salvo términos rápidos, el costo total de (DetalleDestino) está acotado por
$$
                  C Q^{w-\xi+(1-w)\xi/4}
                     + C Q^{w-(1-w)(d-1)}.
$$
Podemos tomar $\beta=\xi/2$. La elección pequeña de $a$ en §2 afecta los umbrales, no este exponente. No se ha aplicado (RenovarParte) en ninguna ley condicionada.

