# Orden de las diferencias entre perfiles y constantes del máximo sobre reinicios

**13 de diciembre de 2026.** Se construyen reinicios en los que la ventaja inicial persiste y se calculan las constantes delante del logaritmo al tomar el supremo en un compacto. Se trata de un fenómeno en los relojes comunes, a una escala menor que la de fluctuaciones del campo.

## 1. Resultado

Usamos los supuestos de [69, §1]. En una misma caja escribimos $F_0,S_0,V_0$ para el plano, la semilla y las visitas completas, con piso cero. Consideramos
$$
              D_2=F_0-S_0,\qquad
        D_1=F_0-V_0\quad\text{o bien}\quad D_1=S_0-V_0.
$$
Los dos enunciados siguientes valen con cada convención para $D_1$. Usamos $\rho_1=2$, $\rho_2=(3+\sqrt5)/2$ y $\Lambda=\log(2+\ell)$.

**Una caja determinista.** Para $h=1,2$, $B>0$ fijo y enteros $1\le q\le B\Lambda$,
$$
     c'\Lambda^{-p}\ell^{-h/2}\rho_h^{-q}
         \le \Pr(D_h\ge q)\le C'\Lambda^p\ell^{-h/2}\rho_h^{-q}.
                                                                    \tag{1}
$$
Se mantiene la uniformidad sobre todos los datos deterministas de [69, §1]. En particular el plano y la semilla coinciden con probabilidad $1-\ell^{-1+o(1)}$. Con esa probabilidad todos los perfiles admisibles dan el mismo valor. La afirmación probabilística en (1) no es simultánea en los extremos.

**Campo.** Tomemos la carta de [59, (1)], $\ell^\delta\le K\le\ell^\nu$ con $0<\delta\le\nu$ fijos y
$$
              \mathcal C_0=\{(x,s;x,s+1):0\le x,s\le1\}.
$$
Para todo compacto fijo $\mathcal C\subset U$ que contenga $\mathcal C_0$,
$$
 \left\|\sup_{z\in\mathcal C}D_h(z)
      -\frac{(5/3)\log K+(1-h/2)\log\ell}{\log\rho_h}
        \right\|_{L^p}\le C_p\log(2+\Lambda)\qquad(p\ge1).       \tag{2}
$$
Las normas son para $p$ fijo. En particular, si $K=T^{a+o(1)}$ con $0<a<1$ fijo, se tiene
$$
       \frac{\sup_{\mathcal C}(F_0-S_0)}{\log K}
                 \longrightarrow\frac{5}{3\log((3+\sqrt5)/2)}
                                                           \tag{3}
$$
en probabilidad y en todos los momentos fijos. Por monotonía es también la máxima diferencia entre dos perfiles admisibles. Para las versiones en probabilidad se puede omitir el piso y asignar error infinito si hay inviabilidad en el compacto, por [61]. Las estimaciones de momentos usan el piso. El tamaño de la familia de reinicios importa para la cota inferior. En un compacto arbitrario sigue valiendo la estimación superior de [69, (2)].

## 2. Cuando el libre se logra en la última columna sola

En una franja de $n=h+1$ columnas de duración $t>0$ desde un origen determinista, sea $E_h(t)$ el suceso de igualdad del libre con la cuenta de la última columna. Esta igualdad implica las mismas igualdades hasta todo tiempo intermedio. En efecto, cualquier cadena libre inicial puede prolongarse recogiendo todas las marcas posteriores de la última columna. Se entiende que al cortar en una marca se toma el mismo lado para los dos pesos iniciales, con el lado complementario en la prolongación. Para $h=1,2$,
$$
        c(1+t)^{-h/2}\le\Pr(E_h(t))\le C(1+t)^{-h/2}.             \tag{4}
$$

Para verlo reflejamos la palabra como en [69, §2]. Con las formas de ese apartado la igualdad es $\lambda_1^{(n)}=\lambda_1^{(1)}$, y todas las primeras longitudes quedan fijas. Para $n=2$ dada la forma final hay una sola configuración posible de los niveles inferiores. Para $n=3$ queda por escoger la segunda longitud del nivel dos entre $\lambda^{(3)}_3$ y $\lambda^{(3)}_2$, con $z_2-z_3$ opciones, $z_i=\lambda^{(3)}_i+3-i$.

Sean $Y_1,\ldots,Y_n$ independientes Poisson de media $t$, $\Delta(Y)=\prod_{i<j}(Y_i-Y_j)$ y $P_2(Y)=1$, $P_3(Y)=Y_2-Y_3$. Al sumar [69, (4)] se obtiene
$$
   \Pr(E_h(t))=t^{-n(n-1)/2}\,
       \mathbb E\!\left[{\bf1}_{\{Y_1>\cdots>Y_n\}}
                               \Delta(Y)P_n(Y)\right].
$$
La escalera aporta la potencia de $t$ y toda lista estrictamente decreciente de enteros no negativos da una partición al retirarla. Para $t\ge1$ los momentos de orden $2$ y $4$ del conteo centrado son $t$ y $t+3t^2$. Así la esperanza es $\le C\sqrt t$ para $n=2$ y $\le C t^2$ para $n=3$ por Hölder. Para la cota inferior con $t$ grande se toman los $(Y_i-t)/\sqrt t$ en intervalos fijos estrictamente ordenados con separación positiva. Esto tiene probabilidad minorada por una constante por el teorema central del límite y da la misma potencia de $t$ por abajo. En duraciones acotadas basta la palabra vacía. Se obtiene (4).

## 3. Un ensayo que fuerza una diferencia de al menos $q$

Fijemos la potencia de fallo de [61] suficientemente grande, y sea
$$
                           T_0=C_0\ell\Lambda
$$
con $C_0$ constante grande. En el acierto de [61], toda cadena óptima de visitas completas y toda cadena óptima de la semilla han recogido una marca en la columna $h+1$ antes de $u+T_0$, para las cajas de (1) y las usadas en (2). Las columnas se numeran desde uno. En efecto las visitas son viables y la semilla sólo puede omitir la primera columna. La cadena de la semilla es óptima para las visitas en su sufijo con las mismas puntas, pues puede realizar toda cadena de visitas en ese sufijo. Se usa [61, (5)] para la duración de un prefijo de $p$ columnas de ese sufijo o de la caja de visitas, con $R\le p<2R$ y $R=\lceil C_4\Lambda\rceil$ de [61, §3]. El número de columnas de la caja es al menos una potencia de $\ell$, por lo que dichos prefijos incluyen la columna $h+1$ y las pendientes de los sufijos son comparables con $\ell$. La cota superior de [61, (5)] basta aumentando $C_0$. El acierto se pide antes de elegir las cajas.

Para un comienzo determinista $u$ imponemos una condición inicial en las primeras $h+1$ columnas. Sea $q\ge1$ entero.

* Si $h=1$, tomamos duración $b_q=q/2$. No hay marcas en la primera columna y hay exactamente $q$ en la segunda.
* Si $h=2$, tomamos duración $b_q=q/\sqrt5$ y $n_q=\lfloor b_q/\rho_2\rfloor$. Se piden $n_q,0,n_q+q$ marcas en las primeras tres columnas, respectivamente.

Denotando por $p_q$ la probabilidad de la condición inicial respectiva,
$$
                         p_q\ge c(1+q)^{-1}\rho_h^{-q}.          \tag{5}
$$
Para $h=1$, la probabilidad es $e^{-q}(q/2)^q/q!$. Para $h=2$ se tiene $\rho_2+\rho_2^{-1}=3$ y $\rho_2-\rho_2^{-1}=\sqrt5$. La probabilidad es exactamente $\rho_2^{-q}$ por el producto de las masas en la parte entera de sus medias de dos Poisson de medias $b_q/\rho_2,b_q\rho_2$. En efecto $\lfloor b_q\rho_2\rfloor=n_q+q$. La cota resulta en ambos casos por Stirling.

Se exige a continuación $E_h(T_0)$ en las mismas columnas durante el intervalo de duración $T_0$ que empieza en $u+b_q$, independientemente del período inicial. Llamamos $A_h(u,q)$ a la conjunción. En el acierto simultáneo anterior, $A_h(u,q)$ implica $D_h\ge q$. Para $h=1$ consideremos un óptimo de visitas. En el período inicial no puede recoger ninguna marca porque le falta la de la primera columna. Desde el final de ese período hasta su primera marca elegida en la segunda columna recoge a lo sumo la cuenta de la segunda en ese tramo por la propiedad de prefijos de $E_1$. La semilla puede recoger desde $u$ todas las marcas de la segunda columna hasta esa marca incluida y conservar la cola del óptimo de visitas, ganando al menos $q$.

Para $h=2$ consideremos un óptimo de la semilla. En el período inicial no puede llegar a la tercera columna porque le falta una marca en la segunda. Recoge a lo sumo $n_q$ marcas en esa primera etapa. Desde entonces hasta su primera marca elegida en la tercera columna, recoge a lo sumo la cuenta de la tercera en el tramo por $E_2$. El plano puede recoger todas las marcas de la tercera desde $u$ hasta aquella marca incluida y conservar la cola del óptimo. Gana al menos $q$. En ambos argumentos el tiempo de la marca de comparación está dentro del intervalo ensayado por la elección de $T_0$. Sólo se usan ensayos de inicios deterministas, con puntas sin marcas casi seguramente.

Para una caja determinista, (4)–(5) dan probabilidad de éxito al menos $c(1+q)^{-1}\rho_h^{-q} T_0^{-h/2}$. Restar el fallo de [61] es admisible tomando su potencia mayor que $h/2+B\log\rho_h+2$ antes de fijar $C_0$. Así se obtiene la cota inferior de (1). La superior es [69, (1)] con la misma elección de precisión y $S_0-V_0\le F_0-V_0$.
## 4. Reinicios próximos en un bloque

Sea
$$
            Q_h=\frac{(5/3)\log K+(1-h/2)\log\ell}{\log\rho_h}.
$$
Fijemos $B_0>0$ y tomemos
$$
               q=\lfloor Q_h-B_0\log\Lambda\rfloor .
$$
Para $\ell$ suficientemente grande $q\asymp\Lambda$, pues $\delta,\nu$ son fijos y positivos. Sólo nos interesan estos $q$ para la cota inferior de (2).

Fijada una familia de $h+1$ columnas iniciales, en un intervalo temporal determinista de longitud $3T_0$ probamos $m=\lfloor T_0/l\rfloor$ comienzos en su primer tercio, con separación $l=2(b_q+1)$. Todos los ensayos terminan dentro del bloque. Sean $A_i$ los eventos $A_h(u_i,q)$ de esos comienzos y $N=\sum_i{\bf1}_{A_i}$. Por (4),
$$
                \mathbb E N\asymp m p_q T_0^{-h/2}.
$$
Para $i<j$, la parte de $A_i$ que exige la condición inicial y la igualdad del libre con la última columna sólo hasta $u_j$ es independiente de $A_j$. Es necesaria para $A_i$ por §2, puesto que $u_j-u_i\le T_0$. Su duración de igualdad es $(j-i)l-b_q\ge (j-i)l/2$. Resulta
$$
        \Pr(A_i\cap A_j)\le
              C p_q((j-i)l)^{-h/2}\Pr(A_j).
$$
Para cada $j$ fijo y $h=2$ la suma sobre $i<j$ del primer factor es a lo sumo $C p_q\log(2+m)/l\le C'$ porque $l\asymp\Lambda$. Para cada $j$ fijo y $h=1$ es a lo sumo $C p_q\sqrt{m/l}\le C'\mathbb E N$ ya que $m\asymp T_0/l$. De aquí
$$
   \mathbb E N^2\le C\mathbb E N(1+\mathbb E N),\qquad
   \Pr(N>0)\ge c\min\left(1,\,
            \frac{T_0^{1-h/2}}{l(1+q)}\rho_h^{-q}\right).       \tag{6}
$$
Se usaron Cauchy–Schwarz y (5). La restricción de la primera igualdad al tiempo del segundo comienzo evita asumir independencia en intervalos superpuestos. La condición global de localización de óptimos no forma parte de $A_i$.

## 5. Bloques independientes y momentos del máximo

Tomemos $0\le i\le\lfloor K\rfloor$ entero, $s=i/K$ y $t=s+1$. Para $0\le x\le1$, $y=x$, los tiempos físicos son $u=i\ell+\tau x$ y $v=u+T$ con columnas inicial $i$ y final $i+\lfloor K\rfloor$. En la ventana $[i\ell,i\ell+\tau]$ de comienzos caben al menos $c K^{2/3}/\Lambda$ bloques disjuntos de §4 para $\ell$ grande. Se puede espaciar $i$ de tres en tres para que las columnas usadas en las condiciones de los ensayos sean disjuntas para índices diferentes. Así se tienen al menos $c K^{5/3}/\Lambda$ bloques con pruebas independientes. Aunque se superpongan el resto de las cajas de OSBD, los ensayos sólo se refieren a las primeras $h+1$ columnas en el intervalo temporal del bloque.

En (6) la segunda expresión dentro del mínimo es al menos
$$
   c K^{-5/3}\Lambda^{B_0\log\rho_h+1-h/2-2}
$$
por la elección de $q$, y esta última cantidad tiende a cero para todo $B_0$ fijo. Multiplicando por la cantidad de bloques, la probabilidad de que ninguno tenga un éxito está acotada por
$$
              \exp\{-c\Lambda^{B_0\log\rho_h-2-h/2}\}.
$$
Eligiendo $B_0$ suficientemente grande el exponente de $\Lambda$ supera uno. Por §3, para cualquier $A$ prefijado, con $C_0$ elegido según $A$ se obtiene
$$
       \Pr\{\sup_{\mathcal C_0}D_h<Q_h-B_0\log\Lambda-1\}
                                             \le C_A\ell^{-A}.  \tag{7}
$$
Aquí $B_0$ es fijo y se admite aumentar el umbral de $\ell$. El costo del fallo simultáneo de §3 se añade una sola vez.

Sea $Y=\sup_{\mathcal C}D_h$ con $\mathcal C\supset\mathcal C_0$. Como $Y\ge0$ y $Q_h=O(\Lambda)$, (7) da $\|(Q_h-Y)_+\|_p\le C_p\log(2+\Lambda)$. Para la otra dirección, en el evento de [61] para un grado de excepción grande según $p$ se tiene $Y\le C_A\Lambda$. El costo del complemento en norma $L^p$ es $o(1)$ por Cauchy–Schwarz y los momentos polinómicos de la cuenta total en una ventana polinómica, usando el piso. Sobre el acierto, integramos hasta $C_A\Lambda$ la cota
$$
           \Pr(Y\ge Q_h+x)
               \le C_A\Lambda^{p_A}\rho_h^{-x}+C_A\ell^{-A}
                      \qquad (x\ge0)
$$
de [69, (2)], con la cota uno hasta $x=C'\log(2+\Lambda)$ y $C'$ suficientemente grande. Resulta el mismo orden para $\|(Y-Q_h)_+\|_p$. Esto concluye (2) y (3). Para el supremo de diferencias entre todos los perfiles se usa que los dos perfiles extremos están incluidos y que el piso preserva su orden.
