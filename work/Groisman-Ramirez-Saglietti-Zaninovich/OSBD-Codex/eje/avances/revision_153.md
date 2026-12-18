# Revisión independiente de [153] · Comparación por radios

**Dictamen favorable para (1), incluidos los dos signos.** Revisé [153](153_comparacion_de_las_palabras_por_radios.md), SHA-256 9ae6d3bf730c9d3006b6c6b4296859c25dc247539c0a1f7603238c32f034d865. Reconstruí los empalmes y el cambio de ley usando [07, (MC3)] en la versión integrada, [141, (2)] y [144]–[147]. No encontré un fallo que obligue a cambiar la tasa. En §4 preciso el alcance de la cita [147, (7)] al aumentar $b$.

## 1. Tiempos próximos en la ley original

Trabajamos con raíz determinista, relojes de Poisson independientes de tasa uno y las dos filas interiores $i,j=i+1$. Se incluye la inviabilidad de la raíz en la excepción con costo de cualquier potencia para las medias, por la cota $M e^{-\lambda}$ y los momentos del total. En viabilidad usamos $x,y,z,G,X,Y,u,v$ de [145]. Para $Z_i<0$ se tiene $x>z,\ y>z$ y $Z_i=G+z-x-y$. Así $X,Y$ optimizan las exigencias individuales incluso si se permitía usar la otra fila. El prefijo de $Y$ antes de $u$ pesa $A(u-)$ y el sufijo de $X$ desde $v$, incluida esa marca, pesa $C(v-)$ por sustitución. Cuando existen ambas llegadas son distintas casi seguramente por sus etiquetas.

En el evento regular la cota de costo $G-z\le K$ hace aplicable [08, (2)] a estos óptimos. En la cara derecha de $n=M-j\asymp M$ filas las duraciones hasta los cortes $u-,v-$, leídas desde el extremo derecho, caen en $n\lambda+[-K w_n,K w_n]$. Basta usar el corte después de $i$ justo antes de $u$ y después de $j$ justo antes de $v$. La diferencia de una fila en la primera duración se absorbe en el corredor. Todos los tiempos intermedios también están en él. Para $h=|v-u|\le L_0\le\lambda$, (MC3) permite en cualquier subintervalo de longitud $d\le h$ reemplazar la caída de $C$ por $(1+1/D)d$ con error $\le K(1+\sqrt d)$. Las cuentas individuales tienen la misma cota con centro $d$. Ambas estimaciones son simultáneas y admiten los lados indicados, incluso para $d<1$ o un extremo elegido en un salto.

Para $u<v$ escribamos $\Delta=L^\circ-A(u-)-C(v-)\ge C(u-)-C(v-)$. Si $k_X>p$ el empalme en $u$ conserva al menos una marca de $i$, y da $z\ge x+y-p+\Delta$. Si $k_Y>q$ el empalme en $v$ evita la llegada de $X$ a filas mayores que $j$ y deja una marca de $j$ posterior a $v$, dando $z\ge x+y-q+\Delta$. Así se obtienen respectivamente $x<p-\Delta,\ y<q-\Delta$, con los signos escritos.

Como control adicional, en el primer caso $p=0$ contradiría $Z_i<0$ pues $\Delta\ge0$. Si $p>0$ se pueden poner las $p$ marcas entre el prefijo $A(u-)$ y el sufijo $C(v-)$, de modo que $x\ge p-\Delta$. En el segundo caso $q\ge1$, incluida la llegada de $Y$ en $u$, y lo mismo da $y\ge q-\Delta$. Por ello para signo negativo y $u<v$ necesariamente quedan los casos $k_X=p,\ k_Y=q$.

En éstos se aplica $L^\circ\ge A(u'-)+C(u'-)$ en la primera marca de $X$ de fila $i$, y $L^\circ\ge A(u-)+C(u-)$ en la primera de $Y$ de fila $j$. Con $v'$ la última de $Y$ en $j$,
$$
 x\le N_i[u',v)-C(u'-)+C(v-),\qquad
 y\le N_j[u,v']-C(u-)+C(v').
$$
En cada expresión se resta la deriva sobre su propia longitud. Para $v'=u$ la cuenta incluye una marca y la constante del módulo basta.

Si $v<u$, el prefijo de $X$ anterior a $v$ acaba en $i$ y el sufijo de $Y$ desde $u$ empieza en $j$. Las marcas de $i$ en $(v,u)$ están disponibles todas, con lo cual
$$
 z\ge x+y+L^\circ-A(u-)-C(v-)+N_i(v,u).
$$
Como $z<\min(x,y)$, se obtiene la cota para el **máximo** de $x,y$ de [153]. La deriva sobrante $h/D\le\sqrt h$. Queda probado (2) en los dos órdenes.

## 2. Censura y ventana

En la regularidad $z\ge-K>-b$. Así el piso en los tres máximos deja intactos los máximos con exigencias y el libre. Para $Z_i=0$ el indicador no cambia nada y para $Z_i>0$ se tiene $G=0$. En el signo negativo [141, (2)] con exigencias previas vacías paga, incluyendo llegadas ausentes, a lo sumo
$$
 C_{\epsilon'}\lambda^{-2+\epsilon'}L_0^{-1/2}
       = C_{\epsilon'}\lambda^{-2-1/18+\eta+\epsilon'} .
$$
En el resto $K(1+\sqrt{L_0})<\lambda^{1/18}$ eventualmente para todo $\eta>0$ fijo. Se eligen $\eta,\epsilon'$ antes del límite.

En la raíz $N=\lceil\lambda^{120}\rceil$ el recorte de los cuatro problemas de [145] conserva también los máximos con piso por conmutación con el máximo. Con $U=\lambda^{20}, V=\lambda^{40}$ los tres errores allí usados, antes de pagar el tope, tienen órdenes $KD/\sqrt U,\ K\sqrt V/s_{N-2},\ K\sqrt{U/V}$. Las potencias son $-9.5,-20.5,-10$. Incluso multiplicados por $8b$ son $O(\lambda^{-8})$. El condicionamiento de la caída privada se hace en la ley de las dos caras tras borrar las filas. El indicador $G\le b$ queda dentro del funcional. Esto verifica (3) sin utilizar el resto menos preciso de [142].

## 3. Densidades y retornos

Para $l=b,b+1$ en el pasado y futuro respectivamente, denote $X_l(r)$ el estado de [146]. En cada lado la densidad de la ley transformada de tasa exterior $\mu$ respecto de la crítica en los prefijos vivos es
$$
 e^{-2(\mu-1)r}\mu^{P(r)+Q(r)}
 \frac{H_q(X_l(r))}{H_1(X_l(r))}
 \frac{H_1[l]}{H_q[l]} .
$$
El soporte vivo es común. Se multiplican las dos densidades. El orden exterior queda en $F_b$. Para $r_0=(b+1)^2\le r\le W=\lambda^{1-\alpha}$ tenemos $l\le\sqrt r$ y $(\mu-1)r\le\sqrt r$. Las colas de Poisson de $P,Q$ fuera de $r\pm K\sqrt r$ se conservan con fallo de potencia arbitraria bajo ambas transformadas por el peso de grado a lo sumo tres y Cauchy–Schwarz. Bastan los radios deterministas del telescopado. Así $c=l+P-Q\le K\sqrt r$, y el cociente armónico terminal está entre $q^c$ y uno. El logaritmo de la parte libre es
$$
 (P+Q-2r)\log\mu+2r\{\log\mu-(\mu-1)\}.
$$
Estas cotas dan (4), pues $K\sqrt{W/\lambda}=o(1)$ para $\alpha>0$ fijo.

Un cambio de $F_b$ entre $r$ y $r'$ exige un retorno de alguna coordenada primera al nivel $\le3b+2$ desde $r$. De otro modo toda palabra con alguna marca nueva queda por debajo de $-b$, incluso sumando la otra mitad, y tampoco puede fallar por primera vez el orden exterior. Por [146, (3)] la probabilidad cuesta $O(b/\sqrt r)$ y el cambio medio $O(b^2/\sqrt r)$. Este razonamiento cubre el cambio del indicador de censura. La condición de deriva se exige sólo al comienzo del ensayo, por lo cual sirve desde $W$ hasta $U$ aunque $U>\lambda$.

Para el incremento medible en el radio mayor $r'$, la parte excepcional del cambio de ley cuesta a lo sumo $8b$ por la suma de las dos probabilidades excepcionales. En la parte buena se multiplica $K\sqrt{r'/\lambda}$ por el cambio medio **en la ley crítica**. No se usa independencia entre el retorno y la densidad. Cada etapa cuesta $K b^2/\sqrt\lambda$, incluido el primer radio por el tope. Hay $O(\log\lambda)$ etapas. Los dos extremos restantes cuestan $O(b^2/\sqrt W)$ por [147, (5)], usando estabilización para el infinito crítico.

## 4. Normalización, uniformidad y signos

[147, (7)] estaba dentro del rango de niveles de [147, (6)]. Aquí se reutiliza su prueba, aplicable por [146, (5)] a ambos niveles $l\le D$. La supervivencia necesaria de [147, §2] permite restringir cada medida. Las masas restringidas valen a lo sumo uno y $1+C\lambda^{-8}$ en las dos versiones, de modo que la comparación por productos cuesta $O(b\lambda^{-8})$. El factor $\lambda^2(1-q)^4 H_q[b]H_q[b+1]$ es $O(b^6)$, con error relativo $O(b/\sqrt\lambda)$ frente al crítico. Por tanto el error en (5) queda acotado por
$$
 K b^8\lambda^{-(1-\alpha)/2}+C b^8/\sqrt\lambda+C b\lambda^{-6}.
$$
La primera potencia es $-1/18+\alpha/2$. Elegir $\alpha$ suficientemente pequeño y absorber los polilogaritmos verifica (5).

Con $\lambda=B^{18}$, (3) y (5) comparan cada $J_b$, $B\le b\le2B$, con la misma media normalizada. Para pérdida final $\epsilon$ en $B$ se toma pérdida en $\lambda$ menor que $\epsilon/18$. Las diferencias diádicas son sumables tomando además la pérdida final menor que uno. Volver a $b=\lceil\lambda^{1/18}\rceil$ da la tasa de la raíz alta. En [144] se puede usar un grado común mayor que $\max(P,120)$. Con $r=\lceil\lambda^{9/8}\rceil$, $r^{-1/3}=O(\lambda^{-3/8})$ y $(r/(M\wedge N))^{1/3}=O(\lambda^{-83/600})$. Basta para todas las posiciones deterministas de márgenes proporcionales.

Para cada parte se repite el argumento con el funcional correspondiente. La localización controla el módulo de la diferencia, la variación total usa el mismo tope, los incrementos de cada parte son dominados por el incremento en módulo y [144] transfiere la regla local de cada signo como en [147, §4]. Las cotas recaen sobre las medias de las partes, no requieren deducirlas por separación de la media con signo.
