# Número de bloques con discrepancia y todas sus normas de momento

Se supone (CU) localmente en las dos pendientes $\rho,\rho+\delta$, $\delta>0$, en un compacto interior $K$. Consideramos los dos equilibrios ordinarios en los mismos relojes, en tiempo determinista. Seguimos la notación de [bloque](bloque.md). Este argumento parte de (Corto) y (MasaCorta) y no usa la identificación del paisaje.

Para $m=Jn$, $J,n\ge1$ enteros, definimos
$$
 Q_{n,J}(x)=\sum_{k=0}^{J-1}\mathbf1_{\{Z_n(x+kn)>0\}},\qquad
 F_p(z)=z^{1/p}(1+z)^{1-1/p}.
$$
Entonces, para $1\le p<\infty$ fijo,
$$
 \boxed{\qquad
 \|Q_{n,J}(x)\|_p\le C_{K,p}\sqrt{m/n}\, F_p(\delta\sqrt m).
 \qquad}
 \tag{Cubrir}
$$
No se requiere una cota inferior para el tamaño de los bloques. A longitud de observación $m$ de orden $\delta^{-2}$, el número de bloques ocupados tiene norma de orden $\sqrt{m/n}$, también en el sentido inferior por (Corto) y estacionariedad.

## 1. Una constante a absorber

Fijada la pareja de pendientes, sea $A_p$ el supremo del cociente entre el lado izquierdo y el derecho sin $C_{K,p}$ en (Cubrir). Es finito a $\delta$ fijo por $Q_{n,J}\le J$ y $F_p(z)\ge z$. Se usa también que $F_p(Cz)\le C F_p(z)$ para $C\ge1$ y, por [bloque §4](bloque.md),
$$
                   \|Z_m(0)\|_p\le C_{K,p}\sqrt m\,F_p(\delta\sqrt m).
 \tag{MasaP}
$$

Sean $D$ entero grande, $L=D^6$, $R=Ln$, $B=\sqrt R$, $t=R^{3/2}$. Si $J<L$ usamos $Q\le J\mathbf1_{\{Z_m(x)>0\}}$ y (Corto), para un cociente $\le C_K\sqrt L$. Si $\delta\sqrt R>1$ usamos $Q\le J$, para un cociente $\le\sqrt L$. En el resto completamos la lista por la derecha hasta un número entero de grupos de $L$ bloques. La longitud ampliada $m'$ está entre $m$ y $2m$, y el denominador $\sqrt{m'/n}\,F_p(\delta\sqrt{m'})$ aumenta a lo sumo por un factor dos. Conservamos $A_p$ para todas las estimaciones recursivas, incluso para longitudes que no se hayan completado.

En adelante usamos $m'$ y $M=m'/R$. En cada grupo $l=0,\ldots,M-1$ los comienzos son $x+lR+kn$, $0\le k<L$. Usamos el rastreo de [bloque §1](bloque.md) a tiempos $-t_j$, $t_j=2^jt$, con radios $a_j=2^{3j/4}D R$, para los dos caminos exteriores de cada bloque ocupado. Casi seguramente hay un primer índice $j\ge0$ en que ambos orígenes están en sus radios alrededor de las características respectivas. Definimos el éxito exigiendo la localización de todos los óptimos de las dos consultas. Hay una ventana entera determinista $W_l^j$ que contiene todos los radios del grupo $l$ en el índice $j$, de longitud $\le C_K D\,2^j R$ y trasladada en $lR$ respecto de $W_0^j$. Se usó $\delta t_j\le2^j R$. Para $j=0$ se puede usar la ventana de [bloque §3](bloque.md), centrada en la característica de la primera pendiente, trasladada. Sea $U_l^j=\{\operatorname{osc}_{W_l^j}D_{\rm alt}(-t_j)>0\}$, donde $D_{\rm alt}=h^--h^+$ para distinguir la diferencia del parámetro entero $D$.

El número de grupos con ese indicio en el pasado cumple
$$
 \left\|\sum_{l=0}^{M-1}\mathbf1_{U_l^j}\right\|_p
       \le C_K D\,2^j A_p\sqrt{m'/R}\, F_p(\delta\sqrt{m'}).
 \tag{Ventanas}
$$
En efecto, cubrimos los incrementos en $W_0^j$ con $O_K(D2^j)$ intervalos de longitud $R$. Cada intervalo y sus trasladados en $lR$ dan una cuenta $Q_{R,M}$ a tiempo $-t_j$. Para las masas en sí, el mismo cubrimiento y la aditividad dan
$$
 \left\|\sum_{l=0}^{M-1}\operatorname{osc}_{W_l^j}D_{\rm alt}(-t_j)\right\|_p
       \le C_{K,p} D\,2^j \sqrt{m'}\,F_p(\delta\sqrt{m'}).
 \tag{VentanasMasa}
$$
Se aplicó (MasaP) a los incrementos de longitud $m'$.

En cada índice fijo se usará la desigualdad condicional siguiente. Si los costos no negativos $Y_l$ de los grupos tienen norma $p$ condicional al pasado hasta $-t_j$ a lo sumo $b\,\mathbf1_{U_l^j}$, entonces
$$
                    \left\|\sum_l Y_l\right\|_p
                        \le b\left\|\sum_l\mathbf1_{U_l^j}\right\|_p .
$$
Basta la desigualdad triangular condicional y luego integrar la potencia $p$. No se afirma independencia entre esos costos.

## 2. Los costos en cada grupo

**Índices $j\ge1$.** Si el primer éxito de localización de un bloque ocupado corresponde al índice $j$, por (Rastro) hace falta $U_l^j$. El paso desde el radio $a_j$ al $a_{j-1}$ de [bloque §1](bloque.md) da una prueba fresca para cada bloque con probabilidad $\le C_{K,q}(D2^{(j-1)/12})^{-q}$ para cada $q$. La suma de las cuentas de ese índice en un grupo tiene entonces norma $p$ condicional al pasado de $-t_j$ a lo sumo $C_{K,p} L D^{-36}2^{-3j}\mathbf1_{U_l^j}$ usando $q=36p$. Por (Ventanas) y sumación en $j$, el aporte total dividido por $\sqrt{m'/n}\,F_p(\delta\sqrt{m'})$ es a lo sumo
$$
                         C_{K,p}D^{-35}\sqrt L\, A_p.
$$

**Índice cero.** En el grupo $l$ de $L$ bloques se usa la primera entrada restringida a $W_l^0$. Por (Rastro) los bloques ocupados y localizados exigen $U_l^0$. Aplicamos los dos casos de [bloque §3](bloque.md).

* Si los dos destinos del bloque tienen posiciones distintas en el corte medio del árbol restringido, el número de bloques en ese caso se acota por el número de grupos de posiciones del árbol. En la cuenta de (Corto) había un factor $n$ por cambio de grupo al considerar todos los comienzos. Aquí los intervalos de destinos tienen interiores disjuntos y cruzan a lo sumo una vez cada cambio de grupo. La norma $p$ condicional del número de grupos de posiciones es $\le C_{K,p}D$, por (Ramas) y la misma partición en $O_K(D)$ partes de (RamasD), aplicando la desigualdad triangular en norma $p$. Se conserva $\mathbf1_{U_l^0}$. Con (Ventanas), el costo relativo es $\le C_{K,p}D^2 A_p/\sqrt L$.
* Si la oscilación de $D_{\rm alt}$ en $W_l^0$ es mayor que $\theta B$, cobramos $L$ veces la oscilación dividida por $\theta B$. La suma por (VentanasMasa) tiene costo relativo $\le C_{K,p}D\sqrt L/\theta$, **sin** $A_p$.
* Para el resto, el rival de [bloque §2.1](bloque.md) da un suceso de probabilidad condicional a lo sumo $\epsilon$ para cada bloque, escogiendo $\theta$ pequeño y $n$ bastante grande según $D,\epsilon$. La cuenta en el grupo tiene norma condicional $\le L\epsilon^{1/p}\mathbf1_{U_l^0}$. Por (Ventanas) el costo relativo es $\le C_K D\sqrt L\,\epsilon^{1/p} A_p$.

Si $n$ queda por debajo del último umbral fijo, se usa $Q\le Z_m(x)$ y (MasaP), que dan una cota por $C_{K,p}\sqrt n$ para el cociente inicial. Para los demás $n$ al volver al denominador sin completar pagamos un factor a lo sumo dos. Por tanto, al elegir $D$ grande y después $\epsilon$ chico, se obtiene
$$
                   A_p\le C'_{K,p}+\tfrac12 A_p .
$$
El umbral en $n$ y el valor de $\theta$ sólo entraron en el primer término. Esto prueba (Cubrir).

**Versión con ventanas solapadas.** Para $m\ge n$ y todos los comienzos $x,\ldots,x+m-1$, el número de incrementos positivos de largo $n$ tiene norma $p$ a lo sumo
$$
                C_{K,p}\sqrt{mn}\, F_p(\delta\sqrt m).
 \tag{Deslizante}
$$
Basta agrupar los comienzos por clase módulo $n$ y usar $\lceil m/n\rceil$ bloques por clase, completando por la derecha. No se reemplazaron las discrepancias de un bloque por su masa sin pagar el factor de escala en (VentanasMasa).
