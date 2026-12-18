# Aristas de déficit moderado sin término de horizonte

**14 de diciembre de 2026. Objetivo B.** Retiramos el término de horizonte de [257] y permitimos destinos a épocas cualesquiera. En esta nota el control de la masa es relativo al supremo de todos los déficits. Se requiere todavía una estimación para los déficits altos.

## 1. Candidatos a tiempos distintos

Tomemos $M=c^{-1/2}$, $\rho=r(c)$ y el equilibrio ordinario. Fijemos dos destinos, con épocas no negativas cuya mínima es cero, en cualquier orden de tiempos y filas. Denotemos los premios hacia ellos desde $(p,u)$ por $P_p,Q_p$ y las alturas finales por $F,G$. Para $N>0$ finito y $-N<u<0$ usamos (1) de [272] con $j=i+1$ y
$$
 \begin{aligned}
       J_i&=\{P_i,Q_j>-\infty,\quad P_i+Q_j>P_j+Q_i\},\\
       b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad e_i=(P_j-P_i)^+.
 \end{aligned}
$$
Se incluyen los valores infinitos de precios cruzados inexistentes con el convenio de [255]. La masa de los $J_i$ es finita pues para el destino de época cero la longitud del cono de orígenes tiene media $1-u$. Sea $C_i(z)$ el evento de $J_i,e_i\le z,d_i\le z$ de (1) de [272], y sean $w,A$ los de esa nota.

Para cualquier $\eta>0$ fijo hay $C_\eta,M_\eta<\infty$ tales que si $M\ge M_\eta$,
$$
         \boxed{\displaystyle
         \sup_{0\le z\le M^{1/20}}\frac{\mu_z(1)}{w(z)}
                                    \le C_\eta+\eta A .}            \tag{1}
$$
Los umbrales se toman enteros. No hay restricción sobre $N$ ni sobre los dos destinos.

## 2. La comparación de máximos con tiempos distintos

Usamos (Cruce-único) de `../avances/auditoria_kpz/prueba/15_aristas.md`, 83f93389ec01586b, líneas 21–39, leídas el 14 de diciembre. El [dictamen correspondiente](../../avances/auditoria_kpz/lecturas/arista_nueva.md), 860f8c6e090241d2, §§ sobre cruces y conteo, revisa la versión previa 6c15b6af4a1193a4. El cambio posterior en la inclusión por asociación no interviene. Damos el argumento.

Fijados el corte y un entero $l$, las clases de [256, §2] son $Q_p\le P_p+l$ y $Q_p>P_p+l$ sobre la lista con algún acceso. A lo sumo una arista puede pasar de la primera clase a la segunda en ese orden espacial. En efecto, si $F$ se lee antes o al mismo tiempo que $G$, llamemos $x$ a su fila, $H(k,y)$ al premio hasta esa época y $C_y$ al posterior desde $y$ hacia $G$, que a tiempos iguales se concentra en el propio destino. Entre las filas con acceso a $x$ pertenecer a la segunda clase equivale a tener algún $y$ tal que
$$
                       H(k,y)+C_y>H(k,x)+l .
$$
Para $y\le x$ la condición por $y$ es inicial en esa lista. Si $k'<k$ accede a $x$, se cruzan sus caminos hacia $x$ con los de $k$ hacia $y$ y la diferencia de premios hacia $y$ frente a $x$ en $k'$ es al menos la de $k$, incluido el acceso. Para $y\ge x$ el segmento es final. El acceso a $x$ forma un intervalo y los demás viables pertenecen a la segunda clase. Así la primera es un intervalo. Si $G$ es anterior intercambiamos los dos destinos y cambiamos $l$ por $-l-1$, usando integralidad. Ahora la segunda clase es un intervalo. En ambos casos hay a lo sumo un cambio en el sentido indicado.

Los máximos laterales siguen siendo no decrecientes hasta la primera época terminal por empalme con el mismo destino en [256, §2]. Por tanto [256, (1)] continúa válido. En efecto la elección del nivel en [256, (2)] sólo exige $P_j-P_i\le z$, $Q_i-Q_j\le z$ e integralidad en $J_i$. Los premios son los posteriores a $u$. La contracción, el control al añadir las marcas admisibles, las dos comparaciones de altura y la multiplicidad inversa en [256, §§3–4] se desarrollan antes de $u$ o se comparan con estos premios fijos. El crecimiento de algún máximo usa las dos clases disjuntas, no la monotonía en la fila. El único uso de ésta en el conteo queda sustituido por el resultado anterior. La lista de valores posibles para $l$ conserva longitud $\le8(z+1)+1$ por $G-F$ en cada ambiente final anclado antes de la losa. En particular se mantiene el costo $CS(z+1)^2$ de [256, (5)].

## 3. Final de la iteración con semillas

Sea $r$ entero suficientemente grande, $r\le M^{1/10}$, $S=r^{200}$ y $\epsilon=1/r$ como en [257]. Probamos que para todo $q>0$ fijo
$$
      \mu_z({\bf1}_{V_i(S,\epsilon)^c})\le C_q r^{-q} w(z) A .       \tag{2}
$$
En el intervalo de desplazamientos enteros $S/r^4\le D_0\le4S$ queremos excluir $h_i-h_{i-D_0}<r^3 D_0$ en la entrada a $u-S$. Usamos las semillas deterministas de [257, §3] a distancias $D_{k+1}=\lceil D_k^{6/5}\rceil$ con $b_k=4^{k+1}r^3$. Esta vez paramos en el primer $J$ con $D_J\ge M^{24}$. Como $D_0\le4M^{20}$, se tiene $D_J\le 2M^{144/5}$, $J=O(1+\log\log M)$, $b_J\le M^{1/2}$ y $b_k\le D_k^{1/40}$ por las mismas desigualdades de esa nota.

Por el cruce de [257] el suceso a excluir implica un fallo [257, (6)] o, en el último intervalo de longitud $D_J$ con sus dos filas fijadas dado $i$, que la altura derecha menos la izquierda es $<b_J D_J/2$. En el primer caso los ensayos del nivel $k<J$ se realizan con relojes de duración $\le C D_k^2$ desde $u$, con probabilidad de fallo $\le C\exp(-d D_k^{1/20})$ dados el futuro y la historia anterior. Por [272, (2)] su suma cuesta
$$
       C A w(z)\sum_{k<J}
              \exp[C\log^{100}(2+D_k)-d D_k^{1/20}/2]
               \le C A w(z) e^{-d' D_0^{1/20}}.
$$
En el caso terminal aplicamos [272, (4)] con $s=n=D_J$, antigüedad $S$ y $b_0=102$. El desvío de la media ha de ser al menos $M D_J/2$ pues $-\rho\sim M$. Para $M$ grande,
$$
   M^2\sqrt{D_J}(\log D_J)^{C_2}=o(MD_J),\qquad
   C\log^{100}(2+S)-(\log D_J)^{102}\le-(\log M)^{101}.
$$
La contribución se acota por $C A w(z)e^{-(\log M)^{101}}$. Podemos sumar los dos costos sobre las $\le4S$ distancias iniciales pagando $\le C_q A w(z) r^{-q}$, pues $D_0\ge r^{196}$ y $S\le M^{20}$. En ningún punto se ha pagado por el número de aristas en el horizonte.

Por [257, §4] los conteos restantes son ensayos en la losa de duración $S$ de probabilidad de fallo $\le C e^{-d r^{1/2}}$. Aplicando de nuevo [272, (2)] se obtiene $C A w(z)\exp(C\log^{100}(2+S)-d r^{1/2}/2)$, que cabe en el mismo resto. El argumento determinista sobre la longitud y los tiempos admisibles de [257, §4] prueba (2).

## 4. Absorción parcial

Sea $r=r_0(1+z)$ con $r_0$ entero grande a fijar y $0\le z\le M^{1/20}$, de modo que $r\le M^{1/10}$ para $M$ grande. Tomamos $K=r$ en [256, (1)]. El costo del cono reciente de más de $K$ marcas es $\le C A w(z)e^{-d r}$ por [272, (2)] a duración uno y la cuenta de [255, §3]. Por §2 y (2) con $q=1$,
$$
              \mu_z(1)\le C r^{203}+C A w(z)(e^{-d r}+r^{-1}).
$$
En efecto para $m=4(z+1)$ el factor de [256, (1)] elevado a $m$ se acota por $\exp(Cm/r+Cm(m+1)/S)\le C$. Tras dividir por $w(z)$ el primer término es $\le C r_0^{203}$. Elegir $r_0$ grande según $\eta$ da (1). $\square$
