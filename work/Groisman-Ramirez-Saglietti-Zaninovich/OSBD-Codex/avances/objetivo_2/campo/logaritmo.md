# Alturas observadas en tiempo logarítmico

## 1. Proceso y localización

Sea $B$ bilateral estándar independiente de todo el futuro del paisaje $\mathcal L$. Para $t>0$ usamos
$$
 \begin{split}
    X_*(t)&=t^{-1/3}\mathcal L(0,0;0,t),\\
    X_b(t)&=t^{-1/3}\sup_x\{\sqrt2\,b B(x)+\mathcal L(x,0;0,t)\}
                                           \qquad(0\le b\le A).
 \end{split}
$$
Los procesos $s\mapsto X_j(e^s)$ son conjuntamente estacionarios por escala. Las marginales son los $Z_j$ de [colas](colas.md). Se usan todas las amplitudes en un mismo par de ambiente y perfil.

En las coordenadas de tiempo $1\le t\le e$, para $D$ grande, salvo costo $C_A e^{-d_A D^3}$ todos los orígenes de máximos quedan en $|x|\le D$, simultáneamente para $b\le A$. Además
$$
      \sup_{t\in[1,e],\,j}|X_j(t)|\le C_A D^2,\qquad
                    \sup_{|x|\le D}|B(x)|\le C D^2.
 \tag{RecorteLog}
$$
Vale también para las lecturas con tiempo inicial $a\in[0,1/2]$ en lugar de cero, simultáneamente. En efecto el [corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59) da para la parte corregida del paisaje en estos tiempos y $x$ arbitrario un techo en módulo $C_0\log^2(3+|x|)$ con $\mathbb P\{C_0>u\}\le C e^{-d u^{3/2}}$. Usar directamente ese techo en radio $D$ introduciría un logaritmo. Para mantener el costo cúbico hacemos la siguiente separación temporal en cada celda espacial.

Para $H=2^kD$, $k\ge0$, miramos $|x|\le 2H$ y exigimos que el precio corregido en módulo sea $\le\epsilon H^2$ con $\epsilon$ fijo chico. En una red de paso $H^{-5}$ en las tres variables $x,a,t$ basta la cota a umbral mitad en cada nodo. Por escala, traslación y cizalla la ley a punto fijo es GUE por $(t-a)^{1/3}$. La unión cuesta $\le C_\epsilon e^{-d_\epsilon H^3}$ pues hay un número polinómico de nodos. Para pasar al continuo usamos la [proposición 10.5 del mismo trabajo](https://arxiv.org/pdf/1812.00309#page=57), en radio $3H$ y separación mínima $1/2$. Allí para diferencias de tiempos $\tau\le (1/2)^3/(3H)^3$ y de posiciones $\xi$ el módulo del precio corregido es
$$
      C_H\left(
           \tau^{1/3}\log^{2/3}(1/\tau)+
            \xi^{1/2}\log^{1/2}(12H/\xi)\right),
       \qquad
       \mathbb P(C_H>v)\le C H^{10} e^{-d v^{3/2}}
$$
con valor cero para los términos de argumento nulo. Se pide $C_H\le H^2$. Al paso de la malla el módulo es $o(H^2)$ y se conserva el costo. Por reflexión imponemos también $\sup_{|x|\le2H}(1+\sqrt2 A)|B(x)|\le\epsilon H^2$ al mismo tipo de costo. En $H\le|x|\le2H$ la parábola resta al menos $H^2/e$ y el candidato cero da un piso $-\epsilon D^2$ antes de la normalización. Tomando $\epsilon<1/(4e)$ y sumando en los diádicos resulta (RecorteLog).

En el mismo evento, usando la proposición anterior en radio $3D$, para $1\le t,t'\le e$, $|t-t'|\le D^{-12}$, se tiene
$$
            \sup_j |X_j(t)-X_j(t')|\le C D^{-1}.
 \tag{ModuloLog}
$$
Basta el módulo en $x$ fijo dentro del recorte, que es $O(D^{-2}\log^{2/3}D)$ a esa distancia temporal. Se tiene en cuenta también el cambio en la parábola y en la normalización, acotado por $C D^2 |t-t'|$. Además los cambios por variar $b$ en $\Delta b$ cuestan $\le C D^2|\Delta b|$. Por escala estas mismas cotas valen en cada intervalo de la forma $[T,eT]$ usando las coordenadas de tiempo divididas por $T$.

## 2. Dos lecturas a escalas separadas

Para $x\in\mathbb R$ escribimos $J_j(s,x)=\mathbf1_{\{X_j(e^s)\le x\}}$. Hay $C,d>0$ tales que para cualesquiera $j,k$ en la familia anterior, $x,y,s,r$ reales,
$$
     |\operatorname{Cov}(J_j(s,x),J_k(r,y))|\le C e^{-d|r-s|}.
 \tag{DosTiemposLog}
$$
La cota es uniforme en los dos umbrales. Puede tomarse el complemento de uno o de ambos sucesos.

Primero se tiene
$$
       \sup_{j,x}\mathbb P\{Z_j\in[x,x+h]\}\le C h^{1/2},
                                    \qquad 0<h\le1.
 \tag{BandaLog}
$$
En efecto recortamos a $D=C_1\log^{1/3}(2/h)$ por (RecorteLog) y aplicamos (NivelAiry) de [aire §4](../cuantitativo/aire.md) dado el browniano. Se paga $C(1+D)h$ sobre la ventana, más el costo del recorte. Para la semilla basta la misma desigualdad en un conjunto de un elemento.

Por estacionariedad y simetría del orden de las dos lecturas podemos suponer $r=0,s=-m$ con $m$ grande. Tomemos
$$
                  D=m,\qquad \eta=e^{-m},\qquad a=e^{-m/3}.
$$
En la primera lectura recortamos la entrada a $|x|\le a$ y usamos el mismo tiempo de comienzo cero. Con probabilidad de error $\le C e^{-dm^3}$ eso no la cambia por (RecorteLog), pues $m\eta^{2/3}<a$. En la segunda lectura tomamos el paisaje desde el tiempo $\eta$ en lugar de cero, y el browniano
$$
         B'(x)=
          \begin{cases}
              0,& |x|\le a,\\
              B(x)-B(\operatorname{sgn}(x)a),& |x|>a .
          \end{cases}
$$
Para la semilla se cambia sólo el tiempo inicial. Las dos lecturas modificadas son independientes por incrementos disjuntos de ambos objetos.

Para comparar la segunda se cambia primero el tiempo inicial usando todavía $B$. Por (RecorteLog) para ambos tiempos y el módulo del §1 en radio $3D$ con $C_D\le D^2$, el error es $\le C D^2(\eta^{1/3}m^{2/3}+\eta)$ salvo costo $\le C e^{-d D^3}$. Luego cambiar a $B'$ cuesta $\le\sqrt2 A\sup_{|x|\le a}|B(x)|$ sin necesidad de recortar de nuevo. Por reflexión, el cambio total cuesta $\le C_A e^{-m/8}$ salvo fallo $\le C_A e^{-d_A m}$ para $m$ grande. Usando (BandaLog), la probabilidad de que cambie un indicador es $\le C e^{-d m}$. La independencia en la construcción modificada da (DosTiemposLog).

## 3. Una ley de los grandes números para las visitas

Tomemos como medida $\nu$ en $[1,\infty)$ bien Lebesgue o bien conteo en los enteros. Fijemos un índice determinista $j(s)$ y un umbral $x(s)$, ambos borelianos. Sea $J(s)$ el indicador anterior con esos parámetros o su complemento, según una elección boreliana también determinista. Pongamos
$$
       N(L)=\int_{[1,L]} J(s)\,d\nu(s),\qquad m(L)=\mathbb E N(L).
$$
Si para algún $\alpha>0$ y todo $L$ suficientemente grande se tiene $m(L)\ge L^\alpha$, entonces
$$
                       N(L)/m(L)\to1\quad\text{casi seguramente}.
 \tag{Visitas}
$$
Por (DosTiemposLog), para $|r-s|\ge C_0\log(2+L)$, el costo conjunto de integrar la covarianza en módulo es acotado tomando $C_0$ suficientemente grande. Más cerca se usa $|\operatorname{Cov}(J(s),J(r))|\le\mathbb E J(s)$. Así
$$
              \operatorname{Var} N(L)\le C(1+\log(2+L)m(L)).
$$
Se toman los primeros $L_n$ con $m(L_n)\ge n^2$, de modo que $L_n\le C n^{2/\alpha}$ y $m(L_n)\le n^2+1$. Chebyshev y Borel–Cantelli dan el cociente uno en esa lista. La monotonía da la conclusión para todo $L$.

La cota de dos tiempos es sólo una estimación de covarianzas de indicadores individuales. No se está usando independencia condicional de intervalos de alturas completas en tiempo logarítmico.
