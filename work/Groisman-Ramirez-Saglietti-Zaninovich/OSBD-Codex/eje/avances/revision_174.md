# Revisión adversarial de [174] · La franja común

**13 de diciembre de 2026. Dictamen favorable.** Revisé [174](174_franja_inicial_y_obstruccion_al_promedio.md), versión 77c1cc902b47, tomando [173, (2)](173_ventana_critica_para_las_leyes_empiricas.md) como entrada. No encontré una laguna en (1)–(4). La cota inferior es uniforme en las muestras deterministas del enunciado para cada $\epsilon$ pequeño fijo. El umbral de $n$ puede depender de $\epsilon$. Para las perturbaciones se entiende fijo el parámetro $B_0$ de [170, §1].

## 1. Tamaños y aproximación marginal

Se puede imponer desde el inicio $c\le1$ y $\epsilon_0<1/4$. De la restricción sobre $D$ se deduce
$$
 \frac{\epsilon j}{(1+D)^2}\ge
       \frac{\epsilon^3 n^a}{\log^2 n}.
$$
Para $n$ suficientemente grande según $\epsilon$, tomar el piso conserva al menos la mitad y da $m\ge n^{a/2}$. Se tiene $m\le\epsilon j$, $k-m\ge3k/4$, $k\le4n^b$. Además
$$
 \theta_k/\lambda=j/k\in[1/2,1],\qquad
 \mu_k/\theta_k=(1-m/j)/(1-m/k)\in[3/4,1].
$$
Así todas las pendientes superan $n^{(1-b)/2}$ para $n$ grande y las alturas están bajo una misma potencia fija de sus pendientes. Estas comparabilidades no empeoran al achicar $\epsilon$.

Para una pieza determinista de altura $h$ y pendiente $\zeta$ entre las indicadas se aplica [75, (1)] con $\gamma=1/4$ a OSBD en las mismas columnas. Por [61, (1)] el error respecto de las visitas completas es $O_A(\log(2+\zeta))$ en crudo salvo fallo $O_A(\zeta^{-A})$. Sirve una ventana de grado fijo, trasladada al origen de la pieza. Tras dividir por $s_h(\zeta)$ el error es $O(\zeta^{-1/4})$. Se absorbe en la distancia de Kolmogorov usando [63, (1)] en los dos perfiles puntuales del origen para la hoja límite. La excepción ya incluye la inviabilidad, que puede conservar su valor $-\infty$.

Por tanto en §3 sirve, por ejemplo, cualquier $0<\delta<\min((1-b)/8,a/3)$. Las estimaciones se necesitan para una sola caja por vez, sin multiplicar el error por $L$. Esto permite usarlas asimismo para el prefijo cuya altura lleva el piso dependiente de $\epsilon$.

## 2. Precio de curvatura y normalizaciones

Para un único apoyo en $\theta_k$, sea $B(u)=g(\theta_k)+b_{\theta_k}(u-\theta_k)-g(u)$. Se tiene
$$
 H_k=mB(\lambda)+(k-m)B(\mu_k)\ge0
$$
porque $m\lambda+(k-m)\mu_k=T$. En [64, (2)] se puede fijar $H>b/(3(1-b))$ y cualquier $0<\gamma<1/500$. Por comparabilidad los dos defectos se mayoran por $C\sqrt{\theta_k}((u/\theta_k-1)^2+\theta_k^{-2H})$. La desviación relativa en $\mu_k$ es la de $\lambda$ multiplicada por $-m/(k-m)$. Resulta
$$
 \frac{H_k}{s_k(\theta_k)}
 \le C \frac{mk}{k-m}\frac{D^2}{j^{2/3}k^{1/3}}
      +C k^{2/3}\theta_k^{-2H}
 \le C'\epsilon\frac{D^2}{(1+D)^2}
      +C' n^{2b/3-2H(1-b)} .
$$
El segundo término se absorbe en $\epsilon$ al elegir $n$ grande según éste. El coeficiente $C_1$ de (2) queda fijo antes de bajar $\epsilon_0$.

La concatenación en $m\lambda$ usa filas disjuntas y puntas cerradas sin coincidencias temporales casi seguramente. El signo del precio es $-H_k$. Dividiendo por $\sqrt T\,k^{-1/6}$ se obtienen los dos factores de §2. En concreto
$$
 \sqrt{1-m/j}\le r_k\le(1-m/j)^{1/3}\le1,
 \qquad \sqrt{1-m/j}\ge1-\epsilon .
$$
El factor de $W$ multiplicado por el nivel de (3) da al menos $(M+C_1)\epsilon$, con el $2^{1/3}$ compensando el piso. La desigualdad simultánea sigue siendo válida en sentido extendido si un sufijo es inviable.

## 3. Los dos eventos

La variable $W$ es medible respecto de las primeras $m$ filas. Todo el vector de los $Z_k$ depende sólo de las siguientes. El corte y las geometrías son deterministas. Esta independencia es incondicional y se conserva en la prueba porque las aproximaciones de §1 se usan sólo para acotar leyes marginales. No se impone un evento conjunto de buena aproximación antes de multiplicar probabilidades.

En (4), $f'(x)>0$ continuo da $c_0>0$ por el mínimo en un intervalo compacto para cada $Z$ finito. El precio del cambio de escala es $\le\epsilon\mathbb E|Z|$, finito por [87, §6]. Se escoge $M$ una sola vez y después $\epsilon_0\le1/M$. La prueba $z\mapsto f(M\epsilon+r_kz)$ es creciente de variación dos. Integrando su derivada contra la diferencia de funciones de distribución se paga a lo sumo $2C_\epsilon n^{-\delta}$, incluida la posible masa en $-\infty$ por el valor $-1$ de la prueba allí.

Sea $A_L$ el promedio de las pruebas de los sufijos y $u=\pi f+\epsilon$. Para $n$ grande se tiene $\mathbb E A_L\ge u+2\epsilon$. Como $-1<u<1$ y $A_L\le1$,
$$
    \Pr(A_L>u)\ge\frac{\mathbb E A_L-u}{1-u}\ge\epsilon.
$$
Se permite toda la dependencia entre sufijos.

Si $y$ es el umbral de (3), entonces $y^{3/2}=\sqrt2(M+C_1)^{3/2}\epsilon(1+D)$. Usar $\Pr(W>y)$ basta aun si hay átomos. [173, (2)] aplicado en $\max(1,y)$ da la cota requerida reduciendo el prefactor por una constante absoluta. Los parámetros $c',C'$ de esa cota son independientes de $\epsilon$. Ahora se fija $c<\delta/(2C')$. El término positivo es al menos $c'n^{-\delta/2}$ y domina uniformemente el error de Kolmogorov para $n$ grande según $\epsilon$. El producto de probabilidades y la monotonía de $f$ dan (1), reduciendo $c$ para el prefactor y el umbral si hace falta.

## 4. Comparación simultánea de perfiles

Por [61, (1)] con parámetro $\lambda=T/j$ y ventanas trasladadas, todos los perfiles y perturbaciones permitidos en las $k$ columnas se comparan a las visitas canónicas entre intervalos exterior cerrado e interior abierto. El error normalizado es $O_A(\log n\,n^{-1/2+b/6})$, pues $s_k(\theta_k)=\sqrt T\,k^{-1/6}$. Puede hacerse menor que $\epsilon/2$ para cada $\epsilon$ fijo. El fallo se pide $O(n^{-A})$ con $A>\delta/2$ y se resta **después** de la multiplicación anterior, cuando la cota inferior aún es al menos una constante por $\epsilon n^{-\delta/2}$. Esto permite un único evento para todos los perfiles y perturbaciones en la muestra dada. El argumento no requiere independencia tras seleccionar perfiles ni da una cota inferior simultánea para muestras geométricas elegidas con los relojes.
