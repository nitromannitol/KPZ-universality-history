# Diámetro uniforme de los caminos casi óptimos

Bajo las hipótesis de [entrada](entrada.md), con $c=v'(r_0)$ y $\sigma,\tau$ de esa nota, trabajamos en un compacto interior de pendientes. Consideramos el modelo a tiempo físico $T$, destino entero $|m-cT|\le C_0$ con $C_0$ fijo y posiciones transversales de un camino en todo el intervalo
$$
             z_\pi(u)=\frac{\pi(Tu)-cTu}{\tau T^{2/3}},
                             \qquad 0\le u\le1 .
$$
Se toma uno de los dos problemas siguientes.

1. Semilla desde la fila cero.
2. Equilibrio ordinario de pendiente $r_0$ a tiempo cero, independiente de los relojes de la losa, incluyendo el premio de entrada.

Sea $\mathcal C_T(q)$ la familia de caminos cuya pérdida frente al mejor, en unidades $\sigma T^{1/3}$, es $\le q$. Para algún $\gamma>0$ localmente uniforme y $0\le q\le1$, poniendo $w=q+T^{-\gamma}$, vale
$$
      \mathbb P\left\{\sup_{\pi,\pi'\in\mathcal C_T(q)}
        \|z_\pi-z_{\pi'}\|_\infty>C w^{1/20}\right\}
                                       \le C w^{1/20}.
 \tag{TodosCaminos}
$$
En el caso de semilla se cuenta el fallo de acceso entre las excepciones. La comparación se realiza dentro de cada problema, en una única realización, y permite las dos posiciones laterales de un salto al tomar el supremo. Verificaremos que no se requiere un acoplamiento de todo el campo discreto con el paisaje a la tasa de (SemillaPotencia).

## 1. Un costo de separación independiente del otro sumando

Sea $P_s$ una sección $D_s(0;x)$ o $D_s(x;0)$ en la red propia a duración $s$ y en radio $1\le R\le R_*=\nu(\log s)^{1/3}$ con $\nu$ pequeño fijo. Sea $g$ cualquier función en esa parte de la red, con valores en $[-\infty,\infty)$, finita en algún punto. Consideremos el diámetro de las posiciones de déficit $\le l$ en el máximo de $g+P_s$ en esta ventana. Se cuenta como fallo que el máximo no sea finito. Para $0<h\le1$, $0\le l\le1$, la probabilidad de diámetro mayor que $h$ o fallo es
$$
                   \le C(1+R)^2 h^{-3/2}(l+s^{-a})
 \tag{OtraSeccion}
$$
para algún $a>0$ independiente de $g$. Es la prueba de (Diametro) de [posición §2](posicion.md) con dos precisiones. La primera es que por (PisoCaja) y (TechoRecta) de [techos](techos.md) el módulo de todos los valores de $P_s$ es $\le C R_*^2$ salvo costo de potencia tomando allí $D$ de orden $R_*$. El factor polinómico en $R_*$ por la partición de este rango se absorbe en una reducción fija del exponente de $s$ en el término de transferencia, sin afectar el término proporcional a $l$. Para cada zona con algún valor de $g$ finito se usa el rango de su máximo trasladado por el máximo de $g$ en **esa** zona. No se paga por la distancia entre los dos rangos. Se omiten las parejas con alguna zona sin punto finito. La segunda es que al transferir por (SemillaPotencia) o (SeccionInversa) los rectángulos necesarios, (DosZonas) de [maximizador](maximizador.md) vale para la línea de referencia más esa función arbitraria. El resultado admite condicionar en un $g$ aleatorio independiente de $P_s$.


## 2. Localización en las unidades del corte

Basta $w$ pequeño. Tomamos $n=\lceil w^{-1/4}\rceil$ y los cortes deterministas $u=i/n$, $1\le i<n$. Para semilla elegimos la menor duración $s=T\min(u,1-u)$ y para equilibrio $s=T(1-u)$. Usaremos $\gamma$ tan pequeño que $s\ge T^{1/2}$ para $T$ grande. En el corte usamos el origen $b=\lfloor cTu\rfloor$ y la posición $x=(j-b)/(\tau s^{2/3})$ de la fila $j$. Las alturas se dividen ahora por $\sigma s^{1/3}$. El presupuesto de déficit es
$$
                      l=q(T/s)^{1/3}\le C w^{11/12}.
$$
Los premios por fila de corte, salvo constante vertical, tienen la forma $P_s(x)+g(x)$ de §1, con $g$ independiente de la sección elegida. Para semilla se toma la sección correspondiente al tramo corto y $g$ es el precio centrado del largo. Para equilibrio la sección es la de origen variable desde el corte hasta el destino y $g$ son los incrementos centrados del perfil de equilibrio en el corte respecto de $b$. La aditividad del centrado permite estos cambios de escala. Todo camino considerado debe pasar por una fila de déficit $\le l$.

Sea $D\ge1$ grande con $D\le d s^{1/3}$. Por [techos](techos.md) se tiene, salvo costo $C e^{-dD^3}$,
$$
                  P_s(0)\ge-CD^2,\qquad
                  P_s(x)\le CD^2-kD|x| .
$$
En los tres casos de $g$, al mismo tipo de costo vale $g(0)>-\infty$ y
$$
                         g(x)-g(0)\le D^2+(k/2)D|x| .
$$
Para el equilibrio esto sale de (Ventanas) como en [aplicaciones §1](aplicaciones.md). Para el tramo largo posterior es (Futuro) de [futuro](futuro.md), con $S=s$ y error acotado en el desplazamiento central. Para el tramo largo anterior se usa la versión directa de (Anc). La detallamos para ese cambio de orientación.

En la duración $t=Tu\ge s$ con destino central $b$, tomamos equilibrios $r_0\pm a_*$ con $a_*=\epsilon D s^{-1/3}$. Los óptimos a $b$ parten para el signo positivo a la izquierda de cero y para el negativo a su derecha, salvo costo $Ce^{-d_\epsilon D^3}$ por (TuboLosa) en las pendientes propias con nivel $(d' a_* t^{1/3})^2$ como en [futuro §2](futuro.md). Hay acceso desde la semilla hacia $b$ salvo costo exponencial en $t$. Para un destino $j\le b$ cruzamos la semilla hacia $j$ con el primer óptimo a $b$ y para $j\ge b$ con el segundo. El incremento del premio de semilla desde $b$ hasta $j$ se acota por arriba por el incremento del equilibrio elegido. Por (Ventanas) en la salida, después del centrado y antes del escalamiento, estos dos incrementos están acotados por $\sigma D^2s^{1/3}+2a_*|j-b|$ simultáneamente para todo $j$, con el mismo tipo de excepción. Basta elegir $\epsilon$ pequeño para la cota de $g$.

Así todos los puntos de déficit $\le l$ están en $|x|\le C_0D$ por la opción en cero. Escogemos $D=C_1(\log(1/w))^{1/3}$ con $C_1$ suficientemente grande para que el costo por corte sea $\le C w^2$. Al tomar $\gamma$ pequeño según $C_0,C_1,\nu$, como $\log(1/w)\le\gamma\log T$ y $s\ge T^{1/2}$, podemos usar $R=C_0D$ en §1. Se aplica allí la comparación en esta ventana determinista, condicionando en $g$ sin exigir el éxito de la localización. Si no hay punto finito de $g$ en la ventana se paga con el fallo ya contado en cero. Se toma $\gamma$ también con $\gamma\le a/2$ para que $s^{-a}\le w$. Con $h=w^{1/20}$ se obtiene para el diámetro de los cortes de todos los caminos en esas unidades, simultáneamente en la malla de tiempos interiores, un costo de superar $h$ a lo sumo
$$
       C n\big[w^2+(1+D)^2 w^{-3/40}(w^{11/12}+w)\big]
                                                \le C w^{1/2}.
$$
Es asimismo un control en las unidades de $T$, pues el cambio de escala multiplica el diámetro por $(s/T)^{2/3}\le1$.


## 3. Entre tiempos de la malla

Para las dos familias hay una variable $V\ge1$ con todos los momentos uniformes tal que en acceso, para todo camino de déficit a lo sumo uno,
$$
      \operatorname{osc}_{[u,v]} z_\pi
                         \le V(v-u+1/T)^{1/3},\qquad 0\le u\le v\le1.
 \tag{CaminoModulo}
$$
Recordamos la prueba adaptando [consecuencias §4 del tomo II](../paisaje/consecuencias.md). Usamos las unidades normalizadas por $\sigma T^{1/3},\tau T^{2/3}$ en (Trayecto) de [coronas §1](../coronas.md), con los ajustes acotados de constantes. El precio total incluyendo entrada está acotado por abajo por $-V$, pues el valor óptimo tiene momentos de todo orden por [techos](techos.md) en la semilla o [aplicaciones §1](aplicaciones.md) en equilibrio. En la semilla se usa para definir $V$ el precio con $H^+$ y se trabaja en acceso. Cuando haya una entrada de equilibrio anclada, (Ventanas) permite acotarla desde arriba simultáneamente por $V+\epsilon|z_\pi(0)|$ en toda la red, para cualquier $\epsilon>0$ fijo. En efecto con penalización $\epsilon\sigma T^{-1/3}/\tau$ la cola del exceso en las unidades normalizadas es exponencial uniforme. Permitimos aumentar $V$ conservando sus momentos.

Aplicando (Trayecto) desde el extremo final de coordenada acotada al camino entero, su precio de tránsito está por arriba acotado por $C V-d\operatorname{osc}z_\pi$. Al escoger $\epsilon<d/2$, se absorbe el término espacial del inicio. Quedan el módulo de todas las posiciones y el déficit del precio de tránsito respecto de cero acotados por $C V$. En cualquier subintervalo, el precio de tránsito allí se acota por abajo restando al total los techos de los tramos complementarios en (Trayecto), desde las puntas exteriores. Son a lo sumo un polinomio en $V$. Volver a aplicar (Trayecto) ahora con la penalización del subintervalo prueba (CaminoModulo), aumentando la variable por otro polinomio si hace falta. El argumento incluye los tramos nulos por la convención lateral de (Trayecto).

Cada tiempo está a distancia a lo sumo $1/n$ de un corte interior para $n\ge2$. La oscilación en (CaminoModulo) en esa escala es $\le C V w^{1/12}$ si $\gamma\le1$. En $V\le w^{-1/30}$ es a lo sumo $C w^{1/20}$ y el fallo cuesta $\le C w^{1/20}$ por la segunda norma. Con §2 esto prueba (TodosCaminos), absorbiendo el fallo exponencial de acceso. En particular con $q=0$ se obtiene una tasa de potencia para el diámetro uniforme de los óptimos, aunque pueda haber muchos empates exactos de premios.


Para todo $0\le Q\le1$ determinista se puede pedir simultáneamente la cota de diámetro de (TodosCaminos) para todos los $0\le q\le Q$, con excepción $\le C(Q+T^{-\gamma})^{1/20}$. Se parte de $Q+T^{-\gamma}$ y se divide por dos hasta cubrir los valores de $q+T^{-\gamma}\ge T^{-\gamma}$. Se aplica (TodosCaminos) a los extremos superiores de estos intervalos en la variable $w$, usando la monotonía del diámetro en $q$ y sumando la progresión geométrica.

