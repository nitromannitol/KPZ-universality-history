# Tres filas para transferir la frecuencia de los exteriores

**15 de diciembre de 2026. Objetivo B.** En el traslado de [306, (5)] el precio factorial para imponer una separación en una sola unidad física impide retener una potencia completa de $n$. Usamos una ventana creciente de tiempo físico. Se conserva la comparación por niveles de [306, (3)] para otras tareas, en particular las pruebas del interior de una hija.

## 1. Un cambio de ley a tiempo físico

Sean el equilibrio de [306, §1], $M=c^{-1/2}$ suficientemente grande, los destinos $0,n$ en la época cero y
$$
    I=I_{0n},\quad m_i=f_i+f_{i+1},\quad
    \mathfrak m_n=\int I\,d\lambda,\qquad
    d\nu_n=I\,d\lambda/\mathfrak m_n .
$$
Aquí $\lambda$ integra en la época física $u<0$ del punto, suma las filas $i$ y promedia los relojes ordinarios sin inserciones. Usamos los pesos en alturas físicas enteras. Para un entero $l\ge2$ renovaremos los relojes de $i,i+1,i+2$ en $(u-l,u)$. En la parte buena, el éxito que se especifica en §2 produce una separación ordinaria de los dos elegidos inferiores en fila baja $b=i$ y época física $s\in(u-l,u)$. Si en esa parte buena un evento marcado $E$ fuerza un mismo evento ordinario $A$ tras el éxito, entonces
$$
           \boxed{\nu_n(E)\le C e^{-d l}+C e^{C' l}\Pr(A).}       \tag{1}
$$
La implicación se requiere casi seguramente en los sorteos exitosos. $A$ no consulta el punto original oculto. Los auxiliares conservados tienen una ley común independiente del ambiente y del punto, y la renovación es independiente de todo lo anterior. Las constantes son uniformes en $M,n,l$ una vez superado el umbral de $M$.

Usamos las fuentes de `../avances/auditoria_kpz/` consultadas en sólo lectura el 15 de diciembre. Todas las versiones se indican por prefijo del SHA-256.

| Fuente | Versión | Paso |
|---|---|---|
| `alternativas/tres_filas.md` | ac5fcbeaf2b047af | §§1, 3–4, imposición de la separación |
| `lecturas/tres_filas.md` | abd340e86da94255 | §§1–3 y 6.1, revisión y cambio de ventana |
| `alternativas/continuar.md` | 607b10837aba39d6 | §2, frecuencia en ley marcada |
| `lecturas/continuar.md` | 91194eb30717138f | §1, comprobación del cambio de fechas |

La sustitución de la entrada usa [327, (2)], que trabaja en tiempo físico con el precio del eje. El cambio de ventana se comprobará en época **reducida** y con las posiciones de [318]. No usamos las probabilidades del interior cuando $c$ varía.

## 2. Forzar el cruce

En $I>0$ pedimos
$$
            m_i\le l,\qquad h_i(u)-h_i(u-l)\le C_0 l .
$$
Su complemento tiene probabilidad marcada $\le C e^{-dl}$. En efecto el primer fallo está en [306, (2)]. En el segundo con el primer requisito, por [275, §7] el candidato cumple $e_i,d_i(h)\le l$ en $J_i$ y $I\le l^2$. Usamos [327, (2)] en la arista **antes de imponer $D>0$**, con los dos destinos presentes y $k=i$. Esa prueba de crecimiento es para toda la medida de candidatos al umbral $l$. La constante $C_0$ es uniforme. El factor $l^2$ se absorbe en la exponencial, usamos $\mathfrak m_n\ge1/2$ y dejamos crecer el horizonte. Las longitudes acotadas se cubren aumentando $C$.

Escribamos $a=i+1$, $b'=h_i(u)+f_i$, $P_z,Q_z$ para los premios futuros desde $z$ a los dos destinos. Siguiendo [306, §2], $F,G$ son sus alturas sin inserciones y $d_0,d_n$ las diferencias por el orden de dos inserciones. Por las desigualdades allí demostradas,
$$
 \begin{gathered}
     b'>\max(h_{i-1}(u),h_a(u)),\qquad 0\le d_0<d_n\le f_i,\\
     b'+P_i>F,\qquad 1+P_a\le P_i+d_0,\\
     1+b'+Q_a>G,\qquad Q_i+d_n\le1+Q_a .
 \end{gathered}                                                     \tag{2}
$$
Tomamos $K=\lceil(C_0+1)l\rceil$. Reponemos con ley ordinaria las tres filas en la ventana indicada y pedimos estos conteos completos en sus tercios consecutivos.

| Fila | Primero | Segundo | Tercero |
|---|---|---|---|
| $i$ | $K$ | $0$ | $d_0$ |
| $a$ | $0$ | $1$ | $0$ |
| $a+1$ | $0$ | $0$ | $0$ |

Dado el ambiente original, la probabilidad de éxito es
$$
              e^{-3l}(l/3)^{K+1+d_0}/(K!\,d_0!)\ge e^{-C'l}.
$$
Al final del primer tercio la fila $i$ llega a un nivel $B\ge h_i(u-l)+K\ge b'$. La fila $i-1$ no cambia respecto de su trayectoria original. En la única marca de $a$ se avanza estrictamente desde $i$ pues $B>h_a(u)\ge h_a(u-l)$. Las últimas marcas de $i$ eligen quedarse. Al llegar a $u$ las alturas en $i,a$ son $B+d_0,1+B$, y todas las demás son a lo sumo las originales con el mismo anclaje. En efecto $a+1$ no se actualiza y la comparación se propaga por monotonía a su derecha.

Para el destino cero, $i$ gana en el corte $u$ frente a $a$ admitiendo empate y supera las demás filas por (2). En caso de empate elige $i$ por el desempate inferior de [306, §3]. Hacia $n$ gana $a$ estrictamente. Las trayectorias pasadas hasta esa marca de $a$ son comunes, y desde el corte no se vuelven a tocar por la herencia de los elegidos inferiores. Así se tiene la separación anunciada. A punto fijo la ley marginal del ambiente renovado es la ordinaria. Tras acotar $I/\mathfrak m_n\le 2l^2$ en la parte buena y soltar las restricciones de partida,
$$
 \nu_n(E,\text{parte buena})
   \le 2l^2 e^{C'l}\int_{u<0}\sum_i
        \Pr(A,\ b=i,\ s<u<s+l)\,du
   \le 2l^3 e^{C'l}\Pr(A).
$$
La última desigualdad usa la unicidad de la separación ordinaria en una misma realización. La causalidad de la entrada es la de [306], a épocas deterministas, con los nulos integrados por Tonelli. Esto prueba (1) ajustando $C'$.

## 3. Localización y frecuencia en ley marcada

En las unidades de [307] ponemos $u_*=u/M^2$ y $s_*=s/M^2$. En la llegada de §2 se tiene $b=i$ y
$$
                   0<u_*-s_*<l/M^2\le l .
$$
Tomamos $l=\lfloor a_0\log n\rfloor$ para $0<a_0\le1$ fijo suficientemente pequeño al final de cada aplicación. Se obtienen las mejoras siguientes para algún $\kappa>0$ que puede cambiar y depender de las tolerancias.

1. El precio de [308, (7)] baja a $C_\epsilon n^{-\kappa}$.
2. En [318, (2)] se puede usar $C n^{-\kappa}$, con las mismas condiciones de §§3–4 de esa nota y [321, §1], para el punto en ley $\nu_n$. Se admiten también los índices comunes de [318] con otro tamaño $n'\in[n,2n]$, a igual precio.

Para la primera, los fallos de (7) de [308] implican en la llegada los de (6) de allí con los umbrales ajustados por factores constantes, pues las tres longitudes crecen al menos como potencias fijas. En (1) basta elegir $C'a_0$ menor que la mitad del exponente de (6).

Para la segunda se amplía el requisito ordinario de [318] hasta todas las celdas de la fila $b$ a épocas en $[s_*,s_*+\log n]$. Damos las comprobaciones. En el centro entero candidato $(b,\lfloor s_*\rfloor)$ basta el intervalo de épocas desde $\lfloor s_*\rfloor$ hasta $\lfloor s_*\rfloor+1+\log n$. Las celdas posibles son a lo sumo cuatro por índice ya que $1+\log n<\min(S,d_j)$ en [318, §1]. Los corrimientos de centros respecto del entero tienen módulos a lo sumo $S/2+1+\log n$ en época y $R/2+1+\log n$ en transversal.

* En [318, §3] el corte $2$ sigue a la separación por lo menos en $3S/2-1\ge S$ y el corte $3$ cae antes de $s_*+4S$. Queda margen hasta el presente por [316, (2)] en el rango $N/4\le j\le N/2$, $N=\log_2 n$. La cota de [318, (5)] sigue por monotonía de [316, (1)] y [317, (1)]. Las consultas a los cortes $-2,2,3$ caben en la ampliación de índice fijo de [315] y [318]. En los dos últimos se conserva la separación respecto del centro entero por una fracción fija de $S$. El número acotado de candidatas mantiene las cotas de los ensayos de [288] y [315, §4].
* En [318, §4] para el fondo se usa el mismo $W_k$ común de [315, §2] a centro entero fijado y se toma el mayor índice fallido en la lista ampliada de candidatos de cada corona. La probabilidad condicional se calcula en el recinto determinista de cada candidata, con la misma cota de Markov y a costo de unión acotado. El dato exterior de cada corona sigue dependiendo sólo de los relojes de esa corona. Se conserva así la independencia entre las pruebas de coronas distintas y el precio exponencial en el número de índices. En los premios locales para cada candidata sigue habiendo a lo sumo una opción cerca del centro entero, por la distancia $\sigma_0 S$ entre las opciones. Las dos restantes se ensayan como en [315, §4] a distancias entre fracciones positivas fijas y acotadas de $S$, reuniendo las pruebas de cada lado.

Esto da para la frecuencia ordinaria ampliada un fallo $\le Cn^{-\kappa_0}$ con $\kappa_0>0$ independiente de $a_0$. El rectángulo cambiado está dentro de todos los recintos del punto marcado, pues los desplazamientos son $\le l$ y $\le2+l$ frente a los márgenes de [318, §1]. Como en [318, §5] las alturas ancladas, los premios, el requisito sobre caminos que evitan el recinto y las probabilidades de las pruebas internas integradas con ley ordinaria se leen sólo en los exteriores. Las celdas del punto están en la lista ampliada de la llegada. Aplicamos (1) con $C'a_0<\kappa_0/2$. Las decisiones de [321] se toman desde la misma lista finita de opciones. Para $n'$ en el rango indicado los cambios acotados de los extremos de índices se tratan como en [318, §2], aumentando si hace falta la ventana a $1+\log(2n)$ desde el entero. Esto prueba la segunda mejora.

## 4. El test de alturas en el exterior

El precio de [324, (2)] baja también a $C n^{-\kappa}$ con $\kappa>0$ fijo. En efecto el único uso de [308, (7)] en esa prueba es el recorte inicial de la lista a $n\le -u_*\le n^2$ y $|i-u_*|\le n^{3/2}$, ahora de costo de potencia inversa por §3 y $1<1/(2\Theta)\le1/(2\theta)<2$ de [307]. Los otros precios son $O(e^{-d N})$ y $n^{-1/20}$ por [324, §2]. Para el fallo dentro de la lista se conserva el traslado de [306, (3)] con $l=\lceil N\rceil$, que preserva el perfil hasta un cambio controlado por $l$. La renovación de tres filas no se ha usado para controlar el cambio de las alturas en esa lista. $\square$
