# Tránsitos dentro de una franja

Introducimos las escalas sin suponer una cota de segundo orden de la forma. Con $z$ en un compacto interior, $j_z=v(z)$, $c_z=v'(z)$, trabajamos en el equilibrio ordinario a precio $z$. Para $t\ge0$ sean
$$
 \begin{aligned}
 X_z(t)&=h_{\lfloor c_zt\rfloor}(t)-h_0(0)
             +z\lfloor c_zt\rfloor-j_z t,\\
 U_z(T)&=1+\sup_{0\le t\le T}\mathbb E|X_z(t)|.
 \end{aligned}
 \tag{Tránsito}
$$
$X_z(t)$ está centrado. Trasladar el origen no altera su ley. Cambiar el redondeo cuesta a lo sumo una constante en cada norma fija por (Gradiente). Por (Difusivo) aplicado por separado en el tiempo y en el espacio se tiene $U_z(T)\le C\sqrt{1+T}$.

Para una trayectoria $\pi$ de duración $t$ y desplazamiento $\Delta i$ escribimos
$$
                    Z_z(\pi)=H(\pi)+z\Delta i-j_z t .
$$
Aquí $H(\pi)$ es el premio de esa trayectoria. En $[0,T]$ sea $\mathcal B$ la franja de secciones $|i-b-c's|\le R$ a tiempo $s$, con $R\ge1$ y $0\le c'\le1$. Las constantes siguientes no dependen del centro, radio, velocidad de la franja ni de $T$.

## Un extremo temporal fijo

Sea $P_z$ la parte positiva del supremo de $Z_z$ sobre todos los caminos contenidos en $\mathcal B$ con época final $T$ y época inicial arbitraria en $[0,T]$, con ambas filas libres. El vacío da cero para $P_z$. Se tiene
$$
             \mathbb P\{P_z>x(U_z(T)+\sqrt R)\}\le C e^{-d x},
                        \qquad x\ge0 .
 \tag{Franja}
$$
Vale también con época inicial cero y final variable.

Primero tomemos una lista determinista $A$ con soporte viable no vacío de diámetro a lo sumo $2R+6$. Propaguémosla hacia atrás sin restricción. Para (Martingala) se cumple
$$
                 \sup_{0\le s\le T}\mathbb E|M_s|
                            \le C(U_z(T)+\sqrt R).
 \tag{Lista-local}
$$
A relojes fijos, $V_z(A_s)$ es la media de $\max_i(A_i+h_i(s))$ desde una entrada de equilibrio independiente anclada en cero. Para $m=\lfloor c_zs\rfloor$, la media de $\max_i(A_i+h_{i-m}(0))$ es $V_z(A)+zm$ por traslación de los gradientes. Al restar y promediar también los relojes,
$$
 \mathbb E|M_s|
 \le\mathbb E\max_{i:A_i>-\infty}
                  |h_i(s)-h_{i-m}(0)+zm-j_zs|.
$$
Usamos un $i$ determinista en el soporte como referencia. Al variar la fila hay dos oscilaciones espaciales de alturas corregidas por la recta, una en cada época. Su primera norma es $O(\sqrt R)$ por (Difusivo). Así se obtiene (Lista-local), sin consultar la ley del tránsito en el índice ganador.


## Reinicios después de una subida

Ampliemos la franja a radio $R+2$ y tomemos en la sección final la lista de valores $zi$ y $-\infty$ fuera. Leyendo hacia atrás, en cada actualización inversa conservamos sólo los índices en la sección actual. Al salir un índice lo eliminamos y al entrar lo inicializamos en $-\infty$. Las secciones se toman por derecha en la lectura inversa. Sus discontinuidades son deterministas y no coinciden con marcas casi seguramente. La ampliación garantiza que en las listas resultantes $\widehat A_s$ siguen representados los caminos de la franja original. Por (Caminos) y Jensen
$$
   Y_s=V_z(\widehat A_s)-j_zs\ \ge\
                   \max_i(\widehat A_s(i)-zi)-j_zs .
$$
El segundo miembro domina sus premios corregidos cuando la duración es $s$. Si se pierde todo el soporte, se termina la lectura con valor $-\infty$.

Tenemos $Y_0\le C\sqrt R$ por (Difusivo) tomando como referencia la altura corregida en cualquier fila fija de la sección, de media cero. Sólo una marca puede causar un incremento hacia arriba, de tamaño a lo sumo $j_z$ por (Masa) y comparación con el paso sin recorte. En una parada $\sigma$ con soporte viable, las subidas posteriores respecto de $Y_\sigma$ están dominadas por la martingala sin recortar iniciada en $\widehat A_\sigma$ y propagada hacia el pasado. En efecto el recorte sólo reduce las entradas y la propagación es monótona. Por la propiedad fuerte de Markov de los relojes y (Lista-local), Doob sobre la parte positiva da probabilidad condicional $\le1/2$ de alcanzar una subida de $2C(U_z(T)+\sqrt R)$ en el tiempo restante. Reiniciamos en cada primera subida de ese tamaño. La posibilidad de completar $k$ subidas tiene probabilidad a lo sumo $2^{-k}$ y cada exceso sobre el umbral cuesta a lo sumo $j_z$. Esto prueba (Franja) a época final fija.

A época inicial fija invertimos tiempos y reflejamos filas. La lista de cobros invertida se realiza con un cambio de a lo sumo una fila en el extremo, como en (Oscilación). Entre dos marcas cobradas la fila en la representación invertida corresponde a la siguiente marca en el orden original, y la fila original a la anterior. La diferencia, tras el cambio de signo, es a lo sumo una. Esto vale también en las puntas y en la vertical sin cobros. La amplitud adicional de la franja se toma de dos filas, incluyendo límites laterales. Las permanencias adicionales no perjudican y la pérdida en precio es a lo sumo $|z|$. Si una marca queda sobre el borde inicial abierto se aproxima desde antes. Las franjas reflejadas tienen velocidad $c'$ y los relojes conservan su ley. Resulta (Franja) en la otra orientación. Los supremos admiten ambos lados de las marcas por aproximación, usando el margen de la franja ampliada.

