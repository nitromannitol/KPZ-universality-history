# Un intercambio que detecta dos diferencias estrictas

## 1. Prueba condicional en la losa de OSBD

Usamos los datos, normalizaciones y (Resolucion) de [cuatro consultas](cortes.md). Sean $F(a),F(b)$ los valores de OSBD desde $f$ y $G(a),G(b)$ los de $g$. Elegimos las trayectorias inferiores. Llamamos exteriores a las consultas $g\to a$ y $f\to b$, e interiores a $g\to b$ y $f\to a$. Sea $E$ el suceso de acceso para las cuatro, con las condiciones siguientes.

* Los exteriores son estrictamente ordenados en ese orden en toda la losa, incluidas las posiciones laterales en las marcas. Para cada entrada los dos elegidos comparten su prefijo hasta tiempo $1/2$.
* Se cumple
$$
                 0\le F(b)+G(a)-F(a)-G(b)\le r^{100}.
$$
Para algún $\alpha>0$ suficientemente pequeño, con $A=r^{-\alpha}$,
$$
                           \mathbb P(E)\le C r^\alpha .
 \tag{Intercambio}
$$
Las constantes son uniformes en todos los precios permitidos. En particular se puede condicionar en precios aleatorios dados antes de la losa. Se permite igualdad en el umbral inferior y no se pide que $f-g$ sea monótona. Se trata de una versión cuantitativa del hecho condicional de [saltos §2 del tomo II](../paisaje/saltos.md).

## 2. Disjunción de los exteriores en los relojes originales

Sea $d=r^3$. En cada intervalo prefijado de la malla de paso $d$ prohibimos que los exteriores estén estrictamente ordenados y a distancia $\le r^7$ **todo el tramo**, con premio centrado de tránsito del derecho $\ge -C A^2$ en ese tramo en unidades del total. Usamos $C$ suficientemente grande para [cuatro consultas §2](cortes.md). El costo de todas estas exclusiones es $\le C r^2$.

En efecto fijamos el destino izquierdo y aplicamos [estabilidad §3](../estabilidad.md) a su elegido desde $g$. Especificada la lista completa de cobros del elegido, su elección después de reinsertar la lista por Mecke es decreciente en el fondo de Poisson. La existencia del tramo rival a la derecha, con las restricciones dichas sin usar los cobros especificados, es creciente. Se permite ignorar marcas verticales añadidas y la restricción de premio se refiere al peso efectivo de un testigo. La disjunción de posiciones garantiza que no se comparte ningún cobro. Por Harris y la integración de las listas basta acotar uniformemente la probabilidad de un testigo en un Poisson fresco frente a una trayectoria izquierda ya fijada. Al haber un solo destino de consulta para el izquierdo, la integral de las probabilidades de elección es a lo sumo uno.

Dividimos el intervalo en $m=\lfloor c_* r^3(r^7)^{-3/2}\rfloor$ pasos iguales, de duración física $s=dT/m$. En cada corte el rival está en un intervalo especificado desde la izquierda de longitud $\le 2\tau r^7 T^{2/3}+2$. Para $c_*>0$ fijo suficientemente pequeño esto es $\le\delta s^{2/3}$ para la $\delta$ de (PasoNegativo) de [coalescencia](../coalescencia.md), y $s$ supera el umbral por (Resolucion). Se permite cualquier posición relativa entre intervalos consecutivos. Acotando cada paso por su máximo, la independencia de las losas y (PasoNegativo) dan el costo
$$
                   \exp\{C' A^2(m/d)^{1/3}-\kappa m\}.
$$
Se tiene $m\asymp r^{-15/2}$ y el primer término del exponente es $O(A^2 r^{-7/2})$. La unión sobre $r^{-3}$ intervalos da lo afirmado.

## 3. El tiempo de cruce

Trabajamos con el éxito de [cuatro consultas](cortes.md) y las exclusiones del §2. En $E$ los interiores a tiempo $1/2$ están en orden inverso al de sus destinos. Como se avanza a lo sumo una fila en una marca y no hay marcas simultáneas en distintas filas, tienen un encuentro en un tiempo $s_*\in[1/2,1)$. Intercambiando en ese punto se producen dos candidatos para los exteriores. Cada uno tiene pérdida $\le r^{100}$, porque se conserva la suma de los premios y ninguna pérdida es negativa. Se puede tomar el encuentro en un intervalo abierto libre de saltos de las dos trayectorias. Además
$$
             1/A\le b-a\le 2C A^2(1-s_*+1/T)^{1/3},
$$
así que $1-s_*\ge c_0 A^{-9}$.

Denotemos por $p(u),q(u)$ las posiciones de dos geodésicas óptimas del paisaje en las consultas exteriores en el orden $g\to a,f\to b$. En cada corte fino $u\in[1/4,1-A^{-20}]\cap\mathcal D$ el exterior discreto correspondiente está a distancia $\le r^{12}$ de su posición de referencia y lo mismo vale para el candidato por intercambio. En particular el interior $g\to b$ está a distancia $\le r^{12}$ de $p(u)$ antes del encuentro y de $q(u)$ después. El otro interior cumple la relación inversa.

Sea $j$ tal que $jd\le s_*<(j+1)d$. Definimos
$$
        L=(j-3)d,\qquad R=(j+4)d .
$$
Ambos y los intervalos inmediatos están en la ventana de tiempos del párrafo anterior, pues $\alpha$ es pequeño. En el punto fino inmediatamente anterior al encuentro, los interiores están a distancia mutua $\le C A^2 r^{10}$ por el módulo discreto hasta el encuentro. Por el módulo de exponente $2/3$ en la malla para las geodésicas del paisaje, las cuatro posiciones
$$
                           p(L),q(L),p(R),q(R)
$$
tienen diámetro $\le K r^2$. Se usa aquí que el corte fino anterior dista a lo sumo $r^{30}$ del encuentro.

## 4. Imposibilidad de una diferencia plana

Sea $F_L,G_L$ el par de perfiles del paisaje desde $f,g$ hasta $L$, y sean
$$
          B_a(v)=\mathcal L(v,R;a,1),\qquad
          B_b(v)=\mathcal L(v,R;b,1).
$$
Afirmamos que
$$
 \begin{aligned}
        (F_L-G_L)(p(L))&\ne (F_L-G_L)(q(L)),\\
        (B_b-B_a)(p(R))&\ne (B_b-B_a)(q(R)).
 \end{aligned}
 \tag{DosDiferencias}
$$
Supongamos primero igualdad en la primera línea. Conservando los sufijos de las dos geodésicas exteriores desde $L$ se intercambian las entradas y se toman los mejores prefijos para ellas hasta las respectivas posiciones de corte. La suma de los dos precios sigue siendo la suma óptima **exterior** del paisaje. Por la comparación de valores con OSBD y la cota inferior cero del §1, la suma óptima interior del paisaje excede esta suma en a lo sumo $4r^{200}$. Por tanto cada candidato interior tiene déficit $\le4r^{200}$.

En el intervalo $[(j-2)d,(j-1)d]$ en cada corte fino, el candidato del paisaje para $g\to b$ está en $q(u)$ porque usa ese sufijo. El óptimo discreto para $g\to b$ queda a distancia $\le r^{12}$ de él por [cuatro consultas §1](cortes.md), y también de $p(u)$ por el intercambio discreto anterior a $s_*$. Así $|p(u)-q(u)|\le 2r^{12}$ en esos cortes. Luego la distancia entre los exteriores de OSBD es $\le4r^{12}$ en ellos y $\le4r^{12}+C A^2 r^{10}\le r^7$ en todo el intervalo, por el módulo discreto. Esto incluye los dos lados de los saltos y contradice el §2.

Si hay igualdad en la segunda línea, se conservan los prefijos exteriores hasta $R$ y se intercambian los destinos con los mejores sufijos. Ahora el candidato del paisaje para $g\to b$ usa $p(u)$ en el intervalo $[(j+2)d,(j+3)d]$ mientras que el óptimo discreto pasa cerca de $q(u)$ por el intercambio discreto posterior al encuentro. La misma contradicción prueba (DosDiferencias). Este paso permite ensayar las desigualdades en los dos tiempos **gruesos** prefijados por $j$. No se paga por una búsqueda de dos cortes finos donde las trayectorias estén separadas.


## 5. El máximo que acompaña las diferencias

Sea $x_0$ el menor origen permitido y $E_0(v)=\mathcal L(x_0,0;v,L)$. Por la primera desigualdad de (DosDiferencias), en cualquier intervalo que contenga las cuatro posiciones del §3 es no constante al menos una de $F_L-E_0$ y $G_L-E_0$. La otra cara tendrá siempre como diferencia $B_b-B_a$. Es necesario garantizar la condición de máximo con la **misma** primera entrada cuya diferencia cambia.

Cubrimos el radio de las posiciones por intervalos deterministas $I=[z,z+l]$ de longitud $l=K_1 r^2$ y paso $l/2$, eligiendo $K_1$ para que alguno contenga las cuatro posiciones. Se puede hacer con $\le K r^{-2}$ intervalos. Para $P(v;w)=\mathcal L(v,L;w,R)$ se tiene
$$
    |P(v;w)|\le K r\quad(v,w\in I),\qquad
    P(v;v)\ge-K r\quad(|v-z|\le1)
$$
por (ParabolaEnCortes), ya que $R-L=7r^3$. Se incluyó el radio ampliado por dos en esa prueba. Además, en todos los intervalos de todas las consultas gruesas, salvo fallo $\le C r^2$, $B_b$ tiene oscilación $\le K r$ en $I$. Esto sigue de [contacto §2](contacto.md) para el perfil de una sola punta, con $1-R\ge A^{-20}$, tomando el costo de fallo arbitrario antes de la unión. Sólo se hacen consultas con $1/4\le L<R\le1-A^{-20}$.

Llamemos $M_{i,y}$ al valor del paisaje desde la entrada $i$ al destino $y$. Por la geodésica exterior hacia $b$ se tiene
$$
                M_{f,b}\le F_L(q(L))+B_b(q(L))+K r .
$$
Para $g$ formamos los dos candidatos interiores con los prefijos exteriores hasta $L$ y los sufijos exteriores desde $R$ intercambiados. Se cambian los dos precios intermedios por $P(p(L);q(R))$ y $P(q(L);p(R))$. La suma obtenida difiere de $M_{f,b}+M_{g,a}$ en a lo sumo $K r$. De nuevo $M_{g,b}+M_{f,a}\le M_{f,b}+M_{g,a}+4r^{200}$. Como cada pérdida es no negativa, se tiene también
$$
                M_{g,b}\le G_L(p(L))+B_b(p(L))+K r .
$$
En la otra dirección, para cada $v\in[z-1,z+1]$ se puede usar $P(v;v)$ para la consulta hacia $b$ desde cualquiera de las dos entradas. Así para $J=F_L$ y para $J=G_L$ se cumple
$$
          \sup_I(J+B_b)\ge\sup_{[z-1,z+1]}(J+B_b)-K r .
$$

Para cada $j,I$ prefijados, las hojas de $[0,L]$ y $[R,1]$ son independientes. Se aplica (ContactoDoble) de [contacto](contacto.md) con la segunda hoja traspuesta, entradas $f$ o $g$ y la puntual en $b$, y referencias puntuales en $x_0,a$. Se olvida el resto de las condiciones que llevaron al ensayo. El costo sobre todas las posibilidades es
$$
                        2\,r^{-3}\,K r^{-2}\,K' r^7\le K''r^2 .
$$
Sumando las excepciones y eligiendo $\alpha$ suficientemente pequeño para las restricciones polinómicas finitas se obtiene (Intercambio). La prueba sólo importa de la referencia los precios de un camino. El descarte de dos caminos cercanos sin contactos se hizo con el conjunto original de cobros de OSBD.

