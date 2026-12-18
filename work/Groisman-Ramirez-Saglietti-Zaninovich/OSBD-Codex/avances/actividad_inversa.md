# Actividad inversa, servicio y corrientes de borde

**Avance parcial bajo (CU).** Se trabaja en la Palm por unidad de altura de [objetivo.md](objetivo.md) §5, sin discrepancias y con una sola pendiente $r$ por vez. Se demuestra un balance local con dos familias de innovaciones y una cota de covarianza con un intervalo anterior arbitrariamente largo. La estimación de (Act) para los signos sigue abierta.

## 1. Recursión en el nivel y momentos

Usamos (Nivel), (Punta) e (Inversa) de la nota citada. La pendiente varía en un compacto interior $K$, ampliado como allí. Las esperanzas y covarianzas son en la ley $\widehat{\mathbb P}_r$ salvo indicación contraria. Recordemos
$$
H_i(k)=T_{i-1}(k)-T_i(k),\qquad R_i(k)=H_i(k)^+,
\qquad S_i(k)=\mathbf1_{\{R_i(k)>0\}},\qquad
p=\mathbb E S_i(k)=1/v(r).
$$
Para un bloque finito de índices movemos la referencia de Palm a una fila estrictamente a la izquierda de todas las filas utilizadas. La correspondencia de unidades en (Nivel) preserva los tiempos relativos y la ley de los relojes recentrados. Por unilateralidad, fijadas las trayectorias de esas filas iniciales, los relojes a derecha son independientes y de Poisson de tasa uno. En el resto de la prueba la información de las filas hasta $j$ incluye sus relojes y alturas completos.

Escribimos $L_i(k)=\min(T_i(k),T_{i-1}(k))$, $D_i(k)$ para la espera hasta la primera marca de $i$ estrictamente posterior a $L_i(k)$ y
$$
A_i(k)=T_i(k+1)-T_i(k)=S_i(k)D_i(k),\qquad
X_i(k)=R_i(k)+A_{i-1}(k).
$$
Si no se indica $k$, la prima denota $k+1$. Las siguientes dos igualdades importan para la filtración de servicio
$$
R_i'=(X_i-D_i)^+,\qquad
L_i'-L_i=\min(D_i,X_i).
\tag{Tramo}
$$
En efecto, $T_i(k+1)=L_i(k)+D_i(k)$, tanto si se llega a la unidad siguiente en otra marca como si ya se la había sobrepasado. Por otro lado $T_{i-1}(k+1)=L_i(k)+X_i(k)$. En particular un servicio que termina después de $L_i'$ no se revela por entero en el paso de $k$ a $k+1$.

Los $H_i$ tienen momentos de todos los órdenes uniformemente en $K$. Para la parte negativa basta (Inversa). Para $R_i$ anclamos la unidad en la fila $i-1$, a tiempo cero. Si $T_i(0)<-u$, la altura de $i$ a $0-$ es al menos el nivel de la unidad elegida más $N_i(-u,0)$, y la de $i-1$ todavía es estrictamente menor que el nivel. Así $-\eta_i(0-)\ge N_i(-u,0)$. En la ley ordinaria, la compensación en la fila $i-1$ para los dos observables previos a la marca da
$$
\widehat{\mathbb P}_r(R_i>u)
\le\frac1{v(r)}\mathbb E_r\!\left[
f(\eta_{i-1})\left(\mathbf1_{\{-\eta_i\ge u/2\}}+
\mathbf1_{\{N_i(-u,0)<u/2\}}\right)\right].
$$
Por Cauchy–Schwarz y la cota de Poisson el segundo término decae exponencialmente. El primero también, por [F] (EspP) a potencia dos en un solo sitio, que da además los momentos necesarios de $f$. No se independiza el sesgo del gradiente.

## 2. Balance para una función de la parte positiva

Sea $\phi:[0,\infty)\to\mathbb R$ continua y de crecimiento a lo sumo polinómico. Definimos
$$
b(x)=\int_0^x\phi(u)\,du,\qquad
\psi(x)=b(x)+\mathbf1_{\{x>0\}}\phi(x),\qquad
(P\phi)(x)=\int_0^\infty e^{-z}\phi(x+z)\,dz.
$$
Para una variable $E$ exponencial de tasa uno,
$$
\mathbb E\psi((x-E)^+)=b(x),\qquad
\mathbb E[b(x+E)-b(x)]=(P\phi)(x).
$$
La primera se obtiene integrando la derivada de $e^u b(u)$ entre cero y $x$ y la segunda por Fubini. Ponemos
$$
\begin{aligned}
B_i^\phi(k)&=S_i\phi(R_i)-S_{i-1}(P\phi)(R_i),\\
M_i(k)&=\psi(R_i')-b(X_i),\\
J_i(k)&=b(X_i)-b(R_i)-S_{i-1}(P\phi)(R_i).
\end{aligned}
$$
**Proposición.** Hay una identidad puntual
$$
\boxed{\displaystyle
B_i^\phi(k)=\psi(R_i)-\psi(R_i')+M_i(k)+J_i(k).}
\tag{Balance}
$$
Los dos términos $M_i,J_i$ están centrados condicionalmente en las filas hasta $i-2$. Más aún, para pesos deterministas de soporte finito,
$$
\left\|\sum_{i,k} a_{i,k}(M_i(k)+J_i(k))\right\|_2
\le C_{\phi,K}\left(\sum_{i,k}|a_{i,k}|^2\right)^{1/2}.
\tag{Ort}
$$

**Prueba.** La igualdad resulta de las definiciones. Se verifican por separado las dos ortogonalidades.

* Para $M_i$ fijamos las filas hasta $i-1$ y revelamos la de $i$ hasta $L_i(k)$. Éste es un tiempo de parada por la representación causal [A] (Cola). En ese instante se conocen $R_i$ y $X_i$, porque $R_i=T_{i-1}(k)-L_i(k)$. La espera $D_i$ es exponencial independiente de los datos revelados. La primera identidad para $\psi$ da la media condicional cero. Por (Tramo), $M_i(k)$ es medible al revelar la fila hasta $L_i(k+1)$, incluso si la marca todavía no llegó. Así hay ortogonalidad entre niveles distintos de la misma fila, con $M_i=0$ cuando $X_i=0$. Entre filas distintas se condiciona en todas las anteriores a la última.
* Para $J_i$ fijamos las filas hasta $i-2$ y el reloj completo de $i$, y revelamos la fila $i-1$ hasta $T_{i-1}(k)$. Este condicionamiento adicional en el reloj de $i$ deja inalterado el proceso de Poisson de $i-1$. A ese tiempo están determinados $S_{i-1}$ y $R_i$. Para esto último sólo hace falta la trayectoria de la fila $i$ hasta $T_{i-1}(k)$, que usa la de la fila $i-1$ hasta el mismo instante por [A] (Cola). Si $S_{i-1}=0$, $J_i$ vale cero. Si $S_{i-1}=1$, el nuevo intervalo $A_{i-1}$ es la espera exponencial fresca en la fila $i-1$. La segunda identidad para $b$ da el centrado condicional. $J_i(k)$ ya está determinado al revelar esa fila hasta $T_{i-1}(k+1)$. Esto prueba ortogonalidad en los niveles a $i$ fijo. También hay ortogonalidad para filas a distancia al menos dos, condicionando en las filas hasta $i-2$ para la última fila $i$.

En cada uso de Markov fuerte en un tiempo bilateral se puede comenzar en el máximo entre ese tiempo y $-m$ y luego dejar $m\to\infty$, por finitud del tiempo de parada. Las segundas normas están acotadas por §1 y las colas exponenciales de las esperas. Aplicando la desigualdad triangular a $M$, $J$ en filas pares y $J$ en filas impares se concluye (Ort). No se presupone independencia de dos llegadas vecinas.

## 3. Consecuencias demostradas

Por estacionariedad en el nivel, $\mathbb E B_i^\phi(k)=0$. Para $n,m\ge1$, telescopando en $k$ y usando (Ort),
$$
\boxed{\displaystyle
\left\|\sum_{i=1}^{n}\sum_{k=0}^{m-1} B_i^\phi(k)\right\|_2
\le C_{\phi,K}(n+\sqrt{nm}).}
\tag{Rect}
$$
El término $n$ acota las dos sumas de las variables de borde $\psi(R_i)$ por Minkowski. En particular el error en media cuadrática, en norma, para la media en un cuadrado de lado $n$ es $O(1/n)$.

También vale la cota unilateral en el espacio
$$
\boxed{\displaystyle
\left|\operatorname{Cov}\left(\sum_{j=a}^d H_j(k), B_i^\phi(k)\right)\right|
\le C_{\phi,K}
\qquad (a\le d\le i-2).}
\tag{Anterior}
$$
En efecto, sea $Z(k)=\sum_{j=a}^d H_j(k)$. Al multiplicar (Balance) por $Z(k)$ los dos errores se anulan en media por el centrado condicional. Por estacionariedad, lo que queda es
$$
\mathbb E[(Z(k)-Z(k-1))\psi(R_i(k))]
=\mathbb E[(A_{a-1}(k-1)-A_d(k-1))\psi(R_i(k))].
$$
Se aplica Cauchy–Schwarz. Así la longitud del intervalo anterior no interviene en la cota.

Para $\phi(x)=e^{-sx}$ con $s>0$ se obtiene la identidad
$$
\mathbb E[S_{i-1}e^{-sR_i}]=(1+s)\mathbb E[S_i e^{-sR_i}].
$$
Más generalmente, para todo $\phi$ de la clase indicada, aplicamos el centrado de $B_i^\phi$ y escribimos $\phi(x)-(P\phi)(x)=-\frac{d}{dx}(P\phi)(x)$. Una expresión directa para la densidad de $R_i$ en el semieje positivo es
$$
\mathbb P(R_i\in dx)=\mathbb P(R_i>x,\ S_{i-1}=0)\,dx,\qquad x>0.
\tag{Dens}
$$
Para comprobarla sin invertir la transformada tomamos $g$ continua de soporte compacto, $G(x)=\int_0^x g(u)\,du$ y $\phi=G-g$. Por integración por partes, $P\phi=G$. El centrado da
$$
\mathbb E[S_i g(R_i)]=\mathbb E[(1-S_{i-1})G(R_i)]
=\int_0^\infty g(x)\mathbb P(S_{i-1}=0,R_i>x)\,dx .
$$
En particular eligiendo $\phi(x)=x$ en (Balance) se obtiene
$$
\mathbb E[R_i(1-S_{i-1})]=p,\qquad
B_i^\phi=R_i(1-S_{i-1})-S_{i-1}.
\tag{Reserva}
$$
Éste es un ejemplo no lineal al que aplican (Rect) y (Anterior).

## 4. Un intervalo en cualquiera de los dos sentidos

**Proposición.** La cota (Anterior) vale para cualquier intervalo finito $[a,d]$, con la misma dependencia de la constante. Se tiene incluso
$$
\left|\mathbb E[M_i(k)Y_j]\right|
+\left|\mathbb E[Z_i(k)Y_j]\right|
\le C_{\phi,K}e^{-c_K(j-i)}\|Y_j\|_3,\qquad j>i ,
\tag{Lejos}
$$
donde $Z_i=(1-S_i)(1+H_i)$, y $Y_j$ es cualquier función de las diferencias $H_l(k)$ en un bloque finito de filas $l\ge j$. Para $J_i(k)$ en lugar de $M_i(k)$ el lado izquierdo correspondiente es cero. Se conserva el muestreo de (Nivel).

**Prueba.** Empezamos por esta última ortogonalidad. Dados los relojes de todas las filas estrictamente a la derecha de $i-1$ y las anteriores a $i-1$, revelamos la fila $i-1$ hasta $T_{i-1}(k)$. La historia de alturas de esa fila truncada por arriba en $k$ ya está determinada. Todas las diferencias del nivel $k$ quedaron determinadas con ella. En efecto, para alcanzar un nivel $l$ se necesita en la fila precedente a lo sumo su historia truncada en $l-1$. De manera explícita, con $P_j(t)$ la primera marca de $j$ estrictamente posterior a $t$,
$$
T_j(l)=P_j\big(\min(T_{j-1}(l-1),T_j(l-1))\big).
$$
También se ve en [A] (Cola) al truncar la salida en $l$ y usar que la rama desde la fila anterior siempre agrega al menos uno. Por tanto la parte de la trayectoria de la fila $i-1$ posterior a $T_{i-1}(k)$ queda libre. Como en §2, $J_i$ es centrado con esta información. Esta independencia también es consecuencia de [signos.md](signos.md) (Paralela) para la llegada en un sitio activo.

Para $M_i,Z_i$ se fijan los relojes estrictamente a la derecha de $i$ y las filas anteriores a $i$, y se revela el reloj de $i$ sólo hasta $L_i(k)$. Las dos variables tienen media condicional cero. Para $Z_i$ se usa $Z_i=(1-S_i)(1-D_i)$. Pongamos $m=j-i-1$ y
$$
\mathcal E=\{T_i(k-m)\le L_i(k)\}.
$$
Esta condición se conoce en el instante de parada. En $\mathcal E$ está determinada la historia de alturas de $i$ truncada en $k-m$. Aplicando $m$ veces la propiedad de truncamiento, se conoce la historia de $j-1$ truncada en $k$, y también las de todas las filas que siguen. Así $Y_j\mathbf1_{\mathcal E}$ es medible para la información revelada. La contribución en $\mathcal E$ es cero.

Si falla $\mathcal E$, necesariamente $T_{i-1}(k)<T_i(k)$ y $T_i(k-m)>T_{i-1}(k)$. La primera marca de $i$ después de $T_{i-1}(k)$ alcanza por lo menos $k+1$. Por tanto los niveles de $k-m$ a $k$ se alcanzan en la misma marca. Reanclando la unidad en $(i,k)$, la probabilidad de este último suceso es a lo sumo
$$
\frac{\mathbb E_r[f(\eta_i)\mathbf1_{\{f(\eta_i)\ge m+1\}}]}{v(r)}
\le C_K e^{-c_K m}
$$
por (Nivel), compensación y [F] (EspP). El tamaño que se cuenta aquí es el salto de altura, no el número de marcas. Hölder con tres exponentes iguales a tres y los momentos de §1 prueban (Lejos), reduciendo el exponente de la exponencial.

Ahora multiplicamos (Balance) por $Z(k)=\sum_{j=a}^d H_j(k)$, como en (Anterior). El término de $J_i$ se anula. En el de $M_i$ los sumandos con $j<i$ se anulan por condicionamiento en las filas hasta $i-1$, el de $j=i$ es acotado por Cauchy–Schwarz y los restantes son sumables por (Lejos). La diferencia del corrector se estima otra vez con las dos corrientes en los bordes. En conclusión,
$$
\boxed{\displaystyle
\sup_{a\le d}\left|\operatorname{Cov}
\left(\sum_{j=a}^d H_j(k), B_i^\phi(k)\right)\right|\le C_{\phi,K}.}
\tag{Ambos}
$$

**Corolario.** Por (Lejos) y [signos.md](signos.md) (Simetria),
$$
\left|\operatorname{Cov}(R_n,S_0)-\operatorname{Cov}(R_0,S_{n-1})\right|
\le C_K e^{-c_K n}\qquad (n\ge2).
$$
En efecto la diferencia es $\operatorname{Cov}(Z_0,S_{n-1})$, a la que se aplica (Lejos). Esta cota permite quitar el término de innovación aun al sumar las diferencias de las covarianzas en todos los desfases.

## 5. Una fila con entrada fijada

Es útil expresar la fila en términos de conteos de su propio reloj en intervalos de la fila precedente. Aquí la entrada puede ser determinista. Omitimos el índice de la fila de salida $i$, escribimos $t(k)=T_{i-1}(k)$ y ponemos
$$
K(k)=N_i([T_i(k),t(k)))\,\mathbf1_{\{T_i(k)<t(k)\}},
\qquad Q(k)=N_i((t(k),t(k+1)]) .
$$
Se toma cero para un intervalo vacío o invertido. Casi seguramente no hay marcas propias en instantes de la entrada. Bajo (Nivel) se usa el anclaje aguas arriba como antes. La regla exacta es
$$
S_i(k)=\mathbf1_{\{K(k)>0\}},\qquad
K(k+1)=(K(k)-1)^+ + Q(k).
\tag{Entera}
$$
En caso activo se quita la primera marca en el intervalo contado por $K(k)$ y se agregan las marcas nuevas. En caso inactivo $T_i(k+1)$ es la primera marca de $i$ posterior a $t(k)$, y se cuentan exactamente las marcas nuevas. Dada la fila precedente, los $Q(k)$ son Poisson independientes con medias $t(k+1)-t(k)$, porque los intervalos son disjuntos.

Por tanto, desde un mismo inventario inicial y con dos entradas deterministas de brechas ordenadas coordenada a coordenada, se pueden acoplar en orden **todos** los $K(k)$ y los $S_i(k)$ posteriores añadiendo variables de Poisson independientes. También son ordenadas las medias de las brechas de salida $A_i(k)$, pues dada la entrada $\mathbb E A_i(k)=\mathbb E S_i(k)$ por la memoria exponencial, siempre que se inicie desde relojes sin condicionamientos futuros. Sin embargo la entrada a otra fila requiere el vector de brechas de salida.

### 5.1. La obstrucción a iterar el orden

**Contraejemplo para entradas deterministas.** Fijemos $m=20$ y demos a la entrada las brechas $a$ entre los niveles cero y uno, y uno entre $m$ y $m+1$, con las intermedias cero. Tomamos $t(0)=0$. Comparamos $a=3$ con $a=4$. Primero imponemos $K(0)=0$ mediante el pasado, dejando libre el reloj posterior a cero. Entonces
$$
M=N_i((0,a]),\qquad Q=N_i((a,a+1]),\qquad
K(m+1)=(M-m)^++Q.
$$
En la salida consideremos el suceso creciente en las brechas
$$
\mathcal U=\{A_i(1)>4\}\ \cup\ \{A_i(m+1)>0\}.
$$
Sea $\mathcal V$ el suceso que reemplaza la segunda condición por $Q>0$. Se tiene $\mathcal V\subseteq\mathcal U$ y la diferencia de probabilidades está acotada por $\mathbb P(\operatorname{Pois}(4)>20)$.

La primera condición ocurre si la primera marca después de cero está en $y\le a$ y la espera desde ella supera cuatro. Tiene probabilidad $(1-e^{-a})e^{-4}$. Para $a=3$ es incompatible con $Q>0$. Para $a=4$ la probabilidad de intersección es
$$
\int_0^1 e^{-y} e^{-4}(1-e^{-(1-y)})\,dy
=e^{-4}(1-2/e).
$$
Sólo $y<1$ deja lugar entre $y+4$ y el extremo final cinco. Así
$$
\mathbb P_{a=3}(\mathcal U)-\mathbb P_{a=4}(\mathcal U)
\ge e^{-4}(1-2/e-e^{-3}+e^{-4})-\mathbb P(\operatorname{Pois}(4)>20)>0.
$$
Por ejemplo, para la última cola sirve $e^{4(e-1)-21}$ por Markov exponencial. El suceso creciente es estrictamente menos probable al alargar la primera brecha. No existe por tanto un acoplamiento que ordene coordenada a coordenada las brechas de salida.

Se puede retirar el condicionamiento inicial incluso con entradas bilaterales de una misma velocidad arbitraria $v_*>1$. Para $L$ entero usamos $t(k)=(k+L)/v_*$ si $k\le-L$ y $t(k)=0$ si $-L\le k\le0$. Mantenemos la construcción anterior hasta $m+1$ y ponemos $t(k)=a+1+(k-m-1)/v_*$ para $k\ge m+1$. Estas secuencias no decrecientes son las de llegada a niveles de alturas enteras con saltos finitos. El crecimiento en el pasado supera al del reloj propio, por lo que la cola bilateral de [A] (Cola) está definida. En efecto para los candidatos desde tiempos $s\to-\infty$, la suma del valor de entrada $v_*s+O_L(1)$ y las marcas propias hasta un instante fijo es $(v_*-1)s+o(|s|)$ casi seguramente.

El inventario $K(-L)$ es finito casi seguramente y su ley no depende de $L$, pues a tiempo cero la entrada pasada hasta el nivel $-L$ es la misma salvo desplazamiento vertical. Más explícitamente, $T_i(-L)$ usa sólo la entrada hasta el nivel $-L-1$, y $K(-L)$ cuenta las marcas a partir de ese tiempo y anteriores a cero. Las brechas nulas dan $K(0)=(K(-L)-L)^+$. La probabilidad de inventario inicial positivo tiende a cero con $L$. Es un suceso del reloj hasta cero, así que para $L$ suficientemente grande se conserva la desigualdad estricta sin condicionar.

La pérdida de orden ya ocurre en el paso desde las actividades a las brechas de una sola fila. La primera espera larga restringe las marcas que alimentan el segundo paquete. El ejemplo no usa la ley de entrada de un equilibrio de OSBD. Tampoco refuta una posible monotonía de la esperanza de una sola actividad tras varias filas.

## 6. Alcance

La cota de un cuadrado para (Reserva) permite reemplazar la media de los signos por la media de $R_i(1-S_{i-1})$ con error $O(1/n)$ en norma dos, salvo el desplazamiento del índice que se paga al mismo costo. Persiste la dependencia de $R_i$ respecto de las demás filas. El centrado de $B_i^\phi$ vale para toda pendiente, de modo que una combinación lineal de estas cantidades con pesos deterministas independientes de la pendiente tampoco separa las dos leyes por sus medias. Para usar (Anterior) en los signos mismos faltaría, por ejemplo, controlar la covarianza con la reserva restringida a $S_{i-1}=0$. No se ha deducido (Act) ni una potencia mejor para (Objetivo).
