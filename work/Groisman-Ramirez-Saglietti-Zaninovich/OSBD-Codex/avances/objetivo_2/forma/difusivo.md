# Momentos difusivos sin logaritmos ni hipótesis de curvatura

**Sin (CU), uniforme en compactos de $r<r_*$, equilibrio ordinario.** Se tienen para todo $p\ge1$ fijo y $t\ge0$, $n\ge1$,
$$
 \begin{aligned}
    \|J_0(t)-t v(r)\|_p&\le C_p\sqrt{1+t},\\
    \left\|\max_{0\le k\le n}|S_k-rk|\right\|_p&\le C_p\sqrt n .
 \end{aligned}
 \tag{DifusivoLibre}
$$
Además la varianza de las sumas espaciales cumple
$$
          \liminf_{n\to\infty}
          \inf_{r\in K}
          \left\{\frac{\operatorname{Var}_{\mu_r}S_n}n
                          -\frac{v(r)}{v'(r)}\right\}\ge0
 \tag{PisoLibre}
$$
en cada uno de esos compactos $K$.

## 1. El intercambio con el momento de la corriente

Volvemos a [tiempo](momentos_tiempo.md), con $p\ge2$ par, $Y=J_0(t)-t v(r)$, $f_i=1+\eta_i^+$ y el mismo potencial para el test $Y^{p-1}$. Demostramos
$$
       \big|\mathbb E[(f_0(t)-v(r))Y^{p-1}]\big|
                        \le C_p(1+\|Y\|_p^{p-2}).
 \tag{ActividadDifusiva}
$$
A $t>0$ se conservan la fila remota y el horizonte polinómicos de [tiempo §1](momentos_tiempo.md), de modo que (ComienzoTiempo), (FilaLejana) en esa prueba y las áreas en las duraciones positivas cuestan $O_p(1)$, ahora con $p$ fijo. Los bordes en cero y $t$ se acotan por el lado derecho de (ActividadDifusiva) por Hölder con (GradExp), sin truncar. Para las áreas anteriores a cero necesitamos el costo ponderado de las parejas de tiempos arbitrarios.


Sea $I_{ak}$ un área de (AreasTiempo), y $B_i=m_i+k_i$ con la notación de (ContactoLibre). Denotamos por $\nu$ la medida de densidad $I_{ak}$ respecto del producto de tiempo en $[-T,0)$, conteo de filas y ley ordinaria. Se tiene
$$
 \begin{aligned}
   \nu\{B_i\ge l\}&\le C e^{-d l},\\
   \int_{\{B_i\le l\}}(|Y|+2m_i)^p\,d\nu
                              &\le C l^3\,\mathbb E(|Y|+4l)^p
                                  \qquad(l\ge1\text{ entero}).
 \end{aligned}
 \tag{DosPesos}
$$
La primera usa [ContactoLibre](aristas.md) y $I_{ak}\le m_i^2$, reduciendo $d$. La segunda es la parte truncada de [tiempo §3](momentos_tiempo.md), sin costo de la excepción. Se contraen las antecesoras en la unidad pasada, se convierte la doble marca en par real y se cuentan los niveles en el máximo estricto. Al imponer $B_i\le l$ hay a lo sumo $2l+1$ niveles por realización con la misma diferencia final. La ley cuesta a lo sumo $\mathrm e(l+1)$ y el área a lo sumo $l$ por nivel cruzado. El cambio de $Y$ es $\le2l$ y, al retirar las restricciones, el nuevo $Y$ se evalúa en esa misma realización ordinaria para todos los pares. Esto demuestra la cota para el peso de orden $p$.

Si $p>2$, por Hölder en la medida $\nu$,
$$
 \begin{aligned}
 \int (|Y|+2m_i)^{p-2}\,d\nu
  &\le C\sum_{l=1}^\infty e^{-2d(l-1)/p}
     (l^3\mathbb E(|Y|+4l)^p)^{1-2/p}\\
  &\le C_p(1+\|Y\|_p^{p-2}).
 \end{aligned}
$$
Se separó en $l-1<B_i\le l$. Para $p=2$ basta la masa total. Al sumar las parejas se obtiene (ActividadDifusiva).

## 2. El tiempo y el espacio

Con $m_p(t)=\mathbb E|Y|^p$ el generador de [tiempo §4](momentos_tiempo.md) y Hölder para los términos con al menos dos factores de $f_0$ dan
$$
                   m_p'(t)\le C_p(1+m_p(t))^{1-2/p}.
$$
En efecto cada término de orden $k\ge2$ en $f_0$ cuesta a lo sumo $C_p\|Y\|_p^{p-k}$, y el término de primer orden se estimó en §1. Por continuidad absoluta local y la regla de la cadena para $(1+m_p)^{2/p}$ se tiene el primer enunciado de (DifusivoLibre).

Tomamos $t=n/c$, $c=v'(r)$, con $Y$ de esa duración. En la misma realización sea $Q=h_{-n}(0)-h_0(0)-rn$. Por [AhorroCaracteristico](bandas.md),
$$
           \|Y-Q\|_p\le C_p\sqrt n\,\exp(-d\sqrt{\log(2+n)}) .
 \tag{CompararCorriente}
$$
En efecto $Y-Q=h_0(t)-h_{-n}(0)+rn-tv(r)$ y $ct=n$. En la excepción se usa la norma de orden $2p$ de tamaño $O_p(n)$ de la suma y de la corriente, y que el fallo es menor que toda potencia inversa. La estimación espacial sigue por traslación, la triangular y el encadenamiento diádico de [espacio §3](momentos_espacio.md) a orden mayor que dos. Para órdenes no pares se usa la monotonía de las normas.

Por [ConvexoColas](limite_colas.md) se tiene $\|Y\|_2\ge\sqrt{t v(r)}$. La desigualdad triangular inversa con (CompararCorriente) da (PisoLibre), incluso con error $C\exp(-d\sqrt{\log(2+n)})$. No se ha usado la prueba con actividad espacial de [varianza](../varianza.md), cuya versión inicial exigía (CU).


## 3. Consecuencias directas

1. Bajo la ley ordinaria de [I], para $r,r+\delta\in K$ con $0<\delta\le1$, la primera discrepancia espacial hacia la derecha $J_\delta$ y el tiempo hasta la primera discrepancia de salida $\mathcal T_\delta$ satisfacen
$$
 \mathbb P\{J_\delta>n\}+\mathbb P\{\mathcal T_\delta>n\}
           \le C_p(1+\delta^2 n)^{-p},\qquad p>0.
 \tag{ObjetivoLibre}
$$
En efecto la coincidencia de las sumas o de las corrientes en el acoplamiento ordenado implica en una marginal una desviación de al menos $d n\delta$, con $d>0$ por la cota inferior de $v'$ en el casco convexo de $K$. Basta (DifusivoLibre) y Markov de orden al menos $2p$ para $n\delta^2\ge1$. Luego las normas de todo orden positivo fijo son $O_p(\delta^{-2})$. Esto prueba en particular la estimación de vacío (Objetivo) de [I] sin (CU). La deducción de presión cúbica de [I] a partir del vacío requiere verificar sus otras hipótesis.

2. En (BalanceUmbral) de [umbral](umbral.md) basta ahora $b_m=\sqrt m$ en la cota de la suma de raíces. En [adelantar](adelantar.md) se toman por tanto $n=\lceil C_0 h^{-2}\rceil$ y $T=C_1 n^2$. Los mismos costes de fallo de $1/4$ de cada prueba se obtienen con (DifusivoLibre) y $\lambda_m(T)\le C(m^2/T)^{1/3}$. Esto da
$$
     u_b-u_a\ge d h^2,\qquad
        |g'(x)-g'(y)|\le C |x-y|^{1/2}
 \tag{MedioApoyo}
$$
en las notaciones y los compactos respectivos de esas pruebas.

3. El perfil interpolado de (IB), de valores $(h_k-h_0+rk)/\sqrt n$ en $k/n$, es ajustado en $C_{\rm loc}(\mathbb R)$. Las pendientes pueden variar en $K$. En efecto para los incrementos a distancia $d$ en la coordenada reescalada se tiene norma $p$ acotada por $C_p\sqrt d$ por (DifusivoLibre) y traslación. Para menos de un paso la interpolación da $C_p d\sqrt n$ dentro de una celda y se puede partir en dos si se cruza un nodo. Basta el criterio de Kolmogórov a $p>2$. En cada límite a pendientes $r_n\to r$ el incremento a distancia $l$ en cualquier orientación domina en orden convexo a una normal centrada de varianza $l v(r)/v'(r)$. En efecto a distancia $m$ entera se usa (CompararCorriente), el test convexo Lipschitz sobre la corriente centrada con el signo pertinente, (ConvexoColas) desde cero y el límite normal de la Poisson. Se toma $m=\lfloor ln\rfloor$ con redondeo de los dos extremos por (GradExp). Pasan los primeros momentos por (DifusivoLibre). La ley conjunta del límite requiere más trabajo.


De hecho para todo límite $B_*$ a pendientes $r_n\to r$ y $a,b\ge0$,
$$
      B_*(a+b)\ \ge_{\rm cx}\
        B_*(a)+\sqrt{b\,v(r)/v'(r)}\,N ,
 \tag{IncrementoComparador}
$$
donde $N$ es normal estándar independiente del primer sumando. Aplicamos (ConvexoColas) en la pendiente $r_n$ desde tiempo cero con $m=\lfloor an\rfloor$ en esa fórmula y tiempo $t=\lfloor bn\rfloor/v'(r_n)$, centrando y cambiando de signo para las alturas. Por (CompararCorriente), la variable de la izquierda antes del cambio de signo y de la normalización es, con error $o(\sqrt n)$ en primera norma, la suma centrada de gradientes desde $1-\lfloor bn\rfloor$ hasta $\lfloor an\rfloor$. Por traslación tiene la ley requerida tras normalizar. A la derecha se conserva la independencia por convergencia de las leyes producto. Para $b=0$ la afirmación es inmediata. Es una comparación de leyes unidimensionales que no establece independencia entre incrementos del propio límite.

