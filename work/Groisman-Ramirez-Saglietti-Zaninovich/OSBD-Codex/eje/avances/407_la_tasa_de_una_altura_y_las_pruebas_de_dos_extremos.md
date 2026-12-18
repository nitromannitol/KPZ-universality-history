# La tasa de una altura y las pruebas de dos extremos

**15 de diciembre de 2026. Objetivo B.** Extendemos [75, (1)–(3)] para OSBD y visitas completas a todo tamaño. Comparar un campo con el paisaje sin cambio de escala en [406, (4)] daría una pérdida que importa para la tercera estimación. Usaremos dos campos de la misma dirección física y tamaños diferentes.

## 1. Resultados

En las hipótesis de [66, §§1–2] y [75, §1] para OSBD o visitas completas tomemos $0<\gamma<1/2$, $\ell$ suficientemente grande, $0.95\ell\le\lambda\le1.05\ell$ y $d\ge1$ entero sin cota superior. Escribimos
$$
 s_d=\sqrt\lambda d^{1/3},\qquad w_d=2\lambda d^{2/3},\qquad
                         b_\lambda=g'(\lambda).
$$
En $d$ columnas consecutivas de origen determinista leemos la altura cruda $H(x,y)$ entre tiempos $w_d x,d\lambda+w_d y$, con traslación temporal común determinista admisible. El dato de OSBD está entre semilla y plano. Se admiten las selecciones de [66, §2], medibles y aun según los relojes, con cambios de tiempo de módulo $\le B\log(2+\ell)$ y centro intacto. En visitas la comparación de la franja con ambas puntas cerradas y tiempos nominales se extiende a esas elecciones de extremos por el mismo encierro. Definimos
$$
         Q_d(x,y)=\frac{\max(H(x,y),0)-d g(\lambda)
                                    -b_\lambda w_d(y-x)}{s_d}.
$$

**Una altura.** Sea $X=Q_d(0,0)$ y $Z$ de ley GUE de Tracy–Widom. Con $1\le p<\infty$ fijo vale
$$
 \boxed{\begin{aligned}
   &\sup_z|\Pr(X\le z)-\Pr(Z\le z)|+ W_p^p(\mathrm{Ley}(X),\mathrm{Ley}(Z))\\
   &\qquad+\sum_{\pm}|\mathbb E(\pm X)_+^p-\mathbb E(\pm Z)_+^p|
                       \le C_{\gamma,p,B}(\ell^{-\gamma}+d^{-2/3}).
 \end{aligned}}                                                      \tag{1}
$$
En la primera diferencia se admite la altura cruda, con $-\infty$ sin acceso.

**Máximos en una franja.** Trabajamos en $[-R,R]^2$ para $R\ge1$ fijo y $d\ge d_R$ de [66, §2]. También se admite el dominio reducido a $(0,0)$ en cualquier $d$. Para perfiles de prueba deterministas semicontinuos superiores $f_1,f_2$ de máximos reales sean $M_Q$ el supremo de $f_1(x)+Q_d(x,y)+f_2(y)$ y $M_P$ el correspondiente máximo con $P_d$ de [28, (1)]. Si $e=1$ cuando una punta es fija y $e=1/2$ en general, entonces
$$
 \boxed{\begin{aligned}
    \sup_z|\mathbb E(M_Q-z)_+-\mathbb E(M_P-z)_+|
                      &\le C_{\gamma,R,B}\ell^{-\gamma},\\
    \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                      &\le C_{\gamma,R,B}\ell^{-e\gamma}.
 \end{aligned}}                                                      \tag{2}
$$
La segunda cota incluye los crudos. Valen los mismos condicionamientos externos de [66, §2], con la referencia y el ambiente conservando sus respectivas leyes, restando en los dos integrandos $(\max f_1+\max f_2-z)_+$ si hace falta. La primera estimación incluye las medias por límite de umbral.

**Dos medias.** Con $A_d^F,B_d^F$ de [66, §5] se tiene
$$
     d|A_d^F-g(\lambda)|+w_d|B_d^F-b_\lambda|
                         \le C_\gamma s_d\ell^{-\gamma}.             \tag{3}
$$
En particular (1)–(2) se mantienen al usar estos dos centros en las lecturas. Aquí no consideramos la extensión a la ley libre de Poisson que permite omitir filas.

## 2. Lema de comparación de tamaños

Para $L,J,p\ge1$ fijos hay $\nu\ge1$ fijo tal que con $d_0=\lceil\ell^\nu\rceil$, para cada $d\ge d_0$ y $\lambda$ como arriba se pueden acoplar los dos ambientes de modo que
$$
 \boxed{\displaystyle
   \bigg\|\sup_{|x|,|y|\le\ell^L}
                |Q_d(x,y)-Q_{d_0}(x,y)|\bigg\|_p\le C\ell^{-J}.}      \tag{4}
$$
Cada altura puede ser OSBD o visitas. Se toman todas las selecciones a la vez, incluso con perturbaciones de tiempos de módulo $\le\ell^L$. La probabilidad de una falta de acceso en la ventana es $\le C\ell^{-J}$. Con los núcleos crudos sin piso la cota (4) vale en el suceso de acceso completo, poniéndose en cero la diferencia fuera de él.

Para la referencia se tiene en el mismo cuadrado, en otro acoplamiento,
$$
 \boxed{\begin{aligned}
   \Pr(P_d\ne P_{d_0})&\le C\ell^{-J},\\
   \big\|\ \|P_d-P_{d_0}\|_\infty\ \big\|_p&\le C\ell^{-J}.
 \end{aligned}}                                                      \tag{5}
$$
La prueba permite sustituir $d$ por infinito en (5).

**Ambientes.** Apliquemos [406, (1)] con $K=m$ igual a $d$ o $d_0$ y parámetro de duración por fila $\lambda$ en lugar de $\ell$. En la primera carta tomamos $s=0,t=1,h=u=1$ y sumamos una unidad a la fila inicial, de forma que el número de filas sea $m$. En visitas la segunda carta con los mismos $s,t$ lee las filas $1,\ldots,m$. En ambos casos se trabaja sobre $1,\ldots,m$, salvo una eventual traslación determinista común. Así las puntas físicas son exactamente las de la pregunta y la fórmula del centro coincide en las dos cartas. No es necesaria una traslación distinta de los relojes entre consultas.

Para $\nu$ grande, en los dos casos, $\ell^L\le\lfloor m^\theta\rfloor^{1/2000}$ con $\theta$ de [406] y $\ell^L\le s_m$. Los dos campos en sus respectivos ambientes quedan a distancia en la norma de (4)
$$
              \le C_p(m^{-\theta d_p}+\ell^L/s_m)
$$
de la **misma** función aleatoria
$$
   \alpha\mathcal L(\lambda_* x,0;\lambda_* y,1),
   \qquad \alpha=\sigma(1/\lambda)\lambda^{-1/6},
                 \qquad \lambda_*=2\lambda^{-2/3}/\tau(1/\lambda).
$$
En efecto usamos un mismo paisaje por condicionamiento. Los factores se conservan sin estimar su distancia a uno. Los perfiles adicionales y las elecciones con datos auxiliares están cubiertos por el supremo. Con $\nu$ suficientemente grande ambos errores son $\le C_p\ell^{-J}$ y vale la afirmación de acceso por [406, §1]. En el acceso simultáneo de las visitas completas para todas las elecciones, los premios son positivos, incluyendo OSBD. Esto prueba (4).

**Referencia.** En $[-\ell^L,\ell^L]^2$ aplicamos [82, (1)] con $a=1/1000$ como su parámetro $p$, tomando $\nu$ grande para que $\ell^L\le d_0^a$. Hay acoplamientos de $P_m$ con $\mathcal S$, $m=d_0,d$, en que se distinguen con probabilidad $\le C m^{-20a}$. Para la norma uniforme en ese cuadrado,
$$
        \big\|\ \|P_m\|_\infty\ \big\|_{2p}
               \le C_{p,\xi}(m^\xi+\ell^{2L})\qquad(\xi>0).
$$
Para verlo, por escalamiento de [28, (1)] tomamos el parámetro auxiliar de duración por fila igual a $m$ y el de tamaño también $m$ en [74, (1)–(2)], ley browniana con deriva. El cociente de duraciones es $1+2(y-x)m^{-1/3}$, dentro de $[1/2,2]$. Tras dividir, la parte cuadrática cuesta $C\ell^{2L}$ y la fluctuación $C m^\xi$ salvo fallo de potencia arbitraria. En ese fallo se usa que la suma de oscilaciones de los $m$ movimientos y los centros tienen normas de orden $4p$ a lo sumo polinómicas en $m$. Para $\mathcal S$ basta [406, (2)], que da $C_p\ell^{6L}$. Por Hölder el costo de acoplar a la hoja en la segunda norma de (5) es a lo sumo
$$
             C_{p,\xi}(m^\xi+\ell^{6L})m^{-10a/p}.
$$
Fijando $\xi=a/p$ y aumentando $\nu$ se tiene (5) por acoplamiento con una misma hoja. Es posible usar estos acoplamientos porque se trata de variables continuas en un compacto, y para (4) se condicionan los relojes y el paisaje antes de hacer selecciones.

## 3. Aplicaciones

Fijemos $J=L=2$ en §2 y tomemos $p$ allí al menos el de (1). En $1\le d\le d_0$, (2) vale por [66, (4)–(5)] en la versión de [72, (1)] y por [75, (3)] con el grado fijo $\nu+1$. Para pasar a todas las elecciones de extremos en visitas completas se usa [61, (1) y §6] exactamente como para OSBD en [75, §4]. La norma con piso de la diferencia bajo esos cambios es $\le C_{p,B}\log(2+\ell)/s_d$, con la misma cota de orden correspondiente para los crudos salvo fallo arbitrario. Las traslaciones de los umbrales se pagan con [63, (1)] y la proyección de [66, §3] en tamaños chicos. Para (1) en el mismo rango, [75, (1)–(2)] se aplica directamente a OSBD nominal. El costo en distancia de Wasserstein para las demás versiones se acota por la norma recién indicada con piso. Las diferencias de momentos se pagan con ella multiplicada por una constante pues hay momentos de orden $p$ uniformes en ese punto por [75, (2)]. Se usa
$$
          |u_+^p-v_+^p|\le p|u-v|(|u|+|v|)^{p-1}
$$
para $p>1$ y la cota Lipschitz para $p=1$. La parte de distribución ya se sigue de (2) y [65, (1)]. La cota (3) en este rango es [66, (6)] con [72, (1)].

Si $d\ge d_0$, para la primera línea de (2) aplicamos (4) entre $Q_d$ y el dato nominal de semilla en $d_0$, y (5) entre las dos referencias. Poner los perfiles, tomar el supremo y luego la parte positiva sobre un umbral cuesta como máximo la distancia uniforme de los núcleos. Sumamos los errores y el de (2) en $d_0$. Para la segunda línea tomamos un desplazamiento de umbral $\ell^{-1}$. En (4) la probabilidad de excederlo es $\le C\ell^{-1}$, también para los crudos al incluir el fallo de acceso. En $d_0$ usamos los dos umbrales desplazados en (2), [63, (1)] para el precio de los desplazamientos en la referencia maximizada y la primera parte de (5). Así queda probado (2). El encierro por las selecciones extremas y el control simultáneo dan la afirmación de condicionamiento. Aplicando la primera línea a los puntos $(0,0)$ y $(0,1)$ para el plano y pasando al límite para las medias se obtiene (3), pues en esas duraciones el término sustraído en $D_d$ es la media browniana cruda por [43, §1].

Para (1), se puede usar (2) en el punto con [65, (1)] para la función de distribución. Para el resto se aplica (4) en el punto, con Hölder como antes y la desigualdad triangular de $W_p$, usando que $d_0^{-2/3}\le\ell^{-\gamma}$. Las variaciones de centros en (3) tienen costo $O_R(\ell^{-\gamma})$ en el cuadrado. Para las funciones de distribución se pagan de nuevo por [63, (1)], o la densidad acotada de $Z$ para (1). Los demás costos se controlan por las mismas desigualdades de norma y momentos.

Finalmente se conserva [75, (4)] para las visitas completas de puntas cerradas con piso, para todo $j\ge m_b/3$ sin cota superior. Fijamos primero el entero de esa fórmula, independiente del $J$ usado arriba. Para $j\ge d_0$, el tamaño de su intervalo de prueba es $\le R_e\le\ell^2$ y los costos de (4) y (5) de esta nota en la norma de [29, (1)] son $O(\ell^{-2})$. Por tanto basta [75, (4)] en $d_0$ y por debajo con grado $\nu+1$. Las estimaciones de funciones de distribución de esta nota sólo requieren una prueba a la vez. En la comparación (4) con una altura polinómica se acopla el cuadrado completo. $\square$
