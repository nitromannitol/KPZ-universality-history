# Tasa de potencia para la sección de semilla

## 1. Enunciado en una ventana de la escala del paisaje

En un compacto interior de pendientes $r_0$, con $c=v'(r_0)$, $\sigma,\tau$ como en [entrada](entrada.md), ponemos
$$
        y_j=\frac{j-m}{\tau T^{2/3}},\qquad
        Z_j=\frac{H_{0,T}(0,j)+r_0 j-T v(r_0)}{\sigma T^{1/3}},
                 \qquad m\in\mathbb Z,\quad |m-cT|\le C_0.
$$
Sea $U(y)=\mathcal L(0,0;y,1)$, de ley $\mathcal A_2(y)-y^2$ con $\mathcal A_2$ el proceso Airy$_2$ estacionario. Existen constantes positivas $a,\nu,C$ tales que, para $T$ grande y
$$
                          A_T=\nu(\log T)^{1/3},
$$
se tiene
$$
 \boxed{\displaystyle
   \sup_g \left|\mathbb P\{Z_j\le g_j\ \forall |y_j|\le A_T\}
       -\mathbb P\{U(y_j)\le g_j\ \forall |y_j|\le A_T\}\right|
                              \le C T^{-a}.}
 \tag{SemillaPotencia}
$$
Los umbrales pueden ser cualesquiera, incluso inactivos en parte de la red. Se permite $H^+$ en la definición de $Z_j$ al mismo costo. Se trabaja bajo (CU), o con su verificación del tomo III. Las constantes admiten uniformidad sobre el compacto y los redondeos indicados.


## 2. Secciones intermedias

Sea $l=\lfloor\frac12\log_2 T\rfloor$, $S_0=T/2^l$. Para $S=2^i S_0$, $0\le i\le l$, usamos el origen $m_S=\lfloor cS\rfloor$, reemplazando $m_T$ por $m$. Se tiene $\sqrt T\le S_0<2\sqrt T$. Definimos un vector $Z^{(S)}$ usando el paisaje dirigido desde la semilla hasta $S$, muestreándolo en la red de ese corte y continuando en los relojes de OSBD hasta $T$, independientes del paisaje. Precisamente, para $S<T$ es
$$
 Z^{(S)}_j=
    \max_{i\in\mathbb Z}\left[
      (S/T)^{1/3}U\!\left(\frac{i}{\tau S^{2/3}}\right)
     +\frac{H_{S,T}(m_S+i,j)+r_0(j-m_S-i)-(T-S)v(r_0)}
            {\sigma T^{1/3}}\right].
$$
A $S=T$ tomamos $Z^{(T)}_j=U(y_j)$. Casi seguramente hay sólo un número finito de orígenes accesibles para cada destino en cada tramo de duración finita, por el conteo factorial de listas de marcas. Las leyes que se comparan se pueden realizar de nuevo en cada paso.

Elegimos $D=(\zeta\log T)^{1/3}$ con $\zeta>0$ pequeño fijo. En las aplicaciones de (Futuro) escogeremos primero $\epsilon>0$ pequeño según las constantes de [techos](techos.md), luego $\zeta$ y al final $\nu$ suficientemente pequeño. En efecto para cualquier corte de tiempo $S'$ usado con $t=T-S'\ge T/2$ tenemos $|j-m_{S'}-ct|\le C(1+A_T)t^{2/3}$ en toda la ventana final. Así $D\ge C_\epsilon C(1+A_T)$ para $T$ grande con esa elección y $D=o(S_0^{1/3})$.

## 3. Un paso de $S$ a $2S$

Si $2S<T$, se tiene $t=T-2S\ge 2S$. En el corte $2S$ conservamos las unidades de $S$, es decir $y=i/(\tau S^{2/3})$ y altura dividida por $\sigma S^{1/3}$. Sean $G_{j-m_{2S}}(y)$ los precios de [futuro](futuro.md) con los relojes posteriores a $2S$ trasladados en las filas por $m_{2S}$. Por composición, los vectores de los tiempos de empalme $S,2S$ son en ley
$$
           (S/T)^{1/3}\max_{y\in \Delta_S\mathbb Z}
                 [(PU)(y)+G_{j-m_{2S}}(y)]
$$
con $P=D_S$ de desplazamiento central $m_{2S}-m_S$, o bien $P=R_1$ independiente, respectivamente. Para la referencia la primera maximización, interna a $PU$, es en el continuo. Se usó que $R_1 U$ tiene ley $2^{1/3}U(\cdot/2^{2/3})$ por composición e independencia. La comparación de las leyes no sustituye la segunda transición continua por una transición en la red.

Con costo $\le Ce^{-dD^3}$ en cada realización tenemos
$$
            (PU)(0)\ge-CD^2,\qquad
            (PU)(y)\le CD^2-k' D |y|\quad\text{en toda la red}
 \tag{Seccion}
$$
para $k'>0$. Se usa la opción desde cero, (PisoCaja) y (CajaAiry). Para el techo se suma $U(x)\le CD^2-kD|x|$ a (TechoRecta) con $\eta\le k/2$ y se aplica $|x|+|x-y|\ge |y|$. Se fija $\epsilon<\min(k',k)/2$ en (Futuro). Comparando cada opción con la de $y=0$, quedan simultáneamente todos los máximos de interés en $|y|\le C_1D$ para $C_1$ fijo grande, salvo costo $Ce^{-dD^3}$.


Para la comparación se hace primero el recorte determinista en ambos eventos de los rectángulos superiores de umbrales $g_j$. Podemos suponer finitos los umbrales activos. Tras condicionar en todo el tramo posterior, el evento recortado es una prueba de barrera superior sobre $PU$ en esa ventana, con umbral
$$
      \inf_{j:\,g_j\text{ activo}}
                     \big((T/S)^{1/3}g_j-G_{j-m_{2S}}(y)\big).
$$
Los términos con precio ausente son inactivos. Por independencia de $P,U$ respecto del tramo posterior vale (CambiarAiry) de [aire](aire.md). No se condiciona en el éxito de la localización que involucra $PU$. Para $2S=T$ se comparan directamente $2^{-1/3}(PU)(2^{2/3}y_j)$ con los dos núcleos, pues $2^{2/3}y_j\in\Delta_S\mathbb Z$ y $2^{2/3}A_T\le C_1D$ por elección de $\nu$. En conclusión para cada paso el costo de comparar las probabilidades es a lo sumo
$$
            C e^{-dD^3}+C S^{-\kappa} e^{C D^3}.
$$
Se elige $0<\zeta<1/2$ suficientemente pequeño para que $C\zeta<\kappa/4$, usando las constantes de la ventana fija $C_1$. Como $S\ge\sqrt T$ se respeta también $D^3\le\log S$. Al sumar los $l$ pasos queda un error $O(T^{-a_1})$ para algún $a_1>0$, uniforme en los umbrales.

## 4. El inicio del telescopio

Para los campos $Z,Z^{(S_0)}$ usamos los mismos relojes posteriores al corte $S_0$. En unidades de $S_0$, sus secciones en ese corte son $D_{S_0}(0;y)$ y $U(y)$. Ambas en cero están por encima de $-CD^2$ y en toda la red por debajo de $CD^2-kD|y|$ con costo total $C e^{-dD^3}$, por [techos](techos.md). Por (Futuro) desde ese corte, sumando a cada una la misma continuación $G_{j-m_{S_0}}$, ambos óptimos, para cada $j$ simultáneamente, quedan entre $G_{j-m_{S_0}}(0)-CD^2$ y $G_{j-m_{S_0}}(0)+C'D^2$. En consecuencia, con esa probabilidad de excepción y acceso en todo el conjunto final,
$$
        \max_{|y_j|\le A_T}|Z_j-Z^{(S_0)}_j|
                \le C (S_0/T)^{1/3}D^2
                \le C T^{-1/6}(\log T)^{2/3}=:\omega_T .
$$
Al encerrar la distribución con umbrales $g_j\pm\omega_T$, usamos §3 en ambos extremos para llegar a $U(y_j)$ y (NivelAiry) para el máximo de $U(y_j)-g_j$. El costo adicional es $O((1+A_T)\omega_T)$, que conserva una potencia positiva. Sirve cualquier $0<a<\min\{d\zeta,\kappa/2-C\zeta,1/6\}$ con las constantes comunes de las cotas. Esto da (SemillaPotencia) y admite $H^+$ por el acceso simultáneo. Los umbrales infinitos se tratan por límites en esta familia finita.

La prueba sólo ha comparado probabilidades de rectángulos superiores. En particular no se postula un acoplamiento simultáneo con error de potencia en la norma uniforme.

