# Forma, velocidad afín y curvatura media al acercarse al eje

**14 de diciembre de 2026.** Usamos las convenciones de la línea a densidad fija y deducimos estimaciones uniformes desde las visitas obligatorias. Es esencial distinguir una secante a distancia polinómica de un límite de secantes a dirección fija.

## 1. Dos descripciones de la forma

Denotamos por $g$ la forma por columna de [56]. En los relojes ordinarios de [59], sea $H_{s,t}(i,j)$ el premio de semilla, con valor $-\infty$ sin acceso. Escribimos $H(T,n)=H_{0,T}(0,n)$, $H^+=\max(H,0)$, con $n=k-1$ avances. Sean
$$
 \begin{split}
     G(c)&=c\,g(1/c),\qquad 0<c<1,\\
     W_T(r)&=\max_{n\ge0}\{H_{0,T}(-n,0)+rn\},\\
     v(r)&=\sup_{0<c<1}\{G(c)+rc\}.
 \end{split}                                                     \tag{1}
$$
Así el perfil inicial para $W$ es $h_i=-ri$, con gradiente $h_{i-1}-h_i=r$. Para cada $0<c<1$, cada sucesión determinista de enteros $n/T\to c$, y para cada $r\in\mathbb R$ fijo,
$$
            T^{-1}H^+(T,n)\longrightarrow G(c),\qquad
            T^{-1}W_T(r)\longrightarrow v(r)
                               \quad\text{en } L^1.              \tag{2}
$$
La primera convergencia es localmente uniforme en $c$ por continuidad y extracción y la segunda en $r$ por la cota de accesibilidad de abajo. Son identificaciones de funciones deterministas. No se requiere una tasa de aproximación a la velocidad para utilizarlas.

En efecto la semilla está entre el valor que exige visita a las $n+1$ columnas y el máximo entre ese valor y el de visitas sólo a las últimas $n$, por [59, §2]. Los tres se truncan por cero después de maximizar. Se aplica [56, (2)] en cada extremo. El mismo argumento sirve tras trasladar determinísticamente la caja. La concavidad de $G$ resulta de la de $g$ por la perspectiva, o de los apoyos de §2. Se extiende con límites laterales finitos en ambos extremos, con $G(0)=1$ por [161, (1)] y $G(1)$ finito por monotonía de $g$ y $g(\ell)\ge\ell$ para $\ell>1$.

Para probar la segunda afirmación, el mayor $n$ accesible en $W_T$ es $D_T$ con ley de Poisson de media $T$. Se lee desde el destino hacia atrás retrocediendo una columna en la primera marca disponible en cada paso. La decisión más temprana al recorrer en reversa siempre deja disponible el resto de cualquier recorrido más tardío. Las esperas son exponenciales independientes de media uno. En particular todos los máximos son finitos. La parte inferior del límite en probabilidad se obtiene con un $c$ interior fijo que aproxime el supremo, usando la primera convergencia de (2) y $G(c)>0$.

Para la parte superior sea $0<\delta<1/4$, y restrinjamos a $D_T\le (1+\delta)T$, con probabilidad tendiente a uno. Aproximamos cada $n$ por arriba mediante un $m$ de la lista $\lceil j\delta T\rceil$, $1\le j\le\lceil(1+\delta)/\delta\rceil$, a distancia $\le\delta T+1$. En la losa de tiempo $[-4\delta T,0]$ hay acceso desde $-m$ hasta $-n$ simultáneamente en todos esos casos con probabilidad tendiente a uno, por la suma de a lo sumo $\delta T+1$ exponenciales y unión. Por composición,
$$
       H_{0,T}(-n,0)+rn
              \le H_{-4\delta T,T}(-m,0)+rm+|r|(\delta T+1).
$$
Para la lista fija de índices $j$ las direcciones límite están estrictamente en $(0,1)$. Al dividir por $T$ la cota superior es a lo sumo $(1+4\delta)v(r)+|r|\delta+o_{\mathbb P}(1)$, por la primera parte. Se envía $\delta$ a cero.

Para la integrabilidad uniforme tomamos un entero $m\ge A T$ con $T\ge1$ y $A$ grande absoluto. Si $D_T\le m$, cualquier camino que cobró al menos $m$ marcas suministra una palabra de $m$ marcas en orden temporal con índices no decrecientes entre $-m$ y $0$. Su probabilidad de existencia es a lo sumo
$$
                       \binom{2m}m T^m/m!\le(4eT/m)^m
$$
por las medidas factoriales de los procesos, integrando en el simplex de tiempos estrictamente ordenados. El evento $D_T>m$ tiene también probabilidad exponencialmente pequeña en $m$. Esto controla $W_T(r)>(1+|r|)m$ y permite pasar a $L^1$. La constante de Lipschitz de $W_T/T$ en el parámetro está acotada por $D_T/T$, de media uno, y la de $v$ es a lo sumo uno.

## 2. Pendientes y expansión

Para cada $\ell=1/c>1$ y $b_\ell\in\partial^+g(\ell)$, pongamos
$$
              A(c)=g(\ell)-\ell b_\ell=c_\ell,\qquad
              r(c)=-A(c).
$$
Se permite cualquier elección del apoyo. De $g(1/d)\le g(\ell)+b_\ell(1/d-\ell)$ para $0<d<1$ resulta
$$
    G(d)\le b_\ell+A(c)d,\quad G(c)=b_\ell+A(c)c,\quad
    v(r(c))=b_\ell,\quad G(c)=\min_r\{v(r)-rc\}.                 \tag{3}
$$
Todo apoyo de $G$ se obtiene así invirtiendo la desigualdad por el mismo cambio de variables, y $c$ es subgradiente de $v$ en $r(c)$. Para $r$ negativo de módulo suficientemente grande, en (1) siempre maximiza algún $c$ interior. En efecto $G$ es acotada y por la expansión a continuación $G(c)+rc>1$ para $c$ suficientemente pequeño según $r$. Todo maximizador tiende a cero cuando $r\to-\infty$, uniformemente sobre las elecciones.

Con las constantes de [161, §1], en particular $c_{\rm fis}$ de [148, (1)], se tiene cuando $c\downarrow0$, para todo $\epsilon>0$,
$$
 \begin{split}
 G(c)&=1+2\sqrt c-\kappa c^2+b_P c^{5/2}-c_{\rm fis}c^3
                                     +O_\epsilon(c^{31/10-\epsilon}),\\
 v(r(c))&=1+\sqrt c+\kappa c^2+O_\epsilon(c^{5/2-\epsilon}),\\
 r(c)&=-c^{-1/2}+2\kappa c+O_\epsilon(c^{3/2-\epsilon}).
 \end{split}                                                      \tag{4}
$$
La primera línea es [161, (1)], la segunda usa [115, (2)] y la tercera se obtiene restando y dividiendo por $c$. En particular, para $r=-m$, $m\to\infty$, y cualquier dirección óptima $c_m$,
$$
 \begin{split}
      c_m&=m^{-2}-4\kappa m^{-5}+O_\epsilon(m^{-6+\epsilon}),\\
      v(-m)&=1+m^{-1}-\kappa m^{-4}+b_Pm^{-5}
                      -c_{\rm fis}m^{-6}+O_\epsilon(m^{-31/5+\epsilon}).
 \end{split}                                                      \tag{5}
$$
En efecto $m=-r(c_m)$ para un apoyo según (3). Primero $x=\sqrt{c_m}\sim1/m$, luego $mx=1-2\kappa x^3+O_\epsilon(x^{4-\epsilon})$ por (4), lo cual da $x=m^{-1}-2\kappa m^{-4}+O_\epsilon(m^{-5+\epsilon})$. Al evaluar $G(c_m)-mc_m$, usamos
$$
                2x-mx^2=m^{-1}-m(x-m^{-1})^2 .
$$
El cuadrado con su factor y el error de sustituir $x$ por $m^{-1}$ en los tres monomios de corrección son $O(m^{-7})$. En (4) se usa si hace falta una pérdida menor que $\epsilon/2$. Ningún paso diferencia un error asintótico.

## 3. Secantes de las velocidades características

Sean $0<\gamma<1/500$, $P>0$ fijos y $c,d\in[\delta/2,\delta]$ con $\delta\downarrow0$. Para
$$
             D(c,d)=G(c)+A(c)(d-c)-G(d)
$$
la desigualdad [64, (2)], multiplicada por $d$, da
$$
 \left|D(c,d)-\frac{(\sqrt d-\sqrt c)^2}{\sqrt c}\right|
   \le C_{\gamma,P}\delta^\gamma
    \left(\frac{(\sqrt d-\sqrt c)^2}{\sqrt c}+\delta^{1/2+2P}\right).
                                                                  \tag{6}
$$
En [64] se toman $\lambda=1/c,\mu=1/d,H=P$. Si $|d-c|\ge\delta^{1+P}$ el error es relativo de orden $O_{\gamma,P}(\delta^\gamma)$, y lo mismo vale para el par invertido. Como
$$
 \begin{split}
      (r(d)-r(c))(d-c)&=D(c,d)+D(d,c),\\
      v(r(d))-v(r(c))-c(r(d)-r(c))&=D(d,c),
 \end{split}
$$
se obtiene en esas separaciones
$$
 \begin{split}
  r(d)-r(c)&=(c^{-1/2}-d^{-1/2})(1+O_{\gamma,P}(\delta^\gamma)),\\
  \frac{d-c}{r(d)-r(c)}
     &=\sqrt{cd}(\sqrt c+\sqrt d)(1+O_{\gamma,P}(\delta^\gamma)).
 \end{split}                                                      \tag{7}
$$
La primera igualdad usa que el apoyo de $1+2\sqrt c$ tiene pendiente $c^{-1/2}$. En particular cuando $|d-c|=o(c)$ en ese rango, la segunda línea es $2c^{3/2}(1+o(1))$. Todas las estimaciones son uniformes en los apoyos.

## 4. Interpretación y límite de la transferencia

Las convenciones de §1 son las del tomo II de densidad fija, archivo `../avances/objetivo_2/manuscrito_paisaje.md`, preámbulo, líneas 34–60, SHA-256 abreviado `08402d919997f285`. Las identificaciones (1)–(7) tienen prueba propia y no dependen de los teoremas de la línea superior.

Para una interpretación adicional usamos los enunciados del tomo III, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`, caps. 55, 60, 102 y 103 §1. La versión leída el 14 de diciembre tiene dictámenes favorables en `../avances/objetivo_2/forma/revision.md`, `02cb90f8783215c3`, §§3, 8, 35–39. En ese tomo las menciones de [167] y [168] del eje en el cap. 76 explican una diferencia de métodos. La prueba allí emplea dos bandas estacionarias. Ninguno de los cuatro enunciados citados usa esta transferencia. Para las afirmaciones que siguen sobre derivadas tomamos como insumo el teorema interior de ese manuscrito. No se precisa su identificación de las leyes límite de semilla ni su aproximación con un paisaje.

Para los relojes unitarios en la recta entera y **cada** $0<c<1$ ese resultado da $r(c)=-G'(c)$, $v'(r(c))=c$, $v\in C^2((-\infty,r_*))$ con $v''>0$, donde $r_*=\lim_{c\uparrow1}r(c)$. Los apoyos en §2 son únicos y $g$ es $C^2$ por la función inversa. En efecto
$$
             -G''(c)=\frac1{v''(r(c))},\qquad
              g''(\ell)=c^3 G''(c).
$$
Entonces la segunda línea de (7) es **exactamente** la media de $v''$ en el intervalo entre $r(c)$ y $r(d)$ y su recíproco es la media de $-G''$ entre $c$ y $d$. Por ejemplo, si $0<c<d$ y $d-c$ está entre $c^{1+A}$ y $c^{1+B}$ con $A>B>0$ fijos, esas medias son respectivamente
$$
     2 c^{3/2}(1+O(c^\gamma+c^B)),\qquad
     \tfrac12 c^{-3/2}(1+O(c^\gamma+c^B)).
$$
Se toma $\delta=d$ y $P>A$ en (7). Esto cuantifica una degeneración de (CU). Una constante inferior para todas las secantes en un compacto que incluya esas dos pendientes debe ser a lo sumo la primera media. La positividad interior por sí sola no da una cota inferior uniforme de ese mismo orden.

El término $\delta^{1/2+2P}$ en (6) impide tomar $d\to c$ a $c$ fijo con error relativo controlado. La continuidad interior no excluye oscilaciones en ventanas más pequeñas que toda potencia. Por ello no inferimos $v''(r(c))\sim 2c^{3/2}$ en cada punto, ni el equivalente de la susceptibilidad $\chi$ del equilibrio. Tampoco reemplazamos en el campo los divisores físicos por los de densidad fija sin probar antes la equivalencia requerida.
