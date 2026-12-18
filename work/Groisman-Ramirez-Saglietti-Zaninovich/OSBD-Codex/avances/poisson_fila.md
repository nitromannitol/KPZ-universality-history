# Un residuo de corriente en el tándem y una ecuación de Poisson

**Equivalencias bajo (CU).** Se trabaja a una pendiente por vez, en tiempo ordinario, y con el operador de la corriente bilateral. En [objetivo.md](objetivo.md) §41 la desigualdad de deriva para un gradiente usa el exponente $\zeta=(p-1)/(2p)$. Al restar a la corriente la contribución del gradiente sobre la característica aparece el exponente $2\zeta$ y una ecuación de Poisson con costo $z^{-1/(p-1)}$. Damos una comparación directa entre los residuos y las corrientes en intervalos, y otra caracterización por dos salidas de longitud variable. La mejora del exponente de deriva es para un observable distinto. No mejora por sí misma la potencia $p$ disponible.

## 1. Ley y operadores

Fijemos $r$ en un intervalo abierto de (CU), $c=v'(r)$ y $v=v(r)$. Las constantes son locales en el compacto interior de pendientes, con ampliación para los comparadores. Se usa la ley $\pi_r$ de la trayectoria de altura $A$ de una fila del equilibrio ordinario de [A], anclada en cero. Se observan todos los tiempos, sin sesgo de Palm. El operador $K$ de [prediccion_fila.md](prediccion_fila.md) §2 envía una función de la salida a su predicción dada la entrada, usando un reloj $N$ fresco de tasa uno y la regla
$$
   U_N A(s)=\sup_{u\in N,\ u\le s}\{A(u)+1+N(u,s]\}.
$$
La salida es este máximo reanclado en cero. Se tiene $\pi_r K=\pi_r$. En $L^q(\pi_r)$ ponemos
$$
 T_s g(A)=g(A(\cdot+s)-A(s)),\qquad B=T_{1/c}K.
$$
Por invariancia del reloj ante cambios de ancla, $K$ conmuta con todas las traslaciones y $B^m=T_{m/c}K^m$. Los adjuntos de segunda norma se extienden a contracciones en $L^1$ y $L^\infty$ por la realización como esperanzas condicionales bajo la ley estacionaria.

Con $f(x)=1+x^+$ escribimos
$$
 \begin{aligned}
  b(A)&=\mathbb E_N[A(0)-U_N A(0)]-r,\\
  \phi(A)&=\mathbb E_N f(A(0)-U_N A(0))-v,\\
  D(A)&=\mathbb E_N[U_N A(1/c)-A(0)]+r-v/c
        =\int_0^{1/c}T_u\phi(A)\,du-b(A),\\
  G_L(A)&=A(L)-A(0)-v L \qquad (L\ge0),\\
  S_m&=\sum_{j=0}^{m-1}B^j D .
 \end{aligned}
$$
La identidad para $D$ se obtiene compensando el reloj de salida, como en (Comp) de la nota citada. Todas las variables están centradas, con momentos de cada orden fijo a $L,m$ fijos por [F] (EspP) y la compensación de los saltos. Para esta última basta Cauchy–Schwarz y Mecke como en [objetivo.md](objetivo.md) §31.1.

Para el perfil estacionario de alturas sin reanclar durante la evolución y con $A$ en la fila cero se cumple
$$
 \begin{aligned}
 S_m(A)&=\mathbb E[h_m(m/c)-h_0(0)+rm-vm/c\mid A],\\
 \boxed{\ (T_L-I) S_m=(B^m-I)G_L .\ }
 \end{aligned}
 \tag{IntercambiarCorriente}
$$
En efecto al pasar de la fila $j$ a la $j+1$ entre los tiempos $j/c$ y $(j+1)/c$ se usa $D$ con la corriente correspondiente al primer tiempo. Las filas futuras son independientes de las anteriores por unilateralidad y se itera (Cola). Para la segunda identidad se resta la fórmula en el tiempo original de la misma fórmula con los dos tiempos desplazados por $L$. La corriente de la fila inicial es conocida y la final se predice con $B^m$. No se condiciona en el perfil espacial de tiempo cero.

## 2. Criterio con el doble del exponente de deriva

Sean $2<p\le3$, $\xi=(p+1)/(2p)$, $\zeta=1-\xi$. Son equivalentes con uniformidad local en $r$ los enunciados siguientes.

1. $\Delta_a(r)=O(a^p)$ para $a$ positivo pequeño.
2. $\|S_m\|_1\le C m^{1/p}$ para $m\ge1$.
3. Para todo $0<z\le1$ hay $F,Z\in L^1(\pi_r)$ tales que
$$
 D=(I-B)F+Z,\qquad
         \|F\|_1\le C z^{-1/(p-1)},\qquad\|Z\|_1\le z .
 \tag{PoissonFila}
$$
4. Para $|g|\le1$ se cumple
$$
 \boxed{\quad |\langle D,g\rangle|\le C\|(I-B^*)g\|_\infty^{\,1-1/p} .\quad}
 \tag{DerivaFila}
$$
En 2 basta una sola longitud $m\in[M,2M]$ para cada $M$ diádico suficientemente grande. En 4 basta pedir la desigualdad para los ensayos suaves de §4.

**Prueba de 1 a 4 en orden.** Por (IntercambiarCorriente) basta para 2 el control característico de [objetivo.md](objetivo.md) §25.3. En primera norma se comprueba también a partir del puente desde cero hasta $m$ en duración $m/c$. Su déficit inclinado en acceso tiene norma $O(m^{1/p})$ por [F] (Pu) con la potencia supuesta. En falta de acceso se usa el camino vertical desde $m$ con el costo de la entrada y la probabilidad exponencial de la excepción. El centrado duplica la cota de la parte negativa para dar la primera norma.

Supuesto 2, para $M\ge1$ pongamos $F=M^{-1}\sum_{m=1}^M S_m$. Entonces
$$
    D-(I-B)F=B S_M/M,\qquad
    \|F\|_1\le C M^{1/p},\qquad \|B S_M/M\|_1\le C M^{1/p-1}.
$$
Tomamos $M=\lceil(C'/z)^{p/(p-1)}\rceil$ con $C'$ grande y obtenemos 3. En particular el resto se consigue por un promedio y no se precisa una tasa mejorada para el último término $B^M D$. Para 4, con $d=\|(I-B^*)g\|_\infty$, se obtiene la cota $Cdz^{-1/(p-1)}+z$ por dualidad. Si $0<d\le1$ se toma $z=d^{1-1/p}$, si $d=0$ se pasa al límite y en el resto basta la norma de $D$.

Además 4 implica 2 directamente, pues para $g_0=\operatorname{sgn} S_m$,
$$
 g=m^{-1}\sum_{j=0}^{m-1}(B^*)^j g_0,\qquad
 \|S_m\|_1=m\langle D,g\rangle,\qquad
 \|(I-B^*)g\|_\infty\le 2/m.
$$

## 3. Dos escalas distintas en el mismo tándem

Suponemos un fallo de 1. Tomamos el récord bilateral de [I] §7 con $2<p_-<p_0<p$, las mismas dos pendientes de [transporte_etiqueta.md](transporte_etiqueta.md) §5 y sus constantes $\lambda,h,\epsilon_*>0$. Recordemos las escalas
$$
 H=1/b_*,\qquad t=H^p/M_*,\qquad R=\sqrt{tH},
 \qquad M_*\to\infty,\quad t\gtrsim H^{p_0}.
$$
La letra $b_*$ es el parámetro de presión del récord. Para cada índice se puede escoger **una** de esas dos pendientes $r$, manteniéndola en todos los tiempos y operadores del índice, de manera que con $L=\lfloor hR/2\rfloor$
$$
                 \|G_L\|_1\ge c_1 H .
 \tag{CorrienteGrande}
$$
En efecto, para $\rho$ y $\rho+\lambda H/R$ el intervalo de $\lfloor hR\rfloor$ gradientes terminado en cero coincide en el acoplamiento ordinario de relojes comunes con probabilidad al menos $\epsilon_*$. Al continuar durante $L$ las alturas de la fila cero pueden usar sólo esos datos salvo una cadena de al menos $\lfloor hR\rfloor$ filas hacia atrás, de probabilidad exponencial por el cono. Por tanto las corrientes sin centrar coinciden con probabilidad al menos $\epsilon_*/2$. Sus medias difieren en al menos $c_2 H$ por la cota inferior de $v'$ y la elección de $L$. Se suma el costo de los dos valores absolutos centrados y se elige una marginal.

Usaremos también
$$
             \|G_L\|_2\le C H,\qquad
             \sup_{0\le a\le l R}\|T_a G_L-G_L\|_1\le C\sqrt l\, H
                 \qquad(0<l\le1\ \text{fijo}) .
 \tag{ModuloCorriente}
$$
Para el primer control, se comparan las alturas de la fila cero en tiempos $0,L$ con la de la fila $\lfloor ct\rfloor$ en tiempo $t+L$. Las duraciones $t,t+L$ permiten (CarBi) con $B_u=O(H)$, y para la duración mayor la corrección del origen es $O(R)$, con costo de segunda norma $O(H)$ por (EspBi) a escala $t$ y partición en intervalos. Para el segundo basta $\|G_a\|_1\le C\sqrt l\,H$ por estacionariedad. Es (CortaIntervalos) de [pasado_simetrico.md](pasado_simetrico.md) §7.3. La misma comparación de alturas en duración $l^{3/2}t$ y $l^{3/2}t+a$ usa (PuBi) en la pendiente ajustada al desplazamiento exacto, a distancia $O((1+lR)/(l^{3/2}t))$ de la original, dentro del margen en ambas pendientes. Por tanto $B_u\le C\sqrt l\,H$ y el cambio en la forma cuesta $O((1+lR)^2/(l^{3/2}t))=O(\sqrt l\,H)$ para un índice suficiente según $l$.

Para $j$ entero con $j/t$ en un intervalo compacto de $(0,\infty)$ y $u=j/4$ se obtiene
$$
             \|B^j G_L\|_1=\|K^j G_L\|_1
                    \le C L B_u/R_u .
 \tag{SalidaLarga}
$$
Aquí $B_u,R_u$ con subíndice son las escalas numéricas de [I] (EscBi). La constante $C$ no depende del intervalo de razones fijado, aunque sí puede depender de él el índice desde el que vale la estimación.

Justificamos esta extensión de [G] (DisM) siguiendo [prediccion_fila.md](prediccion_fila.md) §3. Arrancamos en $-u$ con dos equilibrios independientes de pendiente $r$, el primero el verdadero, y usamos los mismos relojes futuros. Sobre una ventana fija de $\lfloor R_u\rfloor$ gradientes a tiempo cero, los dos perfiles se encajan entre dos equilibrios de pendientes $r\pm C_3 k B_u/R_u$ con los mismos relojes futuros, salvo error $C_q k^{-q}$. Aquí $1\le k\le u^{1/10}$ y $C_3$ es grande fijo. Las pendientes están en el margen de (TubBi) y (EspBi) uniformemente, pues $u^{1/10} B_u/R_u\le u^{-3/20}$. Por (TubBi) los orígenes en los extremos quedan en radios $k R_u$ de los centros correspondientes. Por la curvatura inferior el de la pendiente mayor en el destino derecho está a la izquierda de los dos originales en el izquierdo, y al revés para la menor. El orden de los orígenes extremos y el intercambio de tramos al cruce dan el encaje en toda la ventana. La suma de diferencias absolutas se mayoriza entonces por la suma de anchos, de segunda norma $\le C(1+k)B_u$ por (EspBi) y la diferencia de medias. Sumando por primer éxito en $k$ diádico, con Cauchy–Schwarz y $q$ grande, resulta costo de primera media $\le C B_u$. En el fallo final basta el costo crudo de segunda norma $O(R_u)$ por los momentos locales. Al promediar por sitio la invariancia conjunta por traslación da una discrepancia media $\le C B_u/R_u$ en $j$.

En la segunda copia sustituimos los relojes de las filas $\le0$ en la losa por otros independientes. El gradiente en $j$ cambia con probabilidad exponencialmente pequeña por el cono de Poisson y esta copia es ahora independiente de la entrada bilateral $A$ de la primera.
 Así, por Lipschitz de $f$, la tasa de la fila $j$ predicha desde $A$ difiere de $v$ en primera norma a lo sumo en $C B_u/R_u$. Se usa el mismo argumento en cualquier tiempo determinista y se integra la predicción en $[0,L]$ por (Comp), obteniendo (SalidaLarga).

Por otro lado, para $j/t$ en un intervalo compacto de $(0,c]$, (CarBi) en el tiempo $j/c$ da
$$
        \|(B^j-I)G_L\|_1\le 2\|S_j\|_1
               \le C (j/t)^{1/p}H.
 \tag{SalidaCorta}
$$
Aquí se usó (IntercambiarCorriente) y $B_{j/c}\le (j/(ct))^{1/p}H$. En (SalidaLarga), si $j\ge4t$, el costo es a lo sumo $C H(j/t)^{-(p_--1)/(2p_-)}$.

## 4. Las pruebas de deriva que detectan un fallo

Tomamos $A_*>4$ grande fijo de modo que para cada $m\in[A_* t,4A_* t]$ se cumpla $\|B^m G_L\|_1\le c_1 H/8$. Por (IntercambiarCorriente) y (CorrienteGrande) esto implica $\|S_m\|_1\ge c_1 H/4$. Como $H/t^{1/p}\to\infty$, contradice 2 incluso si se exigiera una sola longitud en cada intervalo diádico. Con esto se completan las equivalencias de §2.

Hay una prueba más restringida de 4 que todavía da la equivalencia. Sea $g_0=\operatorname{sgn} G_L$. Para una función $w$ suave, no negativa, de integral uno y soporte compacto en $(0,1)$ pongamos
$$
       g_1=\int_0^1 w(y)T_{lRy} g_0\,dy .
$$
Por (ModuloCorriente), $\langle G_L,g_1\rangle\ge 3c_1 H/4$ al elegir $l$ suficientemente pequeño. Tomamos $\epsilon>0$ fijo pequeño tal que para todo $k\in[\epsilon t,2\epsilon t]$ se tenga $\|(B^k-I)G_L\|_1\le c_1 H/8$ por (SalidaCorta). Entonces para esos $k$ y $m\in[A_*t,2A_* t]$,
$$
             \langle (T_L-I)(S_k-S_m),g_1\rangle
                  =\langle B^kG_L-B^m G_L,g_1\rangle
                  \ge c_1 H/2 .
$$
Promediemos $k,m$ independientemente con pesos suaves, los valores normalizados de $w(k/(\epsilon t)-1)$ y de $w(m/(A_* t)-1)$, respectivamente. Denotemos el promedio por $\mathbb E_*$ y definamos
$$
           g=\frac1{4 A_*t}\mathbb E_*
                   \sum_{j=k}^{m-1}(B^*)^j (I-T_{-L})g_1 .
$$
Por dualidad esta función verifica
$$
 \boxed{\begin{aligned}
    \|g\|_\infty&\le1,\qquad
       \langle D,g\rangle\ge c_* H/t ,\\
    \|\partial^a (I-B^*)^b g\|_\infty
       &\le C_{a,b} R^{-a}t^{-b}\quad(a,b\ge0).
 \end{aligned}}
 \tag{LentaFila}
$$
Aquí $\partial$ es la derivada de la traslación temporal, es decir del grupo $T_u$ en $u=0$ sobre estas funciones ya suavizadas. Sus cotas se obtienen derivando el núcleo de convolución, con convergencia en norma suprema esencial por convergencia de los núcleos en primera norma. La integral se puede tomar en segunda norma o con representantes medibles.
 Para $b\ge1$ la primera diferencia en $B^*$ telescopa en $k,m$ y las restantes se pasan a sus pesos, de variación de orden $b-1$ acotada por $C_b t^{1-b}$. Se usa que $B^*$ conmuta con $T_u$. Por tanto 4 incluso sólo en estas pruebas exigiría $H\le C t^{1/p}$.

En particular las potencias de (LentaFila) se pueden expresar con la misma anchura $R$ y el mismo tiempo $t$ que en [objetivo.md](objetivo.md) (PerturbacionLenta), pero la respuesta a $D$ es de orden $H/t=(H/R)^2$. Son medias sobre ventanas de la corriente de una sola fila. No requieren elegir un posterior para observaciones en dos pendientes.

## 5. Un criterio por dos salidas con entrada común

Sea $X=G_1$. Para $g\in L^2(\pi_r)$ pongamos
$$
 \mathcal D_j(g)=\mathbb E\operatorname{Var}(g(A_j)\mid A_0)
       =\|g\|_2^2-\|K^j g\|_2^2,\qquad
 \mathcal M(g)=\sup_{j\ge1} \mathcal D_j(g)/j .
$$
$A_0$ es la entrada ordinaria y $A_j$ la salida a distancia $j$. Cada $\mathcal D_j$ es la mitad de la segunda media de la diferencia en **dos tándems independientes dada la misma entrada**, con el mismo número de filas. Es la forma de $I-(K^j)^*K^j$ en la ley bilateral. En particular no se está iterando el operador reversible $K^*K$.

**Equivalencia.** Para $2<p\le3$ la potencia $p$ localmente uniforme es equivalente a
$$
        \boxed{\ |\langle X,g\rangle|\le C\mathcal M(g)^\zeta
                         \qquad(\|g\|_2\le1).\ }
 \tag{DosTandems}
$$
Basta pedirlo para pruebas acotadas por uno con el suavizado descrito abajo. Se puede tomar el supremo sólo en $j$ diádicos por la monotonía de $\mathcal D_j$.

**Necesidad.** Se tiene $\|K^j X\|_2\le C j^{-\zeta}$ para $j\ge1$ por [pasado_simetrico.md](pasado_simetrico.md) §§1–2 (DosPredicciones). En efecto $K G_1=\int_0^1 T_u\phi\,du$ por compensación, y la estimación para $K^{j-1}\phi$ es en la ley del pasado, suficiente porque la predicción en todos los tiempos por bilateralidad coincide con esa función trasladada por causalidad. La mejora de primera a segunda norma de esa referencia encaja la predicción entre dos medias deterministas y paga el fallo del encaje en una losa con el ancho de comparadores iniciados en la siguiente losa independiente.

En un intervalo $[m,2m]$, $m\ge1$, se tiene
$$
 |\langle K^m X,K^m g\rangle-\langle K^{2m}X,K^{2m}g\rangle|
      \le C m^{-\zeta}\sqrt{2m\mathcal M(g)} .
$$
En efecto es Cauchy–Schwarz para la forma de $I-(K^m)^*K^m$, usando
$\mathcal D_m(K^m g)=\mathcal D_{2m}(g)-\mathcal D_m(g)$. El arranque de cero a uno cuesta $C\sqrt{\mathcal M(g)}$. Sumamos hasta un diádico de orden $1/\mathcal M(g)$ usando $1/2-\zeta>0$ y acotamos el último producto por la segunda norma de la predicción. Si $\mathcal M(g)=0$ basta dejar crecer el último diádico. Esto da la necesidad.

**Suficiencia.** Tomemos las variables de §§3–4 en un fallo de potencia. Para $k\in[\epsilon t,2\epsilon t]$ y $a\in[0,lR]$ se tiene
$$
 \mathbb E|G_L(T_{k/c+a}A_k)-G_L(A_0)|
                  \le C\big(\epsilon^{1/p}+\sqrt l\big)H ,
$$
donde $T_s A$ como argumento indica la trayectoria trasladada y reanclada. Para el desplazamiento $a$ se usa (ModuloCorriente). Para $a=0$ se restan los dos incrementos en la característica sin proyectar en $A_0$, con el costo de (CarBi) en primera norma a duración $k/c$. Para dos números reales $y,z$ vale $y\operatorname{sgn}(z)\ge |y|-2|y-z|$. Por tanto, con $\epsilon,l$ suficientemente pequeños, $g_1$ como en §4 y $\mathbb E_*$ el promedio suave sobre $k$ de ese apartado,
$$
       G=\mathbb E_* B^k g_1,\qquad
       \langle G_L,G\rangle\ge c_1 H/2 .
$$
Trasladamos para tener como observable el incremento unitario. Dado que $L$ es entero,
$$
   g=L^{-1}\sum_{i=0}^{L-1}T_{-i}G,\qquad
        \langle X,g\rangle\ge c_1 H/(2L).
$$
Se obtiene
$$
 \|g\|_\infty\le1,\qquad
 \|\partial^a(I-B)^b g\|_\infty\le C_{a,b}R^{-a}t^{-b}
          \quad(a,b\ge0).
 \tag{LentaDirecta}
$$
Las diferencias se pasan a los pesos y al núcleo como en §4. En particular
$$
 \mathcal D_1(K^j g)=\|K^j g\|_2^2-\|B K^j g\|_2^2
        \le 2\|(I-B)g\|_2\le C/t
$$
por contracción y conmutación, para todo $j\ge0$. La suma da $\mathcal M(g)\le C/t$. Así (DosTandems) exigiría $H/R\le C t^{-\zeta}$, en contradicción con $(H/R)t^\zeta=M_*^{1/(2p)}\to\infty$. Esto prueba la equivalencia, aun si sólo se admiten para la suficiencia las pruebas construidas en (LentaDirecta).


## 6. Reducción a dos salidas de una sola fila para pruebas restringidas

**Equivalencia bajo (CU).** En la misma ley bilateral sean
$$
        P=K^*K,\qquad
        \mathcal D(g)=\mathcal D_1(g)=\langle g,(I-P)g\rangle .
$$
$P$ es reversible y corresponde a dos salidas de una fila independientes dada la entrada, con el adjunto de la trayectoria bilateral. Para la potencia $p$ de §2 es necesario y suficiente el siguiente control, para cada $C_0$ grande fijo y con constantes locales en la pendiente,
$$
 \boxed{\displaystyle
     |\langle X,g\rangle|\le C_{K,C_0}\mathcal D(g)^\zeta
     \quad\text{si}\quad
         \|g\|_\infty\le1,\qquad
         \|(I-B)g\|_\infty\le C_0\mathcal D(g).}
 \tag{DosRestringidas}
$$
En particular la restricción usa sólo la dinámica de **una** fila. No se supone una cota para todas las incorporaciones sucesivas de una perturbación. El observable $X=A(1)-A(0)-v$ es de una sola pendiente. Aquí se puede restringir la suficiencia incluso a pruebas suaves que cumplan, para cualquier lista finita de pares $a,b\ge0$ y con $C_0$ admitido suficientemente grande,
$$
     \|\partial^a(I-B)^b g\|_\infty
             \le C_0\mathcal D(g)^{a\xi+b} .
 \tag{SuaveDos}
$$
La condición de primera derivada en $B$ de (DosRestringidas) permanece en todos los casos.

**Necesidad.** En cualquier prueba así restringida
$$
          \mathcal D_1(K^j g)\le 2 C_0\mathcal D(g),\qquad j\ge0 ,
$$
por el cálculo del final de §5. Luego $\mathcal M(g)\le 2 C_0\mathcal D(g)$ y basta (DosTandems).

**Un ensayo suave con pérdida de energía cuantitativa.** Supongamos un fallo de la potencia y usemos de nuevo §3. La cota (ModuloCorriente) se puede pedir con $\|G_L\|_4\le C H$. En efecto la prueba de su primera desigualdad usa únicamente (CarBi) y (EspBi) y ambas admiten orden cuatro.

Para una constante $Q$ grande sea $\chi_Q(y)=(-Q)\vee(y\wedge Q)$. Escribamos $F=G_L/H$, $F_Q=\chi_Q(F)$. Con $w,l,\epsilon$ y el promedio en $k$ de §4 pongamos
$$
       h=\frac1Q\,\mathbb E_*\int_0^1 w(y)\,B^k T_{lRy}F_Q\,dy .
$$
La función $h$ está acotada por uno y verifica todas las cotas de (LentaDirecta) por el mismo cálculo de diferencias, con constantes para cada orden fijas al avanzar en el récord. Tenemos
$$
            \|Q h-F\|_1
            \le C\big(Q^{-1}+\epsilon^{1/p}+\sqrt l\big).
$$
Para el recorte se usa $\mathbb E F^2/Q$. Los otros dos costos son (SalidaCorta) y (ModuloCorriente). Elegimos $Q$ grande, $\epsilon,l$ pequeños para que el lado derecho sea a lo sumo $c_1/4$, con $c_1$ de (CorrienteGrande). Se tiene $\|Q h\|_2\ge 3c_1/4$.

Para $m=\lfloor A_*t\rfloor$ con $A_*$ suficientemente grande se puede garantizar a la vez $\|K^m Qh\|_2\le c_1/4$. En efecto por conmutación y contracción basta controlar
$$
     \|K^m F_Q\|_2\le \|K^m F\|_2+\|F-F_Q\|_2
              \le \|K^m F\|_1^{1/3}\|F\|_4^{2/3}
                        +\|F\|_4^2/Q .
$$
El primer sumando se hace pequeño con $A_*$ por (SalidaLarga), el segundo con $Q$. No hay que comparar una ley truncada del equilibrio con otra pendiente.

Telescopando,
$$
          \sum_{j=0}^{m-1}\mathcal D(B^j h)
          =\|h\|_2^2-\|K^m h\|_2^2\ge c_1^2/(2Q^2).
$$
Hay por ello un $j$ determinista del intervalo tal que para $h_*=B^j h$ se tiene $\mathcal D(h_*)\ge c_3/t$. Al aplicar $B^j$ se conservan las demás cotas de (LentaDirecta). Además
$$
                    |\langle X,h_*\rangle|\le C H/R .
$$
Para comprobarlo, en un incremento desplazado se usa $(T_a X)(A)=G_{a+1}(A)-G_a(A)$ para $a\ge0$. Por la prueba de (ModuloCorriente) se tiene $\sup_{0\le a\le R+1}\|G_a\|_1\le C H$. Al escribir $h_*$ como la convolución con $w(y)$ de una función acotada trasladada por $lRy$, se pasa el desplazamiento a $X$ con el signo contrario. En el intervalo negativo se usa $G_a=A(a)-A(0)-v a$ con la misma cota por traslación. La diferencia de dos desplazamientos separados por uno se pasa al núcleo de convolución, que tiene variación total $O_l(1/R)$. Esto prueba la estimación.

**Un mismo ensayo con señal y energía.** Sea $g_*$ la prueba de (LentaDirecta) en §5. Para $\alpha>0$ fijo suficientemente pequeño, ambas funciones
$$
                 g_\pm=(g_*\pm\alpha h_*)/(1+\alpha)
$$
cumplen (LentaDirecta) y $\langle X,g_\pm\rangle\ge c_4 H/R$. Por la identidad del paralelogramo para la forma de $I-P$, una de ellas satisface
$$
     \mathcal D(g_\pm)\ge
           \frac{\alpha^2}{(1+\alpha)^2}\mathcal D(h_*)\ge c_5/t .
$$
Su costo de deriva en (LentaDirecta) es $O(1/t)$, por tanto cumple las restricciones de (DosRestringidas) con una constante fija. También cumple (SuaveDos) al aumentar $C_0$, pues $R=\sqrt{tH}\ge t^\xi$ en el récord. Finalmente $\mathcal D(g_\pm)\le C/t$ por la cota de deriva y la contracción. Esto contradice (DosRestringidas) por $(H/R)t^\zeta\to\infty$.

**Alcance.** Las restricciones evitan deducir una monotonía falsa para la energía de una prueba arbitraria tras aplicar $K$. En cambio (DosRestringidas) sigue siendo condicional. El telescopado de §5 con una potencia anterior $p_0$ en las mismas pruebas da sólo el exponente $(p_0-1)/(2p_0)$.


## 7. Pruebas crecientes e inserción de una sola unidad en la corriente

Se puede restringir todavía más (DosRestringidas). Ordenamos dos entradas por todos sus incrementos, es decir $A\preceq A'$ si $A'-A$ es no decreciente. Para la distancia entre entradas tomamos
$$
      d(A,A')=\sup_{u,v\in\mathbb R}
               |(A'(u)-A(u))-(A'(v)-A(v))| .
$$
Puede ser infinita. La clase de entradas usada aquí son las trayectorias enteras no decrecientes càdlàg de velocidad $v$ en los dos infinitos. Se permite corregir el ancla a cero cada vez. Es una clase de probabilidad plena y admite agregar una unidad en el tiempo $u$, operación denotada por $A\mapsto A+\mathbf1_{[u,\infty)}$ salvo la constante del ancla. Escribimos $\delta_u g$ para la diferencia de los dos valores de la función en ese orden, nuevo menos antiguo. No es la inserción de una **marca de reloj**. El salto impuesto a la corriente vale exactamente uno.

En las pruebas de §6 es suficiente permitir sólo versiones crecientes para $\preceq$, con $0\le g\le1$, que verifiquen además
$$
 \begin{aligned}
    |g(A')-g(A)|&\le C_0\mathcal D(g)^{1/p} d(A,A')
                       &&(d(A,A')<\infty),\\
    \int_{\mathbb R}\mathbb E_{\pi_r}\delta_u g\,du
                    &\le C_0\mathcal D(g)^{-\zeta},\\
    \int_{\mathbb R}\mathbb E_{\pi_r}|\delta_u g|^2\,du
                    &\le C_0\mathcal D(g)^{(3-p)/(2p)} .
 \end{aligned}
 \tag{UnidadSuave}
$$
Basta pedir el criterio para $\mathcal D(g)>0$. Para $p=3$ basta incluso considerar sucesiones de pruebas en las que el lado izquierdo de la última cota **tiende a cero** mientras $\mathcal D(g)\downarrow0$.

**Transporte de la unidad.** Para una entrada de la clase indicada las colas están bien definidas ante un reloj independiente típico, y las salidas tienen la misma velocidad en ambos infinitos. En efecto el costo del reloj entre $s$ y $t$ es $t-s+o(1+|s|+|t|)$ cuando $|s|+|t|$ crece, por las dos leyes fuertes. El término de velocidad $v>1$ penaliza la distancia $t-s$ y se puede usar la última marca antes de $t$, a distancia $o(|t|)$ en ambos infinitos. Para precisar el mayorante, se acotan la entrada y el reloj acumulado menos sus rectas por $C_\epsilon+\epsilon|s|$ en cada tiempo $s$. En la expresión de $U_N A(t)$ se paga a lo sumo $3C_\epsilon+1+3\epsilon |t|$ más $(2\epsilon-(v-1))(t-s)$ sobre $vt$, que se absorbe para $\epsilon$ pequeño. Además la salida conserva el orden para $\preceq$. Si $A'-A$ es no decreciente, en el mismo reloj $U_N A'(t-)-U_N A(t-)\le A'(t)-A(t)$, y la regla del salto ordena todos los incrementos transmitidos.

En particular, al agregar una unidad a la entrada la diferencia de alturas a la salida es no decreciente, entera y entre cero y uno sin reanclar. Es cero antes de la unidad y termina siendo uno, pues las opciones de $U_N$ anteriores a $u$ tienen crecimiento de velocidad uno y dejan de ser ganadoras. Así en $j$ filas aparece exactamente una unidad en algún tiempo $\sigma_j(u)\ge u$, finito casi seguramente. Los eventos se pueden elegir medibles en $u$ mediante los máximos numerables del tándem. No se necesita que $\sigma_j(u)$ sea parada. Para $j=0$ usamos $\sigma_0(u)=u$.

Para $F_Q=\chi_Q(G_L/H)$ de §6 y $s$ determinista se tiene
$$
  0\le\delta_u (K^j T_s F_Q)(A)
       \le H^{-1}\mathbb P\{\sigma_j(u)\in(s,s+L]\mid A\}.
$$
Bajo la ley ordinaria $\sigma_j(u)-u$ tiene la misma distribución para cada $u$ por traslación. De aquí se sigue, integrando en $u$ **después de promediar en la entrada**,
$$
       \int_{\mathbb R}\mathbb E_{\pi_r}
              \delta_u(K^j T_s F_Q)\,du\le L/H .
$$
En efecto por Tonelli el costo sin $1/H$ integra la traslación aleatoria de un intervalo de longitud $L$. La norma de Lipschitz en $d$ también es a lo sumo $1/H$, pues para entradas a distancia finita los máximos con el mismo reloj difieren entre el ínfimo y el supremo de la diferencia de las entradas. Este control se itera en todas las filas y la oscilación de la diferencia es invariante bajo el reanclaje.

**Construcción.** En §6 ya se obtuvo $h$ de norma suprema a lo sumo uno, creciente y con las propiedades precedentes, promediando traslaciones y potencias del operador aplicadas a $F_Q/Q$. En lugar del signo de la prueba de §5 usamos
$$
             g_*=\frac1L\sum_{i=0}^{L-1}T_{-i}h .
$$
Aumentando $Q$ y reduciendo las constantes $l,\epsilon$ de §6 si hace falta, se conserva $\langle X,g_*\rangle\ge c_4 H/R$ para algún $c_4>0$ fijo. En efecto la prueba allí da $\|Qh-F\|_1$ arbitrariamente pequeña y $\|Qh-F\|_4$ acotada por $2\|F\|_4$, luego la segunda norma se hace pequeña por interpolación. Por tanto $\langle F,Qh\rangle\ge c_1^2/2$ y se usan las traslaciones como en §5.

Con $h_*=B^j h$ de §6 tomamos ahora
$$
        g_\beta=\frac12+\frac{g_*+\beta h_*}{2(1+2\alpha)},
                    \qquad\beta\in\{\alpha,2\alpha\}.
$$
Ambas pruebas están en $[0,1]$, son crecientes y conservan una señal $\ge c_5 H/R$ para $\alpha>0$ pequeño por la cota de $|\langle X,h_*\rangle|$ de §6. Su diferencia es un múltiplo fijo no nulo de $h_*$. Por la desigualdad triangular para la seminorma $\sqrt{\mathcal D}$ alguna tiene $\mathcal D(g_\beta)\ge c_6/t$, y las dos cumplen las mismas cotas superiores de deriva y suavidad de §6.

La elegida es Lipschitz con constante $\le C/H$ y el primer costo integrado de (UnidadSuave) es $\le C L/H$. La inserción de una unidad en la entrada tiene distancia uno, por lo que la integral cuadrática cuesta $\le C L/H^2$. Como $H^p/t\to\infty$ y $L\asymp R=\sqrt{tH}$, estas tres cotas son respectivamente
$$
          o(t^{-1/p}),\qquad o(t^\zeta),\qquad
                       o(t^{-(3-p)/(2p)}).
$$
Resulta (UnidadSuave) con margen. Esta construcción muestra también que una cota independiente
$$
       |\langle X,g\rangle|\le C\,\mathrm{Lip}_d(g)
$$
para las pruebas crecientes y suaves indicadas bastaría para el caso cúbico, pues la señal dividida por la constante de Lipschitz es al menos de orden $H^2/R\to\infty$ en ese fallo. No se ha demostrado esa cota de covarianza. No se podría aplicar directamente la integración por partes de un proceso de Poisson de saltos unitarios, ya que la ley $\pi_r$ de la corriente ordinaria contiene las amplitudes aleatorias.

## 8. Variación total ante una marca ordinaria

La pequeña sensibilidad de §7 a **unidades de entrada** se acompaña de otra cota, ahora para marcar el reloj de salida. Usamos la siguiente notación para la misma pareja de filas del tándem. Si la entrada es $A$ y el reloj $N$, se denota por $B$ la salida y por $B^u$ la que resulta de agregar la marca en tiempo $u$ a $N$. Ambas se reanclan. En esta sección $B$ con argumento temporal o dentro de $g$ es la salida, mientras el operador de traslado se denota por $\mathscr B=KT_{1/c}$. Definimos
$$
             \mathcal J(g)=\int_{\mathbb R}
                    \mathbb E |g(B^u)-g(B)|\,du .
$$
Por Mecke en intervalos acotados, una modificación del representante de $g$ en un conjunto $\pi_r$ nulo no cambia esta integral.

**Control demostrado para las pruebas de fallo de §7.** Para cada orden fijo $a,b\ge0$ las mismas funciones crecientes elegidas allí verifican
$$
    \boxed{\quad
          \mathcal J\big(\partial^a(I-\mathscr B)^b g\big)
                      \le C_{a,b} R^{-a}t^{-b}/H .
                   \quad}
 \tag{VariacionReloj}
$$
Como antes, $\partial$ es en el ancla temporal. El costo es de **primera** norma. También se tiene
$$
   \sup_{u\in\mathbb R}^{\rm es}
       \mathbb E|g(B^u)-g(B)|\le C/(RH) .
 \tag{MarcaPuntual}
$$

**Prueba.** Para $j\ge0$ sea $a_j(s)$ la respuesta media de la altura $j$ filas después a tiempo $s$ ante la marca extra a tiempo cero, en la ley ordinaria, con valor cero para $s<0$. Por [flujo_insercion.md](flujo_insercion.md) §§1–2,
$$
             \sum_{j\ge0}a_j(s)=v\quad(s\ge0),\qquad
             \sum_{j=0}^M\int a_j(s)\,ds\le C(M+1).
 \tag{AreaPrimera}
$$
Para recordar la segunda estimación, se integra la primera hasta $s=C_1(M+1)$. Después, la distancia de $0\le j\le M$ al centro $cs$ es al menos $cs/2$ para $C_1$ grande. (TuboInsercion) allí con la potencia disponible $p_0$ y $k=(c/4)s^{1-\xi_0}$ da un resto integrable. Es importante usar la suma de las respuestas, sin estimar cada fila por separado.

En el recorte $F_Q=\chi_Q(G_L/H)$ de §7, para $T_z$ y $j$ fijos,
$$
 \mathbb E\left|(K^jT_zF_Q)(B^u)-(K^jT_zF_Q)(B)\right|
          \le [a_j(z-u)+a_j(z+L-u)]/H .
$$
Se empareja la evolución en las $j$ filas restantes con los mismos relojes, tomando como ancla común la entrada de la fila insertada. Las dos diferencias de alturas son no negativas en esa convención y sus medias son las indicadas. Se usa la constante de Lipschitz del recorte en el incremento. Las trayectorias con inserción se pueden propagar por las mismas fórmulas estacionarias, pues la perturbación de altura está acotada por el salto insertado y no modifica las velocidades.

Cada función de §7 tiene la forma de una combinación acotada de medias de traslaciones de
$$
            \sum_j r_j \mathscr B^j \int w(y) T_{l R y} F_Q\,dy .
$$
Aquí $j\le C_2 t$, $|r_j|\le C/t$ y cada diferencia de orden $b$ de los pesos cuesta a lo sumo $C_b t^{-1-b}$. En $h_*$ los pesos están trasladados por el índice determinista que se escogió para la energía. Al pasar las $b$ diferencias a los pesos y las $a$ derivadas al núcleo, se obtiene (VariacionReloj) por la integral de la cota anterior y (AreaPrimera). Para (MarcaPuntual) se usa que, a $u,j$ fijos y con cualquier $z$ adicional, al promediar $a_j(z+l R y-u)$ se paga a lo sumo $C R^{-1}\int a_j$. Se suma como antes.

**Consecuencia.** En un fallo a $p=3$, para estas pruebas de señal $\langle X,g\rangle\ge c H/R$ y energía $\mathcal D(g)\asymp 1/t$,
$$
       \frac{|\langle X,g\rangle|}{\mathcal J(g)}
          \ \gtrsim\ H^2/R\longrightarrow\infty,\qquad
       \frac{R\mathcal D(g)}{\mathcal J(g)}
          \ \gtrsim\ H^2/R\longrightarrow\infty .
$$
Son por tanto suficientes para (Objetivo) controles independientes de cualquiera de estos dos cocientes en los ensayos indicados. En el segundo se puede sustituir $R$ por $\mathcal D(g)^{-2/3}$, pues ya
$\mathcal D(g)^{1/3}/\mathcal J(g)\gtrsim H/t^{1/3}\to\infty$.

No se deduce el control de una desigualdad de Poincaré para los relojes. Dicha desigualdad usa diferencias al cuadrado y (MarcaPuntual) es un control de la respuesta **media en módulo**, sin ser un control de su módulo para cada realización. En particular si
$$
       M_g(u)=\mathbb E[g(B^u)-g(B)\mid A,N|_{(-\infty,u)}],
$$
la isometría del Poisson condicional de [objetivo.md](objetivo.md) §25.4 da $\int \mathbb E M_g(u)^2\,du=\mathcal D(g)$ y Jensen da $\int\mathbb E|M_g(u)|\,du\le\mathcal J(g)$. Por eso un fallo exigiría que la media de $|M_g(u)|$ en la ley de densidad proporcional a $|M_g(u)|\,du\,d\mathbb P$ exceda $1/R$ por un factor divergente, aunque en cada tiempo fijo su primera norma ordinaria sea $O(1/(RH))$. Esta afirmación no establece la existencia de tal fallo.

