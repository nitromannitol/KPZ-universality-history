# Barreras en una lista de tiempos

## 1. Observaciones del perfil

Usamos [cortes](cortes.md), incluyendo sus constantes fijas $a,S,A,L,b$, la red $\mathcal G$ y $q=H^{1/3}$. Tomamos en la red un único dato inicial determinista $f$ como en (DatoCorte). En la referencia usamos el mismo dato, restringido a esa red. Sea
$$
    U^P_t(y)=\sup_{x\in\mathcal G}\{f(x)+P_{0,t}(x;y)\},
        \qquad P=P^T\ \text{o}\ P^\infty .
$$
Para OSBD el conjunto de orígenes accesibles de una fila está acotado casi seguramente en tiempo finito por la suma de las esperas sucesivas hacia atrás, con avance cero permitido. La referencia admite el crecimiento lineal por (TechoRecta) con parámetro suficientemente grande y luego creciente.

Consideremos $a\le t_1<\cdots<t_N\le S$ con huecos de al menos $e^{-LH}$. En cada $t_i$ se imponen pruebas superiores en posiciones $y\in Y_i\subset\mathcal G\cap[-Aq,Aq]$ con umbrales reales $g_i(y)$ arbitrarios. Todos estos datos son deterministas. Sea
$$
       E(P)=\{U^P_{t_i}(y)\le g_i(y)
                           \quad(1\le i\le N,\ y\in Y_i)\}.
$$
Hay $\epsilon>0$, $H_0<\infty$ tales que para
$H_0\le H\le\epsilon(\log T)^{1/40}$ entero se tiene
$$
             |\mathbb P(E(P^T))-\mathbb P(E(P^\infty))|
                                              \le e^{-bH}.
 \tag{VariosTiempos}
$$
Si los huecos tienen una cota inferior positiva fija, el rango se amplía a $H\le\epsilon(\log T)^{1/10}$. Hay uniformidad local en la pendiente, incluso en las listas y datos permitidos.

## 2. Una sustitución

Ponemos $t_0=0$. En la ley de índice $i$ hacemos evolucionar el dato con OSBD hasta $t_i$, manteniendo las pruebas de los tiempos ya visitados. Desde el perfil en la red a $t_i$ usamos el paisaje independiente en los tiempos posteriores, maximizando en la red en $t_i$ y libremente en las posiciones intermedias posteriores. Para $i=0$ el perfil en la red es $f$. Los índices $0,N$ dan los extremos del enunciado.

Comparamos $i-1$ con $i$. El dato de entrada en $t_{i-1}$ es el mismo $F=U^{P^T}_{t_{i-1}}$ en ambos, con $F=f$ si $i=1$. Se usa una sola franja entre $t_{i-1}$ y $t_i$, de duración $\delta$. Para cada prueba de un tiempo $t_l\ge t_i$, el precio a comparar con $g_l(y)$ toma una de las formas
$$
 \begin{array}{ll}
      \displaystyle\sup_{x\in\mathcal G}
           \{F(x)+P_{t_{i-1},t_i}(x;y)\}, & l=i,\\[2mm]
      \displaystyle\sup_{x\in\mathcal G,\ z\in\mathcal Z}
        \{F(x)+P_{t_{i-1},t_i}(x;z)
                    +P^\infty_{t_i,t_l}(z;y)\}, & l>i .
 \end{array}
$$
En la ley de índice $i$ se usa $P=P^T$, $\mathcal Z=\mathcal G$. En la de índice $i-1$ se usa $P=P^\infty$, $\mathcal Z=\mathbb R$, por composición. Hay a lo sumo tres tramos desde el dato inicial, con primero de duración $\ge a$, cualquiera sea el número de observaciones.

Elegimos un parámetro de costo $B>b+3L+10$. Se puede restringir $x,z$ a $I=[-Jq,Jq]$ por [cortes §3](cortes.md) simultáneamente para todas estas pruebas con fallo total $\le e^{-BH}$, para $J>A+2$ fijo. Se usa una unión sobre los tiempos con exponente de fallo aumentado. Si $i=1$ se toma $J$ tal que se incluya el ancla. Si $i>1$, $F$ se deja definido por todos los orígenes. En efecto el recorte de todas las posiciones libres ya da el mismo valor, así que basta restringir una parte de ellas. No condicionamos en este éxito.

## 3. Reemplazar el continuo del corte por la red

En la ley de índice $i-1$, tras el recorte, se puede restringir también $z$ a $\mathcal G\cap I$ en todas las pruebas futuras con error en probabilidad $\le 2 e^{-BH}$ para $T$ grande. Para cada $z\in I$ hay un nodo en $I$ a distancia $\le\Delta_T$. En (RedondearCorte) de [cortes](cortes.md) se unen los fallos de todos los tramos implicados. Fuera de ellos cada máximo con $l>i$ cambia en a lo sumo $2T^{-1/4}$ al restringirlo. El costo de unir esos fallos es $\le e^{-BH}$.

Para pagar la franja vertical entre los dos ensayos se condiciona sólo en el pasado de OSBD hasta $t_{i-1}$ y en el futuro del paisaje desde $t_i$. Se incluyen allí los indicadores de las pruebas anteriores a $t_i$. Con el corte en la red los ensayos desde $t_i$ se expresan conjuntamente mediante el máximo de
$$
             F(x)+P_{t_{i-1},t_i}(x;z)-G(z),
                          \qquad x,z\in I\cap\mathcal G ,
$$
donde
$$
 G(z)=\min\left(\{g_i^*(z)\}
       \ \cup\ \{g_l(y)-P^\infty_{t_i,t_l}(z;y):l>i,\ y\in Y_l\}\right).
$$
Aquí $g_i^*(z)$ vale $g_i(z)$ si $z\in Y_i$ y $+\infty$ en otro caso. Se omiten términos inactivos, incluido $F(x)=-\infty$. Si no quedan términos la prueba recortada está decidida. Los valores activos dan bonos deterministas para la ley condicional de la franja, que es independiente. En la referencia (IntervaloGrande) de [dominio](dominio.md) se aplica en la caja de radio $1+Jq\delta^{-2/3}$ en sus unidades. En el continuo esa estimación vale para todo radio finito, por el límite a radio fijo usado en su demostración. Una banda de ancho $2T^{-1/4}$ en el máximo cuesta a lo sumo
$$
            C(1+Jq\delta^{-2/3})^2
                     (2\delta^{-1/3}T^{-1/4})^{1/2}
                              \le e^{-BH}.
$$
Esto prueba la sustitución anunciada. El argumento no paga una banda por cada restricción de altura.

## 4. Comparar la franja

Bajo el mismo condicionamiento sólo resta comparar las probabilidades de que ese máximo en la red sea $\le0$ para los dos núcleos de la franja. Las alturas y los umbrales se multiplican por $\delta^{-1/3}$ y las posiciones por $\delta^{-2/3}$. La red pasa a la de duración $T\delta$. Se tiene $\log(T\delta)\ge(\log T)/2$ para $T$ grande.

* Si $\delta^{2/3}q>1$ el radio es $\le J q^2$. Se aplica (TransicionGeneral) de [selección](adaptativa.md) con parámetro $H^2$, lo que da costo $\le e^{-BH}$ en el rango general. Si hay cota inferior fija de todas las duraciones, el radio es $\le C q$ y se puede usar $\lceil C' H\rceil$ como parámetro con $C'$ suficientemente grande para ese costo. Esto permite el rango ampliado al reducir $\epsilon$.
* Si $\delta^{2/3}q\le1$, necesariamente $i>1$ para $H$ grande. Se aplica (PerfilCorte) al perfil $F$ con fallo $\le e^{-BH}$. Es una propiedad del pasado. En ese evento de control, después de los cambios de unidades, todas las posiciones de entrada de $I$ en la red tienen altura real y se cumple (EntradaLarga) de [ventanas largas](largas.md) con constante fija. Cada posición de prueba tiene entrada en ella misma y la ventana tiene longitud $\le e^{(L+2)H}$. Por (VentanaLarga) el costo es $\le e^{-BH}$ en el rango general eligiendo $\epsilon$ suficientemente pequeño.

Se integran las estimaciones, usando que los pasados y los futuros en el condicionamiento tienen las mismas leyes en los dos pasos. Finalmente se suman los errores sobre $N\le1+S e^{LH}$ sustituciones. Esto demuestra (VariosTiempos).

