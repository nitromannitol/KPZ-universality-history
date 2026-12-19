# Palm por unidad en OSBD

## 1. Ley y convergencia

Suponemos (CU) y tomamos la pareja de [transición uniforme](uniforme.md). Escribimos $\omega_i=\eta_i^{\rho+\delta}-\eta_i^\rho$ para la masa en el sitio $i$ y definimos
$$
                    d\mathbb P^{\rm u}=\frac{\omega_0}{\delta}\,d\mathbb P.
$$
Aquí se pondera por la masa. El condicionamiento en $\omega_0>0$ es la ley de Palm por sitio, en general distinta. Para sitios enteros $j$ de ambos signos se toman
$$
   Y^\pm_n(j/n)=
    \frac{h^\pm_j-h^\pm_0+(\rho+\delta/2)j}{s_n},\qquad
   s_n=\sqrt{\chi(\rho)n/2},\qquad l=\delta n/(2s_n).
$$
Interpolamos linealmente. Bajo $\mathbb P^{\rm u}$ y uniformemente en $0<l\le A$ fijo, en cada $[-b,b]$ la distancia acotada Lipschitz verifica
$$
   d_{\rm BL}\big(\operatorname{Ley}_{\rm u}(Y^+_n,Y^-_n),
                    \operatorname{Ley}(\mathcal P_l)\big)
           \le C_{A,b}\Lambda_n^{-e}
 \tag{Unidad}
$$
para algún $e>0$, localmente uniforme en la pendiente. La pareja explícita [DosMitades](palm_browniano.md) tiene dos lados independientes, con intercambio de los papeles al invertir el espacio. Si $n\to\infty$ y $\delta\sqrt n\to0$ el límite en compactos es $\mathcal P_0$. Por ejemplo, las masas normalizadas en $(0,n]$ y en $(-n,0]$ en este régimen convergen conjuntamente bajo $\mathbb P^{\rm u}$ a dos copias independientes de $2|Z|$ con $Z$ normal estándar. Aunque la segunda cuenta incluya el sitio de observación, la aplicación a los perfiles es continua en norma uniforme.

## 2. Una medida finita anterior al sesgo

Probamos primero $b=1$. En $[0,3]$ usamos la pareja $Y_n=(Y^+_n,Y^-_n)$ en la ley ordinaria y la pareja browniana $(L,U)$ de [reflejado](reflejado.md) con ese $l$. Para una pareja $P=(P_1,P_2)$ pongamos $D=P_2-P_1$. En las dos leyes $D$ es no decreciente, $D(0)=0$. Sean $\mu_n,\mu_l^*$ las leyes respectivas restringidas a $D(3)>0$ y divididas por $2l$. Tienen masas totales y segundos momentos de $D(3)$ acotados uniformemente en el rango. Para OSBD se usa (Corto) y (MasaCorta) de [bloque](../bloque.md) a tamaño $3n$, o (EspP) cuando $\delta\sqrt{3n}>1$. En la referencia se integra el exponencial como en [reflejado §1](reflejado.md), hasta el máximo de $W(u)+lu$ para $0\le u\le3$, de momentos acotados. Por (PerfilRelativo) a tamaño $3n$,
$$
            d_{\rm BL}(\mu_n,\mu_l^*)\le C_A\Lambda_n^{-e_0}.
$$
En efecto el cambio de escala de la entrada multiplica los perfiles por $\sqrt3$ y pasa del argumento $u$ a $u/3$, el parámetro en la fórmula para la unidad es $\sqrt3\,l$ y ambas medidas se multiplican por $\sqrt3$. La misma correspondencia en la referencia es escala browniana.

La normalización buscada se lee en el intervalo central. Para un test $\psi$ de módulo y constante Lipschitz a lo sumo uno sobre parejas en $[-1,1]$, se tiene exactamente
$$
 \mathbb E^{\rm u}\psi(Y_n)=
 \int\sum_{j=n+1}^{2n}
   \psi(\theta_{j/n}P)\,[D(j/n)-D((j-1)/n)]\,d\mu_n(P)
$$
por traslación de la pareja de gradientes, pues la diferencia de cada celda es $\omega_j/s_n$ y $2l=n\delta/s_n$. En la referencia la integral contra $\mu_l^*$ de
$$
                 \int_{(1,2]}\psi(\theta_t P)\,dD(t)
$$
da $\mathbb E\psi(\mathcal P_l)$ por (PalmBrowniano). Fuera de la restricción de ambas medidas la diferencia $D$ es constante en toda la ventana y ninguna suma o integral pierde contribuciones.

## 3. Error en las integrales

Tomamos $h=\Lambda_n^{-e_0/6}$ para $n$ grande. Partimos $[1,2]$ en $O(1/h)$ intervalos de longitud $\le2h$ con puntas en la malla $1/n$, usando que $1/n=o(h)$. En cada trozo $(u,v]$ usamos el test en el extremo derecho y como peso $D(v)-D(u)$. El error de esta aproximación en cada ley está acotado por la integral de
$$
             2 D(3)\min(1,\operatorname{osc}_{2h}P),
$$
donde el módulo es el máximo de las dos oscilaciones sobre parejas de puntos a distancia $\le2h$ en $[0,3]$. Esto vale también para la suma discreta pues respetamos sus nodos. Bajo $\mu_l^*$ el costo en medida de $\operatorname{osc}_{2h}P>h^{1/4}/2$ es $\le C_{A,p} h^p$ para cada $p>0$. En la representación por el exponencial del §2 se integra en la altura inicial sobre un intervalo de largo a lo sumo el máximo con deriva en $[0,3]$. Los incrementos del aumento se acotan por las oscilaciones de $W+l\,\mathrm{id}$ en cada intervalo. Se usa reflexión, unión sobre $O(1/h)$ celdas y Cauchy–Schwarz para el factor de longitud. Para $\mu_n$ al umbral $h^{1/4}$ basta sumar $C_A h^{-1/4}\Lambda_n^{-e_0}$ por un corte Lipschitz del módulo. Por las cotas de segundo momento el error total en las dos leyes es $\le C_A h^{1/4}$.

En la suma gruesa truncamos los pesos a $[0,h^{-1}]$. El costo en cada ley es $\le \int D(3)\mathbf1_{\{D(3)>h^{-1}\}}\le C_A h$. La suma truncada tiene norma acotada Lipschitz $\le C h^{-2}$ en el espacio de parejas, ya que cada $\theta_t$ tiene norma a lo sumo dos y la diferencia de incrementos tiene norma a lo sumo cuatro. Comparando por §2 se obtiene (Unidad) en $[-1,1]$.

Para $b$ arbitrario aplicamos este resultado con $n'=k n$, $k\ge\max(1,b)$ entero fijo. Se multiplican los perfiles por $\sqrt k$ y se usa el argumento $u/k$. El parámetro $\sqrt k\,l$ corresponde exactamente por escala browniana a $l$ tras este cambio. Las unidades de la ley $\mathbb P^{\rm u}$ no dependen del tamaño usado en el perfil. Esto da la afirmación.

