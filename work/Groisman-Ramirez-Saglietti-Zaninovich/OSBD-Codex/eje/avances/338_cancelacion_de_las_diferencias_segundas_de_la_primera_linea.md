# Cancelación de las diferencias segundas de la primera línea

**15 de diciembre de 2026. Objetivo A.** La parte lineal del peso de un nodo de [125] es una diferencia segunda. Cuando los desplazamientos son constantes en los intervalos de brecha grande, sumar esa parte permite pasar al doble del paso temporal. La suma que no se transfiere se estima por sus momentos, usando la cuenta de brechas pequeñas de [337]. Se obtiene un ahorro en la suma simple de [156].

## 1. Hipótesis y resultado

En la caja y el corredor de [337] usamos $C=C_f$, el segundo perfil $B_f$ construido desde $f-m$ como en [124, §1], $H\ge m$ de grado fijo y un paso temporal $d^2$ tal que
$$
        \sqrt\ell\,\ell^\eta\le d\le s_m\ell^{-\eta},
               \qquad 1\le b\le d\ell^{-\eta}
$$
para $\eta>0$ fijo. Se consideran los pesos $W_j(g_j)$ de [125, (3)] en los nodos $x_j$ con la notación $W_j(1)$ para el cambio unitario positivo. Tomamos una función de desplazamiento $g$ entera, de módulo $\le b$, legible en la cara de $f$ filas, con $g_j=g(x_j)$ en todos los nodos utilizados. La función está definida en todo el corredor ampliado, independientemente de la elección de paso. En cada malla usada a continuación se pide lo siguiente.

* En cada fibra buena de [125, §3] en la que se varía la primera línea en un nodo, los valores de $g$ son comunes, simultáneamente en todos los cortes.
* En cada realización $g$ es constante en todo intervalo de cortes con $C-B_f>2b$.

Por ejemplo, sirven los desplazamientos de [248, §§2–3], por el pago de entrada a tope $2b$ y [124, §5]. Sirven también los de [126, §2] si su tope $B$ es $\le 2b$. Cuando el tope es $B>2b$ con $B\le d\ell^{-\eta}$, basta exigir la constancia en $C-B_f>B$, con la invariancia en las fibras indicada arriba. Lo mismo se prueba en esa variante.

Sea $T_d=b s_H/d^2$. Para todo $\epsilon>0$, simultáneamente en los intervalos consecutivos $I$ de a lo sumo $2+w_H/d^2$ índices interiores de la malla, salvo fallo de potencia arbitraria,
$$
 \boxed{\displaystyle
     \left|\sum_{j\in I} W_j(g_j)\right|
       \le C_\epsilon\ell^\epsilon T_d
                             \left\{\sqrt{d/s_m}+T_d\right\}.}      \tag{1}
$$
Los polilogaritmos $Q$ de [125] se toman suficientemente grandes según la potencia de fallo, como allí. Sólo se utilizan mallas deterministas en la ventana polinómica. La afirmación no se refiere a la suma de valores absolutos.

## 2. La parte lineal del peso

Tratamos primero un nivel de paso temporal $a^2$, desde $a=d$ hasta $a\le s_m\ell^{-\eta/2}$. La malla siguiente tiene nodos en los índices pares y paso $2a^2$. Podemos ampliar los corredores por un factor fijo al usar estas mallas. En los cálculos de este nivel $C_j=C(x_j)$, $\mu=1+\lambda^{-1/2}$ y $\nabla^2 C_j=2C_j-C_{j-1}-C_{j+1}$. Usaremos simultáneamente
$$
 |C_j-C_{j-1}-\mu a^2|\le Ka,\qquad
             \|C-C_j^0\|_{\infty,I_j}\le Qa                         \tag{2}
$$
y sus análogas en la malla doble, donde $C_j^0$ es la cuerda entre los vecinos de $j$ e $I_j$ el intervalo entre esos vecinos. Estas cotas se cumplen salvo fallo arbitrario por [07, (MC3)] y [125, (1)], usando $a^2\le w_M$ y el corredor ampliado. Elegimos un mismo $Q$ grande en todos los niveles, también para que el parámetro de reparto binomial esté a distancia de su centro a lo sumo $Qa/2$ en cada nivel. Es suficiente el costo de unión polinómico. Para la primera malla dada se puede conservar un $Q$ ya fijado con estos márgenes.

Sea $\alpha_j$ el indicador de nodo bueno de [125, (2)]. En el suceso anterior tenemos
$$
    W_j(g_j)=\alpha_j\,\frac{g_j}{\mu a^2}\nabla^2 C_j
                             +O(K b^2/a^2)
            =g_j W_j(1)+O(K b^2/a^2).                             \tag{3}
$$
En efecto si $n=C_{j+1}-C_{j-1}$ y $v=C_j-C_{j-1}$, ambas evaluaciones de $\psi$ en [125] valen uno. En el cociente de probabilidades binomiales $p_{v+g_j}/p_v$ se usan $|g_j|$ cocientes consecutivos. El logaritmo de $p_{l+1}/p_l$ es $\log((n-l)/(l+1))=-4(v-n/2)/n+O(K(b+1)/a^2)$ para $|l-v|\le b$. Por suma con el signo adecuado y exponenciación,
$$
           1-p_{v+g_j}/p_v=
             4g_j(v-n/2)/n+O(K b^2/a^2).
$$
Aquí $K b/a=o(1)$, $2v-n=\nabla^2 C_j$ y $n=2\mu a^2+O(Ka)$. Esto prueba (3). El costo de sumar el resto en la longitud utilizada a este nivel es $O(K T_a^2)$, con $T_a=b s_H/a^2$.

## 3. Interpolación y soporte

Para $j$ par usamos el indicador $\gamma_j$ de bondad en la malla doble **sin la condición de cercanía de la trayectoria a la cuerda**. Quedan el control de la cuenta entre $j-2$ y $j+2$ y la condición de que la cuerda entre esos nodos menos $B_f$ tenga ínfimo $>4\cdot1000Q\sqrt2 a$. Así se lee la primera línea sólo en los dos extremos, además de $B_f$. En la regularidad (2) este indicador coincide con el de bondad completo en la malla doble. Definimos
$$
    v_j=\gamma_j g_j\quad(j\ {\rm par}),\qquad
    v_j=(v_{j-1}+v_{j+1})/2\quad(j\ {\rm impar}),\qquad
    r_j=g_j-v_j .
$$
No se hacen desplazamientos de tamaño no entero. La interpolación sólo se usa para separar la parte lineal de los pesos.

Si $\gamma_j=1$ en la regularidad, toda la celda $[x_{j-2},x_{j+2}]$ tiene $C-B_f>(4000-1)Q\sqrt2 a$. Esto implica la constancia de $g$ y la bondad fina en $j-1,j,j+1$, por (2) y $(4000-1)\sqrt2-1>4000$. En particular $\alpha_j=1$ si $v_j\ne0$ en cualquier índice fino. Además $r_j=0$ salvo en índices pares con $\gamma_j=0$ y en los dos vecinos de cada uno de esos índices. Por [337, (2)] para la malla doble, para toda $\rho>0$ salvo fallo arbitrario, en cualquier intervalo de longitud $\le 3+w_H/a^2$,
$$
           \#\{j:r_j\ne0\}\le C_\rho\ell^\rho
                           (w_H/a^2)(a/s_m) .                      \tag{4}
$$
Se entiende el paso doble dentro del alcance de [337], reduciendo el margen a $\eta/3$ si hace falta.

## 4. Momentos del resto de la interpolación

Para cada $\rho>0$ se tiene simultáneamente en esos intervalos $I$, salvo fallo arbitrario,
$$
               \left|\sum_{j\in I} r_j W_j(1)\right|
                          \le C_\rho\ell^\rho T_a\sqrt{a/s_m}.     \tag{5}
$$
En particular ninguna estimación binomial se aplica condicionando en el soporte de $r$.

Para demostrarlo separamos tres clases de índices, los impares, los congruentes con cero módulo cuatro y los congruentes con dos módulo cuatro. Expandimos el momento $2p$ de la suma de una clase en un intervalo fijo. Si un índice $i$ tiene multiplicidad uno aplicamos [125, §3] en su fibra fina. Los otros $W_j(1)$ están a distancia al menos dos de $i$ y son comunes. Todos los $g_j$ y el perfil $B_f$ son comunes en las realizaciones buenas de la fibra, por la hipótesis y [124]. Para la clase impar, todos los $\gamma_j$ que intervienen se leen en nodos pares y en $B_f$, por tanto son comunes, incluso cuando un nodo coincide con un extremo de la fibra. Para una de las otras dos clases sólo se usan los $\gamma_j$ de la propia clase. Los dos nodos que consulta cada uno son de la otra clase par y quedan fuera del interior de la fibra. También $\gamma_i$ es común. En consecuencia $r_i$ y todos los demás multiplicadores son comunes donde se usa la comparación de [125, (4)]. Fuera del tubo bueno el peso de $i$ es cero. En esta aplicación se usan las definiciones originales de $r_j,\gamma_j$ sin imponer (2) ni (4). La esperanza del producto con un índice simple es de orden arbitrariamente pequeño por [125, §3] con funcional constante y los topes polinómicos. La condición sobre la cuerda omitida en $\gamma$ es esencial para esta justificación.

Los restantes productos tienen a lo sumo $p$ índices distintos. En este paso usamos (4), con pérdida $\rho/2$ en lugar de $\rho$. El número de términos no nulos en una realización regular es a lo sumo
$$
            C_{p,\rho}\big(\ell^{\rho/2}(w_H/a^2)(a/s_m)\big)^p,
$$
porque $w_H/(a s_m)\ge1$. Cada término se acota por $(K b/a)^{2p}$ por [125] y $|r_j|\le2b$. Los fallos de (4) se integran por cotas polinómicas y podemos escoger su potencia después de fijar $p$. Elevando el lado derecho de (5) a $2p$ para aplicar Markov queda una ganancia de potencia proporcional a $p\rho$. Elegimos $p$ grande para las uniones polinómicas y las tres clases. Esto prueba (5).

## 5. Pasar al doble del paso temporal

Denotemos por $W^{[2]}_k$ el peso con desplazamiento $g_{2k}$ de la malla doble. En cada intervalo de la longitud de §3, por (3) y (5),
$$
 \left|\sum_{j\in I} W_j(g_j)
        -\sum_{j\in I}\frac{v_j}{\mu a^2}\nabla^2 C_j\right|
 \le C_\rho\ell^\rho\left\{T_a\sqrt{a/s_m}+T_a^2\right\}.
$$
Se ha usado $\alpha_j v_j=v_j$. En la segunda suma agrupamos cada $v_{2k}$ con las dos mitades que aporta a sus vecinos. Si los tres índices están en $I$ actúa la identidad exacta
$$
     \nabla^2 C_{2k}
          +\tfrac12(\nabla^2 C_{2k-1}+\nabla^2 C_{2k+1})
                          =\tfrac12(2 C_{2k}-C_{2k-2}-C_{2k+2}).
$$
Los términos de extremos, incluyendo los aportes desde fuera de $I$, cuestan en conjunto $K b/a$ por (2). Tomando $I'=\{k:2k\in I\}$ y usando (3) en la malla doble, obtenemos
$$
 \left|\sum_{j\in I} W_j(g_j)-\sum_{k\in I'} W^{[2]}_k\right|
       \le C_\rho\ell^\rho\left\{T_a\sqrt{a/s_m}+T_a^2\right\}.     \tag{6}
$$
En efecto $b/a=T_a a/s_H\le T_a\sqrt{a/s_m}$ y el error cuadrático de la malla doble es $\le K T_a^2$. Si se precisa, se completan unos nodos exteriores de la malla a cada lado. Los pesos en los nodos interiores originales no cambian. Sólo se usan vecinos deterministas a distancia total $O(w_m)$ de la malla inicial al iterar.

Usamos (6) en las mallas de pasos $a_l^2=2^l d^2$ hasta la última con $a_l\le s_m\ell^{-\eta/2}$. El intervalo nuevo tiene a lo sumo $3+w_H/a_{l+1}^2$ índices. Las sumas de los errores quedan dominadas por sus primeros términos por progresión geométrica. Para el último paso $a_*$ aplicamos [125, (5)] y unión sobre intervalos, obteniendo cota $C_\rho\ell^\rho T_{a_*}$. Tenemos
$$
          T_{a_*}/T_d=(d/a_*)^2\le 2\ell^\eta(d/s_m)^2
                                          \le 2\sqrt{d/s_m}.
$$
Esto prueba (1). $\square$

En particular, bajo las hipótesis adicionales de §1 y en especial $d\ge\sqrt\ell\,\ell^\eta$, la estimación de [152, (3)] para la suma seleccionada admite el mismo factor de ahorro que (1), pues en cada celda seleccionada los índices asignados son consecutivos y la cantidad de celdas seleccionadas es $\le\ell^\rho$ con fallo arbitrario. Para las sumas simples de [156, §2] vale lo mismo. En cada término de la inclusión y exclusión las restricciones de admisibilidad quitan, por celda, los entornos de $O_n(1)$ divisiones, dejando $O_n(1)$ segmentos. Basta elegir pérdidas menores antes de sumar. Se mantiene la cota anterior para la suma de cuadrados y no se ha aplicado (1) a un subconjunto arbitrario de índices no consecutivos.
