# 057 · Constantes en función de la pendiente e integración

14 de diciembre de 2026, versión 1. BD bilateral lateral en la recta, relojes ordinarios de tasa uno. Usamos 001 v2 §1, 010 v2 §§1–2, 013 v2 §§1,3, 015 v2 §2, 025 v2 §§1–4, 029 v1 §1, 030–032 v1, 033 v2, 035 v1 y 053–056 v1. Se incorpora la idea de dos rangos de la adenda de revisiones/055.md. Las cotas se aplican en un compacto $K$ de pendientes interiores separado de cero, con un margen igualmente separado, también para las reflexiones. Todas las constantes serán uniformes dado el compacto y los parámetros indicados.

## 1. Coste de la maximal

Sea $r\in K$ tal que para algún $M\ge1$,
$$
                   \mu([r-u,r+u])\le M u\qquad(u>0),
                         \qquad \mu=v'' .
$$
Esto permite tomar la maximal $M(r)$ de 031 §3 en casi toda pendiente. Escribamos $c=v'(r)$, $L_M=\log(2+M)$. Para $U\ge2$, $|q-r|\le U^{-\epsilon}$ con $\epsilon>0$ fijo y $q$ en el compacto ampliado, tenemos en equilibrio de pendiente $q$, para $1\le T,n\le U$ y $p\ge1$,
$$
 \left\|\frac{\sup_{t\le T}|J(t)-t v(q)|}{\sqrt T}\right\|_p+
 \left\|\frac{\max_{k\le n}|S_k^q|}{\sqrt n}\right\|_p
        \le C_\epsilon\sqrt p\, (p+L_M)^{3/2}.
 \tag{342}
$$
Los tiempos se cuentan hacia adelante o hacia atrás desde una referencia fija. Los intervalos espaciales admiten las dos orientaciones. En particular para $M$ fijo la cola en cualquiera de los máximos normalizados es $\le C_M e^{-d_M\sqrt x}$ a nivel $x\ge1$ sin resto en $U$, por Markov con orden proporcional a $\sqrt x$.

Verifiquemos primero que el coste de (330) es a lo sumo polinómico en $M$. En 053 §§1–3 sólo se utilizan el margen de los compactos y (168), uniforme por (141). En (319)–(322) se pueden usar
$$
       \theta=2/5,\qquad \tau=(1/2-\theta)/20,\qquad
       h_s=(\log^3(2+s)/s)^{2/5}
$$
con constantes independientes de $M$ si $s\ge C M^6$. En efecto entonces $M h_s^{1/2}\le1$ para $C$ grande, y
$$
      s h_s\mu([r-h_s,r+h_s])\le s M h_s^2
                         \le \log^3(2+s)/h_s .
$$
En (321) se usa (182) con ese paso para el piso de la recta en $r$. Para la cola superior y confinamiento se aplica (203) con el mismo paso y exponente **uno** en (202), pues $h_s\le(\log^3(2+s)/s)^{1/3}$ y
$$
               \mu([r-u,r+u])\le M u
                   \le\frac{\log^3(2+s)}{s h_s^2}\,\frac{u}{h_s}.
$$
Sólo se necesita (203) a la duración indicada y el exponente de (202) puede ser distinto del usado para definir $h_s$. El argumento de 053 §§4–5 usa después las identidades numéricas de $\theta,\tau$ y $s|q-r|\le1$. Así el umbral de duración es la única dependencia nueva.

En 054 tomamos $h_0=C' M^6$, con $C'$ fijo suficientemente grande. Las duraciones de (319)–(322) son al menos $P\ge h_0$. Los exponentes $d_0',d,b$ de 054 §2 quedan fijos dado el exponente de proximidad en esa nota. El caso de $N$ pequeño por comparación con $h_0$ sólo requiere $N^{\epsilon'/2}<C h_0^d$ si $\epsilon'$ es ese exponente de proximidad, pues fuera de él $S\le C h_0^d N^{\epsilon'/2}\le N^{\epsilon'}$ ajustando la constante. En aquel caso la cota cruda $C N^2$ es polinómica en $M$. En los demás casos se obtiene $A\le C(1+h_0^d)+A/2$ en 054 §6. Las constantes en (317) para la última etapa de 054 son independientes de $M$. Por tanto en (330) el segundo miembro se puede tomar $C M^{b_*}$, con $b_*<\infty$ fijo y el exponente exponencial $\delta$ uniforme.

## 2. Dos rangos en la cola

En (334) tomamos $D=4$ y vemos que sólo hay que multiplicar el sumando exponencial por $M^{b_*}$. El horizonte y $\epsilon'$ de §1 se escogen según 055 §2 con ese $D$ fijo. Sea $m\ge1$ entero. Si $m\le\log(2+U)$ tomamos $l=\lceil C'(m+L_M)\rceil$ para que $M^{b_*}e^{-d_4 l}\le e^{-3m}$. Como $U^{-4}\le16e^{-4m}$, la iteración de 055 §3 con $w^2=32 C_4 T l^3/m$ da
$$
       \sup_{t\le T}\mathbb P\{|Y_t|>
                     C\sqrt{m T}(m+L_M)^{3/2}\}\le C e^{-m}.
 \tag{343}
$$
Se usó $m l\le C\sqrt{m T}\,l^{3/2}$ y la cota del factor de amplificación $e^{m/16}$.

Si $m>\log(2+U)$ se aplica (164) con potencia cuatro y horizonte auxiliar $V=(2+U)e^m$. Esa cota es uniforme en todo el compacto ampliado sin condición de proximidad. Con $L=\log(2+V)$ se tiene $m\le L\le3m$. Se usa el paso de nivel $C_4 L+w$ con $w^2=32 C_4 T L^3/m$, tomando $C_4$ de (164) aumentado a uno. El coeficiente de la integral en la recurrencia de 055 vuelve a ser $m/(16T)$ y el coste adicional en ella es $\le C e^{-4m}$ pues $T/w^2$ está acotado. Resulta (343) para este rango, de hecho con umbral $C m^2\sqrt T$.

La integración de (343) da norma $p$ en unidades de $\sqrt T$ a lo sumo $C\sqrt p(p+L_M)^{3/2}$. Por ejemplo se puede dominar por $C\sqrt Z(Z+L_M)^{3/2}$ con $Z$ una constante más una exponencial de tasa uno, y usar Hölder y $\|Z\|_p\le C p$. En la malla diádica se usa el orden $\max(4,p)$, por lo que la serie tiene razón a lo sumo $2^{-1/4}$. Se obtiene el primer máximo de (342).

Para el segundo repetimos 055 §4. El premio de semilla en la comparación del signo positivo tiene error de norma $p$ a lo sumo $C p\sqrt t$ por (74) con parámetros $\pm c_1/\sqrt t$ y por (84), usando el cono en tiempos acotados. En (143) la suma de las colas sobre los horizontes enteros cuesta $C e^{-d x}$ en unidades de $\sqrt T$ para $x$ grande por su misma demostración, y por tanto la norma es $\le C p\sqrt T$. Los fallos excepcionales de acceso o de exclusión del origen cuestan en norma $p$ a lo sumo $C n p e^{-d n/(2p)}\le C' p^{3/2}\sqrt n$ por Cauchy con la cota cruda en norma $2p$ de la suma de gradientes exponenciales. El coste dominante es el de la corriente del párrafo anterior. Los cambios de horizonte por factores acotados se hacen ajustando el exponente de proximidad como en 055. La misma suma diádica en espacio termina (342).

## 3. Constante uniforme en los precios bien aproximados

Con $r,c,M$ de §1, para $T\ge2$ y $n$ el entero más próximo a $cT$ con desempate fijo, se tiene
$$
  \max_{Y\in\mathcal Y_T(r)}\|Y\|_p
           \le C_p M^{1/3}\log^2(2+M)\,T^{1/3},
 \tag{344}
$$
donde el conjunto de variables es
$$
 \mathcal Y_T(r)=\left\{
     W_T(r;0)-Tv(r),\
     X_r(T,0;c),\
     H^+_{0,T}(0,n)-Tv(r)+rn\right\}.
$$
Se permite trasladar los extremos y cambiar el último centro por $Tg(n/T)$ cuando $|n|\le T$. La diferencia de los centros es uniforme para $T$ grande por el compacto interior de direcciones y la regularidad de $g$. En tiempos acotados se usa $|n|\le T$ si se trabaja con $g$, o se considera sólo el centro de tangente. Para $M\ge T^{1/100}$ basta (180) y (195) pues $\log(2+T)\le C L_M$. En tiempos acotados bastan también las estimaciones crudas. Queda por tanto $1\le M<T^{1/100}$ a $T$ grande.

Justificamos el efecto de (342) en la iteración. Sea $D=L_M^3$. Para $|z-r|+d\le T^{-\kappa}$ y $4/T\le d$, en el rango de (335), su conclusión vale ahora con constantes independientes de $M$ para
$$
                  B'=D/d+T d\,\mu([z-d,z+d]),\qquad R'=B'/d .
$$
En efecto hasta radio $T^6$ el coste espacial en norma fija es $\le C_p\sqrt{D l}$ a radio $l$, por (342). En pasos $d'\ge1/T$ tomamos $D/d'$ en lugar de $1/d'$ en la prueba de 056 §1. Se tiene $U_*\le C DT$, $R_*\le C D T^2$ y $\sqrt{D R_*}\le U_*$. Para múltiplos $C's R_*$ con $s\le T^2$ la cota de radio $T^6$ alcanza. Para mayores se absorbe el logaritmo de (168) en $C s^{1/4}$ como allí. Las comparaciones de las dos franjas dan un término $C a^{3/4}\sqrt{D U_*/d'}$ y la absorción cuesta $C D/d'$. La suma de malla y el paso final de (335) quedan con las nuevas escalas y las mismas constantes uniformes.

Adoptamos entonces
$$
       h=(D/(MT))^{1/3},\qquad B=D/h=TMh^2,\qquad R=B/h=B^2/D .
$$
Se tiene $B\le\sqrt T$ para $T$ grande, $R=o(T)$ uniformemente y $h\le C T^{-1/3}$ porque $D/M$ es acotado. En el precio $r$ la conclusión modificada de (335) con paso $h$ prueba (344) para las dos primeras variables, pues $B=M^{1/3}T^{1/3} L_M^2$.

Para la semilla tomamos las raíces a nivel $B/T$ y $Q=B/\delta$ como en 056 §2. Basta el piso (185) independiente de $M$, de modo que
$$
        h\le\delta_\pm\le C T^{-1/6}\ell(T)^2,\qquad
                          T^{1/3}\le Q\le R .
$$
Rastreamos los costes de 056 §§3–4. El precio $z$ en el lado largo con radio $\delta/4$ tiene $B'\le C B$ pues $D/\delta\le B$. Los precios $q$ de la maximal a distancias entre $a\delta$ y $2a\delta$, $a\le T^{1/100}$, tienen $B'\le C B$ con paso $h$ pues $TMh^2=B$. Todos los intervalos están a distancia $\le T^{-1/10}$ del precio central, incluso en la orientación invertida respecto de $-r$. En la comparación de altura a partir de la referencia, con $G$ el error de tangencia y $b=TG/B$, se paga a lo sumo
$$
       C_p\left(B+\sqrt{D(1+Q+T\sqrt{MG})}\right)
                         \le C'_p B b^{1/4},
$$
pues $T\sqrt{MG}=(B^2/D)\sqrt b$. En la cota del lado equivocado con descuento $\lambda$ usamos $l_0=\lceil D/\lambda^2\rceil$ y (342), que da norma $p$ hasta esa longitud $\le C_p D/\lambda\le C_p B$. En cada corona el coste previo a descontar lleva el factor $2^{k/2}$ y el umbral lleva $2^k$, así que la misma suma de 056 aplica. Basta radio $6T$ para el máximo con descuento. Al efectuar los cruces, la oscilación de los perfiles finales en radio $C a Q+1$ cuesta $\le C_p\sqrt{D a Q}\le C_p\sqrt a B$. El cambio de precio cuesta $O(a^2 B)$. Todas las aplicaciones de (342) caben en horizonte $T^6$ con un exponente de proximidad fijo. Por la misma comparación con el ganador de la recta $z$ e integración hasta el tope, usando $|n-cT|\le1$ y la falta de acceso exponencial, se obtiene la tercera cota de (344), con ambos centros.

## 4. Integración en pendientes

Para $1\le p<3$ se deduce
$$
     \int_K \max_{Y\in\mathcal Y_T(r)}\mathbb E|Y|^p\,dr
                              \le C_{p,K}T^{p/3}\qquad(T\ge2).
 \tag{345}
$$
En efecto la función $M(r)^{p/3}\log^{2p}(2+M(r))$ es integrable por (179), sumando las clases $2^k\le M(r)<2^{k+1}$. La derivada de $v$ se puede completar con la derecha en el conjunto excepcional. Los redondeos son medibles y para los momentos de los tránsitos se usa el argumento de aproximación por rectas de 031 §3. En particular el promedio de las varianzas para cada una de las tres lecturas cuesta $O_K(T^{2/3})$. El muestreo en pendiente es de Lebesgue y en cada pendiente el centro de (344) es determinista. No se afirma una cota para la varianza de una mezcla de lecturas sin descontar sus distintos centros.
