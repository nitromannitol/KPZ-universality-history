# La porción del pasado que detecta un fallo

**14 de diciembre de 2026. Objetivo B.** Para unir sucesos que inspeccionan el perfil de equilibrio a diferentes escalas, cubrimos el fallo de oscilación por eventos que sólo necesitan una historia acotada de los relojes. Se trabaja en el equilibrio ordinario a las unidades de [307]. La altura centrada
$$
                  h(u,i)=h_i(M^2u)/M+pi-Mju
$$
se toma con un ancla aditiva común. Al comparar incrementos el ancla se elimina.

## 1. Cobertura

Fijemos una época $u_*$ y un intervalo de filas $I$ de longitud $L$ suficientemente grande, ambos deterministas. Para $b\ge b_0$ el suceso
$$
              \operatorname{osc}_{i\in I} h(u_*,i)>b\sqrt L
$$
está contenido casi seguramente en $\bigcup_{k\ge0} E_k$ con
$$
 \boxed{\begin{gathered}
      s_k=2^k b^2 t_p(\sqrt L),\qquad
       E_k\in\sigma\{\text{relojes en }[u_*-2s_k,u_*]\},\\
                 \Pr(E_k)\le C_q (b2^k)^{-q}\qquad(q>0).
 \end{gathered}}                                                   \tag{1}
$$
Las épocas son reducidas, y para cada orden fijo se admite un umbral de $M$ según el orden. Los $E_k$ se definen sin usar la entrada de equilibrio.

Se adapta `../avances/auditoria_kpz/prueba/40_pasado.md`, c514ad9164977e02, líneas 3–60, verificado en `lecturas/coronas.md`, 9590ef00c149b581, §1, leídos el 14 de diciembre. En los precios inclinados usaremos [282], [285]–[287] para precio reducido en un compacto negativo ampliado, con el mismo $M$ que en el precio central, aun cuando la velocidad reducida del comparador sea distinta de uno.

## 2. Rectas a dos horizontes

A edad $s_k$ se inician las listas lineales $-z_k^\pm i$ en altura dividida por $M$, con los mismos relojes y
$$
           u_k=L^{-1/2}(b2^k)^{-\theta/2},\qquad
                          z_k^\pm=p\pm u_k.
$$
Sean $B'=B_p(s_k)$, $R'=(B')^2$, $a=u_k B'$ y $\eta=1/12$. Por [285, (5)] con los exponentes de [307],
$$
                  a\ge d (b2^k)^{\theta/2}.
$$
Así tomando $b_0,L$ grandes se tiene $1\le a\le\epsilon B'$ para [286, (2)], pues $u_k$ es pequeño. Se aumenta $b_0$ para usar esos resultados también con $2^{-\theta/2}a$. En los precios $z_k^\pm,z_{k+1}^\pm,p$,
$$
                    R_z(2s_k)\le C a^{2\eta} R'                    \tag{2}
$$
por [286, (2)] y [285, (5)]. Por otra parte la diferencia de velocidades reducidas entre dos precios de niveles consecutivos y el mismo signo, o entre un precio de nivel $k$ y el central, satisface
$$
                 s_k|C_M(z)-C_M(z')|\ge d a^{1-\eta}R' .           \tag{3}
$$
En efecto el intervalo de precios tiene longitud al menos $(1-2^{-\theta/2})u_k$ y su parte central tiene masa de velocidad comparable a $w_{u_k}(p)$ por inclusión y duplicación en [283, (2)]. Basta ampliar esa parte un factor fijo hasta cubrir $[p-u_k,p+u_k]$. Por [285, (3)] se tiene $w_{u_k}(p)\ge d a^{1-\eta}w_{1/B'}(p)$ y $s_k w_{1/B'}(p)=4R'$.

En una recta de precio $z$ iniciada a edad $s=s_k$ o $2s_k$, hacia un destino fijo $y$ el valor después de sumar $zy-Mj_zs$ a la salida en altura reducida es el máximo de $Z_z$ a origen libre. Tiene norma de todo orden fijo $\le C_q B_z(s)$ por [282, (4)] a paso $1/(2B_z(s))$. Aplicando [286, (1)] con la punta final prescrita en el eje que pasa por ella resulta
$$
        \Pr\left\{\sup_{0\le t\le s}
       |i(u_*-t)-y+C_M(z)t|>H R_z(s)
                          \text{ para algún elegido}\right\}
                       \le C_q H^{-q}\qquad(H\ge1).               \tag{4}
$$
Se ha usado que la oscilación adimensional se acota por una constante por la suma del control y la parte negativa del máximo normalizado. Para los elegidos del equilibrio verdadero a precio $p$ y edad $s_k$ la misma cota viene de [282, (4)].

## 3. Encaje de incrementos

Se toma siempre el elegido inferior, que existe por finitud de los conos y mínimo y máximo. En las dos puntas extremas de $I$ usamos (4) con $H$ un múltiplo pequeño de $a^{1-3\eta}$. Por (2) y (3), salvo costo $\le C_q(b2^k)^{-q}$ elevando el orden, a edad $s_k$ todos los elegidos del precio mayor están a la izquierda de todos los del menor para cada comparación. En efecto los errores son una fracción pequeña del lado derecho de (3), $L\le R'$ y basta el orden en el destino en cada familia. Se emplea (4) en el corte intermedio de la duración larga.

Para dos destinos $i<i'$ esto implica que el incremento de altura entre $i$ e $i'$ es menor o igual para el precio mayor. Tomemos los elegidos hacia $i'$ del precio mayor y hacia $i$ del menor. Entre edad $s_k$ y el final se encuentran por orden opuesto en las dos puntas. Intercambiando sus colas desde un encuentro se conserva la suma de las alturas de entrada y los cobros físicos divididos por $M$, antes del centrado e incluyendo las dos contribuciones anteriores, aunque una recta se iniciara antes que la otra. La suma con destinos permutados sólo puede ser mayor al optimizar. Esto da el orden de incrementos y se puede centrar en ambos con el precio común $p$.

En $E_k$ incluimos sólo los fallos de orden a edad $s_k$ para las dos comparaciones entre rectas de niveles $k,k+1$. Las comparaciones de nivel $k$ con el equilibrio verdadero tienen probabilidad de fallo sumable en $k$. Casi seguramente valen para todo $k$ suficientemente grande. En ausencia de fallos entre rectas y para cada par de sitios, los intervalos de incrementos entre los signos están encajados al disminuir $u_k$. De modo que los incrementos del equilibrio quedan entre los de las dos rectas de nivel cero. En particular no hay que inspeccionar la historia remota del equilibrio para decidir $E_k$.

## 4. El horizonte inicial de comparación

Agregamos a $E_0$ el fallo de la oscilación $\le b\sqrt L$ en cualquiera de las salidas de rectas de nivel cero centradas con $p$. Para $z=z_0^\pm$ se tiene $t_z(\sqrt L)\asymp t_p(\sqrt L)$ por inclusión y duplicación, pues $|z-p|\le L^{-1/2}$. Luego
$$
               \sqrt L\le B_z(s_0)\le C b^{2\Theta}\sqrt L
$$
por [285, (5)] para $b_0$ grande. Para todos los destinos de $I$ simultáneamente, el máximo libre a precio $z$ tiene parte positiva acotada en norma $q$ por $C_q B_z(s_0)$ por [286, (1)] en un marco con el centro de $I$ en el corte final. Para la parte negativa basta comparar desde una sola fila, la más próxima a la característica hacia ese centro. Por [287] se tiene la misma cota en acceso total, con fallo de acceso $\le C e^{-dM^2s_0}$ aparte. En el cambio de centrado la oscilación adicional es $\le u_0L\le\sqrt L$. Como $2\Theta<1$, Markov a orden suficiente da costo $\le C_q b^{-q}$, incluyendo la excepción de acceso. Esto termina (1). $\square$
