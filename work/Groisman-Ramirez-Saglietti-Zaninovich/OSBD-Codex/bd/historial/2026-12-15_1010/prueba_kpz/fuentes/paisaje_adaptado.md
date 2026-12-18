# Del equilibrio al paisaje por una sola coordenada gaussiana

15 de diciembre de 2026, Santiago de Chile (UTC−3), versión 1. Propuesta de prueba para revisión. BD clásico bilateral en la recta, adhesión lateral y los mismos procesos de Poisson ordinarios de tasa uno al volver a cada sitio. Las decisiones de precio, escala, tiempo y centro son deterministas. Uniformidad en cada compacto interior de precios con ampliaciones. Se incluyen el precio cero y la dirección vertical.

**Resultado.** Para la convergencia conjunta del campo en las unidades de secantes basta la convergencia browniana cualitativa del perfil de equilibrio a precios móviles. Se obtiene la tangente cuadrática directamente en BD antes de extraer campos, sin tasas, sin ganancia simultánea de dos semillas y sin usar losas cortas de la métrica límite. Si además el error en una sola familia de medias de máximos es sumable en el sentido de (PA10), se obtiene $v''$ clásica continua y positiva. Por ejemplo basta un error $O((\log(1/H))^{-2-\delta})$ para cualquier $\delta>0$, con $H$ el paso de precio. No hace falta obtener una potencia para ese error.

La separación entre las dos conclusiones ya aparece en [112](../../avances/112_tangente.md) v1 y [118](../../avances/118_identificacion.md) v1 §6. Aquí se da una alternativa para [112] §§3–5 bajo el dato móvil disponible en BD. La identidad de media y la localización siguen el argumento inicial de [108](../../avances/108_curvatura.md) v1 §§1–2. La comparación de dos derivas recortadas proviene de [112] §4. Usamos la **segunda diferencia de la forma a la escala de prueba** para acotar por debajo la segunda derivada de una convolución normal. Conservamos esa cota al aumentar el radio de recorte y comparamos los radios mediante una sola aproximación escalar. Esto evita aplicar (640) y (788) para esa parte. Son antecedentes de la ampliación del radio de comparación [tangentes de densidad fija](../../../avances/auditoria_kpz/alternativas/tangentes.md) §§1–3 y la comparación de radios de [108] §4. La vía de [112] con una única sucesión de precios sin vecinos mantiene ese alcance adicional.

## 1. Insumos y muestreo

Usamos [001](../../avances/001_insercion.md) v2 §1 y [007](../../avances/007_equilibrio.md) v2 §§1–2. Los datos que siguen están en los capítulos [13](../capitulos/13_raiz.md) §1, SHA-256 inicial b38eb503128c, y [14](../capitulos/14_cruce.md) §§5–6, 1ee0a1d3db66. Equivalen para este uso a (607), (609), (619) y (620) de [088](../../avances/088_duplicacion.md) v1 §§1 y 6. Para los §§2–4 sólo se necesitan los siguientes datos de esos capítulos.

* $c=v'$ es continua estrictamente creciente. El ancho $U(q,H)=c(q+H)-c(q-H)$ es positivo. Para $K$ fijo y $|z|\le K$, $U(q+Hz,H)\asymp_K U(q,H)$ y $|c(q+Hz)-c(q)|\le C_K U(q,H)$. Además $v(q\pm H)-v(q)\mp Hc(q)\asymp H U(q,H)$.
* En equilibrio de precio $p$, anclado en cero, $Z_p(i)=h_i(0)-h_0(0)+pi$ cumple $\|\max_{|i|\le n}|Z_p(i)|\|_j\le C_j\sqrt n$ para todo orden fijo, $n\ge1$. El perfil inicial es independiente de las marcas posteriores y $\mathbb E h_m(T)=Tv(p)-pm$.
* En la lectura afín $W_T(p;m)$ desde $-pi$ con corrección $+pm$ se tiene $\|W_T(p;m)-Tv(p)\|_j\le C_j B_T(p)$, donde $B_T(p)=1/h_T(p)$ y $Th_T(p)^2 U(p,h_T(p))=1$.

Como insumo browniano cualitativo se pide que, para todo $p_n\to p$ en el compacto ampliado, el interpolado de $Z_{p_n}(i)/\sqrt n$ en $i/n$ converja en ley localmente uniforme a $\sqrt{\chi(p)}\,\mathcal W$, con $\mathcal W$ browniano bilateral estándar anclado en cero con mitades independientes y $\chi$ continua positiva. Esto se sigue de [106](../../avances/106_compresibilidad.md) v1 §3 y [107](../../avances/107_browniano.md) v1 §§1 y 4, (775)–(776) y (779). Se puede usar $n$ real positivo por cambio de unidades respecto de $\lfloor n\rfloor$. Se puede partir incluso de convergencia de las dimensiones finitas para estas sucesiones, pues la cota de incrementos de orden $j>2$ en el segundo punto da ajuste. Para los interpolados la norma del incremento es $\le C_j |x-y|^{1/2}$, separando dos celdas parciales y un intervalo entero y usando linealidad dentro de una celda.

## 2. Una única familia de máximos

Para $q$ en el compacto y $H>0$ real pequeño pongamos
$$
 B=1/H,\quad n=B^2,\quad u=U(q,H),\quad T=n/u,\quad
 m=\lfloor Tc(q)\rceil,\quad y_i=i/n,\qquad
 Q_H(z)=\frac{v(q+Hz)-v(q)-Hzc(q)}{H u}.
 \tag{PA1}
$$
Tomamos el entero más próximo con desempate determinista. Se tiene $B=B_T(q)$ y $Q'_H(1)-Q'_H(-1)=1$. En una losa ordinaria, sin piso en inaccesibilidad, definimos
$$
 A_i=\frac{H_{0,T}(i,m)+q(m-i)-Tv(q)}{B}.
$$
Sólo hay un número finito de posiciones viables por el cono y al menos una por espera. Para $p=q+Hz$ con $|z|\le1$ usamos el equilibrio a precio $p$ independiente de la losa. Por su media exacta,
$$
 Q_H(z)=\mathbb E\max_i\{A_i+Z_p(i)/B-zy_i\}
                    +z(m-Tc(q))/n .
 \tag{PA2}
$$
En efecto después de cancelar $p i$ queda $h_m(T)+qm-Tv(q)$ en unidades físicas. La esperanza se calcula para cada precio y no requiere una familia de equilibrios acoplada.

Usamos ahora el mismo browniano independiente de la losa para todos los $z$, con $\gamma=\sqrt{\chi(q)}$. Definimos
$$
 f_H(z)=\mathbb E\max_i\{A_i+\gamma\mathcal W(y_i)-zy_i\},\qquad
 e(H)=\sup_{q,\ |z|\le1}|Q_H(z)-f_H(z)|.
 \tag{PA3}
$$
El supremo comprende el compacto sobre el que se desea la estimación. Probaremos $e(H)\to0$.

Para $s=0,\pm4$ tenemos
$$
 \max_i(A_i-s y_i)
 =\frac{W_T(q+sH;m)-Tv(q+sH)}{B}+Q_H(s)+s(Tc(q)-m)/n .
$$
La primera cantidad corregida a la derecha tiene momentos uniformes por $B_T(q+sH)\asymp B$, que sigue de la comparación de anchos y de la ecuación monótona de escala. La segunda es acotada por integración de $c$. Por tanto $A_i\le V-4|y_i|$ simultáneamente, y hay un ganador $I$ de $A$ con $A_I=D_0$ y $4|y_I|\le V-D_0$, donde $V\ge0,D_0$ tienen todos los momentos uniformes.

Para cualquiera de los dos perfiles $P_i=Z_p(i)/B$ o $\gamma\mathcal W(y_i)$, la variable $J=\sup_i(|P_i|-|y_i|)^+$ tiene todas las normas fijas acotadas uniformemente. En radio uno se usa el máximo del perfil. En la corona $2^j\le |y_i|\le 2^{j+1}$ el momento de orden $l$ del exceso cuesta a lo sumo $C_b 2^{jb/2-j(b-l)}$ usando el máximo en orden $b>2l$. El mismo argumento para el browniano usa su desigualdad maximal. Si en la deriva se usa $-z d(y_i)$ con $|d(y)|\le|y|$, todas las ofertas se acotan por $V+J-2|y_i|$ y en $I$ hay piso $D_0-J-2|y_I|$. Así el máximo y los radios de **todos** los ganadores tienen momentos uniformes de cada orden. Basta $|z|\le1$.

Al restringir los orígenes a $|y_i|\le L$ y agregar la oferta constante $-L$ en cero, el error en primera norma es $\le C_bL^{-b}$ para cada $b$ fijo. En efecto para haber cambio o bien algún ganador sale, o el máximo completo está por debajo de $-L$. El módulo del cambio está acotado por $L$ más el del máximo completo. A $L$ fijo, dada la losa, la aplicación del perfil al máximo restringido es 1-Lipschitz en la norma uniforme. Se le resta su valor para el perfil nulo y se acota entonces por la norma del perfil. Truncar el test a $[-D,D]$ cuesta $C_L/D$ por los segundos momentos. El error para el test truncado tiende a cero uniformemente en las losas, pues a lo largo de toda subsucesión con $q$ convergente, $q+Hz$ converge al mismo límite y los dos perfiles a la misma ley en la ventana. La distancia acotada Lipschitz tiende a cero, también para tests variables de esas cotas. Equivalentemente basta la aproximación por una red finita en un compacto de ajuste común para las funciones acotadas 1-Lipschitz. Se toman $H\downarrow0$, $D\to\infty$ y $L\to\infty$ en ese orden. Con el redondeo de (PA2) resulta $e(H)\to0$.

**Opción cuantitativa.** Si se dispone de (778) con $\tau$ como en [107] §3 y (776), se obtiene
$$
                         e(H)\le C H^{\tau/2}.
 \tag{PA4}
$$
Se toma $N=\lceil n\rceil$ y $L=n^\tau/2$, se condiciona en la losa y se aplican en (778) los premios $B(A_i-z y_i)$ de las posiciones viables más el piso $-BL$ en cero, tomando el mayor si se repite el sitio. Al dividir por $B$ se incurre en $C n^{-\tau/4}$. La escala de $\mathcal W(i)/B$ corresponde exactamente a $y_i=i/n$. Cambiar $\sqrt{\chi(p)}$ por $\gamma$ cuesta $C\sqrt L H^{d_0}$ por (776) y el piso de $\chi$. Es absorbible por $\tau\le d_0/20$. El resto se absorbe con el recorte anterior y el redondeo. Esta opción se usará sólo en la consecuencia sobre curvatura clásica.


## 3. Piso de curvatura de la media suavizada

Para $L\ge1$ pongamos $d_L(x)=\max(-L,\min(x,L))$ y
$$
 F_L(z)=\mathbb E\max_i\{A_i+\gamma\mathcal W(y_i)-z d_L(y_i)\}.
$$
Se suprime de la notación $q,H$. Aquí se recorta sólo el coeficiente angular y se conservan todos los sitios. En $|z|\le1$ y para todo $b$ fijo,
$$
                       \|F_L-f_H\|_\infty\le C_b L^{-b}.
 \tag{PA5}
$$
Basta el control anterior de los ganadores y de los máximos para las dos derivas, pues coinciden en $[-L,L]$.

La variable $N_L=-\gamma(\mathcal W(L)-\mathcal W(-L))/(2L)$ tiene varianza $\rho_L^2=\gamma^2/(2L)$. Se tiene $\operatorname{Cov}(\gamma\mathcal W(y),N_L)=-\rho_L^2d_L(y)$ también en el exterior de $[-L,L]$. Por proyección
$$
       \gamma\mathcal W(y)=-N_Ld_L(y)+W_*(y)
$$
con $N_L$ independiente de $(W_*,A)$. Por tanto $F_L$ es la convolución gaussiana, de varianza $\rho_L^2$, de una función convexa $L$-Lipschitz, la media del máximo con $W_*$ y coeficiente $-d_L$. Sus valores son finitos pues quitar la proyección cuesta a lo sumo $L|N_L|$. Si $\nu_L$ es la segunda derivada en medidas de esa función y $\varphi_\rho$ es la densidad normal centrada de desviación $\rho$, entonces
$$
       F_L''(z)=\int\varphi_{\rho_L}(z-s)\,\nu_L(ds),\qquad
       \nu_L\ge0,\qquad \nu_L(\mathbb R)\le 2L .
 \tag{PA6}
$$
Esto se obtiene integrando dos veces por partes o integrando las pendientes monótonas de la función convexa. Para $2\le j\le5$ se sigue $\|F_L^{(j)}\|_\infty\le C_j L^{(j+1)/2}$ por escala de la densidad.

**Primero un radio fijo.** Del insumo de secantes,
$$
          Q_H(1)+Q_H(-1)-2Q_H(0)\ge d_*>0 .
$$
Fijemos $L_0$ grande por (PA5) y luego $H$ pequeño según $e(H)$, de modo que la misma diferencia de $F_{L_0}$ sea $\ge d_*/2$. Es el promedio triangular de $F_{L_0}''$ en $[-1,1]$. Para este radio fijo, $\rho_{L_0}$ está entre constantes positivas. En $|z|\le1$ el cociente $\varphi_\rho(z-s)^2/\varphi_\rho(-s)$ está acotado uniformemente en $s$ para dichas varianzas. Por Cauchy en (PA6),
$$
         F_{L_0}''(z)\le C_{L_0}\sqrt{F_{L_0}''(0)}.
$$
El promedio triangular obliga a $F_{L_0}''(0)\ge d>0$ uniformemente. No se probó una oferta física en un origen particular ni se supuso curvatura clásica para obtener este piso.

**Todo radio mayor.** Para una muestra de las ofertas $a_i=A_i+\gamma\mathcal W(y_i)$ y $L\ge L_0$ consideremos
$$
 M(s,w)=\max_i\{a_i-s d_{L_0}(y_i)-w(d_L-d_{L_0})(y_i)\}.
$$
Los dos coeficientes son no crecientes en la posición. Así $M(z,z)+M(0,0)\ge M(z,0)+M(0,z)$, asignando al primer máximo de la izquierda el menor de los dos ganadores de la derecha para $z\ge0$, y el mayor para $z<0$. Sumando esta desigualdad para $z$ y $-z$, la segunda diferencia de $M(0,\cdot)$ es no negativa por convexidad. Tras promediar, la segunda diferencia centrada de $F_L$ domina la de $F_{L_0}$. Dividir por $z^2$ y tomar el límite da $F_L''(0)\ge d$.

**Cotas superiores uniformes.** Se pueden usar sólo radios $L=2^j L_0$. Para aclarar por qué las constantes se conservan, sea $G=F_{2L}-F_L$, $a=L^{-6}$ y $j=2,3,4$. En $[-1/2,1/2]$ el cociente de la diferencia hacia adelante de orden $j$ y paso $a$, dividida por $a^j$, es el promedio de $G^{(j)}$ en los puntos $x+u_1+\cdots+u_j$ con $u_i\in[0,a]$. Por (PA5) a orden 28 y las cotas después de (PA6),
$$
 \|G^{(j)}\|_{\infty,[-1/2,1/2]}
       \le 2^j a^{-j} C L^{-28}+j a C_j L^{(j+2)/2}
       \le C L^{-3}.
$$
Se toma $L_0\ge2$. Sumando en las duplicaciones desde $L_0$ queda
$$
 \|f_H^{(j)}\|_{\infty,[-1/2,1/2]}\le C \quad(2\le j\le4),
                    \qquad f_H''(0)\ge d>0 .
 \tag{PA7}
$$
En efecto hay convergencia uniforme de las funciones y de sus derivadas de órdenes dos a cuatro. Para el primer orden se usa la diferencia entre dos valores fijos y la integral de la segunda derivada, o la misma cota por diferencias con $j=1$. Esta prueba no diferencia la ley de BD en el precio.

## 4. Tangente sin una tasa y regularidad bajo un criterio sumable

Sea $h\downarrow0$ el paso que deseamos controlar. Elegimos una sola escala mayor $H$ y escribimos $r=h/H$. Pedimos $H\to0$, $r\to0$ y $e(H)\le C r^4$. Siempre se puede tomar
$$
        \varepsilon(h)=h^2+\sup_{0<H'\le\sqrt h} e(H'),\qquad
        r=\varepsilon(h)^{1/4},\qquad H=h/r\le\sqrt h.
$$
Para $|x|\le1/4$, las secantes a distancia $r^2$ de la función convexa $Q_H$ encierran su derivada. Por (PA3) y (PA7) esto da $|Q_H'(x)-f_H'(x)|\le C r^2$. Restando el valor en $x=0$ y usando Taylor en $f_H'$ concluimos para $|z|\le D$ fijo
$$
 Q_H'(rz)-Q_H'(0)=r z f_H''(0)+O_D(r^2).
$$
El cociente que normaliza la derivada al paso menor es exacto. El piso de (PA7) permite dividir y da
$$
 Q_h'(z)
    =\frac{Q_H'(rz)-Q_H'(0)}{Q_H'(r)-Q_H'(-r)}
    =\frac z2+O_D(r),\qquad Q_h(z)=\frac{z^2}4+O_D(r).
 \tag{PA8}
$$
Así queda la convergencia en $C^1_{\rm loc}$ uniformemente en precios del compacto, usando sólo $e(H)\to0$. El argumento termina antes de considerar una métrica límite.

Para el valor absoluto de la curvatura usemos
$$
 A_h(q)=\frac{v(q+h)+v(q-h)-2v(q)}{h^2}.
$$
Para $1/2\le l\le1$, manteniendo exactamente el mismo $H$ y $f_H$ en todos los radios, se obtiene
$$
 \frac H{U(q,H)} A_{lh}(q)
       =\frac{Q_H(lr)+Q_H(-lr)-2Q_H(0)}{(lr)^2}
       = f_H''(0)+O(r^2).
 \tag{PA9}
$$
Se usó (PA7) hasta orden cuatro y el error $O(e(H)/r^2)$. Por el piso, $\sup_{q,l}|\log A_{lh}(q)-\log A_h(q)|\le C r^2$. Basta entonces la condición
$$
                 \sum_{j\ge j_0}\sqrt{\varepsilon(2^{-j})}<\infty .
 \tag{PA10}
$$
En efecto los logaritmos convergen uniformemente, primero en los radios diádicos y luego en todos por la misma cota. A radio inicial el máximo y el mínimo del cociente positivo se controlan por compacidad. Resulta $A_h\to A$ uniformemente con $A$ continua y $0<d\le A\le C$.

Para identificar la derivada clásica, integramos $A_h$ de $x$ a $y$ dentro del compacto ampliado. La primitiva de $A_h$ es
$$
  \frac1{h^2}\int_0^h [v(t+s)-v(t-s)]\,ds
$$
en la variable $t$. Tiende uniformemente a $c(t)$ por continuidad de $c$. Así $c(y)-c(x)=\int_x^y A(t)\,dt$ y $v''=A$. La inversa $-g'$ de $c$ tiene derivada $1/A$ en el punto correspondiente.

El criterio (PA10) admite el error logarítmico anunciado. Si se usa (PA4) o más generalmente $e(H)\le C H^\eta$ con $\eta>0$, conviene fijar directamente $r=h^{\eta/(4+\eta)}$. Entonces $H=h/r$ cumple $e(H)\le C r^4$ y (PA9) por suma geométrica da $\|A_h-A\|_\infty\le C h^\beta$ con $\beta=2\eta/(4+\eta)$. Como $c$ es ya Lipschitz, cada $A_h$ tiene constante de Lipschitz $\le C/h$ por derivación. Equilibrar ambos errores da $A$ Hölder de exponente $\beta/(1+\beta)$ y lo mismo para $g''$ en las velocidades correspondientes. Si se busca sólo (782), ésta es una prueba sin extrapolar con pesos firmados.


## 5. Transferencia a la ley conjunta de la semilla

De los resultados del §4 se toma **únicamente** (PA8) sin tasa. En esta sección $u$ designa una deriva browniana. En las unidades $B=B_T(q)$, $n=B^2$, $H=1/B$, sea $\lambda=B_{tT}(q+zH)/B$. Por la definición de escala,
$$
       t\lambda^{-2}\big[Q_H'(z+1/\lambda)-Q_H'(z-1/\lambda)\big]=1 .
$$
El lado izquierdo decrece estrictamente y converge a $t/\lambda^3$ uniformemente en compactos de $t,\lambda>0$ y $z$ acotado. Probar $(1\pm\epsilon)t^{1/3}$ da
$$
              B_{tT}(q+z/B)/B\longrightarrow t^{1/3}.
 \tag{PA11}
$$
También $U(q,zH)/U(q,H)\to z$ para $z>0$ fijo. Se recuperan los dos enunciados de (818) antes de cambiar a las unidades clásicas.

Tomemos ahora cualquier sucesión determinista de precios convergente en el compacto y escribamos $\chi_\infty$ para el límite de $\chi(q)$. Sean $P$ un límite de [091](../../avances/091_tramos.md) v1 §§4–6, $P_t(x;y)=P(x,0;y,t)$ y $g_u(x)=\sqrt{\chi_\infty}\mathcal W(x)+u x$ independiente del campo. La altura de la semilla en las coordenadas de $P$ se centra sumando $q(j-i)-T(t-s)v(q)$ y se divide por $B$, entre filas $i\simeq c(q)Ts+nx$, $j\simeq c(q)Tt+ny$. Se toma la semilla cruda para componer y para la independencia de las losas. En la interpolación se puede aplicar el piso cero a la semilla antes de centrar por (657).

Usamos el equilibrio de precio $p=q-u/B$ independiente de la losa. Para $j=\lfloor c(q)tT+ny\rfloor$ se tiene
$$
 \frac{h_j(tT)+qj-tTv(q)}B
   =\max_i\left\{\frac{Z_p(i)}B+u y_i+
             \frac{H_{0,tT}(i,j)+q(j-i)-tTv(q)}B\right\}.
$$
El origen de referencia para la lectura a precio $p$ está en $n(y-tQ_H'(-u))+O(1)$, por lo que su módulo es $O_{t,u,y}(n)$. Por (14.8) a ese precio y (PA11), todos los ganadores están a distancia de orden $n$ en cada norma fija para cada destino de una lista finita. La altura corregida tiene momentos uniformes por (14.8), (13.1) para el incremento desde el ancla y (PA8) para el cambio de centro.

En un compacto de orígenes los máximos convergen conjuntamente por la continuidad de la operación, el ajuste y la independencia. Para retirar el compacto en el límite, (655) a precio $q\pm k/B$ da para $t,k>0$ fijos y destinos en un compacto $P_t(x;y)\le V-k|x-y|$, donde $V$ tiene todos los momentos. En efecto la llegada del eje desde el origen cero cambia en $tnQ_H'(\pm k)$, las unidades de esa losa son comparables por (PA11) y la corrección adicional en unidades de $B$ es $tQ_H(\pm k)\mp k(y-x)+O(k/n)$. Se elige el signo dando descuento y se agotan los compactos de origen con un mismo control en ley por (655). Para el piso en la diagonal basta (622) de [089](../../avances/089_fijacion.md) v1 §§1–2. Elegir $k>|u|$ permite operar sobre $g_u$ con máximos en compactos aleatorios y salida continua. Se retira el recorte en las aproximaciones con la cota de ganadores anterior.

La media del miembro izquierdo es exactamente $tQ_H(-u)+u(j-c(q)tT)/n$ por el flujo. En la salida reanclada los incrementos tienen la ley del perfil inicial por estacionariedad espacial y temporal. El redondeo de una fila cuesta $o(1)$ en las unidades elegidas por (13.1). La integrabilidad uniforme y (PA8) dan, con el círculo que resta el valor en cero,
$$
  (P_t g_u)^\circ\ \stackrel{\rm ley}=g_u,\qquad
                \mathbb E(P_t g_u)(0)=t u^2/4 .
 \tag{PA12}
$$
La identidad en ley se verifica primero en listas finitas y se extiende por continuidad. Es (819) de [112] en la variante móvil.

Para precisar qué falta importar después, tomamos $b=(\chi_\infty/2)^{1/3}$, $a=b^2$, unidad espacial $bn$ y unidad vertical $aB$. El campo límite es entonces $a^{-1}P(bx,s;by,t)$. En cada duración $d>0$, (PA11) permite usar las mismas fórmulas en unidades de $dT$. La identidad $\chi_\infty b/a^2=2$ transforma la varianza browniana, y (PA12) con deriva $2ua/b$ da $u^2$ de flujo por $a/b^2=1$. Para una separación $m$ de las esquinas de un cuadrado unitario se cambia el precio en $2bm/B_{dT}(q)$. Por (PA8) el nuevo eje se mueve en unidades espaciales sin $b$ en $bm+o(1)$ y el cambio de centro vertical, en unidades con $a$, es $-m^2-2m(y_0-x_0)+o(1)$ con $x_0,y_0\in[0,1]$. Así (833) usa sólo el límite de las secantes. El radio final para las estimaciones espaciales es acotado independientemente de $m,d$ en el límite. Los umbrales físicos pueden depender de ambos.

Con estos datos se aplican [113](../../avances/113_referencia.md) v1 §§1–5 para (827)–(830), [114](../../avances/114_corrientes.md) v1 §§1–4, [115](../../avances/115_barreras.md) v1 §§1–4 y [116](../../avances/116_transicion.md) v1 **sólo §§1–4** para (853), luego [117](../../avances/117_horizonte.md) v1 §§1–4 y [118] v1 §§1–6 para (873). Estas referencias conservan las pruebas y los insumos externos de la comparación. Este paso no usa (854). Para precios móviles se pueden usar $b_T=(\chi(q)/2)^{1/3}$ y $a_T=b_T^2$ en la interpolación por la convergencia de esos factores en cada subsucesión de precios convergentes. Resulta la convergencia al paisaje en las cuatro coordenadas, uniforme en el sentido de toda elección determinista de precios dentro del compacto. El argumento no afirma un acoplamiento simultáneo para un continuo de precios.

Si se añade (PA10), por continuidad uniforme de $v''$ se tiene $U(q,H)=2H v''(q)+o(H)$ y $B_T(q)/T^{1/3}=(2v''(q))^{1/3}+o(1)$ uniformemente. Así se obtienen también las unidades clásicas de altura y espacio, respectivamente
$$
   \left(\chi(q)^2 v''(q)/2\right)^{1/3}T^{1/3},\qquad
   \left(2\chi(q) v''(q)^2\right)^{1/3}T^{2/3}.
$$
Para el modelo de BD se dispone de (PA4). El paso a (873) en unidades de secantes es lógicamente anterior a toda esta identificación de constantes.

## 6. Qué se puede perder sin una condición sumable

La tangente uniforme y la duplicación, como datos **deterministas**, son compatibles con una densidad oscilante. En $(-1/2,1/2)$ tomemos
$$
 a(x)=2+\sin\big(\log\log(\mathrm e^2/|x|)\big)\quad(x\ne0),
 \qquad c(x)=\int_0^x a(t)\,dt,\qquad v(x)=\int_0^x c(t)\,dt .
$$
El valor en cero de $a$ es irrelevante. La densidad está entre uno y tres, así que se cumplen las comparaciones de secantes. Fijemos $D\ge1$. Si $|q|\le2Dh$,
$$
     \int_{|x-q|\le Dh}|a(x)-a(h)|\,dx
                          \le C_D h/\log(\mathrm e^2/h).
$$
Para verlo se sustituye $x=h t$ y se acota la diferencia de los argumentos del seno por $C_D |\log|t||/\log(\mathrm e^2/h)$ en $0<|t|\le3D$, usando $\log(1+b)\le b$ para $b\ge0$ y el margen del denominador si $|t|\ge1$. Para $|q|>2Dh$, dentro de un compacto del dominio, sirve la misma cota con $a(q)$ por $|a'(x)|\le1/(|x|\log(\mathrm e^2/|x|))$ y $|x|\ge Dh$. De este modo $Q'_h(z)=z/2+O_D(1/\log(\mathrm e^2/h))$ para $|z|\le D$ uniformemente. En cambio $c(h)/h=a(h)+O(1/\log(\mathrm e^2/h))$ carece de límite en cero. El ejemplo distingue el contenido de (PA8) del valor absoluto de la curvatura. No constituye un contraejemplo al modelo aleatorio ni a la suficiencia de (PA10).

## 7. Elección de dependencias para la reconstrucción

La prueba del §3 puede abreviarse si sólo interesa la tangente. A radio $L$ fijo ya se tiene el piso de (PA6) por la comparación con $L_0$ y los techos $C L^{3/2}, C L^2$ para las derivadas segunda y tercera. Tómese $r=L^{-4}$, $H=h/r$, y para cada $L$ suficientemente grande hágase $h$ suficientemente pequeño para tener $e(H)\le L^{-16}$. Entonces $\|Q_H-F_L\|_{\infty,[-1,1]}\le C L^{-16}$ por (PA5). Con secantes de paso $L^{-8}$ el error en la derivada cuesta $\le C L^{-13/2}$, y Taylor en $F_L'$ a distancia $rz$ cuesta $C_D L^2 r^2$. En el cociente de (PA8) el error final es $O_D(L^{-2})$. Se toma primero $h\downarrow0$ y luego $L\to\infty$. Esto omite incluso la suma de las cotas superiores en radios diádicos.

Se consultaron en sólo lectura las vías posteriores de OSBD. La [identificación por espigas N395](../../../avances/auditoria_kpz/alternativas/identificar_espigas.md) §§1–7 también parte de las transiciones de espigas, pero incorpora la separación de dos huecos de N383. El [horizonte por colas N387](../../../avances/auditoria_kpz/alternativas/colas_horizonte.md) §§1–5 ofrece otra deducción de la propiedad de horizonte usada en [117]. El [paso a una fila en el eje](../../../eje/avances/396_una_fila_de_la_hoja_con_tasa_de_potencia_hasta_el_eje.md) §§1–2 se dirige a tasas de comparación de leyes con varias pruebas. Ninguna de esas deducciones es premisa aquí. Para la convergencia cualitativa en BD se pueden conservar sin cambio los insumos ya examinados en [113]–[118].


## 8. Adenda · Del coeficiente de respuesta al equilibrio browniano en un paso por intervalo

Esta adenda permite usar los §§1–5 directamente desde (773), (775) y (776) de [106] v1 §§1–3, con (13.1). Conserva la idea de acortar los intervalos de [107] v1 §§2–3. La novedad es una telescopía con la varianza de la convolución normal como variable, para reemplazar todo un intervalo por un incremento normal de una vez. Así se evita construir desplazamientos enteros aleatorios y no se acumula un error de redondeo en cada sitio del intervalo. Se aplica (773) sólo a premios enteros.

### 8.1. Reemplazo de un intervalo

Fijemos la pendiente $p$ y escribamos $\chi=\chi(p)$. Sean $A,B$ dos grupos de sitios enteros y $m\ge0$ entero tales que $A$ y $B+j$ cumplen las condiciones de [102](../../avances/102_respuesta.md) v1 §1 para $0\le j\le m$. En particular la separación inicial es al menos $n^{4/5}$ y todos los sitios están en $[-n^2,n^2]$. Para premios enteros $a_i,b_k$ sean
$$
 F=\max_{i\in A}(h_i+a_i),\qquad G_j=\max_{k\in B}(h_{k+j}+b_k),\qquad
 X_j=G_j-F,\quad Y_j=G_{j+1}-F+p .
$$
La altura es la del equilibrio anclado en cero. El precio se conserva fijo al desplazar el grupo. Con $\xi$ normal estándar independiente, para $s>0$ y $d_j=p(m-j)$ ponemos
$$
 C_j(s)=\mathbb E\max(F,G_j-d_j+\sqrt s\,\xi).
$$
Sea $\rho_s$ la densidad normal de **varianza** $s$. Integrando la parte positiva de una normal desplazada y derivando su fórmula explícita,
$$
 C_j'(s)=\tfrac12\mathbb E\rho_s(d_j-X_j),\qquad
 |C_j''(s)|\le C s^{-3/2}.
$$
Para la segunda se usa $\sup_x|\partial_s\rho_s(x)|\le C s^{-3/2}$. Estos pasos se justifican uniformemente en los premios porque las cotas de las derivadas son independientes del argumento de la densidad. Por $d_{j+1}=d_j-p$,
$$
 C_{j+1}(s)-C_j(s)=
  \int \rho_s(d_j-t)\,
            \mathbb E\big[(Y_j-t)^+-(X_j-t)^+\big]\,dt.
$$
Aplicamos (773) con $\phi(x)=\rho_s(d_j-\sqrt n\,x)$ de norma uniforme más constante de Lipschitz a lo sumo $C(s^{-1/2}+\sqrt n/s)$. El término principal es exactamente $\chi C_j'(s)$. Comparando con Taylor en la varianza,
$$
 |C_{j+1}(s)-C_j(s+\chi)|
 \le C\left[n^{-d_0}(s^{-1/2}+\sqrt n/s)+s^{-3/2}\right].
 \tag{PA13}
$$
Se usa (775) para el techo y el piso de $\chi$. La elección $s=1+(m-1-j)\chi$ da una telescopía desde $C_m(1)$ hasta $C_0(1+m\chi)$. Se retira la varianza uno en ambas puntas a coste acotado, por Lipschitz del máximo y adición de una normal independiente. Queda
$$
 \begin{aligned}
 &\left|\mathbb E\max(F,G_m)
       -\mathbb E\max(F,G_0-pm+\sqrt{m\chi}\,\xi)\right|\\
 &\hspace{18mm}\le C\left[1+n^{-d_0}
                        \big(\sqrt m+\sqrt n\log(2+m)\big)\right].
 \end{aligned}
 \tag{PA14}
$$
Los premios iniciales pueden ser reales redondeando cada premio una sola vez para demostrar (PA14). Se comparan los dos extremos con los premios originales a coste total a lo sumo uno. También pueden ser aleatorios independientes del perfil, por condicionamiento e integrabilidad. La normal de la derecha es nueva e independiente de esos premios y del perfil.

### 8.2. Listas finitas y la versión cualitativa

Para una lista fija de posiciones distintas $x_i$ en una ventana acotada, ordenadas, tomemos los sitios $k_i=\lfloor n x_i\rfloor$ y precios físicos $u_i\sqrt n+p k_i$. Al aplicar (PA14) al corte entre sitios consecutivos, $B+m$ es el grupo actual de todos los sitios a la derecha del corte. Se acorta la distancia a $l=\lceil n^{4/5}\rceil$, dejando los demás huecos sin cambiar. El número de sitios retirados de ese hueco es $m$. Al trasladar el grupo a la izquierda, $-pm$ mantiene exactamente la corrección $p k$ en cada nueva posición. Se le suma la misma variable normal de varianza $m\chi$ a todos los sitios de ese grupo. Se itera una vez por hueco con normales independientes, condicionando sólo en los reemplazos anteriores. Las posiciones en cada paso son deterministas. Nunca se condiciona en el ganador de un grupo.

Una vez acortados los huecos, por (13.1) se puede sustituir el perfil compensado por el de la primera posición con error $O(\sqrt l)$ en primera norma, con constante según el tamaño fijo de la lista. El valor común tiene media cero y sale del máximo. A cada normal de los huecos se le añade una normal independiente de varianza $l\chi$ a coste total del mismo orden. Las diferencias sucesivas corresponden ahora exactamente a los incrementos independientes de $\sqrt\chi\,\mathcal W$ en los sitios originales. Restituir el nivel en el primer sitio no altera la media del máximo, tampoco si la lista cruza el cero y ese valor está correlacionado con algunos incrementos. Por (PA14) el error total dividido por $\sqrt n$ tiende a cero. Esto da la convergencia de las medias de máximos con cualquier lista finita fija de premios en unidades de $\sqrt n$.

En realidad basta en (773) un $o(1)$ en vez de $C n^{-d_0}$, uniforme en grupos, premios y tests de norma más constante de Lipschitz acotadas. En (PA13) se empieza la telescopía en varianza $\epsilon n$ en vez de uno, con $\epsilon>0$ fija. Como $m=O(n)$ y $s\ge\epsilon n$, el coste por paso en unidades físicas es $o_\epsilon(n^{-1/2})+O_\epsilon(n^{-3/2})$. La suma dividida por $\sqrt n$ tiende a cero. Retirar la varianza $\epsilon n$ en ambas puntas cuesta $O(\sqrt\epsilon)$ en esas unidades normalizadas. Se envía después $\epsilon$ a cero. Este argumento supone ya la existencia del coeficiente común positivo continuo.

Para identificar la ley conjunta, añádase el sitio cero con premio $z$ en unidades normalizadas y tómense precios $-u_i$ en los demás sitios no nulos. Si $M$ es el máximo de las otras ofertas, los cocientes de diferencias de $\mathbb E\max(z,M)$ a izquierda y derecha de $z=0$ encierran $\mathbb P(M\le0)$. Los correspondientes cocientes límite convergen al mismo valor al hacer tender el paso a cero, porque un máximo finito de normales individualmente no degeneradas con premios no tiene átomos. Se obtienen así todos los ortantes. Con el ajuste indicado en §1 se tiene el dato browniano requerido en los §§2–5, sin una tasa para la convergencia del proceso.

### 8.3. Una potencia para las medias de máximos

Con (773) en su forma demostrada se recupera también (778), admitiendo por ejemplo $\tau=d_0/3$, $0<d_0<1/6$. Para cualquier lista de sitios en $[-n^{1+\tau},n^{1+\tau}]$ con premios reales deterministas se usa una malla de paso $b=\lceil n^{1-\tau}\rceil$ y se conservan el extremo izquierdo y el premio mayor de cada celda ocupada. Quedan $k\le C n^{2\tau}$ representantes, con distancias $\ge b\ge l$ entre vecinos. En ambas leyes el coste en unidades $\sqrt n$ es $\le C k^{1/8}\sqrt{b/n}\le C' n^{-\tau/4}$ por las octavas normas de los máximos locales. Puede moverse el representante extremo fuera de la ventana inicial, permaneciendo en $[-n^2,n^2]$ para $n$ grande.

Se aplica ahora (PA14) en cada uno de los $k-1$ huecos como en §8.2. Como $m\le Cn^{1+\tau}$, la suma de los errores en unidades $\sqrt n$ es
$$
 C n^{2\tau}\left[n^{-1/2}+n^{-d_0}
                   (n^{\tau/2}+\log(2+n))\right]\le C' n^{-\tau/4}.
$$
Suprimir el perfil compensado residual cuesta $C\sqrt{k l/n}$ por (13.1). Añadir las varianzas restantes de los huecos cuesta también $C\sqrt{k l/n}$ por la desigualdad maximal de segundo momento para las sumas parciales de las nuevas normales centradas independientes. Es $O(n^{\tau-1/10})=O(n^{-\tau/4})$. Se obtiene (778) con ese $\tau$ para $n$ grande, y en los tamaños acotados basta comparar con el máximo de los premios. Para (PA4) sigue valiendo el cambio de amplitud pues $C\sqrt L H^{d_0}=O(n^{(\tau-d_0)/2})\le C n^{-\tau/4}$ con esta nueva elección.

