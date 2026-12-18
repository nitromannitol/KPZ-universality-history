# Revisión independiente de [298] · Variación de las masas de puente

**15 de diciembre de 2026 UTC. Dictamen favorable a (1)–(6) con una corrección de interpretación.** Revisé [298](298_variacion_singular_de_las_dos_masas_de_puente.md), SHA-256 bce0c26e2ef9fcb2a7a6ae9762914e21049b16577d4d03317a4778417e66b4e8. Se confirman $d_A=-1024/(81\sqrt3\,\pi)$, $d_B=0$, las tasas de (5) y el resto de (1). La frase posterior a (1) puede sugerir una contribución de orden $x$ al **incremento** de $I_B$ desde tiempos de orden $x^{-2}$. En realidad $F_B$ es constante y la última integral de (6) se anula para $B$. En §5 doy además una demostración directa de $I_B(x)=1/(1+x)$, que fija $e_B=-1$. Esta última simplificación es un resultado adicional propuesto para revisión independiente.

Tomé [297, (1), (3)–(4)](297_puentes_entre_los_ejes_de_la_pareja.md), debf8022a71c7599, con [dictamen favorable](revision_297.md), 26df2262fa9e2a9f. Los núcleos son masas de supervivencia en los relojes ordinarios. La identidad de inversión en [297, (1)] conserva cada una de las dos direcciones $AB,BA$ al permutar los índices, lo que da las dos simetrías. En [294, §2](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), 86ac90d916ae0b6e, $H_q(0,0)=1$ y $H_q(m,0)=1+m$. Con el peso inicial $(m+1)q^m$ sin la constante de normalización, el cociente de armónicos al atravesar el puente da exactamente los pesos de las dos sumas. El origen se cuenta una vez en cada dirección. La prueba no atribuye el logaritmo de una transición a la suma de excursiones ni a la forma física.

## 1. Mayorantes y derivadas

En $A$, para cada $u\le g\le v$, los índices finales e iniciales recorren $0\le n\le g$, $0\le m\le u+v-g$. Los dos factores de la suma son por tanto $W_x(g),W_x(u+v-g)$. En particular ambos índices están acotados por $v$. Al quitar una de las masas de Poisson en $c$ al precio $C/\sqrt t$, los tres índices $c,c-u,c-v$ varían en una subregión de una suma de tres variables independientes. Si $\lambda=x\sqrt t$, los momentos de $1+v$ se controlan a escala $\sqrt t(1+\lambda)$ y los de $1+v-u$ a escala $\sqrt t$. En $c-v\ge t/2$ el factor $v-u+1$ aparece dos veces, en el numerador de $R$ y en la longitud de la suma en $g$. La cota total es
$$
 C t^{-3/2}(1+\lambda)^4\min\big((1+\lambda)^4,\lambda^{-4}\big)
 \le C' t^{-3/2}
$$
por los dos controles separados de las sumas geométricas, usando el primero en cero. En $c-v<t/2$ hay una desviación de una Poisson de media $t$ y basta $R\le1$.

En $B$ se usa el marginal de [297, (4)] ya sumado en $n$. Los índices $c,c+m,w$ son los de tres masas independientes restringidas a $w\le c\le c+m$. Si $\lambda\le1$, los tres factores del numerador de $S$ tienen momentos a escala $\sqrt t$. Si $\lambda>1$, después de mayorar la masa en $c+m$, basta sumar $(m+1)^2q^m$ y $(m+1)q^m$. En $c\ge t/2$ resulta la suma de órdenes $t^{-3/2}$ y $t^{-3/2}\lambda^{-2}$. Si $c<t/2$ se usa $S\le1$ y la cola exponencial de $c$.

Las derivadas en $x$ de los sumandos ponderados de $D_U$ se calculan antes de usar cancelaciones. Para la parte dependiente de $x$ los multiplicadores de órdenes uno y dos son
$$
 L=\frac{J}{\mu}-2t,\qquad L^2-\frac{J}{\mu^2},
 \qquad J_A=2c-m-n,\qquad J_B=2c .
$$
En $B$ la potencia $q^m$ cancela $\mu^m$. Para $\lambda\le1$ los costos en momentos son $O(\sqrt t)$ y $O(t)$, y $(1+m)^a$ cuesta $O_a(t^{a/2})$. Se aplican los mismos mayorantes a los módulos usando momentos conjuntos por Hölder. Las regiones excepcionales siguen teniendo costo exponencial aun con esos pesos. En $0\le t\le1$ basta sumar momentos de índices de Poisson acotando por uno los cocientes combinatorios y una de las masas repetidas. En todo intervalo acotado de tiempos, las series de masas con factores polinómicos convergen uniformemente para $\mu\in[1,2]$ por mayoración factorial. Esto cubre la diferenciación a tiempo fijo y (2)–(3). Para $B$ la cota de módulos se refiere al marginal indicado. Una cota de la derivada de un marginal por sí sola no daría una cota de la suma de módulos antes de marginalizar.

## 2. Dimensiones, dominios y estimación uniforme

Pongo $h=t^{-1/2}$, $L_0=20t^\eta$. En $A$ uso $r=h(c-t)$ y $U=hu,V=hv,G=hg,M=hm,N=hn$. Las restricciones de la caja, además de las cotas de módulo, son
$$
 0\le U\le G\le V,\qquad 0\le N\le G,\qquad
 0\le M\le U+V-G .
$$
Para $t$ grande, $c\ge v$ es automática en ella. En $B$ se centran $w,c,c+m$ en $t$ y se usa el cono ordenado de (4). El cambio de índices tiene determinante de módulo uno. La malla desplazada para $t$ real no cambia el volumen de celda. Los factores de $h$ por sumando de $t^{3/2}D_U$ son
$$
 \begin{aligned}
 A&:\quad h^{-3}\,h^4\,h^7\,h^{-2}=h^6,\\
 B&:\quad h^{-3}\,h^3\,h^3=h^3 .
 \end{aligned}
$$
En $A$ se cuentan cuatro masas, $R$ con cinco factores de numerador y seis de denominador, y los dos pesos de los extremos. En $B$ hay tres masas, $S$ y ningún peso lineal adicional. La expansión a seis variables de $F_A$ incluye ya la integral en $G$.

Si se sale de la caja en $A$, alguna de $r-\lambda,r-U,r-V$ tiene módulo $\ge c_0t^\eta$ pues $G,M,N\le V$ y $0\le\lambda\le t^\eta$. En $B$ basta una de las tres desviaciones respecto de su media. Las potencias y multiplicidades de índices de las sumas y los dos multiplicadores derivados se acotan en momentos por un polinomio de $t$. Chernoff y Cauchy–Schwarz dan un costo $O(t^{-2})$ tras la normalización, y las colas gaussianas dan lo mismo en las integrales. El recorte depende de $t$ y es independiente de $\lambda$.

En la caja, para un índice entero $t+z\sqrt t$ con $|z|\le 2L_0$ y media $t+\lambda\sqrt t$, el logaritmo de la masa dividida por $h\varphi(z-\lambda)$ es $O(h(1+L_0)^3)$ por Stirling y Taylor. Este error tiende a cero. También $q^m=\exp(-\lambda M+O(h(1+L_0)^3))$ en $A$, y en $B$ se usa $M=s-r$. Los denominadores de $R,S$ tras normalizar difieren de uno en $O(h(1+L_0))$. Se aproximan los factores lineales del numerador en error absoluto, incluso cuando $U=0$ o $U=V$. Por ejemplo $h^{-7}R$ tiene numerador $(U+2h)(U+h)(V+3h)(V+2h)(V-U+h)$.

Con $Z=2r-M-N$ en $A$ y $Z=2r$ en $B$, los dos multiplicadores en $\lambda$ son exactamente
$$
 \frac{Z-2\lambda}{1+h\lambda},\qquad
 \frac{(Z-2\lambda)^2-(2+hZ)}{(1+h\lambda)^2}.
$$
Los límites son $Z-2\lambda$ y $(Z-2\lambda)^2-2$. El error $O(h(1+L_0)^3)$ cubre ambos. Hay a lo sumo siete factores lineales, cuatro densidades acotadas, exponenciales de argumento no positivo y un multiplicador de grado a lo sumo dos en el límite. Se justifican la cota puntual $Ch(1+L_0)^{20}$ y la cota $C(1+L_0)^{20}$ de primeras derivadas espaciales del integrando límite, también al calcular las dos derivadas paramétricas requeridas. Las celdas de borde están en bandas de ancho $O(h)$ de un número fijo de hiperplanos. El error integrado, incluido el borde, es $O(h(1+L_0)^{26})=O(t^{-1/2+26\eta})$, suficiente para (5). Los tiempos acotados se absorben por (2)–(3) y continuidad de los perfiles. El argumento usa (5) con derivadas sólo en $0\le\lambda\le1$.

## 3. El coeficiente de la dirección $A$

El dominio $0\le u\le v$ evita duplicar el orden de las dos últimas longitudes. El factor $C$ está acotado por $(v-u)\min(v^4/4,\lambda^{-4})$. Con el cambio a $r-\lambda,r-u,r-v$ y acotando una densidad en $r-\lambda$ se obtiene el mismo control uniforme que en §1. Sobre compactos de $\lambda$ se derivan los integrandos por dominación gaussiana con pérdidas polinómicas.

En $\lambda=0$ se tiene $\partial_\lambda C=-2(u+v)C/3$ al derivar los dos factores $W$. Las masas en $r$ aportan $2r$. La media de $r$ bajo el producto gaussiano normalizado es $(u+v)/4$, de modo que queda $-(u+v)/6$. Verifiqué el coeficiente al poner $u=s-d,v=s+d$. El jacobiano es dos, el producto integrado en $r$ da $e^{-s^2/2-d^2}/(4\sqrt2\,\pi^{3/2})$ y el producto de $v-u$ por $C$ da $d^2(s^4-2s^2d^2/3+d^4/5)$. Con $z=s^2-d^2$ la integral interior se reduce, salvo $e^{-d^2/2}$, a
$$
 \frac12\int_0^\infty e^{-z/2}
       \left(z^4+\frac43d^2 z^3+\frac8{15}d^4z^2\right)\,dz
 =384+64d^2+\frac{64}{15}d^4 .
$$
El momento exterior $M_2$ se multiplica por $384+64+64/9=4096/9$. Como $M_2/(6\sqrt2\,\pi^{3/2})=1/(36\sqrt3\,\pi)$ resulta $d_A=-1024/(81\sqrt3\,\pi)$. También hice un control numérico por otra coordenada, $z=u/v\in[0,1]$, integrando $v^{12}\exp(-(3z^2-2z+3)v^2/8)$ exactamente en $v$ y usando Simpson en $z$ con 8192 subintervalos. Dio $-2.323295427621049$, consistente con el valor exacto.

## 4. Sustracción del perfil y orden del resto

En $1\le t\le x^{-2}$ se tienen, para $0\le y\le x$ y $b=0,1,2$,
$$
 \big|\partial_y^b R_0(t,y)\big|\le C t^{-7/4+b/2}.
$$
Así la primera derivada en cero es integrable hasta infinito, y el resto de Taylor integrado cuesta $O(x^2\int_1^{x^{-2}} t^{-3/4}dt)=O(x^{3/2})$. La cola lineal desde $x^{-2}$ cuesta también $O(x^{3/2})$. En $x^{-2}\le t\le x^{-2-2\eta}$ vale $x\sqrt t\le x^{-\eta}\le t^\eta$, suficiente para los dos valores del residuo por la primera línea de (5). Más allá la integral de $Ct^{-3/2}$ cuesta $O(x^{1+\eta})$. El tramo inicial usa dos derivadas a tiempo acotado.

El cambio $\lambda=x\sqrt t$ deja el factor $2x$ en el incremento integrado del perfil. Separar $d_U\lambda$ en $[x,1]$ da $2d_Ux\log(1/x)$ y la parte regular de (6), con error $O(x^2)$ por la segunda derivada acotada en $[0,1]$. En particular las tres integrales de (6) convergen absolutamente. La demostración diferencia el residuo en su rango de control y evita intercambiar la derivada y la integral de $D_A$ en cero. El resto es $O(x^{1+1/1000})$ para $x\downarrow0$.

## 5. Cancelación en la dirección $B$

La simetría de reflexión de [298, §3] da $d_B=0$. De hecho en (4) el producto gaussiano con el peso exponencial es
$$
 \varphi(w)\varphi(r)\varphi(s)\exp(2\lambda r-\lambda^2).
$$
Fijado $r$, sean $U_l^\pm$ las integrales de $|s-r|^l\varphi(s)$ en los dos semiejes a derecha e izquierda de $r$. La integral en $w,s$ de los tres factores de diferencias con sus densidades vale $U_1^-U_2^++U_2^-U_1^+$. Se tiene $U_1^+-U_1^-=-r$, $U_2^++U_2^-=1+r^2$, $U_1^-=r\Phi(r)+\varphi(r)$ y $U_2^-=(1+r^2)\Phi(r)+r\varphi(r)$, donde $\Phi$ es la distribución normal estándar. La combinación es $\varphi(r)$, de donde
$$
 F_B(\lambda)=\int_{\mathbb R}\varphi(r)^2 e^{2\lambda r-\lambda^2}\,dr
             =\frac1{2\sqrt\pi}
$$
para todo $\lambda$. Así la última integral de (6) es idénticamente cero. En cualquier intervalo $[\alpha x^{-2},\beta x^{-2}]$ con $0<\alpha<\beta<\infty$ las dos masas por separado son de orden $x$, pero la integral de su diferencia es $o(x)$ por (5).

**Comprobación discreta propuesta.** En [297, (4)], para cada $c$ se extrae $p_{\mu t}(c)^2$ tras incluir el peso $q^m$. El resto de las masas es $e^{-t}t^{m+w}c!/((m+c)!w!)$. Fijemos $k=m+w$, $n=c+k+2$ y $f(w)=(c+1-w)(k+1-w)$. Al multiplicar por $S$ y sumar, queda
$$
 D_B(t,x)=\sum_{c\ge0}p_{\mu t}(c)^2
 \frac{e^{-t}c!}{c+1}\sum_{k\ge0}t^k
 \sum_{w=0}^{\min(c,k)}\frac{f(w)(n-2w)}{(n-w)!\,w!}.
$$
El reordenamiento vale por positividad. Para $G(-1)=0$ y $G(w)=(f(w)+w)/((n-w-1)!\,w!)$ el sumando interior es $G(w)-G(w-1)$, pues $f(w-1)+w-1=f(w)+n-w$. En $\min(c,k)$ se obtiene $1/(c!k!)$. Por tanto
$$
 D_B(t,x)=\sum_{c\ge0}\frac{p_{\mu t}(c)^2}{c+1},\qquad
 I_B(x)=\frac1{2\mu}\sum_{c\ge0}\frac{\binom{2c}{c}}{4^c(c+1)}
       =\frac1\mu .
$$
La última suma vale dos integrando la serie positiva de $(1-z)^{-1/2}$ en $[0,1]$. Se sigue $e_B=-1$. Verifiqué también el telescopio en aritmética racional en todos los prefijos de las sumas interiores para $0\le c,k\le64$, con 93665 sumandos. El argumento algebraico es válido sin truncar.

En consecuencia, en la frase posterior a (1) conviene decir que la fórmula de parte finita contempla la escala $x^{-2}$ y la contribución de ese perfil al primer orden se cancela en $B$. La simplificación discreta presupone haber sumado los extremos con los pesos indicados. No demuestra una cancelación análoga con otros pesos o en toda la interacción.
