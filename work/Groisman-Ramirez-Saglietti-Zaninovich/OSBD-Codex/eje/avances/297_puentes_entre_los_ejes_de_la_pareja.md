# Puentes entre los ejes de la pareja

**14 de diciembre de 2026. Objetivo A.** En la ley de [294, §2] **antes** de multiplicar por $H_q$ calculamos los núcleos que comunican las dos caras. Las tasas son $\mu,\mu,1,1$ en las letras $P,E,N,N'$, con $\mu=1+x$, $0\le x\le1$, $q=\mu^{-1}$. En particular incluimos $x=0$.

## 1. Supervivencia e inversión

En las coordenadas $(i,j,y)$ ponemos
$$
        A_m=(0,0,m),\qquad B_m=(m,0,0),\qquad m\ge0.
$$
La segunda coordenada aumenta con $P$, disminuye con $N$ y con los $E$ a $i=0$. La primera aumenta con $N$ y disminuye con $E$ si es positiva. La tercera aumenta con $N'$ y disminuye con $P$ si es positiva. Para $t\ge0$ sea $K_{UV}(m,n;t)$ la probabilidad de pasar de $U_m$ a $V_n$ en tiempo $t$ sobreviviendo con $j\ge0$, donde $U,V$ son $A$ o $B$. No distinguimos copias del origen salvo para indicar la dirección del cálculo. Las mismas probabilidades rigen si se trasladan las alturas inicial y final y la barrera por una misma constante.

Con $\bar A=B$, $\bar B=A$,
$$
      q^m K_{UV}(m,n;t)=q^n K_{\bar V\bar U}(n,m;t).
                                                               \tag{1}
$$
En efecto se invierte el orden del tiempo intercambiando $i,y$. Las transiciones de $P$ con y sin etiqueta se invierten en $N$ y en $E$ a $i=0$, respectivamente. Las de $E$ a $i>0$ se invierten en $N'$ y recíprocamente. El cociente de tasas directa e inversa es $q^{\Delta(i+y)}$. La condición de supervivencia se conserva y la tasa total se mantiene, aun contando la posibilidad de muerte. Esto da (1) también trayectoria por trayectoria en la densidad de los tiempos ordenados.

Sea $p_s(l)=e^{-s}s^l/l!$. Al sumar la última cola,
$$
    \sum_{n\ge0}K_{AA}(m,n;t)=p_t^\mu,\qquad
               \int_0^\infty p_t^\mu\,dt=G_\mu                  \tag{2}
$$
de [03, §2], pues $i=j=0$ al final y las tres letras iniciales no usan $y$.

## 2. De la primera cara a la segunda

Para $c\ge v\ge u\ge0$ enteros definamos
$$
 R(c,u,v)=\frac{(u+2)(u+1)(v+3)(v+2)(v-u+1)}
                      {(c+1)^2(c+2)^2(c+3)(c-u+1)} .
$$
Entonces
$$
 \boxed{\begin{aligned}
 K_{AB}(m,n;t)={}&q^n\sum_{c\ge v\ge u\ge0}
 p_{\mu t}(c)^2p_t(c-u)p_t(c-v)R(c,u,v)\\
 &\hspace{12mm}\cdot\sum_{g=u}^v {\bf1}_{\{n\le g,\ m\le u+v-g\}} .
 \end{aligned}}                                                 \tag{3}
$$

Escribimos $L_{X_1,\ldots,X_r}$ para el largo máximo débilmente creciente en el alfabeto indicado. El argumento temporal de estos procesos limita la palabra a un prefijo. Con $i(0)=0$ tenemos $T=L_{E,N}$, $i=T-E$ y $j=P-T$. Se ve por la recursión de inserción o el supremo de [03, §1]. Sea $c=P(t)$. La supervivencia equivale a $L_{E,N,P}(t)=c$, descomponiendo la subsecuencia según el corte previo al último bloque. La igualdad $j(t)=0$ da $T(t)=c$, y $i(t)=n$ equivale ahora a $E(t)=c-n$.

Por reflexión de la cola $y$, su valor final es el máximo entre $m+N'(t)-c$ y los excesos de $N'$ sobre $P$ en sufijos, incluido el vacío. Por tanto $y(t)=0$ exige $m+N'(t)\le c$. Manteniendo $T(t)=c$ como condición aparte, las demás restricciones sobre los sufijos y la supervivencia equivalen a
$$
                         L_{E,N,P,N'}(t)=c .
$$
Para verlo, en cada corte $s\le t$ se tiene $P(s)\le L_{E,N,P}(s)\le P(s)$ por supervivencia. Basta descomponer según el sufijo de $N'$. La igualdad a cuatro letras implica a su vez la supervivencia, pues sin $N'$ ya se consigue al menos $c$.

Aplicamos [69, §2]. Las formas de los tres primeros niveles son
$$
              (c-n),\qquad (c,w),\qquad(c,c,w),
$$
con $w\le c-n$. En efecto al pasar de dos a tres letras se agregan $c$ casillas, con las longitudes segunda y tercera a lo sumo $c,w$ por entrelazamiento. El cuarto nivel debe ser $(c,c,z,l)$ con $c\ge z\ge w\ge l\ge0$. Se tienen $N(t)=w+n$ y $N'(t)=z+l-w$. Recíprocamente, con $m\le c-z-l+w$ cada una de estas cadenas de particiones da un único tableau de inserción admisible. Poniendo $u=c-z,v=c-l,g=c-w$ obtenemos las restricciones de (3).

Para longitud total $h$ cada palabra tiene masa $e^{-(2\mu+2)t}t^h\mu^{2c-n}/h!$. El determinante de [69, §2] da el número de tableaux estándar de la última forma. Al dividirlo por el multinomial de $(c,c,z,l)$ queda $R(c,u,v)$. Esto prueba (3), incluido el factor $q^n$.

## 3. De la segunda cara a la primera

Para $m\ge0,c\ge w\ge0$ enteros sea
$$
 S(m,c,w)=\frac{(m+1)(m+c-w+2)(c-w+1)}
                   {(c+m+1)(c+m+2)(c+1)} .
$$
Se tiene
$$
 \boxed{\displaystyle
 \sum_{n\ge0}K_{BA}(m,n;t)=
          \sum_{c\ge w\ge0}p_{\mu t}(c+m)p_{\mu t}(c)p_t(w)S(m,c,w) .}
                                                                 \tag{4}
$$
Ahora se olvida $N'$. Por reflexión desde $i(0)=m$ el número de saltos que restan a $j$ es
$$
              \max\{N,L_{E,N}-m\}.
$$
En efecto a $N$ se añaden los $E$ que exceden el capital inicial más las llegadas anteriores, es decir el máximo positivo de $E-N-m$ hasta cada instante. Para terminar en $i=j=0$ se requiere $E(t)=m+P(t)$ por la evolución de la suma. Tomando $c=P(t)$, $w=N(t)$, la supervivencia equivale a
$$
            L_{N,P}(t)=c,\qquad L_{E,N,P}(t)=c+m .
$$
Las cotas inferiores se siguen de las longitudes de una sola letra. Con esas condiciones el estado final de $(i,j)$ es en efecto $(0,0)$ por la suma nula.

Invirtiendo simultáneamente tiempo y alfabeto usamos las dos primeras letras y el total en el orden $P,N,E$. Las formas son
$$
                  (c),\qquad(c,w),\qquad(c+m,c,w)
$$
por entrelazamiento y tamaño, con $0\le w\le c$. Esto fija el tableau de inserción y da todas las palabras admisibles. El número de tableaux estándar dividido por el multinomial de la última forma es $S(m,c,w)$, lo que da (4). Ambos cocientes $R,S$ están en $[0,1]$ por el conteo de trayectorias ordenadas de [69, §2]. $\square$

## 4. Verificación finita

El programa `comprobar_puentes_pareja.py` propaga multiplicidades por las reglas del §1. Verifica (3) hasta longitud 16 a $m,n$ y totales de letras fijos, con 1649 celdas positivas y 55 348 289 palabras contadas con multiplicidad de estado inicial. Para (4), en tres letras, da 204 celdas y 1 344 379 palabras. Todo $m$ que contribuye está cubierto pues requiere al menos $m$ servicios. La identidad general se basa en §§2–3.
