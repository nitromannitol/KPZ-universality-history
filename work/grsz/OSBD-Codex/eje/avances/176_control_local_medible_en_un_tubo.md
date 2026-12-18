# Un evento local medible en un tubo de radio variable

**13 de diciembre de 2026.** Preparamos el estudio de la distancia entre la condición suficiente de [171] y la obstrucción de [175]. Para combinar desviaciones sobre bandas disjuntas necesitamos eventos medibles únicamente en la parte de los relojes que se somete a prueba. Una cota sobre una trayectoria elegida mirando todos los relojes no da por sí sola esa propiedad.

## 1. Estimación en una banda

Fijemos $\nu\ge1$, $0<\varepsilon<1$ y $C_0<\infty$. Sean $m,\lambda$ grandes con $m\le\lambda^\nu$, $w=2\lambda m^{2/3}$, $s_m=\sqrt\lambda\,m^{1/3}$. En las filas $1,\ldots,m$ de Poisson tomamos las visitas completas de [44, §2] desde el tiempo $w x$ hasta $m\lambda+w y$. Se puede trasladar toda la construcción por un origen determinista. Para cada cadena admisible $\gamma$ definimos
$$
     Z(\gamma)=\frac{\#\gamma-mg(\lambda)
                         -b_\lambda w(y-x)}{s_m},\qquad
     R(\gamma)=\max_{(t,r)\in\gamma}|t-r\lambda|/w.
$$
Aquí $(t,r)$ recorre las marcas, $b_\lambda$ es un apoyo determinista y $Z^a(x,y)$ es el máximo de $Z$ bajo $R(\gamma)\le a$, con $-\infty$ en inviabilidad.

Pongamos $H_0=32$. Para $1\le u\le C_0\log^{2/3}(2+m)$ sea $\mathcal G(u)$ el evento de que para todos $|x|,|y|\le\sqrt u$ se cumplen
$$
             |Z^{H_0\sqrt u}(x,y)+(y-x)^2|\le\varepsilon u,       \tag{1}
$$
$$
          H_0\sqrt u/2<R(\gamma)\le H_0\sqrt u
                      \quad\Longrightarrow\quad
                   Z(\gamma)\le-(y-x)^2-u                         \tag{2}
$$
para toda cadena admisible. Entonces
$$
           \Pr(\mathcal G(u)^c)\le C\exp(-c u^{3/2})               \tag{3}
$$
con constantes positivas según los parámetros fijos. El evento está en la sigma álgebra completada de las restricciones a
$$
          1\le r\le m,\qquad |t-r\lambda|\le H_0 w\sqrt u .
$$
En efecto (1)–(2) usan exclusivamente las marcas de esa región determinista. En las listas finitas de marcas una violación es una proyección boreliana con parámetros $x,y$ y un número finito de desigualdades una vez fijadas las longitudes de las listas. Por tanto se puede trabajar en la completación. Se conserva la independencia para regiones disjuntas.

## 2. Probabilidad de una cota uniforme

Usaremos el acoplamiento de [87, (1)] con $K=m$, $\ell=\lambda$. Consideramos primero el campo sin restricción $\mathcal H$ de visitas de [58, (1)], en todas las puntas con
$$
    -1\le s<t\le2,\quad t-s\ge1,\qquad
                |x'|,|y'|\le (H_0+2)\sqrt u .
$$
En ese dominio se cumple
$$
      \left|\mathcal H(x',s;y',t)
                          +\frac{(y'-x')^2}{t-s}\right|
                                     \le\varepsilon u             \tag{4}
$$
salvo probabilidad $C\exp(-c u^{3/2})$.

Para verlo, la comparación de [87] cuesta menos de $\varepsilon u/2$ para $m$ grande, con fallo $O(m^{-\delta})$ para un $\delta>0$. Por el tope de $u$ ese fallo cabe en (3) reduciendo $c$. Para el paisaje usamos $J=\mathcal L+(y'-x')^2/(t-s)$. Con probabilidad de fallo $O(\exp(-c' u^{3/2}))$ la variable $M$ de [87, §6] es a lo sumo $u$. Aproximamos cada argumento por su redondeo diádico de paso $\delta_0\asymp u^{-6}$ y tomamos el radio diádico $b$ de esa sección entre $C\sqrt u$ y $2C\sqrt u$, con $C$ suficientemente grande. Para $u$ grande, $b\delta_0^{1/3}\le 1/8$. Por [87, (13)] el error uniforme para $J$ es
$$
              O(u\delta_0^{1/3}\log^{2/3}(2+u))=o(u).
$$
Hay sólo un número polinómico en $u$ de puntos redondeados, con separaciones temporales entre $1/2$ y $4$. En cada uno, $|J|$ tiene cola $\le C'e^{-c' v^{3/2}}$ a nivel $v\ge1$ por el comienzo de [87, §6]. La unión a nivel $\varepsilon u/4$ es a lo sumo $C''e^{-c''u^{3/2}}$. Ampliando la constante para $u$ acotado se obtiene la cota de fallo para (4). El redondeo se hizo únicamente en el paisaje.

## 3. Salida por la frontera

Trabajamos en (4). Ante una cadena con $R(\gamma)>16\sqrt u$ elegimos cualesquiera cortes admisibles y el recorrido continuo de [164, §2] que pasa por las marcas. En un punto de primera igualdad con la frontera
$$
                      |t_*-r_*\lambda|=16 w\sqrt u
$$
separamos las marcas hasta el corte de las posteriores asignando una posible marca en el corte una sola vez. El prefijo usa $(0,p_-]$, el sufijo $(p_+,m]$ con $|p_\pm-r_*|\le1$ y $p_--p_+\in\{0,1\}$, incluso si una parte es vacía. Para un corte entre filas se separan las bandas. Dentro de una fila ésta puede contribuir a ambas partes, o sólo a una. Las nuevas posiciones espaciales $X_\pm=(t_*-p_\pm\lambda)/w$ cumplen $15\sqrt u\le|X_\pm|\le17\sqrt u$.

Añadimos primero un óptimo de las filas $(-m,0]$ en las posiciones $x,x$ y al final otro de las filas $(m,2m]$ en las posiciones $y,y$. Los dos valores normalizados son al menos $-\varepsilon u$ por (4). Los prefijos y sufijos extendidos caben en las cajas de (4), de duraciones reescaladas entre uno y dos y posiciones $(x,X_-)$ y $(X_+,y)$ respectivamente. Sumando y usando [57, (2)] como en [164, (5)] resulta
$$
    Z(\gamma)\le
         -\tfrac12(X_--x)^2-\tfrac12(X_+-y)^2
               +4\varepsilon u+ |c_\lambda|/s_m
                 \le -190u
$$
para $m$ grande. El término con $c_\lambda$ absorbe la fila que puede figurar dos veces. Por (4) el óptimo sin restringir entre las puntas originales tiene valor al menos $-5u$. Por tanto todo óptimo está dentro del tubo de (1) y la misma cota da (2). Como (4) implica (1)–(2), se prueba (3) en la ley de los relojes de la región de §1. Ni los enlaces exteriores ni el paisaje forman parte del evento local.

## 4. Lectura simultánea en radios diádicos

Sean $1\le u_0\le u_1\le C_0\log^{2/3}(2+m)$ con $u_1/u_0$ potencia de dos y consideremos todos los niveles $u=2^l u_0$ hasta $u_1$. Sea
$$
       P=\max(\{u_0\}\cup\{u:\mathcal G(u)\text{ falla}\}).
$$
Supongamos $\mathcal G(u_1)$ y $|x|,|y|\le\sqrt{u_1}$. El menor nivel $u$ que es al menos $\max(x^2,y^2)$ y estrictamente mayor que todos los niveles fallidos satisface $u\le2(P+x^2+y^2)$. Hay una cadena con $R\le H_0\sqrt u$ y
$$
             Z(\gamma)\ge -(y-x)^2-2\varepsilon(P+x^2+y^2).      \tag{5}
$$
Para cualquier cadena con $R\le H_0\sqrt{u_1}$ se tiene
$$
             Z(\gamma)\le -(y-x)^2+2\varepsilon(P+x^2+y^2).      \tag{6}
$$
La primera afirmación y el caso $R\le H_0\sqrt u$ de la segunda son (1). Para el resto tomamos el primer nivel $v>u$ que cubre las marcas. Entonces $R>H_0\sqrt{v/2}$ y se aplica (2) a ese nivel. No se infiere de un acierto local ninguna cota para una cadena que no entre en el mayor tubo.
