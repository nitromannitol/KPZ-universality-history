# 075 · Tiempo de llegada del máximo y desplazamiento común de los niveles

14 de diciembre de 2026, versión 1. BD lateral bilateral en la recta, relojes ordinarios de tasa uno. Usamos 001 v2 §§1–3, 002 v2 §§1–3, 008 v1 §3, 010 v2 §1, 012 v2 §4, 019 v1 §2, 064 v1 y 072–073 v1. Desarrollamos la adenda A de la revisión de 064. Al cambiar la intensidad inicial en un cono se obtiene un desplazamiento simultáneo en todos los niveles de un intervalo y una aproximación normal en variación total después de separar el resto.

## 1. Invertir el tiempo en un horizonte fijo

Con una sola semilla cero en cero y $-\infty$ fuera, escribamos
$$
      M(t)=\max_i H_{0,t}(0,i),\qquad
      S_m=\inf\{t\ge0:M(t)\ge m\},\quad m=0,1,\ldots
$$
El máximo entero es finito en tiempo acotado y crece a saltos de uno. Se alcanza todo nivel por las permanencias en cero. En el plano escribamos $D^{\rm pl}_t$ para la lectura que daría una marca extra en cero de 064 y $\tau_m^{\rm pl}$ para la primera vez que esa lectura supera $m$. Se tienen igualdades en ley
$$
         D_t^{\rm pl}\ \overset{\rm ley}=1+M(t),\qquad
                  \tau_m^{\rm pl}\ \overset{\rm ley}=S_m .
 \tag{470}
$$
Son marginales, la inversión depende del horizonte. En efecto, se invierte la lista de marcas antes de la marca extra como en (54). Si una ruta de semilla usa las columnas $i_1,\ldots,i_l$ en sus marcas, en el ambiente invertido se parte en $i_l$ con el plano, se usan las $l$ marcas en orden inverso y se termina con la extra en cero. La primera permanencia del plano paga uno y las otras decisiones reproducen los pagos anteriores, incluyendo la transición de $i_1$ a cero en la extra. La lista vacía da uno también. En sentido opuesto, en el plano se puede partir en la columna de la primera marca para pagar uno y aplicar la misma correspondencia.

El paso a las paradas compara $\mathbb P(S_m>t)=\mathbb P(M(t)<m)$ con $\mathbb P(D_t^{\rm pl}\le m)$.

Sea $v_0=v(0)$ y $B(t)=\sqrt{t/\log(2+t)}$. Para $m\ge2$ y todo $p\ge1$ fijo,
$$
       \mathbb E S_m\ge m/v_0,\qquad
             \|S_m-m/v_0\|_p\le C_p B(m).
 \tag{471}
$$
En efecto $D_t^{\rm pl}$ es el máximo de tres alturas del plano, con una aumentada en uno. Por (441) y su conclusión en normas tiene error de orden $B(t)$ respecto de $v_0t$ en cada norma fija a $t\ge2$. En $[m/(2v_0),4m]$ se invierten las colas por (470) a orden $p+2$. Antes de ese intervalo basta la cota exponencial de (9) en su extremo inferior y después basta la de los cobros en cero. Integrando se obtiene la segunda cota. Al reiniciar una semilla en un sitio que llega a $m$ en $S_m$ con los relojes frescos, se tiene $S_{m+n}\le S_m+\widetilde S_n$, con la variable de tilde independiente y de ley $S_n$. La primera cota de (471) se deduce por repetición y paso al límite sobre múltiplos de $m$. También $A_{m+n}^{\rm pl}\le A_m^{\rm pl} A_n^{\rm pl}$ con $A_m^{\rm pl}=\mathbb E e^{S_m}$ por (387)–(388).

## 2. Cambio de tiempo en muchos niveles

Sea $c_*=\max\{c\ge0:g(c)=v_0\}$ y fijemos $d>c_*$. En una ventana de edades iniciales $u_0=K\log m$ a $u_1=\rho m$, cambiemos la intensidad en los sitios $|i|\le d u$ a $1+b/u$, con $|b|\le B_0$ fijo. Usamos $m$ suficientemente grande. Escribamos
$$
             L=\log(u_1/u_0),\qquad
                   \mathbf S=(S_l)_{m\le l\le2m}.
$$

Sea $\nu_b$ la ley modificada. Para cada $A>0$, eligiendo $\rho>0$ suficientemente pequeña y $K$ grande fijos, se puede acoplar simultáneamente la familia de niveles bajo $\nu_b$ con una muestra ordinaria $\mathbf S^0$ de modo que
$$
          \mathbb P_{\rm acop}
            \{\mathbf S\ne\mathbf S^0-b L\,\mathbf 1\}
                                \le C_A m^{-A}.
 \tag{472}
$$
La cota es uniforme en $|b|\le B_0$ y el acoplamiento puede depender de $b$. No se cambia la duración de los niveles de manera independiente.

Primero fijamos $\eta>0$ pequeña. En la ley ordinaria, para cada $t\in[\eta m,8m]$, todos los óptimos que realizan $M(t)$ quedan dentro del cono durante la ventana salvo fallo $\le C e^{-d_1 u_0}$ si $\rho$ es suficientemente pequeña. En efecto por (470) sus listas invertidas antes de la marca extra son óptimas para uno de los tres destinos del plano. A tiempos enfrentados las posiciones difieren a lo sumo en uno por la disposición de las marcas consecutivas. Por (108) para $r=0$, en cada edad entera $u\le\theta t$ todos los óptimos planos están a distancia $\le d' u$ de esos destinos salvo fallo $C e^{-d_2 u}$, con $c_*<d'<d$. Una inserción en cualquier posición óptima gana uno. Para el paso entre edades enteras se usa el cono factorial desde cada uno de $O(1+u)$ sitios y se suma, como en 014 con el margen angular, pues alejarse del cono completo exige al menos $(d-d')u-O(1)$ saltos adicionales en una unidad. Podemos reducir el margen de $d$ un poco en todo este razonamiento.

Comparamos la ley local con el cambio de intensidad **total** de igual tasa en todas las columnas a esas edades. Se usa el mismo campo de marcas dentro del cono y fuera de las edades indicadas, acoplando por inclusión en lo restante. Por cambio determinista de tiempo el campo total es un campo ordinario en el reloj
$$
             \varphi(s)=s+\int_0^s
                         {\bf1}_{[u_0,u_1]}(u)b\,du/u .
$$

Si $b\ge0$ el campo total es mayor. Sus óptimos cumplen la localización anterior porque $\varphi(u)/u\to1$ uniformemente en la ventana, aplicando el argumento ordinario en el intervalo ampliado $[\eta m/2,9m]$ con margen y $\rho$ pequeño. Si $b<0$ el campo local es mayor. Con $R_b=d\nu_b/d\mathbb P$, la densidad de Poisson da
$$
  \log\mathbb E R_b^2=b^2 V,\qquad
  \mathbb E_{\nu_b}\log R_b=\tfrac12 b^2 V+O(1/u_0),
       \qquad
  V=\int_{u_0}^{u_1}\frac{2\lfloor d u\rfloor+1}{u^2}\,du
                                   =2d L+O(1/u_0).
 \tag{473}
$$
Para la segunda identidad se integra $(1+z)\log(1+z)-z=z^2/2+O(|z|^3)$ con $z=b/u$. Cauchy y la primera identidad transfieren la localización a $\nu_b$ con fallo $\le C e^{C L-d_1 u_0/2}$. Salvo ese error, el campo menor conserva las rutas del mayor a tiempo $t$.

Para simultaneidad usamos una malla en $[\eta m,8m]$ de paso a lo sumo $m^{-P}$ y $O(m^{P+1})$ puntos, con entero $P>A+4$. Elegimos $K$ para absorber la unión. Por los frentes de Poisson de tasa a lo sumo dos, ambos procesos están contenidos en $[-40m,40m]$ hasta el final salvo fallo exponencial. En esta caja y después de $u_1<\eta m$, los dos campos usan las mismas marcas. La probabilidad de que algún intervalo de la malla contenga dos o más marcas es $O(m^{3-P})$. En su complemento la igualdad de los máximos en la malla implica igualdad en el intervalo entero. En ambos campos los niveles de interés se alcanzan dentro de ese intervalo con fallo exponencial por el cono factorial para $\eta$ pequeño y por las permanencias en cero con intensidad al menos $1/2$. En el campo total se llega al nivel $l$ cuando $\varphi$ vale $S_l^0$, y $\varphi(s)=s+bL$ allí. Esto prueba (472).


## 3. Una normal común en variación total

En los relojes ordinarios definamos
$$
     Z=\frac1{\sqrt V}\sum_i\int_{u_0}^{u_1}
                     \frac{{\bf1}_{|i|\le d u}}{u}\,(dN_i(u)-du),
                    \qquad a_m=\frac L{\sqrt V}.
$$
Se tiene $\mathbb E Z=0$, $\mathbb E Z^2=1$ y $a_m/\sqrt{\log m}\to1/\sqrt{2d}$. Sea $G$ normal estándar independiente. Para $\mathbf Y=\mathbf S+a_m Z\,\mathbf1$ se obtiene
$$
   d_{\rm TV}\left(\mathcal L(\mathbf S),
                  \mathcal L(\mathbf Y-a_m G\,\mathbf1)\right)
                                 \longrightarrow0.
 \tag{474}
$$
Se conserva la dimensión creciente. En particular el mismo resultado vale al observar cualquier colección de diferencias entre esos tiempos junto a uno de ellos. Para todo $m\le l\le2m$, uniformemente,
$$
    \operatorname{Cov}(S_l,Z)=-a_m+o(1),\qquad
    \operatorname{Var} S_l=\operatorname{Var} Y_l+a_m^2+o(1).
 \tag{475}
$$
Para esta última identidad el error de la covarianza se obtendrá de orden $o(1/a_m)$.

Tomemos $A=20$ y $B_0\ge1$ en §2. Con $b=m^{-3}$ en (472), los segundos momentos crudos $O(m^2)$ bajo ambas leyes por el tiempo de cobros en cero dan
$$
                 \mathbb E[(R_b-1) S_l]=-bL+O(m^{-9}).
$$
Por las fórmulas de Poisson $\mathbb E[R_b Z]=b\sqrt V$ y $\|R_b-1-b\sqrt V Z\|_2^2=e^{b^2 V}-1-b^2 V$. Sustituyendo en la última identidad y dividiendo por $b\sqrt V$, el coste de este resto es $O(m b\sqrt V)$. Esto prueba (475) y en particular
$$
       \liminf_{m\to\infty}\frac{\operatorname{Var}S_m}{\log m}
                             \ge\frac1{2 c_*}
$$
al hacer $d\downarrow c_*$, con valor infinito si $c_*=0$.


Para probar (474) escribamos $X=S_m/a_m$, $P=(S_l-S_m)_{m\le l\le2m}$ y $Y=X+Z$. Fijemos $\theta$ real y $b=\theta/\sqrt V$ en (472), admisible para $m$ grande. Por desarrollo de la densidad,
$$
                \|R_b-\exp(\theta Z-\theta^2/2)\|_1=o(1).
$$
De hecho para el peso normalizado $w_i(u)={\bf1}_{u_0\le u\le u_1,\ |i|\le d u}/(u\sqrt V)$ se tiene $\int\sum w_i^2=1$ y $\sup w_i\to0$. Se aplica Taylor a $\log(1+\theta w_i)$ en la integral compensada y en la corrección determinista, con errores en segunda norma e integral de orden $O_\theta(\sup w_i)$. Los momentos de orden dos de ambas densidades están acotados por (473) y la fórmula exponencial de Poisson. Esa fórmula da también $Z\Rightarrow G$ por el desarrollo de la función característica y momentos exponenciales uniformes a todo precio fijo.

En el acoplamiento de (472), $Z$ evaluado en el campo local es idéntico al del campo total, pues sólo cuenta en la zona común. Al expresarlo en el reloj ordinario total se obtiene
$$
                         Z=Z^0+\theta+o_{L^2}(1),
$$
donde $Z^0$ se calcula en los mismos relojes que $\mathbf S^0$. En efecto la deriva es exactamente $b\sqrt V$. En la integral compensada se cambia el peso a $w_i(\varphi^{-1}(u))$ en lugar de $w_i(u)$. El coste cuadrático tiende a cero. El extremo superior de la ventana cambia en $bL=o(u_1)$ y el inferior no se mueve. El cambio relativo de $1/u$ en la parte común es $O(|b|/u_0)$. La diferencia de secciones en número de sitios es a lo sumo $C(1+|b|\log(2u/u_0))$ y se integra contra $C\,du/(Vu^2)$.


Por (472), bajo $\nu_b$ el par $(Y,P)$ coincide entonces con $(Y^0+o_{\mathbb P}(1),P^0)$ salvo probabilidad que tiende a cero. En particular para toda familia de funciones medibles $f(y,p)$ acotadas por uno con constante Lipschitz a lo sumo uno en $y$,
$$
        \mathbb E[f(Y,P)(e^{\theta Z-\theta^2/2}-1)]=o(1)
 \tag{476}
$$
uniformemente en $f$. No hay regularidad exigida en $p$.

Esto implica, para toda función continua acotada $h$ fija,
$$
        \mathbb E[f(Y,P)(h(Z)-\mathbb E h(G))]=o(1).
$$
En efecto, de cualquier sucesión de tales pruebas se extrae una subsucesión donde $(f(Y,P),Z)$ converge en ley por acotación y ajuste. El límite $(V',G')$ tiene $G'$ normal estándar. Por los momentos exponenciales uniformes y (476), la medida con signo $\mathbb E[(V'-\mathbb E V'){\bf1}_{G'\in dz}]$ tiene transformada exponencial nula a todo argumento real. Es cero por unicidad, que aquí se deduce también expandiendo en serie para obtener la anulación de la transformada de Fourier. Queda el resultado para toda la sucesión.

En particular, para pruebas $f$ de esa clase,
$$
             \mathbb E f(X,P)-\mathbb E f(Y-G,P)=o(1)
$$
uniformemente. En efecto se interpola $f(Y-z,P)$ en $z$ linealmente en una cuadrícula fija de un compacto grande, con pesos continuos prolongados de modo constante fuera, y se usa lo anterior término a término. Se hacen pequeños el paso y el error de las dos colas. Se admite asimismo cualquier constante Lipschitz fija en la primera variable.


Falta quitar la restricción Lipschitz. Para $|\theta|\le1$, por (472) y (473) con $b=\theta/\sqrt V$,
$$
   d_{\rm TV}\big(\mathcal L(X-\theta,P),\mathcal L(X,P)\big)
        \le C m^{-20}+\tfrac12\sqrt{e^{\theta^2}-1}
        \le C(m^{-20}+|\theta|).
$$
La distancia análoga para $(Y-G,P)$ es $O(|\theta|)$ por la densidad normal. Promediar cualquier prueba medible acotada por uno sobre una traslación uniforme en $[-\epsilon,\epsilon]$ de la primera variable cuesta por tanto $O(\epsilon+m^{-20})$ en las dos esperanzas. La prueba promediada es $1/\epsilon$-Lipschitz en esa variable. Se toma primero el límite en $m$ y después en $\epsilon$. Esto demuestra (474) reconstruyendo el vector desde la primera coordenada y las diferencias.

## 4. Un coste de los niveles bajos

Para $k=1$ en el plano y $k=2$ en la semilla vertical de 064, se obtiene con cualquier $d>c_*$ y $m\ge2$,
$$
    A_m\ge c_d e^{m/v_0}
              \left(\frac m{\log(2+m)}\right)^{k/(4d)} .
 \tag{477}
$$
En el plano volvemos a (472), eligiendo $B_0$ suficientemente grande para $b=-1/(2d)$. Por el mismo control de medias que en §3 y (471) se tiene $\mathbb E_{\nu_b} S_m\ge m/v_0-b L-o(1)$. En $\mathbb E_{\nu_b}(e^{S_m}/R_b)$ aplicamos Jensen con (473) y obtenemos (477), pues $-b-db^2=1/(4d)$ y $L=\log(m/\log m)+O(1)$.


En la semilla, para $0\le l\le m$, antes de $S_l$ se tiene $D_t^{\rm se}\le M(t)+1\le l$. En $S_l$ todo el perfil está por debajo o a la altura del plano de nivel $l$. Por orden y Markov fuerte,
$$
      \tau_m^{\rm se}\ge S_l+\widetilde\tau_{m-l}^{\rm pl},
                 \qquad A_m^{\rm se}\ge A_l^{\rm pl}A_{m-l}^{\rm pl}.
$$
La tilde usa los relojes frescos. Con $l=\lfloor m/2\rfloor$ se concluye (477). Las constantes se ajustan para los niveles acotados.

Por (388), con $\gamma=k/(4d)$, $e$ de 073 y $0<\gamma'<\gamma$, si $m\to\infty$ y $(T-m/v_0)/e(m)\to\infty$, se cumple para el tiempo de la última marca $L_T$ de 064
$$
       \mathbb P\{L_T\le m/v_0+\gamma'\log m\mid G_T\le m\}
                              \longrightarrow0 .
 \tag{478}
$$
En efecto el numerador se acota por $e^{-T+m/v_0+\gamma'\log m}$ y el denominador es asintótico a $e^{-T}A_m$. También $\mathbb Q_m(\tau_m\le m/v_0+\gamma'\log m)\to0$ para la ley de (388) por la misma cota después de retirar $e^{-T}$.
