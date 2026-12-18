# Separar el perfil macroscópico y los bloques de los dos orígenes

## 1. Parámetros de las ventanas

Sea $a>0$ pequeño y $B\ge1$ fijo. Elegimos $u_1<\cdots<u_m$ en $[a,B]$ separados entre sí por al menos $a$. En particular $m$ está acotado. Bajo las condiciones de [seguir](seguir.md) escribamos
$$
    M=\delta T,\quad R=\delta^3T,\quad w=T^{2/3}/\delta,\quad
    e_\pm=b-c_\pm=\mp d_\pm,\quad z_{\pm j}=e_\pm T u_j .
$$
Las constantes son uniformes para estos parámetros y los extremos del intervalo de pendientes en un compacto interior fijo bajo (CU). Se supone $R$ suficientemente grande, con lo cual $T$ también lo es. Se tienen $T^{2/3}/M=w/T=R^{-1/3}$, $M\ge C^{-1} R$ y $c\delta\le |e_\pm|\le C\delta$ para alguna constante $c>0$. Los $2m$ orígenes $z_{\pm j}$ están separados a distancias $\ge c_a M$ de cero y entre sí. Tomaremos
$$
              L=R^{1/24},\qquad \epsilon=R^{-1/12}.
$$
Los intervalos de radio $10\epsilon M$ alrededor de los orígenes y de cero son disjuntos y $LT^{2/3}=o(\epsilon M)$.

## 2. Un acoplamiento de los datos iniciales

Se puede realizar conjuntamente la pareja inicial bajo $\Pi_I$, un par de brownianos estándar independientes $\mathcal B_\pm$ sobre la semirrecta y $2m$ perfiles iniciales ordinarios independientes $\eta^{\pm j}$ de pendientes $\rho_\pm$. Los perfiles ordinarios son además independientes de ambos brownianos. Para algún $f>0$, salvo probabilidad $\le C R^{-f}$ se cumplen simultáneamente
$$
 \begin{aligned}
        \eta_i^{\pm j}&=\eta_i^\pm
             &&(|i-z_{\pm j}|\le 4LT^{2/3}),\\
  \sup_{0\le v\le 2B}
       \left|\frac{A^\pm_{e_\pm Tv}(0)}{\sqrt M}
                -\sqrt{\chi_\pm}\,\mathcal B_\pm(d_\pm v/\delta)\right|
                &\le R^{-f}.
 \end{aligned}
 \tag{BloquesOrigen}
$$
Este acoplamiento puede depender del tamaño y de la lista. No se ha condicionado en un suceso favorable de los datos.

Primero acoplamos $F_d$ con dos copias independientes ordinarias para $d=\lceil\epsilon M\rceil$, por (ExteriorChoque) de [exterior](exterior.md), con fallo $\le C(\epsilon R)^{-1/2}$. El cambio en los precios de entrada de los semiejes indicados, centrados y anclados en cero, respecto de esas dos copias en el acierto es a lo sumo la suma de las cuatro oscilaciones centrales en radio $2d$. Esa suma tiene norma $p$ a lo sumo $C_p\sqrt{\epsilon M}$ por las marginales como en [acoplamiento](acoplar.md).

En las dos copias ordinarias independientes conservamos como información exterior $E$ los gradientes fuera de todos los intervalos $|i-z_{\pm j}|\le 2\epsilon M$, cada lista de un signo en la copia de ese signo. Para cada uno de los $2m$ bloques interiores de la primera línea de (BloquesOrigen), todos los demás y $E$ en esa copia son sublistas del exterior a distancia $\ge\epsilon M$. Por (BloqueTV) de [mezcla](../mezcla.md) la ley conjunta de las listas interiores y $E$ está a distancia de variación total
$$
                   \le C_{a,B}\sqrt{LT^{2/3}/(\epsilon M)}
                              =C_{a,B} R^{-5/48}
$$
de las leyes marginales en producto. En efecto se separa un bloque por vez del resto, pagando su cota marginal en la lista restante con el mismo exterior, y se suman los errores.

Se conserva $E$ al acoplar estas dos leyes. Basta tomar el acoplamiento maximal de las listas interiores dado $E$ con las listas independientes del producto. El error medio es la distancia anterior por desintegración, pues las listas interiores son de alfabeto numerable. Se completa cada nueva lista a un perfil ordinario entero con su ley condicional y auxiliares independientes. Así se obtienen los $\eta^{\pm j}$ independientes entre sí e independientes de $E$.

Por otro lado se completa $E$ a dos muestras ordinarias independientes con sus leyes condicionales usando otros auxiliares independientes. Estas muestras completas son independientes de todas las $\eta^{\pm j}$. El cambio de los perfiles respecto de las copias ordinarias antes de esa última completación tiene norma $p$ de su supremo en cada rama $\le C_{a,B,p}\sqrt{\epsilon M}$. En efecto sólo puede cambiar la suma de gradientes en los $m$ intervalos retirados del exterior. Se usan allí en ambas versiones los máximos de las oscilaciones centradas, cada uno con su cota por (EspP) y encadenamiento.

Sobre estas dos últimas muestras se aplica (MomentoFuerte) de [aproximación fuerte](../campo/fuerte.md) con radio $C_B M$, cada una con su propia aleatoriedad condicional. La lectura recorre la rama negativa a la velocidad $d_+$ para el signo positivo y la positiva a la velocidad $d_-$ para el negativo. Se cambian los brownianos por escala a unidad de espacio $M$ y de altura $\sqrt M$. Los errores divididos por $\sqrt M$ tienen primera norma $\le C M^{-\gamma}$ con algún $\gamma>0$. Se concluye (BloquesOrigen) con Markov para todas las oscilaciones y esos errores, reduciendo $f$ si hace falta.
