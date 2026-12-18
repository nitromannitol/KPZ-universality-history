# Precios simultáneos en ventanas crecientes

## 1. Un techo con un único error en toda la recta

Sea $P=D_s$ de [entrada](entrada.md) o $P=R_1$ de la referencia. Para $D\ge1$ y OSBD suponemos $D\le d_0 s^{1/3}$ con $d_0>0$ suficientemente pequeño. Para el paisaje no se impone cota superior. Hay $k>0$ tal que, para todo $\eta>0$ fijo, con costo de excepción $\le C_\eta e^{-d_\eta D^3}$ se tiene
$$
             P(x;y)\le C_\eta D^2
                            +\eta D\min(|x|,|y|)-kD|x-y|
                   \quad\text{para todo }x,y .
 \tag{TechoRecta}
$$
Aquí y en lo que sigue las condiciones sobre $x,y$ se toman en la red propia para OSBD y en el continuo para la referencia.

En efecto, para OSBD aplicamos (Multiescala) de [premio superior §3](../forma/premio_superior.md) con unidad de altura $s^{1/3}/D$, a partir de cada celda de ancho uno en las unidades de [entrada](entrada.md). Se necesitan a lo sumo $C$ celdas de aquella prueba para cubrir una celda de éstas pues $R_s\asymp s^{2/3}$. El tiempo de la unidad es comparable a $s/D^3$ y queda entre uno y $s$ para $D$ suficientemente grande y $d_0$ suficientemente pequeño, por (CU). En la celda de índice entero $j$ usamos $u=D^3+\epsilon D^2 |j|$. En la notación de esa prueba el premio dividido por la unidad es $\sigma D$ veces el actual y la oscilación penalizada domina la distancia $|x-y|$ multiplicada por $\tau D^2$, salvo un error $O(D^2 s^{-2/3})$ por redondeo. Tras dividir por $\sigma D$, ajustar el intercepto y escoger $\epsilon$ pequeño según $\eta$, se obtiene la cota con $|x|$ en vez del mínimo, salvo costo
$$
             C\sum_{j\in\mathbb Z}\exp(-d(D^3+\epsilon D^2|j|))
                                    \le C_\eta e^{-d_\eta D^3}.
$$
La misma aplicación por celdas de salida da $|y|$. Para $D$ acotado se puede aumentar la constante de la probabilidad.

## 2. Piso en una caja

Para $A>0$ fijo, reduciendo $d_0$ según $A$ en OSBD, salvo probabilidad $C_Ae^{-d_A D^3}$,
$$
                 P(x;y)\ge-C_A D^2
                       \qquad (|x|,|y|\le A D).
 \tag{PisoCaja}
$$
Esto incluye acceso simultáneo. Para demostrarlo usamos [puentes §1](../forma/puentes.md) con los controles de [losa §1](../tasas/losa.md). Damos la verificación con la probabilidad requerida. Trabajamos en filas enteras para los cruces. Con $c=v'(r_0)$ y $m=cs+O(1)$, las ventanas tienen centro $0,m$ y radio $\tau A D s^{2/3}$.

Tomamos $z_\pm=r_0\pm H D s^{-1/3}$ con $H$ fijo grande según $A$, y después $d_0$ pequeño para mantener ambas pendientes en un compacto ampliado. Entonces $|v'(z_\pm)-c|s$ está entre $\kappa H D s^{2/3}$ y $\Gamma H D s^{2/3}$. En el equilibrio ordinario a $z_-$, independiente al empezar de los relojes de la losa, todos los destinos $j$ de la segunda ventana tienen óptimos que parten en filas $i'(j)$ en
$$
            [(\tau A+1)D s^{2/3},\ C_A D s^{2/3}]
$$
salvo costo $C_A e^{-d_A D^3}$. En efecto en los dos destinos extremos (TuboLosa) en su propia dirección con $y=D^2$ da que el origen dista de $j-v'(z_-)s$ a lo sumo $C D s^{2/3}$ con constante del compacto ampliado. Se escoge $H$ para dejar el margen anunciado y se usa la monotonía de los orígenes mínimos, consecuencia del intercambio entre dos óptimos del mismo perfil al encontrarse.

Para todos estos caminos simultáneamente el premio centrado al precio $z_-$, en unidades originales, es $\ge-C_A D^2s^{1/3}$ con el mismo tipo de excepción. En efecto ese premio vale
$$
       h_j(s)-h_{i'(j)}(0)+z_-(j-i'(j))-s v(z_-).
$$
Se controla primero la corriente de equilibrio hacia $m$ desde su ancla característica $m-\lfloor v'(z_-)s\rfloor$ por (ColaLosa) con $y=D^2$. Se resta la oscilación respecto de las dos anclas espaciales a tiempos cero y $s$ de las alturas centradas por la pendiente. En radios $C_A D s^{2/3}$ y con umbral $D^2 s^{1/3}$, (Ventanas) de [coeficiente §2](../coeficiente.md) da el costo buscado porque $\min(D^3,D^2 s^{1/3})\ge D^3$ al tomar $d_0\le1$. Al volver a precio $r_0$,
$$
 |(r_0-z_-)(j-i'(j))-s(v(r_0)-v(z_-))|\le C_A D^2 s^{1/3}
$$
por el control del avance y (CU).


En el ambiente reflejado, negando las filas e invirtiendo el tiempo, repetimos el argumento a $z_+$ y con destinos $-i$ para $i$ en la primera ventana. Los orígenes quedan a la izquierda de $-m-(\tau A+1)D s^{2/3}$ con desvíos respecto de $-m$ de módulo $\le C_A D s^{2/3}$, ajustando el margen en $H$. La inversión de las listas de cobros da caminos originales desde $i$ hasta filas $j'(i)$ a la derecha de la segunda ventana con $|j'(i)-m|\le C_A D s^{2/3}$. En detalle, si el origen reflejado es $-j'$, la primera marca de esa lista está en $-j'$ o $-j'+1$, y la última en $-i$. Invirtiendo se puede terminar en $j'$ o $j'-1$, y se toma ese destino como $j'(i)$. Los avances son positivos para $s$ grande por el margen interior y la elección de $d_0$. Se conservan al menos los cobros de la lista y se pierde a lo sumo $|r_0|$ en precio. Esto prueba el mismo piso para los nuevos caminos.

Para cada $i,j$ las trayectorias desde $i$ hasta $j'(i)$ y desde $i'(j)$ hasta $j$ deben encontrarse. Se intercambian sus continuaciones conservando la suma de precios centrados, como en [puentes](../forma/puentes.md). El premio de la otra pareja, $i'(j)$ hasta $j'(i)$, está acotado por $C_A D^2s^{1/3}$ por (TechoRecta) con $\eta=1$, sin condicionar en las filas seleccionadas. Tras volver a las unidades de [entrada](entrada.md) resulta (PisoCaja).

## 3. Transferencia al paisaje

Fijamos una dirección interior y $D$ y usamos la convergencia cualitativa (Paisaje) de [OSBD](../paisaje/osbd.md), ya demostrada antes de las tasas del tomo IV. Para cada lista finita de pares las cotas (TechoRecta) y (PisoCaja) pasan al límite por convergencia conjunta y el carácter cerrado de las desigualdades. Se redondea hacia el interior de la caja en los puntos de borde. La probabilidad de inaccesibilidad de algún par de una lista fija tiende a cero, de modo que no afecta la convención $H^+$. Los costos no dependen de la lista. Por agotamiento de conjuntos densos numerables y continuidad se obtienen ambas estimaciones en la referencia, para todo $D$ en el rango indicado. Usar esa convergencia sin tasa en este punto no presupone una estimación cuantitativa de las leyes.

En particular, para la primera línea parabólica $U(x)=R_1(0;x)$,
$$
 \begin{aligned}
       U(x)&\le C D^2-kD |x| \quad (x\in\mathbb R),\\
       U(x)&\ge-C_A D^2 \quad (|x|\le A D)
 \end{aligned}
 \tag{CajaAiry}
$$
simultáneamente salvo probabilidad $C_Ae^{-d_A D^3}$. Para cada compacto fijo, la norma uniforme de $U$ tiene momentos exponenciales a todo parámetro. En el caso de OSBD, para obtener la misma conclusión de integrabilidad uniforme a medida que $s$ crece a parámetro fijo sobre una caja fija, en el lado negativo de $H^+$ por encima del último nivel de (PisoCaja) basta la cota determinista $Cs^{2/3}$ y el fallo $Ce^{-ds}$. En el positivo, para el verdadero $H$ se usa (ColaLosa) con entrada cero y un número acotado de celdas de salida. En fallo de acceso para $H^+$ basta de nuevo el control determinista con ese costo.

