# Comparar las palabras de la pareja a una escala por vez

**13 de diciembre de 2026.** Reforzamos [147, (2)]. En la comparación de las tasas de las cuatro letras se explota que una diferencia entre dos horizontes necesita un retorno al más corto. Antes del cambio de ley se controla la ganancia privada por la raíz de la separación de las llegadas.

## 1. Resultado

En las condiciones de [147, §1], con las constantes críticas de [147, (1)], se tiene para cada $\epsilon>0$
$$
 \begin{split}
      |J_b-J_*| &\le C_\epsilon b^{-1+\epsilon},\\
   |\lambda^2\mathbb E_M Z_i-J_*| &\le C_\epsilon\lambda^{-1/18+\epsilon}.
 \end{split}                                                       \tag{1}
$$
Vale también para los dos signos por separado en el sentido de esa nota. El segundo resultado se refiere a toda raíz determinista $\lambda^{1.54}\le M\le\lambda^P$ para cualquier $P$ fijo y márgenes proporcionales. Los procesos de [145]–[147] se usan con $\ell=\lambda$.

## 2. Empalmes con las cuentas centradas

Para $\eta$ pequeño fijo, $0<\eta<1/18$, usamos
$$
        L_0=\lambda^{1/9-2\eta},\qquad
                    \lambda^{1/18}\le b\le3\lambda^{1/18}
$$
con $b$ entero. La truncación [145, (3)] sigue valiendo con error $C_{\epsilon,\eta}\lambda^{-2-1/18+\eta+\epsilon}$. Para justificarlo, los costos de las excepciones y el caso $Z_i>0$ no cambian. Para $Z_i<0$ tomamos $u,v$ de esa prueba y aplicamos [141, (2)] al nuevo valor de $L_0$. Resta ver que en el caso $|u-v|=h<L_0$ se tiene
$$
                            G\le K(1+\sqrt h) .                    \tag{2}
$$

Si $u<v$, el costo $p$ de las últimas marcas de $X$ retiradas en el primer empalme de [145, §1] es a lo sumo $h+K(1+\sqrt h)$ por las cuentas simultáneas de Poisson en la fila $i$. El análogo $q$ en la fila $j$ cumple la misma desigualdad. Ahora se conserva el término
$$
    L^\circ-A(u-)-C(v-)
      \ge C(u-)-C(v-)\ge(1+1/D)h-K(1+\sqrt h)
$$
por [07, (MC3)] en la cara derecha en el corredor de esos tiempos, $D=\sqrt\lambda$. Esto da $x\le K(1+\sqrt h)$ cuando $k_X>p$ pues $z<y$, e $y\le K(1+\sqrt h)$ cuando $k_Y>q$ pues $z<x$. Cuando $k_X=p$, llamemos $u'$ a la primera marca de $i$ en $X$. Está en $[u,v)$ y
$$
  x\le N_i[u',v)-[C(u'-)-C(v-)]\le K(1+\sqrt h).
$$
Análogamente, cuando $k_Y=q$ tomamos la última marca $v'$ de $j$ en $Y$, en $[u,v)$, y
$$
  y\le N_j[u,v']-[C(u-)-C(v')]\le K(1+\sqrt h).
$$
En ambos casos las diferencias se acotan en su propia longitud y se incluyen los lados de los saltos. En el caso $v<u$ agregamos al empalme de [145, §1] todas las marcas de la fila $i$ entre $v$ y $u$. Puesto que en él se abandonó el sufijo de $X$ y $Y$ tiene su primera marca de $j$ en $u$, esto es compatible. Como $z<x,y$,
$$
       \max(x,y)
          \le C(v-)-C(u-)-N_i(v,u)
          \le h/D+K(1+\sqrt h)\le K'(1+\sqrt h).
$$
La última desigualdad usa $h\le\lambda$. Las cuentas de cada fila son en los relojes originales y la regularidad se pide antes de elegir las cadenas. Así resulta (2). Para $\lambda$ grande $K(1+\sqrt{L_0})<b$.

El argumento de [145, §2] recorta y pasa a la ley armónica con precios de variación total que se multiplican por $4b$. Como $b\le3\lambda^{1/18}$, se conserva el error $O(\lambda^{-8})$ allí. Por tanto en la raíz de $N=\lceil\lambda^{120}\rceil$ filas, con $i_0=\lfloor N/2\rfloor$ y $U=\lambda^{20}$, se tiene
$$
 \left|\mathbb E_N Z_{i_0}-\mathbb E_*\Psi_b(U)\right|
                  \le C_\epsilon\lambda^{-2-1/18+\epsilon},        \tag{3}
$$
eligiendo $\eta$ y la pérdida anterior menores que $\epsilon/3$.

## 3. Comparación telescópica

Sean $\mu=1+1/D$, $q=\mu^{-1}$. Para $r$ en $[(b+1)^2,\lambda]$, la razón de las densidades de los prefijos bajo $\mathbb E_{\mu;b}$ y $\mathbb E_{1;b}$ en las dos mitades satisface
$$
                |L_r-1|\le K\sqrt{r/\lambda}
             \qquad\text{si }r\le \lambda^{1-\alpha}               \tag{4}
$$
para $\alpha>0$ fijo, salvo excepción de potencia arbitraria en ambas leyes. En efecto basta variar la prueba de [146, (7)]. En cada semieje los contadores $P,Q$ están a distancia $\le K\sqrt r$ de $r$, por Chernoff en las dos leyes libres y la densidad de grado polinómico. El logaritmo de cada cociente de masas libres tiene módulo $O(K\sqrt{r/\lambda}+r/\lambda)$. El logaritmo del cociente de funciones armónicas está acotado en módulo por $K\sqrt{r/\lambda}$ porque la mayor holgura es $\le K\sqrt r$, y lo mismo para el estado inicial. Son los mismos prefijos vivos en ambos casos. El control del logaritmo implica (4) con una posible ampliación de $K$ para $\lambda$ grande.

Fijemos $0<\alpha<1/3$ y $W=\lambda^{1-\alpha}$. Desde $r_0=(b+1)^2$ se duplican los radios hasta $W$, recortando el último paso. En el primer radio comparamos las esperanzas de $F_b(r_0)$ con error $\le K b^2/\sqrt\lambda$ por (4) y el tope $4b$. Para un par sucesivo $r\le r'\le2r$ usamos (4) en el radio mayor y [147, (5)] en el menor, lo que da
$$
 \begin{split}
 &\left|(\mathbb E_{\mu;b}-\mathbb E_{1;b})
                         [F_b(r')-F_b(r)]\right|\\
 &\qquad \le K\sqrt{r'/\lambda}\ \mathbb E_{1;b}|F_b(r')-F_b(r)|
                 +O_A(\lambda^{-A})
            \le K' b^2/\sqrt\lambda .
 \end{split}
$$
En los complementos de (4) se han usado las cotas de probabilidad de excepción en ambas leyes. Sumamos los radios y aplicamos [147, (5)] desde $W$ hasta $U$ en la primera ley y hasta infinito en la segunda. Resulta
$$
      |\mathbb E_{\mu;b} F_b(U)-\mathbb E_{1;b}F_b(\infty)|
                     \le K b^2\lambda^{-(1-\alpha)/2}.
$$
En [147, (7)] el error de normalización se controla como allí por $Cb^8/\sqrt\lambda+Cb\lambda^{-6}$ después de multiplicar por $\lambda^2$, pues $b+1\le D$. Con $b^8\le C\lambda^{4/9}$, al tomar $\alpha$ arbitrariamente pequeño obtenemos
$$
           |\lambda^2\mathbb E_*\Psi_b(U)-J_b|
                          \le C_\epsilon\lambda^{-1/18+\epsilon}.  \tag{5}
$$

## 4. Conclusión

En (3) y (5) se puede usar la misma altura $N$ para los enteros de $[B,2B]$ con $\lambda=B^{18}$. Con pérdidas pequeñas a voluntad, todos los $J_b$ de ese intervalo se aproximan por un mismo número con error $O_\epsilon(B^{-1+\epsilon})$. Sumando a partir de $B$ por duplicaciones y usando la existencia de [147, (1)] se obtiene la primera línea de (1). Al tomar $b=\lceil\lambda^{1/18}\rceil$ en (3) y (5) se sigue la segunda línea para $N$. El precio de [144, (1)] con $r=\lceil\lambda^{9/8}\rceil$, una vez multiplicado por $\lambda^2$, es $O_\epsilon(\lambda^{-83/600+\epsilon})$ para todas las alturas anunciadas. Es absorbible. El razonamiento para cada signo de [147, §4] se conserva en los empalmes y en la comparación de radios, pues los cambios de las partes positiva y negativa están acotados por el módulo del cambio de todo el funcional.
