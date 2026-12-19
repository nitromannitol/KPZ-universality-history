# 13 · Fluctuaciones espaciales de orden raíz

## 1. La cota superior

**Teorema 20.** Sea $h$ el perfil a una fecha determinista desde la recta de precio $r$ de edad arbitraria o en el equilibrio $\nu^r$. Sea $r$ de un compacto interior, $n\ge1$, $p\ge1$, $b\in\mathbb Z$. Uniformemente en esos datos,
$$
        \left\|\max_{|i|\le n}|h_{b+i}-h_b+ri|\right\|_p
                              \le C(\sqrt{np}+p^2).
 \tag{13.1}
$$
Para un incremento de largo $n$ en ese máximo y $x\ge1$ la probabilidad de que su módulo supere $x$ es a lo sumo $C e^{-d\min(x^2/n,\sqrt x)}$. En particular, en cada orden fijo el máximo cuesta sólo $C_p\sqrt n$. Para el equilibrio y $n$ suficientemente grande también se tiene
$$
           \mathbb E(h_{b+n}-h_b+rn)^\pm\ge d\sqrt n
 \tag{13.2}
$$
para cada signo.

Retomemos $F,G,X_n$ del capítulo 06 para la recta, primero con edades $T\in[0,T_0]$ para $T_0$ finito arbitrario. Fijemos $x\ge1$, $0<\theta\le x^{-1/2}$ y
$$
        \psi(s)=\cosh(\theta\min(|s|,x)).
$$
Sea $f$ la función $\cosh(\theta s)$ prolongada por tangentes más allá de $\pm x$. Cumple $\psi\le f$, $f''\le\theta^2\psi$ casi por doquier y
$$
            \psi(s+t)\le \psi(s)e^{\sqrt{|t|}}
$$
porque $\theta\min(|t|,x)\le\sqrt{|t|}$. Si $M_n=\sup_{T\le T_0}\mathbb E f(X_n)$, afirmamos
$$
     \int_0^T\!\!\int_{\mathbb R}
                \psi(z+r)\mathbb E\mathcal D R\,dz\,du\le C M_n .
 \tag{13.3}
$$
Tomamos en (11.1) el déficit trasladado con dos destinos sin premios y $q=r$, trasladando la fecha terminal a cero. Usamos $\Omega=\psi$ y $\rho=rn$ en $\Lambda$ con $a_0=-T_0$, de manera que $\mathfrak M\le M_n$.

Cuando hay contribución en (6.3) por la interfaz $k,j=k+1$, se cumple $J_k$ y por (6.4),
$$
             |z-(Q_j-P_k+rn)|+\mathcal D R+D'_k\le C V_k.
$$
Para el último término, el orden de las clases implica que todas las filas de (6.1) usan $h_{\iota_k(i)}$. Al restar $e$ en el precio de la primera oferta de cada fila y $f_{\rm der}=Q_j+rn-z$ en la segunda, la diferencia del nuevo máximo con $R-e$ es $\le|e-f_{\rm der}|$. Esto da la cota de $D'_k$.

En $m\le V_k<m+1$, al integrar en $z$, la longitud posible y la contribución sin peso son cada una $\le C(m+1)$ y el peso es $\le\omega_k e^{C\sqrt{m+1}}$. Por diferencias $V_k\le C(1+B_k(u))$. Por (11.3) el coste en $\Lambda$ del déficit $\le C(m+1)$ en esta clase es a lo sumo $Cw(C'(m+1))e^{-dm}$. Se puede sumar en $m$ tras incluir los dos factores lineales y el exponencial de raíz. Esto prueba (13.3).

Por (6.5), $M_{n+1}\le(1+C\theta^2)M_n$. En distancia uno, $f(s)\le\cosh(\theta s)$ y (5.1) dan $M_1\le C$ para $\theta$ suficientemente pequeño. En consecuencia
$$
            \mathbb P\{|X_n|\ge x\}\le C e^{C n\theta^2-\theta x}.
$$
Eligiendo $\theta=\epsilon\min(x/n,x^{-1/2})$ con $\epsilon$ fijo pequeño queda la cota puntual, uniforme al retirar $T_0$. Pasa al equilibrio por (3.3) a distancia fija, usando el abierto de exceso sobre $x/2$ para incluir la igualdad, y da para el incremento la norma $C(\sqrt{np}+p^2)$ por integración.

Para el máximo, por traslación basta considerar prefijos hacia cada lado. Si $n\le 2p^3$ se toma la unión en norma $p$ con factor $\le(4p^3+1)^{1/p}$. En otro caso ampliamos hasta la próxima potencia de dos y dividimos por mitades hasta longitudes en $[p^3,2p^3]$. En una longitud $l$ anterior al último nivel se tiene $p^2\le\sqrt{lp}$. El máximo de los $2^j$ incrementos en el nivel $j$ cuesta $\le C2^{j/p-j/2}\sqrt{np}$. Lo mismo en el último nivel para el máximo de los prefijos internos de cada bloque por el primer caso. Cada prefijo grande se descompone usando a lo sumo un bloque completo por nivel y un prefijo interno adicional en el último nivel. Sumando para $p\ge4$, y usando luego el orden cuatro para los restantes, se obtiene (13.1).

## 2. La marca distinguida

Para la cota inferior usamos la regla de pares. En el lema 12 tomemos $0\le\lambda\le\delta_0$, reduciendo $\delta_0\le1/4$. Mostraremos que se puede elegir $\tau>0$ en función de $\zeta$ y el compacto, uniformemente en los restantes parámetros.

Después de retirar por (1.5) la marca de cambio, la primera línea de (7.8) es la condición $J_i$ y el déficit es $D_i$ de (11.1). Si $d=k$ en esa fórmula, usamos $i=k$, $j=k+1$. Si $d=k+1$, intercambiamos los grupos, usando $i=k+1$, $j=k$. Se lee el perfil a partir del precio terminal en la losa invertida, con gradientes en la banda de $r$. Los lugares de partida pasan a ser los dos destinos. Las listas de ofertas son las del futuro del corte en ese orden inverso.

Tenemos pues $D_i\le1$ con peso uno. En el cómputo de la masa de (7.6) se toma antes de quitar las restricciones la longitud $\le1/8$ en $z$ para cada marca distinguida y realización con el punto. Las condiciones conservadas en (7.8) para la realización sin el punto son independientes de $z$. La ley de $N_\rho^+$ a sitio y fecha fijos tiene cola $\le Ce^{-dl}$ para el exceso de $l$ por §7.4. Ante la inversión, con $T-u\ge\rho$, esta prueba queda en la unidad de tiempo más reciente, o la edad disponible si es menor, con esa misma cota condicional. Por la primera línea de (11.3) con $L=1$, el coste de $N_\rho^+>l$ es $\le C'e^{-d' l}$. El de $T-u<\rho$ es $\le C\rho$ por §11.5. Así se eligen $\rho$ pequeño y después $l$ grande, ambos fijos, y se cumple el criterio de (7.7).

La segunda afirmación de la proposición 13 da el piso $d\sqrt n$ de primera norma para $n_0\le n\le c_0 T^{1/3}$ en la recta. A $n$ fijo pasamos a $T\to\infty$ por (3.3) e integrabilidad uniforme por (13.1). El incremento centrado tiene media cero y sus dos partes tienen por tanto la misma media. Esto prueba (13.2) y concluye el teorema.

## 3. Separar dos familias

Daremos la forma de la ganancia que se usará para obtener fluctuaciones positivas del núcleo. Consideremos la regla de pares en una duración $T\ge2$. Sean A y B dos familias finitas no vacías de sitios de partida con ofertas enteras salvo una constante por familia, todas las de A a izquierda de las de B. Sean $F,G$ sus máximos con el mismo precio terminal
$$
                    qy-\psi_0(y)-b,
$$
con $q$ de un compacto interior, $b$ real y $\psi_0$ de constante de Lipschitz $\lambda\le\delta_0$, usando el margen del compacto reflejado. Escribamos $U_z=\max(F,G+z)$ y $U_z^*$ para el mismo máximo después de desplazar una unidad a izquierda todos los orígenes de A, sumando $q$ a sus ofertas. Sea $\mathcal C$ el suceso de que haya un destino óptimo común.

**Corolario 21.** Para cada intervalo finito $I$ y $\zeta>0$,
$$
 \begin{aligned}
  \int_I\mathbb P\{\mathcal C,\ 1/8<F-G-z<1/4\}\,dz&\ge\zeta\\
  \Longrightarrow\qquad
       \int_I(\mathbb E U_z^*-\mathbb E U_z+\lambda)\,dz&\ge d_\zeta>0 .
 \end{aligned}
 \tag{13.4}
$$
La constante es uniforme incluso en las cantidades de sitios y la distancia entre los grupos.

Para verlo, fuera de una clase de residuos de $z$ las victorias son estrictas y se aplica la misma reasignación de relojes de §7.2. Sólo usa el orden espacial de las dos clases. Al transferir una ruta de A se cancela la variación afín en el destino con el aumento inicial $q$ y se pierde a lo sumo $\lambda$ en la penalización, luego el máximo trasladado en el acoplamiento es $\ge U_z-\lambda$.

En el menor destino común la diferencia de los valores con el precio relativo es $g_0=F-G-z$. Retrocedemos por una óptima de B, con desempate local y al final por la menor partida si hiciera falta. Al avanzar por ella la diferencia es no decreciente con valores finitos en $g_0+\mathbb Z$, así que la primera marca de cambio tiene las propiedades de §7.3. Tras retirarla las ofertas de (7.8) son los máximos de cada familia incluidos los precios iniciales sin $z$. Los datos terminales se vuelven entrada con gradientes en la banda de $-q$. Por tanto §2 da el mismo $\tau$ fijo, sin coste por tamaño de las familias.

El desplazamiento de la marca y sus sucesoras conserva los desempates por la conmutación de operaciones disjuntas. En la imagen con silencio usamos $m=2+\lceil\sup|q|\rceil$ marcas auxiliares como en (7.5). La ruta desde B alcanza $y-1$ en lugar de $y$ y su ganancia sobre $U_z$ es al menos
$$
                  m-1-g_0-q+\psi_0(y)-\psi_0(y-1)\ge1/2 .
$$
El coste en masa es el del lema 12. Se obtiene (13.4). No se descartaron marcas cercanas a la partida, pues también en ese caso el desplazamiento produce el intervalo completo de silencio.
