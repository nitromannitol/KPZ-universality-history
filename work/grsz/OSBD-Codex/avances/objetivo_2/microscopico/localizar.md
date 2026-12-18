# Recortar la interfaz para todo el intervalo desde cero

## 1. Una recta adicional

En la notación de [empate](empate.md) usamos en $[0,1]$ la entrada $U_l(x)+2z x$, con $z\in\mathbb R$. Se admite también $l\in\mathbb R$ en la fórmula de [entrada](perfil.md). La definición de interfaz sigue siendo válida por la misma verificación en §1 de [empate](empate.md). Escribimos $J_{l,z}$ para la trayectoria resultante y $\mathbb Q_{l,z}$ para su ley en $C[0,1]$. Para $l\ge0$ se tiene
$$
           (J_{l,z}(t))_{0\le t\le1}
                 \ \stackrel{\rm ley}=\ 
             (\mathcal I_l(t)-zt)_{0\le t\le1}.
 \tag{InclinacionInterfaz}
$$
En efecto al evaluar en $y-zt$ el término parabólico del paisaje es
$$
      -(y-zt-x)^2/t=-(y-x)^2/t+2z(y-x)-z^2 t.
$$
Se cancela $2zx$ y se suma una misma constante a ambos valores. La parte corregida por la parábola tiene invariancia conjunta ante la cizalla de velocidad $-z$ por [Dauvergne, Ortmann y Virág, lema 10.2](https://arxiv.org/pdf/1812.00309#page=54), preservando la independencia de la entrada.

## 2. Control simultáneo de las diagonales

Para cada $y$ determinista y $u\ge1$, salvo probabilidad $\le C e^{-d u^{3/2}}$, a todo $t\in(0,1)$ se tiene
$$
       \mathcal L(y,0;y,t)\ge-u,\qquad
                    \mathcal L(y,t;y,1)\ge-u.
 \tag{Diagonal}
$$
Esto incluye la duración uno y, tomando precio diagonal nulo a duración cero, los extremos. A cada intervalo diádico de generación $k\ge0$ le imponemos un piso $-a u 2^{-k/6}$ a su precio diagonal, donde $a>0$ se elige para que $\sum_{k\ge0}a2^{-k/6}<1$. En unidades de la duración el umbral de pérdida es $a u 2^{k/6}$. Por la cola a duración uno del [corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59), traslación y escala, la suma de fallos es a lo sumo $C\sum_{k\ge0}2^k e^{-d u^{3/2}2^{k/4}}\le C'e^{-d' u^{3/2}}$. Componer con a lo sumo una pieza por generación da el piso para tiempos diádicos. La continuidad a duración positiva concluye.

## 3. Sólo se necesita localizar el máximo conjunto

Para $R\ge C_0(1+|l|+|z|)$, quitamos la entrada fuera de $[-R,R]$ poniéndola en $-\infty$. Sea $J^{[R]}_{l,z}$ la correspondiente interfaz, bien definida por el mismo argumento de punto no polar. Con el mismo paisaje y los mismos brownianos,
$$
    \mathbb P\{J^{[R]}_{l,z}\ne J_{l,z}\text{ en }[0,1]\}
       +\mathbb P\{\|J_{l,z}\|_\infty\ge R/4\}
                             \le C e^{-d R^3}.
 \tag{RecorteInterfaz}
$$
Trabajamos con $y=\pm R/4$. Para ambos imponemos (Diagonal) a nivel $\theta R^2$ y el techo en todo $x$
$$
            \mathcal L(x,0;y,1)\le C\epsilon^2 R^2
                                          -k\epsilon R |x-y|,
$$
con $D=\epsilon R$. Para verlo directamente en el paisaje, la parte de $\mathcal L(x,0;y,1)$ corregida por la parábola $(x-y)^2$ tiene supremo en cada celda $j\le x-y\le j+1$ con cola $\le C e^{-du^{3/2}}$ por traslación, cizalla y el corolario 10.7 recién citado. Imponiendo un techo de $D^2+(|j|-1)_+^2/2$ para la parte corregida y sumando en $j$ queda, salvo costo $\le C e^{-d'D^3}$,
$$
         \mathcal L(x,0;y,1)\le D^2-(x-y)^2/2
                                      \le 3D^2/2-D|x-y|.
$$ El costo total es $\le C_{\theta,\epsilon}e^{-d_{\theta,\epsilon}R^3}$. Por composición en $t$ con la diagonal restante, para $0<t\le1$,
$$
            \mathcal L(x,0;y,t)\le (C\epsilon^2+\theta) R^2
                                          -k\epsilon R |x-y|.
$$
La entrada $V(x)=U_l(x)+2zx$ cumple $|V(x)|\le\theta R(R+|x|)$ para todo $x$ salvo costo $\le C_\theta e^{-d_\theta R^3}$. En efecto basta reflexión en las cuatro copias en radios $2^jR$ con umbral proporcional a $\theta 2^j R^2$ y $C_0$ bastante grande para las derivas. Frente al piso $V(y)-\theta R^2$ de la contribución de $y$, los $x$ con $|x-y|\ge R/8$ pierden estrictamente, eligiendo primero $\epsilon$ chico y después $\theta$ chico en función de $\epsilon$. En particular en $y=\pm R/4$ todos los ganadores quedan en el interior de la ventana del mismo signo y a distancia positiva de cero, también para la entrada recortada.

Fijado $t>0$, en todo $y$ intermedio ningún $x$ con $|x|>R$ puede ganar. La derrota estricta de $x>R$ contra un ganador interior en $R/4$ se conserva a la izquierda por Monge. Simétricamente se tratan los $x<-R$. Por tanto se mantienen todos los ganadores y el signo de la competencia, que se determina por la pertenencia de los ganadores a los dos semiejes cerrados. Ambos ceros coinciden en el intervalo abierto entre los extremos. Esta prueba vale simultáneamente en $t$ y concluye por continuidad, incluida la cota de la norma al ser el dominio compacto. No fue necesario acotar por separado los candidatos que sólo maximizan en el lado perdedor.

Se puede leer la trayectoria mediblemente por los signos en consultas racionales y continuidad.
