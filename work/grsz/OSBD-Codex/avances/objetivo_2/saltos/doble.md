# La brecha espacial y la brecha temporal en una misma muestra

## 1. Cuatro observaciones ordinarias

Con (CU) fijemos $\rho$ interior y su dirección $c=v'(\rho)$. Tomemos dos pendientes $\rho_-<\rho_+$ de un compacto interior con margen. Escribimos $d_i(s)=h_i^{\rho_-}(s)-h_i^{\rho_+}(s)$ en el equilibrio ordinario bilateral, anclando cada altura en el sitio cero a tiempo cero. Como en [transporte](../paisaje/transporte.md), $d$ es no decreciente en la fila y no creciente en el tiempo. En el espacio miramos a tiempo cero
$$
       J^L=\inf\{m\ge1:d_{-m}(0)<d_0(0)\},\qquad
       J^R=\inf\{m\ge1:d_m(0)>d_0(0)\}.
$$
En el tiempo miramos en la fila cero las distancias $\mathcal T^+$ al siguiente evento de discrepancia de los envíos y $\mathcal T^-$ al anterior. Es decir, son los ínfimos de $s>0$ tales que $d_0(s)<d_0(0)$ y $d_0(-s)>d_0(0)$, respectivamente. Reservamos $+$ y $-$ en $\mathcal T$ al sentido temporal. No hay marca en cero casi seguramente y se usan alturas continuas a derecha. Admitimos el valor infinito en estas definiciones.

Para $\rho_-=\rho$, $\rho_+=\rho+\delta$ y $N=2\chi(\rho)/\delta^2$ se tiene para todo $p\ge1$ fijo
$$
      \left\|\frac{|c\mathcal T^+-J^L|+|c\mathcal T^--J^R|}{N}
                                   \right\|_p
                      \le C_{p,\epsilon} N^{-1/3+\epsilon}
                                 \qquad(0<\epsilon<1/3).
 \tag{ParejaDoble}
$$
Las constantes son locales uniformes en la pendiente. Obsérvese que la longitud espacial de la brecha que contiene a cero, asignando el extremo izquierdo, es $J^L+J^R-1$. En efecto el sitio ocupado a la izquierda está en $-J^L+1$. En el tiempo la longitud correspondiente es $\mathcal T^++\mathcal T^-$.

## 2. Banda alrededor del tiempo de observación

Damos una versión que servirá para todas las pendientes. Tomemos $N$ grande real y $w=N^{2/3+\epsilon}$, $a=\epsilon/4$. Salvo fallo de probabilidad $\le C_{p,\epsilon} N^{-p}$ para todo $p>0$ fijo, para todas las elecciones de
$$
           |\rho_\pm-\rho|\le N^{-1/2+a},\qquad
                        0\le s\le N^{1+a},
$$
se cumple a la vez
$$
 \begin{aligned}
    d_{\lfloor-cs-w\rfloor}(0)&\le d_0(s)
                                  \le d_{\lceil-cs+w\rceil}(0),\\
    d_{\lfloor cs-w\rfloor}(0)&\le d_0(-s)
                                  \le d_{\lceil cs+w\rceil}(0).
 \end{aligned}
 \tag{BandaDoble}
$$
Se incluyen los índices laterales y los dos lados de una misma pendiente de salto.

En efecto en los tiempos enteros $1\le m\le\lceil N^{1+a}\rceil$ consultamos las evoluciones desde cero a $m$ y desde $-m$ a cero, para todas las filas finales $|i|\le 3N^{1+a}$. Basta controlar los orígenes izquierdos de las dos pendientes extremas del rango ampliado a radio $2N^{-1/2+a}$. Por [G, (OriM)](../../../notas/G/OSBD_RepQ_mejora_polinomica.md) como en (Banda) y la estacionariedad, para cada orden $q$ fijo el costo en norma $q$ de la desviación respecto de $i-cm$ es
$$
              \le C_q\left(N^{2(1+a)/3}+N^{1/2+2a}\right).
$$
Se usó la regularidad local Lipschitz de $v'$. Ambos exponentes son menores que $2/3+\epsilon$, luego con el costo anunciado se tiene desviación $\le w/4$ en toda la lista tomando $q$ suficientemente grande.

El origen izquierdo se mueve hacia la izquierda al aumentar la pendiente. En efecto la diferencia entre la entrada de pendiente mayor y la de menor es no creciente y las dos pruebas de máximo en orden contrario obligarían al empate en el sitio de la izquierda. Por lo tanto todos los orígenes elegidos entre ambas pendientes cumplen la misma cota. Basta probarlo en una lista densa de pendientes y tomar versiones laterales en la comparación de alturas. Para $m$ hacia adelante (Entre) de [transporte §1](../paisaje/transporte.md) da directamente las dos cotas para $d_0(m)$ con margen $w/2$. Desde $-m$ a cero se toma destino $\lfloor cm-w/2\rfloor$ para que ambos orígenes sean $\le0$ y destino $\lceil cm+w/2\rceil$ para que ambos sean $\ge0$. Entonces (Entre) da
$$
            d_{\lfloor cm-w/2\rfloor}(0)\le d_0(-m)
                           \le d_{\lceil cm+w/2\rceil}(0).
$$
Pasamos a tiempos intermedios por monotonía, usando también $m=0$ y el margen hasta $w$. La monotonía en todo tiempo para las versiones laterales se obtiene en cada fila por la lista de marcas, que es localmente finita.

Si $J^L,J^R\le cN^{1+a}/2$, se deduce en ese evento
$$
                 |c\mathcal T^+-J^L|\vee|c\mathcal T^--J^R|\le w+3.
 \tag{Desfase}
$$
Basta usar en cada sentido el valor de $cs$ igual a la distancia correspondiente más $w+2$ y también el valor de esa distancia menos $w+2$ cuando sea positivo. Entre esos dos tests queda el ínfimo de §1.

Para las dos pendientes de (ParejaDoble) se satisface la restricción de pendientes para $N$ grande. Los cocientes $J^L/N,J^R/N,c\mathcal T^\pm/N$ tienen colas exponenciales uniformes por (ColaFinal) del [Objetivo 1](../../prueba_objetivo.md), (ExpTemporal) de [transporte](../paisaje/transporte.md) y traslación de intervalos vacíos. Así se descartan los valores de $J$ demasiado grandes y se aplica Hölder en los fallos de (BandaDoble). Esto prueba (ParejaDoble).

## 3. Una familia de brechas del horizonte

Volvemos a $T$ de [soportes](soportes.md). Ponemos
$$
        N=\tau T^{2/3},\qquad \rho_\alpha=\rho-\frac{2\sigma\alpha}{\tau T^{1/3}},
           \qquad S=S_T=\exp(\xi_*(\log T)^{1/40}).
$$
Para $\xi<\eta$ tomamos $\rho_-=\rho_\eta$ y $\rho_+=\rho_\xi$. Definimos la lectura conjunta
$$
       W_T(\xi,\eta)=\frac{1}{N}
                   (J^L,J^R,c\mathcal T^+,c\mathcal T^-).
$$
En el paisaje sea $F=F^{V^{(T)}}_{\xi,\eta}(0)$ de [soportes](soportes.md) y pongamos
$$
     l=-\sup(F\cap(-\infty,0]),\qquad r=\inf(F\cap(0,\infty)),
                          \qquad W^{(T)}(\xi,\eta)=(l,r,l,r).
$$
Estas lecturas pueden cambiar con el tamaño incluso en la misma muestra. Para $\xi,\eta$ fijos y $d=\eta-\xi>0$ se tiene
$$
          (l,r)\ \stackrel{\rm ley}{=}\ d^{-2}
                            (U Z^2,(1-U)Z^2),
 \tag{DosLados}
$$
con $Z$ normal estándar y $U$ uniforme en $[0,1]$, independientes. En efecto para $x,y>0$ la probabilidad de $l>x,r>y$ es la probabilidad de masa nula en $(-x,y]$, igual a $S_0(d^2(x+y))$ por (MasaReferencia) de [visibles](visibles.md), con $S_0$ la cola (Cola) de [horizonte](../paisaje/horizonte.md). Las puntas y el origen están fuera del soporte casi seguramente por la misma fórmula en intervalos decrecientes. Condicionando en $Z^2$ en la expresión de la derecha se obtiene $\mathbb E(1-d^2(x+y)/Z^2)_+$ que es la misma probabilidad por $UZ^2\stackrel{\rm ley}=J_*$ de [horizonte §5](../paisaje/horizonte.md).

## 4. Simultaneidad en tamaño y pendientes

Hay $\gamma>0$ tal que en el acoplamiento de (HorizonteFuerte) y con los mismos cambios de índice $\lambda_T$, salvo fallo $\le C S_{T_0}^{-\gamma}$, para **todo $T\ge T_0$** a la vez
$$
    \sup_{\substack{|\xi|,|\eta|\le S^\gamma\\ \eta-\xi\ge S^{-\gamma}}}
      \big| W_T(\lambda_T(\xi),\lambda_T(\eta))
                                  - W^{(T)}(\xi,\eta)\big|_\infty\le S^{-\gamma}.
 \tag{BrechasFuertes}
$$
Vale para todo $T_0$ suficientemente grande. Se admiten elecciones laterales en cualquiera de las dos puntas, conservando las mismas en las dos leyes.

En efecto sea $e>0$ de (SoportesFuertes), reducido a menos de $1/1000$ y $\gamma=e/20$. Trabajamos primero en $T$ diádico y ponemos
$$
           h=S^{-e},\qquad L=S^e,\qquad D=S^\gamma .
$$
Verificamos la comparación en el rango mayor $|\xi|,|\eta|\le2D$, $\eta-\xi\ge 1/(2D)$. En el paisaje pedimos que el soporte para el intervalo de índices $[-3D,3D]$ no corte $[-10h,10h]$. El costo es $\le C D\sqrt h$ por (DosLados) o (MasaReferencia). Como las medidas son aditivas y positivas, la condición cubre todos los pares en el rango.

Pedimos también que los dos lados $l,r$ de todos esos pares sean menores que $L/4$. Para ello tomamos las celdas de una malla de paso $1/(8D)$ en $[-3D,3D]$, cada una como intervalo de índices. Todo par indicado contiene una de estas celdas estrictamente en el interior. Por (DosLados), la probabilidad de fallo común es $\le C D^2 e^{-c_1 L/D^2}$, usando que cada celda tiene que aportar un punto de soporte de cada lado dentro de ese radio. No se requieren supuestos de independencia entre esas celdas.

Por (SoportesFuertes) todas las distancias positivas a los soportes discretos por izquierda y derecha difieren de $l,r$ en a lo sumo $h$. En efecto los puntos de referencia dan sendos puntos discretos dentro de distancia $h$ del mismo lado, y todo punto discreto más cercano debe tener un correspondiente de referencia en el mismo lado, pues no puede haber puntos discretos en $[-8h,8h]$. El paso a $J^L/N,J^R/N$ cuesta a lo sumo $1/N$ por la convención en el sitio de la izquierda.

Para agregar las dos distancias temporales usamos (BandaDoble) con $\epsilon=1/12$ y el mismo $N$. Todas las pendientes incluso después del cambio de índice están en el rango admitido desde cierto $T$ porque $D=N^{o(1)}$. También $L=N^{o(1)}$ por lo cual se cumple la condición de (Desfase). En total se tiene error $\le 2h$ para todo el cuádruple en el rango mayor. El costo adicional se acota por $C N^{-2}$.

Sumamos sobre $T\ge T_0/2$ diádicos y pedimos directamente (SoportesFuertes) desde $T_0/2$. El costo conjunto es a lo sumo $C S_{T_0}^{-\gamma}$ como en [soportes §4](soportes.md). Si $T'=aT$ con $1\le a<2$, se toman $\xi'=a^{-1/3}\xi$, $\eta'=a^{-1/3}\eta$ como argumentos en $T$ para leer las direcciones $\xi,\eta$ de $T'$. Esto cabe en el rango mayor y
$$
 \begin{aligned}
      W^{(T')}(\xi,\eta)&=a^{-2/3} W^{(T)}(\xi',\eta'),\\
      W_{T'}(\lambda_{T'}(\xi),\lambda_{T'}(\eta))
               &=a^{-2/3} W_T(\lambda_T(\xi'),\lambda_T(\eta')) .
 \end{aligned}
$$
La primera igualdad es la reescala de los soportes. En la segunda, por [proceso §2](proceso.md), las pendientes físicas coinciden exactamente y sólo cambia el denominador $N$. Así el margen de $2h$ basta para (BrechasFuertes) en todo tamaño real, sin mover los orígenes de observación en el tiempo ni en el espacio.
