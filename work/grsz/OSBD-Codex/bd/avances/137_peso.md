# 137 · Compartir la mejor travesía y aumentar el peso del contacto

15 de diciembre de 2026, versión 1. Regla clásica bilateral a tasa uno en la recta, entrada afín de edad arbitraria o equilibrio minimizante. Las constantes son locales uniformes en el precio interior, incluido el cero. Ley ordinaria de los relojes con los mismos procesos en los retornos. Usamos 001 v2 §§1–3, 007 v2 §§1–3, 085 v1 §§1–6 y 086 v1 §§7–12. Para la asociación basta la prueba por particiones de 089 v1 §5. No usamos 088 ni la curvatura. En la reconstrucción independiente se puede partir de los capítulos 06 y 10–12. El capítulo 13 §1 propone elegir el recorte según el nivel de desviación. Aquí aumentamos además el peso admisible. El interés es obtener una estimación próxima a Bernstein antes de conocer la geometría de 088. La cota final de 129 es mejor y usa 109 y 124 en su prueba.

## 1. El cambio de peso

Sea $C_*\ge \mathrm e^{201}$ fijo y escribamos $\ell_*(x)=\log^{100}(C_*+x)$, $\phi(x)=x/\ell_*(x)$, $w(x)=e^{\phi(x)}$ en $x\ge0$. Para dos destinos de tiempo común sin premios, los de 085 §4, valen (575), (581) y (582), también con el déficit trasladado $D'_k$ en vez de $D_k$, para pesos acotados $\Omega\ge1$ que satisfacen
$$
                  \Omega(x+y)\le\Omega(x)\exp(\epsilon\phi(|y|)).
 \tag{999}
$$
El número $\epsilon>0$ es fijo suficientemente pequeño según el compacto. Tomamos el peso futuro $\Omega(Q_{k+1}-P_k+rn)$ y normalizador $\sup_{0\le t\le T_0}\mathbb E\Omega(X_n(t))$ donde $X_n(t)=h_n(t)-h_0(t)+rn$ para la recta. La medida integra por cortes en $[0,T]$, $T\le T_0$ arbitrario. Sólo afirmamos el caso de integración temporal continua en este enunciado.

El problema con el aumento es el factor de coste $e^{C\sqrt B}$ en (598). Sustituir la raíz por $\epsilon\phi(C B)$ agotaría la ganancia porque $B\asymp h^{11/10}$ frente al presupuesto $\phi(h)$. Vamos a obtener (597) con $C h$ en lugar de $C B$. La mejora usará que la mejor pieza nueva de cualquiera de los dos destinos puede aprovecharse para los dos, aunque haya múltiples entradas y salidas del tubo.
## 2. Conexiones en el ambiente sustituido

Tomamos las notaciones de 086 §§10–11, con $j=i+1$ y precio $r$. En cada bloque prefijado con sus extremos $x,y$, además de las dos pruebas de §10.2 imponemos la siguiente. Dados los relojes del bloque exteriores a $A_0$, la probabilidad de que tras sustituir $A_0$ se cumplan todos los pisos de la primera prueba tiene que ser al menos $1/2$. En esta prueba nueva no se pide el techo. Por (591) y Markov el fallo cuesta $\le Ce^{-d h^{9/10}}$. Es una condición del bloque de largo $B$, de modo que se conserva la cuenta independiente entre bloques a secuencia prefijada. El coste total sigue bajo (585) con el factor de contacto aún por estimar.

A opción fija los pisos y la travesía alta de (560) son sucesos crecientes en las marcas de $A_0$. Su probabilidad conjunta, dado el exterior que pasó la prueba, es al menos la mitad de la de la travesía. Vale para la restricción Poisson a $A_0$ la misma asociación por refinamiento de particiones que para los relojes completos, pues las celdas restringidas disjuntas tienen conteos independientes. Dado todo lo viejo, en el bloque seleccionado la probabilidad de éxito en los relojes frescos es por tanto al menos
$$
                 \tfrac12 e^{-1.1 b h}-e^{-1.4 b h}\ge e^{-1.2 b h}.
$$
Se conservaron ambas prohibiciones de 086. Basta en realidad la de las dos listas disjuntas.

Anotemos
$$
                           D_*=\max(F'-F,G'-G).
$$
Por (595) es al menos $S-C h>0$ para $h$ grande. Tomemos una ruta que consigue el máximo correspondiente y el fragmento completo entre sus dos usos extremos de $A_0$ como en (596), con sitios $k_1,k_2$ y épocas $t_1,t_2$. Se cumple
$$
                 Q_{\rm medio}\ge (t_2-t_1)g(c')+D_*-C h.
$$
En el ambiente nuevo enlazamos desde $x$ con $k_1$ antes del primer uso y desde $k_2$ tras el último uso hasta $y$. Los pisos pedidos después de sustituir garantizan estos enlaces con premios respectivos al menos
$$
                     (t_1-v)g(c)-C h,\qquad
                     (v+B-t_2)g(c)-C h .
$$
Se usa la malla anterior para el primero y posterior para el segundo, y se espera hasta completar el tiempo, igual que en (592). Los extremos están dentro de radio $h+3$. Se pueden contar la primera y última marcas una vez, aunque un enlace pida espera en su columna. Las salidas del fragmento y los retornos no requieren relojes nuevos adicionales.

Como $|c-c'|\le1/L$, la ganancia respecto del bloque viejo es $\ge D_*-C h$ por la primera prueba ordinaria. Retomamos el resto de $\chi$ desde $y$ y las dos conexiones del tramo terminal. Así $h'_i(u),h'_j(u)\ge h_i(u)+D_*-C h$. En consecuencia
$$
 \begin{aligned}
       F+D_*-C h&\le M_l^{F\prime}(u)\le F'\le F+D_*,\\
       G+D_*-C h&\le M_l^{G\prime}(u)\le G'\le G+D_*,\\
       |l-(G'-F')|+|Q_j-P_i-(G'-F')|&\le C h .
 \end{aligned}
 \tag{1000}
$$
La última línea usa (578) con $B_i(u)\le h$. Se mantiene la exclusión de dos rutas de 086 §11 con sus constantes originales, usando (595) y el umbral $S$ para ese paso. Las constantes de (1000) se fijan antes de $\epsilon$ y no dependen de $h_0$.

## 3. Volver a contar

El crecimiento del peso sólo interviene en los lugares siguientes de las pruebas de 085–086.

* Para los dos destinos y edades fijas la finitud previa de los supremos de 086 §9 y 085 §5 sigue por acotación de $\Omega$. En la cuenta de edad cero (579) y en la misma cuenta para el trasladado reemplazamos $e^{C\sqrt{1+z}}$ por $e^{\epsilon\phi(C(1+z))}$. Para $C\ge1$ se tiene $\phi(Cx)\le C\phi(x)$ y los factores polinómicos se absorben si $C\epsilon<1/2$. Los aumentos en el nivel por la cota de largo de las listas se separan por submultiplicatividad de $w$. El retroceso de los dos déficits conserva el peso del futuro sin alterarlo y las series de (581) y de los testigos de (582) son las mismas. Esto da ambas cotas con el factor de supremo pendiente para cada déficit.
* En el borde de edades cortas de 086 §10 mantenemos el coste $C(1+S_0)h e^{\epsilon\phi(C h)}$ sin la última simplificación de ese párrafo. En el conteo de §12 usamos (1000) y recortamos a distancia $C'h$ del máximo de cada grupo. Aumentando $C'$ se conserva el incremento de al menos uno. Hay a lo sumo $C h$ niveles y el cociente de pesos está acotado por $e^{\epsilon\phi(C h)}$. La integral de aumentos queda acotada por $C h S_0$ por nivel. Se quita la selección del bloque como en (598).

Así, con $h=h_0+z+1$, $b=(\log h)^{-102}$ y $\mathcal A$ de 086 §9, resulta
$$
    \Lambda(D_i\le z)\le C(1+\mathcal R)^C e^{1.2 b h+\epsilon\phi(C h)}
                         +C'\mathcal A w(z+1)e^{-d h}.
$$
Tomamos $\epsilon$ tan pequeño que en todos los cocientes de pesos $C\epsilon\le1/4$. Después fijamos $h_0$ grande con $C'e^{-d h_0}<1/2$. El primer término dividido por $w(z+1)$ está acotado porque $\log(1+\mathcal R)+b h=o(\phi(h))$ y $\phi(h)/\phi(z+1)\to1$. Éste es el cierre de (575). Se obtiene también el de $D'_i$ por la transmisión de 085 §5, que al conservar los precios no requiere otro cambio de peso. La envolvente a otra fila fijada por el futuro se cubre con los mismos testigos de 086 §9.1 tras el retroceso, con la fila fijada al condicionar. Quedan las cotas de los sucesos y de la envolvente sin factor de supremo, demostrando §1.

## 4. Colas espaciales

Para $n\ge1$, $x\ge1$ y cada precio interior del compacto en la recta a cualquier edad o en el equilibrio,
$$
 \begin{aligned}
    \mathbb P\{|X_n|\ge x\}&\le C e^{-d\min(x^2/n,\phi(x))},\\
    \left\|\max_{|j|\le n}|h_j-h_0+rj|\right\|_p
                        &\le C(\sqrt{np}+p\ell_*(p))\qquad(p\ge1).
 \end{aligned}
 \tag{1001}
$$
Para la primera cota tomamos $\theta>0$ con $\theta\le\epsilon/\ell_*(x)$ y $\Omega(t)=\cosh(\theta\min(x,|t|))$. Se verifica (999), pues
$$
        \theta\min(x,|y|)\le\epsilon\phi(|y|)
$$
usando la monotonía de $\phi$ para $|y|\ge x$. Sea $f$ el coseno hiperbólico con parámetro $\theta$ prolongado por sus tangentes en $\pm x$. Entonces $f\ge\Omega$, $0\le f''\le\theta^2\Omega$ casi por doquier. Ponemos $M_n=\sup_{0\le T\le T_0}\mathbb E f(X_n(T))$.

Como en 085 §6, cada aporte a la interfaz $k$ verifica por (555), con $j=k+1$ y $V_k$ de esa nota,
$$
             |z-(Q_j-P_k+rn)|+\mathcal D R+D'_k\le C V_k .
$$
En $m\le V_k<m+1$ la longitud en precio y el aporte sin peso son $\le C(m+1)$ cada uno. Al pasar de $\Omega(z+r)$ al peso futuro se paga a lo sumo $\exp(\epsilon\phi(C(m+1)))$. Se tiene $V_k\le C(1+B_k^*(u))$ con la envolvente de 085 §5. Por (582) para el déficit trasladado, el coste en medida normalizada es $\le Cw(C'(m+1))e^{-d m}$. La serie es sumable con los dos factores lineales y el cambio de peso. Por integración contra $f''$ en la desigualdad de partes positivas anterior a (557), usando el centrado de las dos variables y que el normalizador es $\le M_n$,
$$
            M_{n+1}\le (1+C\theta^2)M_n,\qquad
            \mathbb P\{|X_n|\ge x\}\le C e^{Cn\theta^2-\theta x}.
$$
A distancia uno vale $M_1\le C$ por (72) y $f(t)\le\cosh(\theta t)$ para $\theta$ suficientemente pequeño. Elegimos $\theta=\epsilon'\min(x/n,1/\ell_*(x))$ para $\epsilon'$ suficientemente pequeño. Se retira $T_0$ y se pasa al equilibrio a distancia fija por (39), aplicando la cota a $x/2$ para incluir la igualdad.

Dado $p\ge1$, ponemos $b=\sqrt{np}+p\ell_*(p)$. Para $u\ge1$, $\phi(ub)\ge c\sqrt u\,p$. En efecto $\ell_*(p\ell_*(p))\le C\ell_*(p)$ y $\ell_*(uy)/\ell_*(y)\le(1+\log u/201)^{100}\le\sqrt u$. Integrando las colas al nivel $ub$ obtenemos $\|X_n\|_p\le C b$, uniformemente en $p$. Basta usar $\int_1^\infty p u^{p-1}e^{-cp\sqrt u}\,du\le C^p$ por cambio de variable y la cota factorial.

Para el máximo, hasta largo $2N$, $N=\lceil p\ell_*(p)^2\rceil$, la unión cuesta el factor acotado $(4N+1)^{1/p}$. Para $n>2N$ ampliamos hasta la próxima potencia de dos y dividimos por mitades hasta longitudes en $[N,2N]$. En cada nivel anterior, de largo $l\ge N$, se tiene $p\ell_*(p)\le\sqrt{pl}$. Por ello el máximo de los incrementos de los $2^j$ bloques cuesta $\le C2^{j/p-j/2}\sqrt{np}$ en norma $p$. Lo mismo vale en el último nivel para los prefijos internos por el primer caso. Cada prefijo grande usa a lo sumo un bloque completo por nivel y un prefijo interno más en el último nivel. Se suma para $p\ge4$ y se concluye para los demás órdenes por el de orden cuatro. Queda (1001).

## 5. Edad, sesgo y orígenes

Para precisar el efecto en 135 v1 §§1–5, usemos sus variables $T,q,h,c,D,r,s,y,a$, en particular $|c|\le1$, $|r-q|\le h/2$, $0\le a\le s\le T$, $0<h\le1$ y
$$
           D=\max_\pm\big(v(q\pm h)-v(q)\mp hc\big).
$$
Con $p\ge2$ y $K_p=p\ell_*(p)$ se tiene
$$
 \begin{aligned}
  \|W_s(r;y)-sv(r)\|_p&\le C\big(p/h+K_p+\sqrt{pTD/h}\big),\\
          B&=p/h+K_p+TD,\qquad R=B/h .
 \end{aligned}
 \tag{1002}
$$
Con esos $B,R$ rigen (985)–(986) y las cotas de orígenes y de localización de 135 a corte prefijado para entradas independientes que cumplan la segunda línea de (1001) a orden $8p$ en torno al ancla de entrada y con precio $q$. En particular se admiten el equilibrio y la recta incluso con edad previa.

En (978) sustituimos el lado derecho por $A\sqrt n+C K_p$ con $A=C\sqrt p$, pues $\ell_*(8p)\le C'\ell_*(p)$. En (980) usamos $n=\lceil4u^{3/2}b\rceil$ y umbral $C_0u(A\sqrt b+K_p)$ con $C_0$ grande. La misma integración resulta en (981) con el sumando adicional $C K_p$. En (983) tomamos
$$
                  N=\lceil A^2/\delta^2+K_p/\delta\rceil .
$$
En el radio inicial el coste es $\le C(A^2/\delta+K_p)\le C'\delta N$. En la corona de radios $2^j N,2^{j+1}N$ la norma de orden $4p$ del máximo sin descuento es $\le C2^{j/2}\delta N$, así que la norma $p$ del exceso sobre el descuento es $\le C 2^{-j}\delta N$ por la cuarta potencia. Se obtiene (983) con el mismo sumando adicional.

Se puede mantener la mayoración con $A_s=A(1+s/T)^{1/8}$. Ni (982) ni el parámetro $\theta$ de (984) cambian. En (984) hay un sumando adicional $C K_p$, que en la suma diádica del sesgo cuesta lo mismo. Tras dividir por $1+s/T$ y tomar supremos queda
$$
                   U\le C A\sqrt{(U+TD)/h}+C A^2/h+C K_p .
$$
Absorber la raíz de $U$ prueba (1002). El resto de 135 §5 usa sólo (982), las cotas precedentes en cuatro lecturas, y (983) para el cobro en el sitio de unión y en la entrada. En cada caso se paga a lo sumo $C B$ por el nuevo término, como se afirmó.

Si, en particular, $h\ell_*(p)\le1$ y $TD\le p/h$, todas las cotas de premio admiten nivel $C p/h$ y las de distancia en un corte nivel $C p/h^2$, con fallo $\le e^{-p}$ por Markov. Para todo $A_0$ fijo y $h$ suficientemente pequeño esto incluye todos los órdenes $2\le p\le h^{-A_0}$ con ese control de $TD$. La estimación no exige que el tiempo sea mayor que un umbral dependiente de $h$. Para un horizonte mayor que una potencia de $1/h$ habría que conservar el término $K_p$ si el orden requerido fuese demasiado grande.
