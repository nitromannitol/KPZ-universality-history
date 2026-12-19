# 03 · Equilibrio y martingala de las ofertas

## 1. Un problema de minimización

Decimos que una ley de gradientes es admisible si es invariante por traslaciones espaciales y por evolución con relojes frescos, y tiene primer momento absoluto finito en un sitio. Permitimos gradientes reales. Al reconstruir las alturas desde los gradientes fijamos $h_0(0)=0$ y mantenemos esa referencia al medir los aumentos $J_i(t)=h_i(t)-h_i(0)$. Denotamos por $r$ la media del gradiente y por $j$ el flujo $\mathbb E a_0$ de la ley admisible.

**Proposición 4.** Para cada $|c|<1$ hay una única ley admisible $\nu_c$ que minimiza $j-cr$. Es entera, tiene
$$
           r=R(c)=-g'(c),\qquad j=v(r),\qquad j-cr=g(c)
 \tag{3.1}
$$
y puede realizarse como función de las marcas pasadas. Los campos así obtenidos para un conjunto numerable de direcciones son no decrecientes en $c$ coordenada a coordenada y coinciden cuando los precios son iguales. Para un precio alcanzado escribimos también $\nu^r$.

**Demostración de la existencia.** Incluso si la ley inicial sólo es estacionaria en espacio e integrable, la media del gradiente se conserva, ya que
$$
               \eta_i(t)=\eta_i(0)+J_{i-1}(t)-J_i(t)
$$
y los aumentos tienen la misma media finita por §1.3. En una ley admisible $\mathbb E J_i(t)=jt$ por compensación. Dadas las marcas, maximizar en (1.3) después de promediar la entrada da $jt\ge m_r(t)$ al tomar esperanza, luego $j\ge v(r)$. Consideremos
$$
  C_c(\eta)=\tfrac{1+c}{2}a_0+\tfrac{1-c}{2}a_{-1}-c\eta_0
            \ge \tfrac{1-|c|}{2}|\eta_0| .
$$
Se usó $a_0\ge\eta_0^+$ y $a_{-1}\ge(-\eta_0)^+$. En cualquier ley admisible,
$$
       \mathbb E C_c=j-cr\ge v(r)-cr\ge g(c).
 \tag{3.2}
$$
Por la proposición 3, la igualdad exige (3.1).

Desde la recta de precio $r=R(c)$, o desde $h_i(0)=\lfloor-ri+U\rfloor$ con $U$ uniforme en $[0,1)$, los gradientes son estacionarios en espacio con esa media. Ambos perfiles distan a lo sumo uno. En consecuencia $\mathbb E J_0(T)/T\to v(r)$ por (1.3) y (1.8). Con la ley de gradientes promediada en $[0,T]$ el coste medio converge a $g(c)$ por compensación y conservación. La cota inferior de $C_c$ da ajuste en el producto numerable tomando cotas por coordenada con errores sumables.

La evolución de gradientes es de Feller. Para cada familia finita de salidas, dado el ambiente se usa sólo un conjunto finito de entradas y la actualización es continua. Se obtiene continuidad en la topología producto casi seguramente y se pasa a esperanzas de funciones continuas acotadas. Todo límite de los promedios es así invariante por evolución, desplazando el intervalo de promedio un tiempo fijo, y también por traslación. Por truncación del coste continuo no negativo, su coste medio es $\le g(c)$. Resulta admisible y minimizante. La convergencia de los costes en ley y de sus medias da integrabilidad uniforme de esos costes y de cada gradiente a lo largo de la subsucesión. Desde la entrada redondeada se obtiene una ley entera.

## 2. Orden y unicidad

Dos leyes admisibles se acoplan de manera conjuntamente estacionaria en espacio y en tiempo, con relojes comunes para la evolución. Basta promediar a partir del producto y pasar al límite por Feller y ajuste de las marginales fijas. Denotemos los campos por $\eta,\xi$. Desde el mínimo $l=\eta\wedge\xi$ y el máximo $u=\eta\vee\xi$ de los gradientes, evolucionemos en los mismos relojes. Por el orden del par de §1.3,
$$
        l(t)\le\eta(t)\wedge\xi(t),\qquad
        u(t)\ge\eta(t)\vee\xi(t).
$$
A ambos lados las medias por coordenada coinciden por conservación y estacionariedad conjunta. Hay igualdad simultánea para tiempos racionales y, por continuidad por la derecha, en todo tiempo. Así $l,u$ son admisibles. Antes y después de cada marca las sumas de sus valores coinciden con las de $\eta,\xi$ en toda coordenada. En la que transfiere masa a su vecina se obtiene por diferencia
$$
            a_i(l)+a_i(u)=a_i(\eta)+a_i(\xi)
$$
justo antes del anillo. Por compensación y estacionariedad, $j_l+j_u=j_\eta+j_\xi$. La justificación mediante las marcas importa porque la identidad entre actividades puede fallar para dos configuraciones arbitrarias.

Si $\eta,\xi$ minimizan para $c_1\le c_2$ respectivamente, la suma de los costes medios de $l,u$ en esas direcciones es
$$
                 g(c_1)+g(c_2)-(c_2-c_1)(r_\eta-r_l).
$$
Como $r_\eta-r_l=r_u-r_\xi\ge0$, por (3.2) los dos son mínimos. Incluso para direcciones iguales $r_l=R(c_1)=r_\eta$, y $l\le\eta$ fuerza $l=\eta$. Se sigue $\eta\le\xi$ y en caso de precios iguales hay igualdad casi segura. Esto prueba unicidad entre minimizantes, incluyendo en la comparación las entradas reales.

## 3. Atracción y construcción en el pasado

Para una entrada de §1 y la minimizante de la misma dirección, inicialmente independientes y con los mismos relojes, toda acumulación de los promedios temporales conjuntos es diagonal por §§1–2. La integrabilidad uniforme allí probada y la segunda marginal fija dan convergencia a cero de la distancia media promediada. Por (1.7) esa distancia es no creciente, luego
$$
                \mathbb E|\eta_0(t)-\xi_0(t)|\longrightarrow0 .
 \tag{3.3}
$$
Para la recta exacta hay uniformidad en compactos interiores de direcciones. A precios $r,r'$ las rectas iniciales tienen distancia $|r-r'|$ en gradiente y las dos leyes estacionarias se acoplan a esa misma distancia por el orden. Por (1.7) y triangularidad el cambio del lado izquierdo es a lo sumo $2|r-r'|$. Basta una red finita.

Lo mismo que en (3.3) vale para dos copias inicialmente independientes de $\nu_c$. En una evolución estacionaria bilateral en tiempo, construida por consistencia desde cualquier instante anterior con ley $\nu_c$ y relojes frescos, condicionemos en los relojes de $(-t,0]$. Se generan dos copias condicionalmente independientes en cero empezando en $-t$ con dos entradas independientes de esa ley. Por (3.3), para cada indicador de un valor entero en un sitio, la esperanza de su varianza condicional tiende a cero. Por convergencia de martingalas el campo en cero es función de las marcas pasadas. Se puede tomar la función compatible con las traslaciones espaciales por numerabilidad. Para una colección numerable de precios, las realizaciones en el mismo pasado se acoplan así de modo estacionario conjunto. En efecto trasladar el tiempo de lectura y evolucionar desde una fecha anterior da en cada caso la versión condicionada en todo el pasado a la nueva fecha. La comparación del §2 se aplica a todos los pares. Se obtiene además mezcla espacial, aproximando por eventos de conjuntos finitos de columnas independientes a gran distancia. Con esto concluye la proposición 4.

En particular, una ley admisible con densidad espacial empírica determinista $r=R(c)$ en cada semieje tiene que ser $\nu^r$. En efecto, para cualquier entrada estacionaria en espacio, integrable y con esas densidades,
$$
             T^{-1}\max_{|i|\le DT}|h_i(0)+ri|\to0
$$
casi seguramente a $D$ fijo. Hay convergencia en primera media por dominación por la suma de módulos de gradientes más $|r|$ en la ventana, dividida por $T$, uniformemente integrable por truncación de cada sumando y traslación. Se reemplaza el radio $DT$ por $L_T$ usando independencia de la entrada y (1.2) con $D>6\mathrm e$. Comparando con la recta en (1.3) resulta $\mathbb E J_0(T)/T\to v(r)$. Esto da (3.2) con igualdad si la ley es admisible y prueba (3.3) para toda entrada de este párrafo repitiendo el argumento de los promedios.

## 4. Una tasa de respuesta constante

Usemos una muestra $f$ de $\nu^p$ en alturas ancladas, $p=R(d)$ para alguna dirección $|d|<1$, y $j=v(p)$. Para un vector $A$ como en §1.4 llamamos ofertas a los sumandos $A_i+f_i$ dentro del máximo y ponemos
$$
       V(A)=\mathbb E_f\max_i(A_i+f_i),\qquad
       p_i(A)=V(R_iA)-V(A)
$$
con $R_i$ en las unidades originales, sin el factor de escala de §1.4. Entonces
$$
                    p_i(A)\ge0,\qquad \sum_i p_i(A)=j .
 \tag{3.4}
$$
En efecto el máximo con las alturas a edad $s$ tiene esperanza $V(A)+js$ por estacionariedad de los gradientes. Sólo cambia en marcas en el soporte de $A$ y el aumento en cada una está dominado por el de la altura en ese sitio. Por compensación la tasa media es la suma indicada ya que el aumento del máximo sólo depende de diferencias de alturas.

Partiendo de $A$ exploremos marcas hacia atrás durante $s$ obteniendo $A_s$. Por (3.4) y los incrementos independientes,
$$
                 M_s=V(A_s)-V(A)-js
 \tag{3.5}
$$
es una martingala de saltos en $[0,j]$, con tasa de variación cuadrática predecible $\sum_i p_i(A_s)^2\le j^2$ usando el límite anterior a las marcas. Para justificarlo, se para tras un número acotado de actualizaciones del soporte. Hasta entonces la suma de las integrales de los $p_i$ contra los conteos compensados da (3.5). Para integrandos simples predecibles la segunda media es la integral de las sumas de cuadrados, por incrementos ortogonales con varianza igual a la duración. Esta isometría se extiende por aproximación en segunda media. Se retira la parada por (1.2) y la cota $j^2$, que da convergencia en segunda media para duraciones acotadas. Para el vector de soporte único $y$ con valor cero, por la media de $f$ en cada sitio se obtiene, usando la losa en orden físico,
$$
                  W_s(p;y)-js\le M_s .
 \tag{3.6}
$$
La desigualdad es para la misma losa de duración prefijada. En la exploración inversa el final se mantiene fijo y varía el comienzo. En una parada que revela una marca en ese comienzo la lista inversa ya la incluye, y omitirla en la lectura física sólo puede reducir el máximo. La entrada aleatoria ya ha sido integrada en $V$.

## 5. Control mediante el defecto de una sola conexión

Permitamos ahora un desplazamiento de prueba $n_s$ entero para cada $s>0$, con $|n_s|\le(1-\epsilon)s+2$ para algún $\epsilon>0$. Pongamos
$$
 \begin{aligned}
 D_p(s,n)&=(js-pn-H^+_{0,s}(0,n))^+,\\
 F(t)&=1+\sup_{0<s\le t}\mathbb E D_p(s,n_s).
 \end{aligned}
$$
**Lema 5.** Con constantes uniformes para precios acotados y margen $\epsilon$ fijo, hay $\lambda_0>0$ tal que
$$
 \begin{aligned}
  \mathbb E\exp\big(\lambda_0\sup_{s\le t}|M_s|/F(t)\big)&\le C,\\
  \mathbb E\exp\big(\lambda(W_s(p;y)-js)/F(t)\big)&\le 1+C\lambda^2,
              \quad 0\le\lambda\le\lambda_0/2,\quad s\le t .
 \end{aligned}
 \tag{3.7}
$$
La primera cota es uniforme en $A$. Se puede sustituir $F(t)$ por cualquier número determinista mayor.

**Demostración.** Para $n=n_s$, escribamos $B_n=\max_i(A_i+f_{i-n})$ e $Y=\max_i(A_i+h_i(s))$ desde $f$ en la losa. Por traslación, $\mathbb E_f B_n=V(A)+pn$. Elijamos un ganador $i$ de $B_n$ antes de mirar la losa. Siempre $Y\ge B_0$ y si hay acceso de $i-n$ a $i$ también $Y\ge B_n+H_{0,s}(i-n,i)$. La probabilidad condicional de acceso dada la entrada es la misma $\alpha_s$ en todo sitio. Así
$$
            \alpha_s\mathbb E_f(B_n-B_0)^+\le\mathbb E(Y-B_0)=js .
 \tag{3.8}
$$
Dada la losa, $M_s=\mathbb E_f(Y-B_n)-(js-pn)$. Al tomar parte negativa y promediar, en acceso se paga sólo el defecto de la conexión desde el sitio elegido y en el fallo usamos (3.8). Se tiene
$$
        \mathbb E M_s^-\le\mathbb E D_p(s,n)
                +(1-\alpha_s)\big((js-pn)^++js/\alpha_s\big).
$$
El segundo término es $O((1+s)e^{-c s})$ para $s$ grande por el margen y los alcances. Para $s$ acotado basta $M_s\ge-js$. Luego $\mathbb E|M_s|=2\mathbb E M_s^-\le C F(t)$. Así se evita evaluar un gradiente típico en un sitio seleccionado por el propio perfil.

Después de cualquier parada acotada por $t$, la misma cota rige condicionalmente para el incremento restante, pues la oferta actual y la duración que falta ya son conocidas. La probabilidad de otra excursión de módulo $\ge 2C F(t)$ desde la parada es $\le1/2$ por la desigualdad maximal, obtenida condicionando el módulo final en el primer cruce. El exceso en el cruce es $\le j$. Iterar da la primera estimación de (3.7) reduciendo $\lambda_0$ si hace falta. Para la segunda, por (3.6) basta desarrollar hasta primer orden la exponencial de $\lambda M_s/F(t)$, de término lineal centrado y resto acotado en media por $C\lambda^2$ según la primera estimación.
