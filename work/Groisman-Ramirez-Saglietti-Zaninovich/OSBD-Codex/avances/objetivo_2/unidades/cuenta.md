# Brechas largas en escalas intermedias

## 1. El número de brechas interiores

Bajo (CU) fijamos las dos pendientes $\rho,\rho+\delta$ en un compacto interior. Medimos la longitud $r$ de un intervalo en filas o en tiempo multiplicado por $c=v'(\rho)$, según estemos observando los sitios con discrepancia a tiempo cero o las marcas con envíos discrepantes en una fila fija. El origen del intervalo es ordinario. Escribimos para $r$ entero
$$
    Z_r=\text{masa total de discrepancia en el intervalo},\qquad
    M_r=\frac{Z_r}{\sqrt{2\chi(\rho) r}},
         \qquad l_r=\delta\sqrt{r/(2\chi(\rho))}.
$$
En espacio se usa $(0,r]$ y en tiempo $(0,r/c]$. Para la masa temporal se suman las diferencias de los envíos. Usamos $C_r(m)$ para el número de brechas de longitud estrictamente mayor que $m$ entre puntos consecutivos del intervalo, sin las dos brechas parciales de las puntas. Esta cuenta y la masa se anulan si el intervalo está vacío.

Para $n$ entero, $0<l_n\le A$ y todo $1\le m\le n$ real se tiene
$$
   \boxed{\displaystyle
     \mathbb E\left[\left|
         \sqrt{m/n}\ C_n(m)-\sqrt{2/\pi}\ M_n
                      \right|\ \middle|\ Z_n>0\right]
           \le C_A\left(\Lambda_m^{-e}+(m/n)^e\right)}
 \tag{CuentaIntermedia}
$$
para algún $e>0$, $\Lambda_m=\exp((\log(2+m))^{1/40})$. Las constantes son locales uniformes en la pendiente. Se aplica por separado en cada uno de los dos cortes sin suponer independencia entre brechas. A diferencia de pasar primero al límite de la partición y luego bajar el umbral, esta cota permite todo $m\to\infty$ con $m/n\to0$.

## 2. Una estimación en el continuo

Para la lista $V$ de [intervalos](intervalos.md), sea $C(u)=\#\{i:V_i>u\}$. Bajo la referencia de presencia $\mathcal C_l$, con $M=D_P(1)/2$, se cumple
$$
              \left\|\sqrt u\, C(u)-\sqrt{2/\pi}\,M\right\|_2
                                      \le C_A u^{1/4}
                       \qquad(0<u\le1,\ 0\le l\le A).
 \tag{CuentaContinua}
$$
En efecto en la representación de [intervalos §2](intervalos.md), dado el primer punto $x$, el movimiento fresco se detiene al horizonte $1-x$. En la nube de intensidad $da\,\nu_l(ds)$, la primera coordenada $M$ del salto que atraviesa ese horizonte es tiempo de parada en el parámetro de nivel. Vale esta afirmación para casi todo $x$, con la filtración usual, por $\{M\le b\}=\{\tau(b)>1-x\}$ salvo nulos. Tiene momentos de todo orden acotados uniformemente por los del máximo en duración uno.

La cuenta $N_u(a)$ hasta nivel $a$ de marcas de tamaño $>u$ es Poisson de tasa $\lambda_u=2g_l(u)$ de [extremos](extremos.md). El compensado $N_u(a)-\lambda_u a$ y su cuadrado menos $\lambda_u a$ son martingalas en la filtración de la nube completa, pues los incrementos en el nivel son independientes. Parando en $M\wedge k$ y usando Fatou al crecer $k$ se obtiene
$$
              \mathbb E|N_u(M)-\lambda_u M|^2\le\lambda_u\mathbb E M.
$$
El salto final sólo altera la cuenta interior en una unidad a lo sumo. Como $\lambda_u=\sqrt{2/\pi}\,u^{-1/2}+O_A(1)$ por la fórmula de $g_l$, resulta (CuentaContinua) tras integrar en $x$.

## 3. Una sola longitud de bloque

Para los dos tipos de intervalos se tiene
$$
       c_A l_r\le\mathbb P(Z_r>0)\le C_A l_r,\qquad
                      \mathbb E M_r^p\le C_{A,p} l_r \quad(p\ge1),
                     \qquad l_r\le A.
 \tag{MasaDosCortes}
$$
Para espacio es (Corto) y (MasaCorta) de [bloque](../bloque.md), completando el rango $\delta\sqrt r>1$ con (EspP) y el desplazamiento determinista. Para tiempo y $r$ grande se usa además (MismaPresencia) de [tiempo](tiempo.md). La cota inferior en $r$ acotado se obtiene por unión. En efecto eligiendo $r_0$ grande fijo para (TiempoRelativo), con $\delta$ suficientemente pequeña, la probabilidad de presencia en tiempo $r_0/c$ es al menos $k\delta$ y se cubre con $r_0$ segmentos de tiempo $1/c$. Para $\delta$ separada de cero se puede reducir a esa separación pequeña por orden de envíos. Para los momentos temporales se usa el cono independiente $P$ de media $r/c$ de [espera §3](../saltos/espera.md). Por (Entre) la masa temporal está dominada por la masa de las $P$ filas de la entrada. Condicionando en $P=j$ el momento sin normalizar está acotado por
$$
             C_p\,\delta\sqrt j\,j^{p/2}
                                (1+(\delta\sqrt j)^{p-1})
$$
para $j\ge1$, por el cálculo espacial, usando directamente (EspP) para $\delta\sqrt j>1$. Para $j=0$ vale cero. Las cotas de momentos del Poisson dan (MasaDosCortes), incluida la cota superior de presencia temporal por el primer argumento del cono con (Corto).

Escribamos $h=C_A\Lambda_r^{-a}$ para la precisión de (SoporteVisible) de [Euler visible](euler.md) con la probabilidad de fallo incluida, disminuyendo $a>0$ si es necesario. Para $4h\le u\le1/2$ en el éxito,
$$
       C(u+2h)\le C_r(ru)\le C(u-2h),\qquad |M_r-M|\le C h .
$$
Se usó el argumento determinista de [partición §3](particion.md) y la lectura de las alturas en los extremos del intervalo, incluyendo la versión reflejada para el tiempo. Por (CuentaContinua), en norma uno, cada extremo multiplicado por $\sqrt u$ dista de $\sqrt{2/\pi}\,M$ en a lo sumo $C_A(u^{1/4}+h/u)$. En el fallo basta $C_r(ru)\le1/u$ y Cauchy–Schwarz para $M_r$ bajo presencia usando (MasaDosCortes). En conjunto
$$
  \mathbb E\big[|\sqrt u\, C_r(ru)-\sqrt{2/\pi}\,M_r|\mid Z_r>0\big]
                           \le C_A(u^{1/4}+h/u+\sqrt h).
 \tag{UnBloque}
$$

## 4. Sumar los bloques

Elegimos
$$
              R=\min(n,m\Lambda_m^{a/2}).
$$
Dividimos el intervalo de largo $n$ en $\lceil n/R\rceil$ bloques de longitudes enteras casi iguales $r_i$, cada una entre $R/3$ y $2R$ para $R$ grande. Podemos suponer $m$ grande y $m/n$ pequeño, de modo que $m/r_i\le1/2$ y $4C_A\Lambda_{r_i}^{-a}\le m/r_i$. Los demás casos se cubren por (CuentaBrechas) de [partición](particion.md) y (MasaDosCortes). Los bloques se toman abiertos por izquierda y cerrados por derecha.

En cada bloque aplicamos (UnBloque) sin condicionar en los otros. El costo para la suma en la normalización de (CuentaIntermedia), al condicionar en que el intervalo total esté ocupado, se acota por
$$
     C_A\sum_i \sqrt{r_i/n}\frac{l_{r_i}}{l_n}
            \left((m/r_i)^{1/4}+\Lambda_{r_i}^{-a}r_i/m
                                          +\Lambda_{r_i}^{-a/2}\right).
$$
En efecto cada error sin condicionar se anula si su bloque está vacío. El factor exterior en la suma es $r_i/n$. Las masas se suman exactamente y las brechas que cruzan un corte son a lo sumo tantas como bloques ocupados, contando una por su bloque de partida. Su costo condicionado es $\le C_A\sqrt{m/n}\sum_i l_{r_i}/l_n\le C_A'\sqrt{m/R}$. Esto da (CuentaIntermedia), por ejemplo con $e=\min(1/4,a/8)$, pues $r_i\ge m$ y $r_i/m\le 2\Lambda_m^{a/2}$.
