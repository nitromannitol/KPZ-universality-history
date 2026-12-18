# Localización cuantitativa en la geodésica única

**13 de diciembre de 2026.** Para puntas deterministas, la distancia de todas las cadenas casi óptimas a la geodésica del paisaje admite una cota de potencia. Se usa una partición con a lo sumo tres tramos cada vez. Así el costo en déficit no se multiplica por el tamaño de la malla de observación.

## 1. Enunciado

Usamos el acoplamiento, las unidades y los perfiles de [184, §1] y la representación $f$ de [185, §1]. Sea $z\in\mathcal D_B$ determinista y $\Gamma_z$ la geodésica casi seguramente única de [183, §3]. Para $0\le d_0\le 1/2$ sea
$$
         X_z(d_0)=\sup_{d\le d_0}\|f-\Gamma_z\|_\infty .
$$
Se incluyen todos los perfiles, las perturbaciones físicas, las convenciones de inclusión, las cadenas y sus cortes de [184], y la opción de visitas. Se puede dar valor infinito si una observación no es finita. El suceso de exceso se mide en la completación o por probabilidad exterior. Los parámetros geométricos de la carta de [184] se mantienen fijos.

Sea $L_R=\log(2+R)$ y $E_R(q)=\sqrt{q/R}+R^{-2/3}L_R^{2/3}$. Para $0<r\le1$ se tiene
$$
  \Pr\{X_z(d_0)>C E_R(d_0)+r\}
      \le C R^{-100}
          +C\min\{1,(d_0+R^{-4})\,r^{-2}\log^2(2/r)\}.            \tag{1}
$$
Como en [185] las constantes pueden depender de $B,B_0,\nu$. En particular para $d_0\le R^{-4}$,
$$
   \Pr\{X_z(d_0)>C R^{-2/3}L_R^{2/3}\}\le C R^{-8/3}L_R^{2/3}.    \tag{2}
$$
La dependencia en $z$ sólo es a través de $B$. No se permite maximizar sobre todas las puntas de $\mathcal D_B$ en (1).

## 2. Comparación separada de los incrementos

Trabajamos en el evento de [185] con $D=1$. Fijamos el mayor entero $m_*$ tal que $H_*=(t-s)2^{-m_*}\ge4/R$, de modo que $H_*<8/R$. En la partición de $[s,t]$ en $2^{m_*}$ intervalos iguales, asociamos a cada nodo $u'$ un nivel y una posición como en [185, §3] con $N=2^{m_*}$. A las dos puntas corresponden $l,j$ y posiciones $x,y$, y a los nodos interiores los niveles $m_0+\lfloor m (u'-s)/(t-s)\rfloor$ con posiciones $e_r$ en esos niveles, para $m_0,m$ de [185, §1]. Escribimos $X(u')$ para la posición asignada en una cadena y elección de cortes.

Tomemos dos nodos $u_1<u_2$ cualesquiera de la partición. Aplicamos [185, §3] conservando únicamente los extremos y esos dos nodos, sin duplicados. Cada separación temporal consecutiva es $\ge4/R$ y las consultas físicas reescaladas siguen en $\mathcal D_R$. La comparación superior para la suma de los valores centrados de la cadena sólo usa [87, (1), (8)] en cada par consecutivo. Por tanto existe una curva de $\mathcal C_z(a_*)$ que pasa por los dos nodos con sus posiciones $X(u_1),X(u_2)$, donde
$$
                       a_*=d_0+C_0 R^{-4}.
$$
La constante es común a todas las parejas. El error $C_0 R^{-4}$ incluye la pérdida en [184, (1), (3)] y la de a lo sumo tres comparaciones, sin acumular errores de los nodos descartados.

De aquí obtenemos, con $Y_{u_1,u_2}$ de [186, §2] a nivel $a_*$,
$$
     |X(u_2)-\Gamma_z(u_2)-(X(u_1)-\Gamma_z(u_1))|
                                               \le Y_{u_1,u_2}.
$$
El uso de esta cota no requiere que la curva elegida para una pareja pase por los demás nodos.

Sea $V_n$ el máximo de los $Y$ entre puntos sucesivos del nivel diádico $n$ para $1\le n\le m_*$. Telescopando desde $s$ como en [186, §3],
$$
        \max_{u'} |X(u')-\Gamma_z(u')|\le\sum_{n=1}^{m_*}V_n .
$$
La prueba completa de [186, §3] acota el evento $\sum_{n\ge1}V_n\ge r$ por el segundo término de (1) con una constante ajustada, usando la misma definición de $V_n$ en todos los niveles. Se usa $a_*\le1$ para $K$ grande.

Entre niveles de la malla más fina, la separación en filas dividida por $K$ cae en $[2/R,10/R]$. Por [185, (3)] el error con la interpolación de los nodos cuesta a lo sumo $C E_R(d_0)$, incluida la corrección afín. En la parte anterior a $l$ se usa [184, §4]. En $\Gamma_z$ se usa [183, (6)] con déficit cero y distancias $\le 12/R$ para incluir el desfase en los nodos como en [185, §3]. De aquí se obtiene (1) sumando el fallo de [185]. Con $r=R^{-2/3}L_R^{2/3}$ se deduce (2).

## 3. Consecuencias

Sea $u_*=d_0+R^{-4}$. Para $0<u_*\le1/2$, integrando (1) hasta uno y cortando la integral en $\sqrt{u_*}\log(2/u_*)$, se obtiene
$$
       \mathbb E^*[\min\{1,X_z(d_0)\}]
          \le C\left(R^{-2/3}L_R^{2/3}
                          +\sqrt{u_*}\log(2/u_*)\right),           \tag{3}
$$
con esperanza exterior si es necesaria. En efecto fuera del evento de acierto se paga uno y en él hay una mayorante medible por §2. Para la integral por encima del corte se usa que $\log(2/r)$ decrece. 

Para una lista finita determinista de $N_*$ parejas, se puede usar (2) para todas a la vez con fallo
$$
                    C R^{-100}+C N_* R^{-8/3}L_R^{2/3}.
$$
Al sumar sólo los fallos relativos a los diámetros no hace falta repetir el costo del evento común. Esto permite seleccionar la pareja según los relojes en esa lista. Para una lista fija, usando [87, (1)] se obtiene también la convergencia conjunta en ley de los valores normalizados y las curvas óptimas al paisaje y sus geodésicas, con la norma uniforme tras parametrizar cada curva en $[0,1]$. Para las curvas se hace cualquier elección medible, con valores auxiliares fijos en inviabilidad. La misma afirmación vale para $d_0\to0$ por (1).

En particular se cubre $K=T^{a+o(1)}$ para todo $0<a<1$ fijo. En la caja puntual física de $k$ columnas con tiempo final $T$ se pueden usar $K=k$ y $z_k=(0,0;1/(2k^{2/3}),1-1/k)$ con $\tau=w$ como en [173, §2] y la convención de [59, §1]. Este par varía determinísticamente con $k$. La geodésica del paisaje entre esas puntas converge casi seguramente, tras el cambio afín de tiempos, a la de $(0,0;0,1)$. En efecto por [183, (4), (6)] toda subsucesión tiene una subsucesión convergente y la igualdad de acción en cada partición se conserva por continuidad. El límite es único por [183, §3]. La diferencia de centros en esa observación es $c_\ell=O(\sqrt\ell)$ por [57, (2)], que desaparece al dividir por $s_K$. Así la altura puntual y las trayectorias correspondientes tienen el límite conjunto, para todos los perfiles y ambos redondeos de [59].
