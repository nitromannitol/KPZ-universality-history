# Un paso entre barreras, una de ellas en la red

Adaptamos el [argumento de las dos barreras del tomo II](../paisaje/barreras.md). La red discreta de OSBD y la de lecturas auxiliares serán distintas. Se verifica aquí el costo cuantitativo cuando el promedio de las traslaciones se concentra en el origen.

## 1. Parámetros y enunciado

Sea $r>0$ pequeño, $\delta=r^{3/2}$, $s\ge r^{-K}$ con $K$ fijo suficientemente grande. Ponemos
$$
    \Delta=r\Delta_s,\quad q=r^{.99},\quad
    \alpha=q^{.49},\quad L=r^{-.01},\quad M=L^2,\quad
    x_0=-q\lceil L/q\rceil,\quad \ell=r^{.01}.
$$
En unidades del paso se tiene $Q=q/r$, igual al $Q$ de [huecos](huecos.md). La letra $L$ **aquí** denota el radio de la ventana grande, numéricamente igual a $Q$. El núcleo $A$ actúa en $\Delta\mathbb Z$ con premios
$$
                   A(x;y)=\sqrt r\,D_s(x/r;y/r),
$$
con $D_s$ y redondeo de [entrada](entrada.md). En la referencia usamos $R=R_\delta$, paisaje de duración $\delta$. Por escala su reescalado es el de [huecos](huecos.md). La medida $\mu$ es la ley de $h=z+\beta$ integrada en $dz$, con $\beta$ browniano bilateral de varianza dos. $\mu_M$ la restringe a $|h(x_0)|\le M$. El perfil es independiente del núcleo. Si $P=A$ consideramos $Ph$ sólo en $\Delta\mathbb Z$ para el enunciado. Usamos fuera de esa red la extensión auxiliar de [entrada §1](entrada.md) a escala $r,\sqrt r$ para las lecturas de la prueba.

Sean $f$ semicontinua superior, $g$ semicontinua inferior, con valores permitidos $-\infty$ y $+\infty$ respectivamente. Son inactivas, es decir, toman estos valores, fuera de $[-L/2,L/2]$. Además $g$ es inactiva fuera de $\Delta\mathbb Z$. Se pueden suponer finitas cada una en al menos un punto. Ponemos
$$
 \begin{aligned}
    F(x)&=f(x-a)+u,\qquad G(x)=g(x-b)+v,\\
    K^M(P;F,G)&=\int \mathbf1_{\{h\ge F\}}\,\mathbb P(Ph\le G)\,\mu_M(dh).
 \end{aligned}
$$
El promedio $\mathbb E_*$ toma $a,u,v$ uniformes en $[0,\ell]$ y $b$ uniforme en $[0,\ell]\cap\Delta\mathbb Z$, los cuatro independientes. Entonces
$$
    \mathbb E_* |K^M(A;F,G)-K^M(R;F,G)|
                                      \le C r^{9/5}.
 \tag{BarrerasMalla}
$$
La estimación es uniforme en las barreras y podemos condicionar en sus formas aleatorias medibles independientes del núcleo, las traslaciones y la entrada.

## 2. Localización de dos casi contactos

Para $x$ fijo, $J=[x,x+2q]$ y $f_a=f(\cdot-a)$, usamos el evento
$$
 \beta(y)-\beta(x)\ge f_a(y)-\sup_J f_a-C_0\alpha
                    \qquad\text{para todo }y,
$$
declarado vacío si $\sup_J f_a=-\infty$. Para $g_b$ se invierte la desigualdad y se usa $\inf_J g_b$ y $+C_0\alpha$, con la convención correspondiente. La probabilidad, promediada también en su traslación, es para cada uno de los dos eventos a lo sumo
$$
                 C_{p,C_0}\ell^{-1}\alpha^2(1+L/\alpha^2)^{1/p}
                 \qquad (p>1).
$$
En efecto, por (Lugar) y su prueba, al expresar el evento en las coordenadas de la barrera el intervalo de longitud $2q$ toca una celda de lado $d=\alpha^2$ con un punto a distancia vertical $\le (C_0+1)\alpha$ del máximo del perfil perturbado por el browniano. La excepción por oscilación tiene probabilidad menor que toda potencia de $r$ para cada traslación. El argumento de levantar una celda en $(C_0+2)\alpha$, con dos rampas de longitud $d$ y energía acotada, da por Hölder una esperanza del número de tales celdas a lo sumo $C_{p,C_0}(1+L/d)^{1/p}$, también para $-g$ con soporte discreto. Por estacionariedad de incrementos se usa un solo browniano en esas coordenadas al integrar. Para la traslación real la fracción correspondiente a cada celda es $\le (d+2q)/\ell$. Para la de red es $\le(d+2q+2\Delta)/\ell$, y $\Delta\le d$. La prueba de (Opuestos), por Harris para los incrementos hacia afuera desde $x$, acota la probabilidad conjunta promediada por el producto. Da
$$
                    C_{p,C_0}\ell^{-2}\alpha^4(1+L/\alpha^2)^{2/p}.
 \tag{OpuestosMalla}
$$
El argumento utiliza únicamente los incrementos de entrada.

## 3. La ley del historial de las lecturas

En $[x_0,-x_0]$ usamos las $N=2\lceil L/q\rceil$ celdas cerradas de largo $q$ y las subdividimos en $\lceil q/r^{10}\rceil$ subintervalos iguales por celda. Esta malla auxiliar, con todos sus extremos, tiene a lo sumo $r^{-12}$ puntos para $r$ pequeño. Al dividir sus posiciones por $r$ queda en el dominio de (LecturaMalla). En la salida suministrada en tales puntos sumamos ruidos independientes uniformes en $[-\sqrt r\,r^5,\sqrt r\,r^5]$, un solo ruido por punto, independiente del resto. La entrada se lee exacta. Bajo $\mu_M/(2M)$ se empieza en modo entrada con el valor uniforme e independiente de los incrementos en $x_0$. Al comienzo de cada celda se puede, usando sólo el historial y las barreras fijadas,

* detenerse,
* leer el tipo actual en toda la malla de la celda y conservarlo,
* omitir la celda salvo la lectura del otro tipo en su extremo derecho y cambiar a éste.

La diferencia en variación total de los historiales para los dos núcleos es $O(r^{26})$, uniformemente en reglas comunes. Para verlo localizamos todas las corrientes en unidades naturales a radio $\sqrt Q/8$ y truncamos a ese nivel como en [huecos](huecos.md). Cambiar al menos un dato cuesta $O(r^{40})$ por unión y elección de un orden de momentos grande. Agrupamos las excursiones en modo salida como en [barreras §3](../paisaje/barreras.md). Si desde $a_0-q$ se cambia a salida y se lee hasta $b_0$, agregando siempre la vuelta a entrada en $b_0+q$, la ley del segmento para $a_0,b_0$ prefijados es la de (LecturaMalla) con la escala de posiciones $r$ y de alturas $\sqrt r$. Esto incluye la excursión de un punto y la vuelta ficticia al terminar en salida. La regla de parada en $b_0$ sólo restringe esa ley a un evento en el prefijo observado. Por ello cambiar de núcleo cuesta por excursión a lo sumo $C(N+1) r^{30}$, sumando sobre los posibles finales.

La independencia necesaria se conserva con los ruidos. Para un itinerario fijo los incrementos brownianos usados por esta excursión están en $[a_0-q,b_0+q]$, con interiores disjuntos de los demás intervalos. Los centros de los auxiliares anteriores son $\le a_0-2q$ y los posteriores $\ge b_0+2q$. La separación supera dos veces el radio de localización en estas unidades. Los ruidos se usan sólo dentro de una excursión. Así las leyes con itinerario prefijado son productos restringidos por las decisiones sucesivas. Las restricciones de parada son compatibles pues se trabaja sobre una localización única en toda la lista. Las lecturas absolutas se recuperan con el valor inicial de cada segmento. El telescopio sobre $\le N+1$ transiciones de probabilidad, intercalando las lecturas exactas de entrada y agregando pasos inertes si hace falta, da la cota ya que $N=O(r^{-1})$.

## 4. De la malla auxiliar a la prueba en la red original

Con probabilidad de excepción $O(r^{40})$ y aumentando $K$, la oscilación conjunta de las dos alturas en cada par de celdas consecutivas es $\le\alpha$, incluyendo las lecturas con ruido y los valores verdaderos. En cada subintervalo de malla auxiliar la oscilación de cada perfil por separado, incluyendo sus lecturas, es $\le r^3$. Para la salida discreta esto se verifica en su extensión a la recta. En efecto, en unidades naturales, (SalidaAmplia) permite que sus incrementos desde cero disten uniformemente a lo sumo $r^4$ de los brownianos en toda la lista y entre los puntos, con dicho costo, eligiendo $K$ de modo que $s^{a_*}\ge 3r^{-2}$ y $s^{-a_*}\le r^{45}$ con $a_*$ el exponente del acoplamiento. Para la referencia vale (Est). Se aplican el máximo browniano en las celdas dobles y en los subintervalos y unión, usando que $\alpha/\sqrt q$ y $r^3/r^5$ crecen como potencias de $1/r$. Para comparar entre sí los dos perfiles en los extremos de celda se usan momentos arbitrarios de la corriente, de escala $\sqrt r=o(\alpha)$ con ahorro de potencia. Las oscilaciones por separado y las diferencias se pueden exigir con margen fijo, por ejemplo de un cuarto del umbral.

En cada subintervalo comparamos la entrada leída a la izquierda con el supremo de $F$ en él y la salida leída a la izquierda con el ínfimo de $G$. El ínfimo tiene en cuenta sólo los nodos de la red original donde se impone la barrera. En las buenas oscilaciones los dos umbrales globales de $u,v$ cambian a lo sumo en $r^3$ cada uno frente al test verdadero, incluso si hay muchos nodos en cada subintervalo. El costo tras promediar es $O(r^3/\ell+r^{40})$.

Aplicamos el algoritmo de [barreras §4](../paisaje/barreras.md). Desde el valor $z_j$ al comienzo $x$ de la celda, la entrada es segura en una celda si $z_j>\sup F+2\alpha$ allí y la salida si $z_j<\inf G-2\alpha$ allí. Si en la celda siguiente el otro tipo es seguro, se lee el actual en la presente y se verifican sus pruebas de malla auxiliar. Si no lo es, se exige seguridad del actual en ambas celdas y se cambia al otro omitiendo la presente. Todo fallo da rechazo, completar el recorrido da aceptación. Se agrega una celda final vacía. La seguridad en la celda presente del tipo que no se lee se conserva por inducción desde el borde vacío. Todas las certificaciones son válidas en las buenas oscilaciones.

Si ambos tests globales, verdadero y auxiliar, pasan y se rechaza por seguridad, se tiene con $J=[x,x+2q]$
$$
                 \inf_J G-2\alpha\le z_j\le\sup_J F+2\alpha.
$$
Como $|z_j-h(x)|\le\alpha$ y las dos barreras se cumplen para sus perfiles respectivos, ocurren los dos eventos de §2 con $C_0=4$. Además, dados $h,a,b$, se necesita
$$
 \begin{aligned}
       h(x)-\sup_J f_a-3\alpha&\le u\le h(x)-\sup_J f_a+\alpha,\\
       h(x)-\inf_J g_b-\alpha&\le v\le h(x)-\inf_J g_b+3\alpha .
 \end{aligned}
$$
Para las cotas por la verdad de las pruebas se usan los puntos de máximo y mínimo y la oscilación conjunta. Por (OpuestosMalla), la unión sobre celdas, §3 y la masa $2M$, el costo total es
$$
       C_p M\left[r^{26}+r^3/\ell+
                     N\ell^{-4}\alpha^6(1+L/\alpha^2)^{2/p}\right].
$$
Para $p=100$, el exponente del último término es $2.9106-1-.04-.02-.019604>1.8$. Esto prueba (BarrerasMalla).

