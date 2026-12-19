# Convergencia variacional y de subniveles

**13 de diciembre de 2026.** Presentamos la convergencia de los déficits de las trayectorias de OSBD y de las visitas completas al déficit en el directed landscape. Para puntas y nivel deterministas obtenemos convergencia de los conjuntos de curvas con ese mismo nivel de déficit. Se incluye el nivel cero.

## 1. Espacio común

Usamos los datos de [184, §1] y las representaciones de [185, §1], con $K,\ell\to\infty$, $K\le\ell^\nu$ y $B,\nu,B_0$ fijos. Todos los caminos continuos entre las puntas de $z=(x,s;y,t)$ se representan en $\mathcal X=C([0,1])$ leyendo el valor en $s+(t-s)b$ para $b\in[0,1]$. Siempre se usa la norma uniforme. Para cada observación y sus puntas definimos
$$
 \begin{split}
     I_{K,z}(f)&=\inf\{d:\ f\text{ representa una cadena de déficit }d\},\\
     I_z(f)&=\mathcal L(z)-W_z(f).
 \end{split}
$$
El costo se fija en $+\infty$ para una representación imposible o en una caja inviable, y también en el segundo renglón si los extremos no coinciden o la acción es $-\infty$. La acción $W_z$ es la de [183, §1] en los tiempos físicos del paisaje, antes de parametrizar por $b$. En el primer renglón se incluye cualquier elección de los cortes de la cadena, con la corrección afín de [185]. Mantenemos la dependencia de $I_{K,z}$ en los perfiles y las otras elecciones implícita. Escribimos
$$
          \mathcal C_{K,z}(q)=\{I_{K,z}\le q\},\qquad
          \mathcal C_z(q)=\{I_z\le q\}.
$$
A parámetros y datos físicos fijos, los subniveles finitos discretos son compactos. Hay finitas cadenas con dato inicial finito por finitud local, y para cada una se elige en un compacto de cortes cerrados con representación continua. Las inclusiones en las puntas se imponen sobre la cadena antes de elegir los cortes.

## 2. Límite variacional para puntas variables

Para cada sucesión elegimos el acoplamiento de [87, §1] con un mismo paisaje. De toda subsucesión se puede extraer otra en la cual, casi seguramente, valen las propiedades siguientes **para todas las elecciones** de los datos discretos de [184] y todas las sucesiones $z_K\to z$ en $\mathcal D_B$, incluso si dependen del acoplamiento.

1. Las familias de representaciones de déficit uniformemente acotado son relativamente compactas a lo largo de la sucesión. Para cualquier $f_K\to f$,
$$
                          I_z(f)\le\liminf_K I_{K,z_K}(f_K).
                                                                    \tag{1}
$$
2. Para cada $f\in\mathcal X$ existe una sucesión $f_K\to f$ tal que
$$
                          \limsup_K I_{K,z_K}(f_K)\le I_z(f).
                                                                    \tag{2}
$$

Esta es la convergencia en probabilidad en el sentido de extracción para la $\Gamma$-convergencia de los déficits, con compacidad en sucesiones de subniveles acotados. No se afirma que las realizaciones discretas de escalas diferentes del acoplamiento sean los mismos relojes.

Para la prueba, extraemos una subsucesión con fallos de [185] sumables para cada entero $D\ge1$. Es posible por diagonalización, eligiendo en el paso $n$ probabilidad de fallo $\le 2^{-n}$ para la unión hasta $D=n$. Trabajamos donde los aciertos son eventuales para cada $D$ y valen los resultados simultáneos de [183, §2]. El mapa $(z,f)\mapsto I_z(f)$ es semicontinuo inferiormente. En efecto se usa que los extremos imponen una condición cerrada y se toma el supremo de la diferencia entre $\mathcal L(z)$ y la suma para cada partición fija en $[0,1]$. La compacidad de las familias con $I_z\le D$ sobre $\mathcal D_B$ se obtiene además por [183, (4), (6)]. Por [185, (1)] cada representación discreta de costo acotado se aproxima por una de esas curvas a costo a lo sumo $I_{K,z_K}(f_K)+o(1)$. Esto prueba la compacidad en sucesiones y (1), restringiendo para esta última a una subsucesión que realice un límite inferior finito si existe.

Para (2) basta considerar $I_z(f)<\infty$. Para $0<h<(t-s)/3$ se conserva la curva correspondiente a $f$ en $[s+h,t-h]$ y se añaden geodésicas entre sus posiciones en esas dos puntas interiores y los extremos de $z_K$, para $K$ grande. A $h$ fijo la suma de las acciones de las dos piezas nuevas converge a la suma de los valores de $\mathcal L$ desde y hasta las puntas originales, con los mismos dos cortes interiores. Esta suma es al menos la suma de las acciones de las partes de $f$ suprimidas. Por aditividad de la acción [188, §2] y continuidad de $\mathcal L(z_K)$, el déficit de la curva nueva es a lo sumo $I_z(f)+o_h(1)$ donde el error tiende a cero en $K$ para $h$ fijo. Por diagonalización se puede elegir $h\downarrow0$ con ese error tendiendo a cero. Tras parametrizar, las curvas convergen uniformemente a $f$. En el interior hay convergencia punto a punto por continuidad de $f$, y los déficits acotados dan compacidad hasta las puntas. Se aplica [185, (2)] con un entero $D>I_z(f)+1$.

## 3. Subniveles al mismo umbral

Sea $z\in\mathcal D_B$ determinista, que puede cambiar con $K$, y $0\le q\le D$ determinista, $D\ge1$ fijo. Denotemos por $Z_z(q)$ el supremo, en los datos discretos de [184, §1] con esas puntas, de
$$
                    d_{\rm H}(\mathcal C_{K,z}(q),\mathcal C_z(q)).
$$
Como en [187] se usa probabilidad exterior si hace falta y se da distancia infinita en inviabilidad. Para todo $0<r\le1$ se tiene
$$
  \Pr\{Z_z(q)> C E_R(q)+2r\}
       \le C R^{-100}+C R^{-3}\exp(C r^{-3}\log(2/r)).            \tag{3}
$$
Aquí $E_R(q)=\sqrt{q/R}+R^{-2/3}\log^{2/3}(2+R)$ como en [185] y los $C$ dependen de $D,B,\nu,B_0$. 

Se admite también, para $m\ge1$, la cota
$$
       C R^{-100}+C e^{-c m^{3/2}}+C R^{-3}\exp(C N_*(m,r))         \tag{4}
$$
para el mismo evento, con $N_*$ de [188, §1].

En el acierto de [185] para $D+1$, sea $\eta=C_0 R^{-3}$ con $C_0$ suficiente en (1) y (2) de esa nota. Todo elemento discreto de nivel $q$ dista a lo sumo $C E_R(q)$ de $\mathcal C_z(q+\eta)$. Si $q\ge\eta$, todo elemento de $\mathcal C_z(q-\eta)$ dista a lo sumo $C E_R(q)$ del subnivel discreto de nivel $q$. Se aplica [189, (1)] o [189, (2)] al par de niveles $q+\eta,q-\eta$.

Si $q<\eta$, tomamos cualquier óptimo discreto. Por [185, (1)] tiene una curva cercana en $\mathcal C_z(\eta)$. Por [189, (1) o (2)] al par $q+\eta,0$, fuera del fallo admitido toda curva de $\mathcal C_z(q+\eta)$ está a distancia $\le r$ de la única geodésica en esas puntas por [183, §3]. Por tanto el diámetro de esa familia es $\le2r$. Se obtiene la conclusión en ambos sentidos, también en el caso $q=0$, en el cual (2) de [187] da una tasa más fuerte.

En particular para $r$ fijo la probabilidad en (3) es $O_r(R^{-3})$. Se obtiene además, con $\Lambda=\log R$ y $\Lambda_2=\log(2+\Lambda)$, para cada $A>0$,
$$
   \Pr\{Z_z(q)>C_A(\Lambda_2/\Lambda)^{2/3}\}
                                           \le C_A\Lambda^{-A}.    \tag{5}
$$
En (4) se toma $m=C'_A \Lambda_2^{2/3}$ y $r=C''_A(\Lambda_2/\Lambda)^{2/3}$. Entonces $C N_*(m,r)\le \Lambda$ para $C''_A$ suficientemente grande y $R$ grande, después de fijar $C'_A$ para la cola. El término $E_R(q)$ queda absorbido.

## 4. Umbral fijo con datos convergentes

En la extracción de §2, las propiedades (1) y (2) implican convergencia de Hausdorff para toda sucesión $z_K\to z$ y $q_K\to q\ge0$, $q_K\ge0$, en los casos siguientes.

* Si $q>0$ y no hay salto en $q$ para las puntas $z$, el límite es $\mathcal C_z(q)$. En efecto todas las curvas de déficit $<q$ admiten aproximantes discretos de déficit $\le q_K$ eventualmente. Son densas en $\mathcal C_z(q)$ por [189, §6]. Esta aproximación se hace uniforme tomando una red finita de tales curvas. La inclusión opuesta en el límite se sigue de la compacidad y (1).
* Si $q=0$ y la geodésica de $z$ es única, basta la inclusión opuesta anterior y la existencia eventual de un óptimo discreto. Si hay varias geodésicas, todo límite de una sucesión convergente de curvas de las familias discretas es geodésica. No se concluye en general la aproximación simultánea de todas al nivel exacto cero.

Para $z,q$ fijos deterministas las condiciones se cumplen casi seguramente por [183] y [189]. Esto incluye la sucesión de puntas de la altura puntual en [187, §3]. Por el criterio de subsucesiones se tiene entonces la convergencia de Hausdorff en probabilidad en el acoplamiento, para selecciones medibles. La conclusión también vale con divisor del déficit $\sigma$ tal que $\sigma/s_K\to1$, pues el umbral $q$ pasa a $q\sigma/s_K$ en las unidades de esta nota. En OSBD con $\tau/w\to1$ se trasladan las posiciones de las puntas a $x\tau/w,y\tau/w$ en la carta nominal, y se aplica §2 en un dominio fijo algo mayor. La diferencia entre las dos correcciones afines en las representaciones tiende a cero. Si se usa $\tau$ en lugar de $w$ para las posiciones de los cortes, basta además la acotación uniforme de los interpolantes de costo acotado a lo largo de la extracción.

Se pueden reunir finitas observaciones de este tipo en el mismo acoplamiento con la convergencia de los campos de [59]. Para cualquier elección medible, esto da en ley la convergencia conjunta de los campos interpolados en la topología uniforme sobre compactos y de sus conjuntos de curvas en distancia de Hausdorff, dando un compacto fijo auxiliar a una observación inviable. El resultado vale en particular para $K=T^{a+o(1)}$ con cualquier $0<a<1$ fijo. No se ha usado una hipótesis de continuidad en todos los niveles de todas las puntas.
