# Regularidad de una franja y comparación cualitativa de perfiles

**13 de diciembre de 2026.** Bajo las hipótesis a alturas menores de [45], se obtiene tensión espacial en un compacto para una franja de altura nueva. Al disponer además de la distancia básica se identifica la ley límite de cada perfil de salida por separado, como se necesita en [42, §6]. La identificación de la ley conjunta del núcleo requiere un paso adicional.

## 1. Ventanas y formulación

Se usan las coordenadas de [44, (3)] y las hipótesis de [45, §1] con el centro provisional (1) de esa nota o el centro que cumple las comparaciones con las alturas previas. Sea $D=Q_{m,\lambda}$ la franja en la altura nueva $m$ con $\lambda\in J_m$. Se permite también una diferencia $o(1)$ en las unidades del centro provisional en esta nota sobre un **compacto fijo** porque sólo cambia una función afín determinista. La versión de referencia es $P_{m,\lambda}$. Denotemos por $\omega_D(\delta)$ el supremo de las diferencias absolutas de valores con las dos coordenadas a distancia $\le\delta$ entre dos pares en un cuadrado compacto fijo. Para todo $\epsilon>0$ se tiene
$$
      \lim_{\delta\downarrow0}\limsup_{\ell\to\infty}
                     \Pr\{\omega_D(\delta)>\epsilon\}=0 .         \tag{1}
$$
Los límites son uniformes en los parámetros de altura y pendiente del enunciado. En la base y para $P$ se sigue de [44, (5)] y [DOV, Teo. 1.3]. Las constantes al fijar un compacto pueden depender de su tamaño.

## 2. Un corte cerca de la salida

Tomemos $m>m_b$, $0<t<1/4$ fijo y cortemos $l=\lfloor tm\rfloor$ filas antes del final. En las unidades de $m$, por [46, (4)] con $0<\chi<1/100$, salvo probabilidad $\le C_q t^q$ para cada $q$ fijo y $\ell$ suficientemente grande según $t,q$, **todos** los puntos de corte de los óptimos para parejas en el compacto están a distancia
$$
                          \le C t^{2/3-2\chi}
$$
de su salida. En efecto se toma $Z'\le t^{-\chi}$ y se suma el término de la interpolación, acotado por $C t$. Se incluyen las excepciones de viabilidad, que para $t$ fijo tienen probabilidad tendiente a cero más rápido que toda potencia de $\ell^{-1}$.

Si se mueve la salida en $\le t^{2/3}$, conservemos el primer tramo y el corte anterior, y usemos en las últimas $l$ filas el óptimo con la nueva salida. Las duraciones en ese tramo siguen siendo comparables con $\lambda l$ para $\ell$ grande con $t$ fijo. En las unidades de $l$ los argumentos necesarios caben en una ventana de tamaño $C t^{-2\chi}$ alrededor de la salida correspondiente. Para todos los argumentos posibles simultáneamente bastan $\le C t^{-2/3}$ traslaciones deterministas de ese intervalo, por una cubierta con paso $t^{2/3}$ en las unidades de $m$. Para cada una se tiene la cota de momentos de [45, (2)] con $\rho_0=1/4$, por ejemplo. Por Markov, con el orden del momento suficientemente grande y la unión sobre esas ventanas, salvo probabilidad $\le C_q t^q$,
$$
        \sup |Q_{l,\lambda}(x,y)+(y-x)^2|\le C t^{-2\chi}
$$
en todas ellas, usando la traslación física al inicio de las últimas $l$ filas. En particular la norma de ese núcleo es $\le C t^{-4\chi}$ en las ventanas. Al reemplazar su centro por el del padre, la corrección en las unidades del bloque es $\le C e_l(1+t^{-2\chi})$ por [43, (12)] y la convención de §1 para el centro provisional. Si el centro nuevo tiene el error adicional $o(1)$ se lo retira ya en todo el compacto como en §1. Se trabaja en el evento de viabilidad común para aplicar [44, (2)].

Al comparar los dos pesos se pierde así a lo sumo $C t^{1/3-4\chi}$ en las unidades del padre. Se invierten las dos salidas para la desigualdad opuesta. El mismo argumento al comienzo cambia la entrada, usando las primeras $l$ filas. Así
$$
        \limsup_{\ell\to\infty}\Pr\{\omega_D(t^{2/3})
                                 >C t^{1/3-4\chi}\}\le C_q t^q .
$$
Esto da (1). También hay tensión de la norma uniforme por [45]. Si se interpola en una malla determinista de paso tendiente a cero, las interpolaciones son tensas en funciones continuas y su distancia uniforme a los núcleos crudos con piso tiende a cero en probabilidad. Las normas y oscilaciones se pueden medir directamente por la descripción finita del peso crudo en términos de marcas, extendida por el centro afín.
## 3. Un perfil de salida a la vez

Supongamos además (B) en la propia altura $m$ en todo compacto fijo, con lado derecho tendiente a cero. Para intervalos compactos $I,J$ y todo perfil determinista $f$ de [29, §1] en $I$ hay acoplamientos de los perfiles de salida en $J$ tales que
$$
            \big\|f\star Q_{m,\lambda}-f\star P_{m,\lambda}\big\|_\infty
                         \longrightarrow 0\quad\text{en probabilidad}.
                                                                    \tag{2}
$$
El sentido uniforme es que se puede hacer para toda sucesión de los datos indicados, aun con $f$ variable y con intervalos de entrada variables dentro de un compacto fijo. Se pueden usar salidas en un compacto mayor que contenga todos los intervalos de observación. No se exige un acoplamiento común para todos los perfiles. Se permite también un cambio afín uniforme $o(1)$ en la ventana de trabajo en uno de los núcleos.

En efecto se normaliza $\max f=0$, y se extiende por $-\infty$ a un compacto común. Las restricciones a una malla y la interpolación lineal de los perfiles de salida tienen las cotas de tensión y aproximación de §2, pues la oscilación de la salida es a lo sumo la del núcleo en la segunda coordenada. Las alturas en norma están acotadas por las del núcleo. Para cualquier subsucesión se pueden así obtener límites simultáneos en ley de las interpolaciones en $C(J)$. Frente a un perfil fijo $g$ de soporte finito en $J$ se tienen las mismas leyes escalares en el límite por (B) y [29, (4)], usando que el máximo cambia a lo sumo en la distancia uniforme al interpolar. Como en [29, §2], tomando los negativos de los umbrales en sitios distintos se recuperan todas las funciones de distribución conjuntas de la salida. Por tanto las dos leyes límites coinciden.

La distancia de Prokhorov entre las dos leyes de las interpolaciones tiende entonces a cero por subsucesiones. Se pueden acoplar con distancia uniforme tendiente a cero en probabilidad, por el teorema de Strassen o por aproximación con particiones de continuidad de diámetro pequeño sobre compactos de probabilidad alta. Se desintegran las dos leyes originales dadas sus interpolaciones y se usa §2. Las variables originales pueden tomarse en los espacios de las filas, que son borelianos estándar. Los supremos de diferencias con una función continua son medibles para los hipógrafos de [29] usando los máximos y, para el otro sentido de la diferencia, un denso numerable por semicontinuidad. Así se justifica (2) sin exigir separabilidad de las funciones discontinuas en norma uniforme.

También vale la afirmación leyendo las franjas al revés. Otra entrada arbitraria independiente del par de perfiles acoplado se puede extraer sin alterar las probabilidades. En particular si los parámetros de la aplicación de [42] están fijos antes de aumentar $\ell$, se puede usar [30] en el perfil libre del acoplamiento y (2) para el error permitido en [42, §6]. Para los perfiles de entrada que dependan de otra parte del ambiente basta condicionar en ellos y usar la uniformidad de la cota resultante, siempre que la ley del núcleo después de condicionar siga siendo la de la franja.
