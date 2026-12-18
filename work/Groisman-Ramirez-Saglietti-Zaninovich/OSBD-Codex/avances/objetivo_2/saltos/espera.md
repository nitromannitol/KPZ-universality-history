# Tasa en la primera discrepancia y los momentos de Palm

## 1. Pendientes fijas a cada tamaño

Bajo (CU), en el equilibrio ordinario bilateral a sitio y tiempo fijos, tomamos $\rho,\rho+\delta$ en un compacto interior. Escribimos como en [dos lados](doble.md)
$$
       N=\frac{2\chi(\rho)}{\delta^2},\qquad
       T=(N/\tau)^{3/2},\qquad S=S_T,\qquad
       W_T=W_T(-1,0),\qquad W_*=W^{(T)}(-1,0).
$$
Así $W_*$ tiene ley $(U Z^2,(1-U)Z^2,U Z^2,(1-U)Z^2)$ de (DosLados). Se tiene en ese acoplamiento, para cada $p\ge1$ y algún $e_p>0$,
$$
      \left\| |W_T-W_*|_\infty\right\|_p
        +\sup_{x\in\mathbb R^4}
         |\mathbb P(W_T\le x)-\mathbb P(W_*\le x)|
                                     \le C_p S^{-e_p}.
 \tag{EsperaConTasa}
$$
El orden de los argumentos es izquierda y derecha en espacio, futuro y pasado en tiempo. Así se cuantifican (Espera) y (EsperaTemporal) del tomo II y todos los momentos conjuntos de órdenes positivos fijos, admitiendo exponentes dependientes de esos órdenes.

Para usar los índices $-1,0$ sin cambiarlos, aplicamos (BrechasFuertes) con $T_0=T$ junto con (HorizonteFuerte) de [proceso](proceso.md) para disponer de $|\lambda_T(\alpha)-\alpha|\le S^{-1/25}$ para todo $\alpha$, con costo adicional $\le C S^{-1/400}$. Sea $D=S^\gamma$ con su exponente. Con costo $\le C e^{-c_1 D}$ ambos lados continuos están por debajo de $D/4$, por (DosLados). Excluimos también en OSBD cualquier salto visible en la ventana $(-D,D]$ a tiempo cero a distancia a lo sumo $S^{-1/25}$ de $-1$ o $0$. Por (Numero) de [saltos](../paisaje/saltos.md) y los redondeos esto cuesta $\le C S^{-1/25}\sqrt D$. En el éxito las dos medidas espaciales de discrepancia, antes y después de mover los índices, son idénticas en la ventana por la positividad de sus incrementos. Los dos $J$ son idénticos. Para las esperas temporales basta volver a (Desfase) con $\epsilon=1/12$ para los índices sin mover, con costo adicional $O(N^{-2})$. Se obtiene
$$
             \mathbb P\{|W_T-W_*|_\infty>3S^{-\gamma}\}
                                                \le C S^{-\gamma}.
$$
La medición se hace aquí **a tamaño fijo**.

Las colas exponenciales uniformes de [dos lados §2](doble.md) y (DosLados) permiten aplicar Hölder en el fallo, también para momentos conjuntos, usando la continuidad Hölder para las potencias menores que uno y la fórmula de incrementos para las mayores. Para pasar a los rectángulos se usa
$$
             \sup_x\mathbb P\{U Z^2\in[x,x+h]\}
                                  \le C\sqrt h\qquad(0<h\le1).
$$
Se obtiene condicionando en $Z^2$ e integrando $\min(1,h/Z^2)$, separando en $|Z|=\sqrt h$. El costo se suma en las cuatro coordenadas sin usar una densidad conjunta. Esto prueba (EsperaConTasa).

## 2. Brecha vista desde un sitio o tiempo ordinario

Trabajamos en los dos casos de [horizonte §5](../paisaje/horizonte.md) y [transporte §4](../paisaje/transporte.md) con una notación común. Escribimos $P^\circ$ para la ley de Palm por sitio ocupado o por evento de discrepancia de salida, $G$ para la brecha hasta el siguiente sitio o evento y $p$ para la intensidad correspondiente, probabilidad de sitio ocupado o número esperado de eventos por unidad de tiempo. Escribimos $H=N$ en espacio y $H=N/c$ en tiempo, y usamos
$$
             dQ=pG\,dP^\circ,\qquad
             S_\delta(x)=p\,\mathbb E^\circ(G-Hx)_+
                         \quad(x\ge0).
$$
Por las identidades de Palm del tomo II, $Q$ es probabilidad y $G$ bajo $Q$ tiene la ley de la longitud de la brecha que contiene al origen ordinario. En espacio es $J^L+J^R-1$ y en tiempo $\mathcal T^++\mathcal T^-$. El cálculo temporal se obtiene sumando por los eventos a la izquierda de cero con el evento siguiente a la derecha. Por tanto (EsperaConTasa) da en ambos casos para algún $e>0$
$$
      \sup_{x\ge0}\left|Q(G/H>x)-2\Phi(-\sqrt x)\right|
                         \le C S^{-e}.
 \tag{BrechaConTasa}
$$
Se usa en el acoplamiento el error de a lo sumo $1/N$ por el redondeo de la longitud espacial normalizada y el módulo $C\sqrt h$ de la ley de $Z^2$.

También tenemos con algún exponente positivo
$$
     \sup_{x\ge0}|S_\delta(x)-S_0(x)|\le C S^{-e},
       \qquad S_0(x)=2(1+x)\Phi(-\sqrt x)-2\sqrt x\,\phi(\sqrt x).
$$
Es directo para la espera temporal y para la espacial por interpolación y el mismo módulo. En particular para $0<a\le x\le b<\infty$,
$$
     \left| Hp\,P^\circ(G>Hx)+S_0'(x)\right|\le C_{a,b} S^{-e}.
$$
En efecto se resta $S_\delta(x)$ a la cola bajo $Q$, lo que deja $Hx p P^\circ(G>Hx)$, y se usa $S_0(x)-x S_0'(x)=2\Phi(-\sqrt x)$.

## 3. Potencias negativas de la longitud sesgada

Se tiene
$$
       Q(G/H\le r)\le C\sqrt r\quad(0<r\le1),\qquad
                       Q(G/H>R)\le C e^{-c_1 R}\quad(R\ge1).
 \tag{DosBordes}
$$
Para el segundo lado basta usar $2 S_\delta(R/2)$ por $G\le 2(G-HR/2)_+$ para $G>HR$. Para el primero se usa $p\,\mathbb E^\circ\min(G,Hr)=1-S_\delta(r)$ como mayorante. En espacio se aplica (Corto) de [bloque](../bloque.md) a los dos enteros adyacentes a $Hr$ y la concavidad de la raíz para la interpolación, incluyendo el valor cero.

En tiempo, sea $t=Hr$. Todos los posibles orígenes a tiempo cero de caminos hacia la fila cero en tiempo $t$ están en $[-P_t,0]$ donde $P_t$ tiene ley de Poisson de media $t$ y es independiente de la entrada. En efecto para ir hasta la fila más lejana hacia atrás se toma la última marca disponible en la fila corriente y se retrocede una fila en cada paso. Los tiempos entre pasos tienen ley exponencial de media uno e independencia por usar cada vez una nueva fila. Por (Entre), si $d(0)$ es constante en todo el intervalo, $d_0(t)=d_0(0)$. La probabilidad de un evento en $(0,t]$ está pues acotada por
$$
       \sum_{m\ge0}\mathbb P(P_t=m)\mathbb P(J^R\le m)
                  \le C\delta\,\mathbb E\sqrt{P_t}
                  \le C\delta\sqrt t\le C'\sqrt r ,
$$
usando traslación y (Corto). Esto prueba (DosBordes).

Por consiguiente, para cada $a>1/2$ fijo y algún $e_a>0$,
$$
        \boxed{\quad p H^{1-a}\mathbb E^\circ G^a
                    =\mathbb E |Z|^{2a-2}+O_a(S^{-e_a}).\quad}
 \tag{MomentoConTasa}
$$
En efecto la expresión izquierda es la esperanza de $(G/H)^{a-1}$ bajo $Q$. Para $a>1$ basta (EsperaConTasa) en las dos sumas y el control de momentos. Para $a=1$ ambos lados principales son uno. Para $1/2<a<1$ sustituimos en ambas leyes la variable de longitud normalizada por su máximo con $r=S^{-e}$, usando $e$ de (BrechaConTasa). La variación de esa función potencia recortada es $r^{a-1}$, de modo que la diferencia cuesta $O(r^a)$. Por (DosBordes) y su versión normal el costo de reponer las potencias es $O_a(r^{a-1/2})$ en cada ley, sumando por anillos diádicos hacia cero. Esto da la tasa local uniforme sin hipótesis de renovación.
