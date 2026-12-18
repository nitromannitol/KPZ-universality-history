# Revisión independiente de la cuenta de salidas

**13 de diciembre de 2026. Dictamen favorable a [77, (1)–(7)](77_cuenta_de_salidas.md).** Revisé la versión de prefijo SHA-256 945999110bbe1202. No encontré una implicación inválida en la comparación de medias ni en el paso entre niveles. Para (6) es importante usar el evento simultáneo del que se deduce [74, (5)], como preciso en §4. La uniformidad de (4) es de la esperanza para cada elección determinista de perfiles, con la misma constante. Al final doy un ejemplo que excluye una interpretación simultánea en perfiles elegidos con el ambiente.

## 1. Escalas y leyes de prueba

Tomé como entradas [75, (4)](75_tasa_puntual.md) para la seminorma de [29, (1)](29_varias_sustituciones.md), las estimaciones de [74](74_cortes_con_dos_leyes.md) y la construcción estacionaria de [30, §§2–3](30_caras_brownianas.md). Verifiqué la localización de esta última en el nuevo rango, pues el orden de límites de [30, §1] por sí solo no da la uniformidad de [77].

Para $\ell$ grande se tiene $m_b/3\ge\ell^\kappa$ por $1/(20J)>1/(30J)$. La condición (1) implica $\eta<\kappa/400$ y $300\eta<1/(10000J)$. Además
$$
 \gamma_J-1/3\ge 497/12000,\qquad
 300p_0\eta<300\kappa/(10^6(\nu+1))\le 1/400000 .
$$
Por tanto se absorbe la constante de [75, (4)] en (2). Un intervalo de desplazamientos de longitud $Lw_j$ se lleva al intervalo centrado en cero de longitud $L$ en unidades $w_j$, trasladando ambos tiempos por la misma cantidad determinista. El centro sólo depende de la duración. La variación relativa de ésta respecto de $j\lambda$ es $\le 2L j^{-1/3}=o(1)$. Para aplicar (2) en §2 basta un intervalo común de longitud $2\ell^{4\eta}$ y extender los perfiles por $-\infty$ fuera de sus respectivos intervalos cerrados. En las visitas se aplica el piso cero antes de centrar. El libre de Poisson ya es no negativo en crudo.

## 2. Comparación estacionaria y representantes de las celdas

Sea $K_0=\ell^{4\eta}$, $D_0=\ell^{5\eta}$, $\Lambda=\log(2+\ell)$. En la escala temporal en que la franja nominal dura uno, las derivas de entrada $\sqrt j\pm D_0 j^{1/6}/2$ son positivas para todas las alturas admitidas, por $D_0=o(j^{1/3})$. La actualización de las entradas estacionarias de [30, §§2–3] por las $j$ filas preserva la ley conjunta de sus incrementos. En las coordenadas de [28, (1)](28_suavizado_browniano.md) la varianza es dos y las derivas son $-D_0,D_0$ para $L,U$ respectivamente. Para $z$ determinista el pasado de $U$ y el futuro de $L$ en incrementos son independientes. En la representación de [30, (2)] el pasado del primero es función de incrementos hasta $z$ y los incrementos futuros del segundo son los de $W_-$.

Para cada signo $\sigma=\pm1$ y salida $y$ fija escribo $a=x-y$, $t=1-2aj^{-1/3}$. Al sustraer el valor de la entrada estacionaria en $y$ queda como parte determinista
$$
            \sigma D_0a-\frac{4a^2}{(1+\sqrt t)^2}.
$$
En $a=\sigma D_0/2$ esto vale $(1/4+o(1))D_0^2$ uniformemente. La fluctuación del movimiento es de escala $\sqrt{D_0}$ y la del libre de escala acotada por la ley puntual del residuo. Por las colas de [30, §4] son $o(D_0^2)$ con fallo de orden arbitrario en $\ell$. Para $\sigma=1$ se intenta excluir $x\le K_0$ y para $\sigma=-1$ se excluye $x\ge-K_0$. En esos lados la parte lineal es a lo sumo $D_0(K_0+2)=o(D_0^2)$.

En $1/2\le t\le2$, los errores simultáneos de [30, §4] se acotan por $C_A(\Lambda^2+\sqrt{1+|a|}\Lambda)$ usando $j\le\ell^\nu$. Para cualquier $c'>0$ esto es $\le c'a^2+O_{A,c'}(\Lambda^2)$ y se puede conservar media pérdida cuadrática. Fuera de ese intervalo, la pérdida es $\ge c j^{2/3}(1+t)$. Dividiendo por esta última escala, la parte lineal en módulo cuesta $O(D_0/j^{1/3})$, la oscilación de la entrada $O_A(\Lambda/\sqrt j)$ y el error de la primera línea $O_A(\Lambda^2/j^{2/3})$. En la última cuenta basta que $\sqrt t\log(2+|\log t|)/(1+t)$ sea acotada en $t>0$. En $t=0$ la parte aleatoria de la franja es cero. Todos estos errores son $o(1)$ en las unidades indicadas.

La monotonía de las entradas extremas traslada la exclusión de $x\ge-K_0$ desde la salida más a la derecha a todas las salidas, y la de $x\le K_0$ desde la más a la izquierda. Cruzando con los caminos desde el soporte del perfil se obtiene $L\preceq H\preceq U$ para toda la ventana. El orden de incrementos da
$$
 H(z_j)-H(z_i)\ge
 \begin{cases}
  U(z_j)-U(z_i),&z_j<z_i,\\
  L(z_j)-L(z_i),&z_j>z_i .
 \end{cases}
$$
Las dos minoraciones tienen en ley deriva $-D_0$ al alejarse de $z_i$. Esa ley se emplea sin condicionar al acierto.

La oscilación de $H$ en una celda está dominada por el máximo de las oscilaciones de los dos movimientos en el evento de comparación. La deriva allí cuesta $D_0r\le D_0\sqrt r$. Por reflexión y unión sobre $O(r^{-1})\le C\ell^{1/15}$ celdas, con fallo de potencia arbitraria todas las oscilaciones son $\le C\ell^{6\eta}\sqrt r\le T\sqrt r$ para $\ell$ grande. Si la celda admite un punto a $2T\sqrt r$ del máximo, su representante de máximo de $g_1$ queda a $3T\sqrt r$. Al elegir el representante se usa sólo $g_1$, por lo que la ley en el sitio fijo sigue siendo la indicada. Los máximos finitos en celdas cerradas se alcanzan por semicontinuidad. Una celda donde $g_1=-\infty$ en todos sus puntos nunca es activa.

### 2.1. Costo de cambiar las medias gaussianas

Agrupando por tramos de longitud $D_0^{-2}$ se tienen $O(\ell^{10\eta})$ grupos. En cada uno se usan las clases de residuos del índice de malla módulo $\lceil\ell^{22\eta}\rceil+3$. Dos representantes de una lista resultante están separados al menos $\ell^{22\eta}r$ incluso con celdas truncadas. Una frontera repetida se cuenta en listas distintas. El número de listas es $O(\ell^{32\eta})$.

En una lista ordenada de $k$ sitios distintos, para probar la condición necesaria en el índice $i$, a los valores de un movimiento centrado de varianza dos se les agrega
$$
        h_j=-D_0|z_j-z_i|+3T\sqrt r\,\mathbf1_{\{j=i\}} .
$$
Se trabaja sólo con diferencias, por lo que esta expresión vale incluso si $i$ es la primera punta. El evento necesario implica que $i$ maximiza el movimiento con esos cambios y el dato $g_1$. Los incrementos entre sitios sucesivos son independientes. Con $\Delta_j=z_{j+1}-z_j$ la energía del traslado es
$$
 S_i=\sum_{j<k}\frac{(h_{j+1}-h_j)^2}{2\Delta_j}
      \le D_0^2(z_k-z_1)+18T^2\ell^{-22\eta}\le C .
$$
Sólo los incrementos vecinos de $i$ pagan el aumento puntual. La norma en $L^b$ de la densidad respecto de la ley centrada es $\exp((b-1)S_i/2)$. Bajo la ley centrada los eventos de máximo $E_i$ de [77, §2] tienen probabilidades que suman uno por la no degeneración de cada diferencia entre sitios. Una lista de un solo sitio cumple lo mismo con energía cero. Por Hölder el costo de la lista es $\le e^{Cb} k^{1/b}$, como en [42, §3](42_una_cara_larga.md). Se comparan las probabilidades una a una. No se supone independencia entre los eventos de los distintos candidatos.

Con $b=\sqrt{\log\ell}$ el factor es $\exp(O(\sqrt{\log\ell}))$, absorbido por $\ell^{8\eta}$ al fijar $\eta>0$. Los fallos comunes cuestan a lo sumo su probabilidad por $C/r$. Queda (5) para la referencia con margen doble.

## 3. De la referencia a Poisson

Pongamos $u=T\sqrt r$. Para cualquiera de las leyes, elevar $g_1$ en $2u$ sobre la celda cerrada $I_i$ conserva la semicontinuidad superior y da la identidad
$$
 M_D^{(i)}-M_D=\big(\max_{I_i}X_D-M_D+2u\big)_+ .
$$
En particular
$$
 u\mathbf1_{\{\max_{I_i}X_D\ge M_D-u\}}
       \le M_D^{(i)}-M_D
       \le 2u\mathbf1_{\{\max_{I_i}X_D\ge M_D-2u\}} .
$$
La primera desigualdad se usa en la ley real, la segunda en la browniana. Por (2) se paga $2\ell^{-1/3}$ para comparar las medias de los aumentos. En efecto cada máximo es integrable con datos fijos y se puede restar $(-z)_+$ del ensayo de parte positiva antes de enviar $z$ a $-\infty$. El pago total tras dividir por $u$ es
$$
          O\big(\ell^{-1/3}T^{-1}r^{-3/2}\big)
                =O\big(\ell^{-7/30-10\eta}\big).
$$
Esto prueba (5). La cota uniforme también se puede aplicar dado un perfil de entrada independiente de la franja, estimando condicionalmente el conteo sin exigir integrabilidad de traslaciones verticales aleatorias del perfil.

## 4. Uso de [74] con origen móvil

En (6), para todo $x,y\in I_m$, $n\ge m/2$ y $\ell^\kappa\le d\le m-n$ se tiene $n\ge d$ y $|x-y|\le C_R w_{n+d}$. Para la cota inferior se toma el corte $u=y$ y se aplica [74, (2)] en la segunda pieza en su duración nominal $d\lambda$. La duración del primer término es $n\lambda+y-x\asymp n\ell$. El piso es inactivo allí en el acierto.

Para el signo alto se precisa [74, (5)] **a la vez para todos los orígenes $y$** en el rango. Se deduce del mismo evento de [74, (1)–(4)]. La invariancia en ley por traslaciones deterministas por sí sola no justificaría el uso en un punto que se elige al maximizar. En detalle, se trabaja con los tiempos físicos
$$
         x,\qquad t_0=n\lambda+y,\qquad t=n\lambda+u,
          \qquad z=(u-y)/w_d .
$$
El corte admisible da $x\le t\le(n+d)\lambda+y$, dentro de la ventana ampliada. En la prueba de [74, §3] tomamos $L=\lceil d(1+|z|)^{3/2}\rceil$. Si $L\ge n/10$, las cotas superior hacia $t$ e inferior hacia $t_0$ dan costo $C\ell^\eta s_n$ por $|x-y|\le C_R w_n$. Se tiene $s_n\le C s_d\sqrt{1+|z|}$. Si $L<n/10$, $|t-t_0|\le w_L$ y la pendiente hacia $t$ es comparable con $\lambda$. El corte $p$ de un óptimo antes de las últimas $L$ filas cumple
$$
 |t-p-\lambda L|
 \le C\ell^{\eta/2}w_L+(|x-y|+|t-t_0|)L/n
 \le C'\ell^{\eta/2}w_L
$$
por [74, (4)], y análogamente para $t_0-p-\lambda L$ por el triángulo. Se conserva el prefijo hasta $p$ y se aplican [74, (1)–(2)] en las últimas $L$ filas hacia cada una de las dos puntas. Esto cuesta $C\ell^\eta s_L$ por el cuadrado de la desviación en unidades $w_L$. Son estimaciones deterministas en el mismo evento y alcanzan para la cota usada en (6).

En la segunda pieza la duración relativa es $1-2z d^{-1/3}$. Racionalizar en [74, (1)] permite pagar una pérdida de al menos $c z^2/(1+|z|)$ en unidades $s_d$, después del error $C\ell^\eta$. Como $v^2/(1+v)\ge v-1$ para $v=|z|$, el aumento en esas unidades está acotado por
$$
 C\ell^{2\eta}\sqrt{1+v}+C\ell^\eta-cv+c
                         \le C'\ell^{4\eta}.
$$
Así se prueba (6) con tangentes propias incluso si las piezas son de distinta ley. Al unir dos piezas puras del mismo tipo en (7) se usa la misma tangente fija en ambas y en su unión. La aditividad es para los crudos viables, sin factorizar un núcleo con piso.

## 5. Pasaje entre niveles y ley condicional

En el paso de $h$ a $l$ se tiene $n=m-h\ge m/2$ y $d=h-l\in[l,h]$ con $d\ge h/2$. La altura unida es $m-l$. Se puede usar (6) porque $d\ge m_b/3\ge\ell^\kappa$. Maximizar en $x$ junto con el mismo $f$ y usar $s_d\le s_h$ da (7). En particular $|a_l-a_h|\le C\ell^{4\eta}s_h$. Si $y$ satisface (3) en el nivel $l$, entonces
$$
     A_h(y)\ge a_h-Ts_l-2C\ell^{4\eta}s_h\ge a_h-Ts_h ,
$$
por $s_l/s_h\le2^{-1/3}$ y $T=\ell^{10\eta}$. Así queda activa toda celda del nivel $h$ que lo contenga, sin exigir mallas anidadas.

Fijemos una de esas celdas **por índice determinista**, denotada por $I$, y su ampliación $I^+=I+[-\ell^{2\eta} w_d,\ell^{2\eta}w_d]$. En el óptimo puro desde $x$ a $y\in I$ la pendiente efectiva es $\theta=\lambda+(y-x)/(m-l)\asymp\lambda$. Para el corte $n\lambda+u$ se obtiene por [74, (4)]
$$
 \left|y-u-(y-x)d/(m-l)\right|
                  \le C\ell^{\eta/2}w_d(\theta).
$$
El término $|x-y|d/(m-l)$ es $\le4R w_d$ porque $w_m d/(m w_d)=(d/m)^{1/3}\le1$. Así $u\in I^+$ y se conserva un óptimo. En todo el rectángulo restringido las perturbaciones relativas de duración en las dos piezas son a lo sumo $C_R\ell^{2\eta}m^{-1/3}$ y $C\ell^{2\eta}d^{-1/3}$ respectivamente, ambas $o(1)$. Las duraciones son comparables de manera determinista y la viabilidad es simultánea en el acierto.

Defínase siempre la función local sobre $I$ por
$$
 B_I(y)=g_0(y)+\max_{u\in I^+}
       \{F_{m-h}(u)+\widetilde C_{n,d}(u,y)\},
$$
con la extensión del prefijo de [77, §3] y con los pisos también fuera del acierto. En el acierto $B_I=A_l$ sobre $I$. La entrada en $I^+$ es semicontinua superior y de máximo real, medible en las primeras $n$ filas por [29, §1]. Al dividir las coordenadas relativas al centro de $I$ por $w_d$, el radio de salida es $\le2^{-1/3}$, y el de entrada es $\le2^{-1/3}+\ell^{2\eta}\le\ell^{4\eta}$. Se extiende por $-\infty$ fuera de la entrada cerrada y se divide la altura por $s_d$. Las intersecciones de las celdas chicas con $I$ dan una malla con
$$
          r=(l/d)^{2/3}\in[\ell^{-1/15},1],\qquad
                             s_l/s_d=\sqrt r .
$$
Esta última igualdad conserva el margen de (5) sin constante adicional. Los bordes y las celdas truncadas de un punto están permitidos.

Sea $Z_I$ el número de celdas chicas $J'$ que tocan $I$ y cumplen $\max_{J'\cap I}B_I\ge \max_I B_I-Ts_l$, poniéndolo a cero si $g_0$ es idénticamente $-\infty$ en $I$. Por (5) e independencia de las filas nuevas, $\mathbb E[Z_I\mid\mathcal F_n]\le C\ell^{40\eta}$ donde $\mathcal F_n$ son los datos de las primeras $n$ filas. Sea $G$ el acierto global y $\mathcal A_h(I)$ el evento de actividad del nivel $h$. En toda realización se tiene
$$
 N_l\le \sum_I\mathbf1_{\mathcal A_h(I)} Z_I
            +C_R(1+(m/l)^{2/3})\mathbf1_{G^c}.
$$
En efecto, en $G$ cada celda chica activa aporta un testigo en la **intersección** con algún $I$ activo. Sólo hace falta que ese testigo compita con el máximo de $B_I$ sobre $I$. Las repeticiones de fronteras pueden sobrecontar. Como $\mathcal A_h(I)$ pertenece a $\mathcal F_n$ y el coeficiente de $\mathbf1_{G^c}$ es polinómico, al promediar resulta la recurrencia de [77, §3]. No se ha condicionado en $G$ ni en que la nueva banda elija un corte dado.

Si $l>m/4$ hay $O_R(1)$ celdas. Para $l\le m/4$ la regla de [77] conserva $h\ge2l$ y aumenta $l$ al menos por $\ell^{1/11}$ salvo el paso que lo lleva a $\lfloor m/2\rfloor$. El número de pasos es $\le\lceil11\nu\rceil+1\le13\nu$. La potencia acumulada es a lo sumo $520\nu\eta<600\nu\eta$. Se elige el grado de fallo antes de iterar, absorbiendo los factores polinómicos. Esto da (4), también con todas las franjas brownianas.

**Alcance.** La hipótesis de datos deterministas es pertinente. En el caso browniano, si se eligiera $g_0=-F_{m-l}$ después de ver el prefijo, sería continuo y todas las celdas resultarían activas. Para $m=\lfloor\ell^\nu\rfloor$ y $l=m_b$ el número crece como $\ell^{(2/3)(\nu-1/(20J))}$, superior a la potencia de (4). El ejemplo deja intacto [77], que admite condicionar en datos externos que preserven la ley de las filas y selecciona las celdas grandes antes de revelar las nuevas filas.
