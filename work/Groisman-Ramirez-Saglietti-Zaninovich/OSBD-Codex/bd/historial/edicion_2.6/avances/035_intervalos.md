# 035 · Intervalos elegidos por el camino y colas exponenciales

14 de diciembre de 2026, versión 1. BD bilateral lateral de tasa uno sobre $\mathbb Z$. Ley ordinaria de los relojes, con marcas usadas en orden temporal estricto, permanencias de premio uno y saltos de premio cero a la columna donde suena la marca. Usamos 001 v2 §§1–2, 002 v2 §1, 025 v2, 030 v1 §§1–3 y 032 v1 §1. La prueba permite volver a cualquier columna cuantas veces lo permita el reloj original.

## 1. Control en una familia de escalas

Sean $K,K'$ como en 031 v1, con (168) en $K'$, $r\in K$ y $c\in\partial v(r)$. Fijemos $T$ grande, $L=\log(2+T)$, $\alpha>0$, $C_0\ge1$, $\kappa=1/(2+\alpha)$ y
$$
    1/T\le h\le C_0 (L^3/T)^\kappa,\qquad
    B=L^3/h,\qquad R=B/h.
$$
Pedimos un control de la masa de $\mu=v''$ sólo a partir de ese radio,
$$
        \mu([r-u,r+u])\le C_0\frac{L^3}{T h^2}(u/h)^\alpha
                         \qquad(u\ge h).
 \tag{202}
$$
Esto cubre (188) con $\alpha=1$. Si se cumple (176), tomando $h=(L^3/T)^\kappa$ basta aumentar $C_0$ según los parámetros de (176). En efecto las secantes hasta radio $2u$ acotan por $C u^\alpha$ la masa para $2u$ dentro del radio admitido, y en el resto se usa la masa total. Las constantes de esta nota dependen de los compactos, (168), $\alpha$ y $C_0$.

Una trayectoria $\pi$ puede tener cualquier duración $\tau$ en $[0,T]$, desplazamiento entero $\Delta i$ y premio $H(\pi)$. Incluimos ambos lados de las marcas usadas en los recorridos y en los máximos, y permitimos cobrar o no una marca en el extremo temporal. Al concatenar las listas se asigna cada marca a lo sumo a un tramo. Escribimos
$$
 Z_w(\pi)=H(\pi)+w\Delta i-\tau v(w),\qquad
           \xi(s)=i(s)-cs .
$$
Sea $D_b(\pi)=\sup_{s\text{ en }\pi}|\xi(s)-b|$ para $b$ real. Para constantes $\theta,\theta'>0$ y $C<\infty$ uniformes, afirmamos
$$
 \mathbb E\exp\left(\frac{\theta}{B}
       \sup_{\pi:\ |\xi(\mathrm{fin})-b|\le R}
             \{Z_r(\pi)+\theta' h D_b(\pi)\}\right)\le C .
 \tag{203}
$$
Los dos tiempos son libres y el inicio espacial es libre. También se puede imponer $|\xi(\mathrm{inicio})-b|\le R$ dejando libre el final.

## 2. Un intervalo fijo en la partición temporal

Consideremos las duraciones $t=2^{-j}T\ge1$ y las escalas
$$
      h_t=h(T/t)^\kappa,\quad B_t=B(t/T)^\kappa,\quad
      R_t=R(t/T)^{2\kappa}.
$$
Así $B_t=L^3/h_t$ y $R_t=B_t/h_t$. Son mayores que uno para $T$ grande, en el caso de $B_t,R_t$, pues $h_t\le C_0(L^3/t)^\kappa$ y $2\kappa<1$. Todas las longitudes espaciales $R_t$ están acotadas por $T^2 L^3$. Sea $w\in\{r,r-h/4,r+h/4\}$. Para cualquier losa de duración $t$ a tiempos fijos y una celda terminal $|\xi(\mathrm{fin})-b'|\le R_t$, se cumple
$$
       \left\|\sup_{\pi} Z_w(\pi)^+\right\|_p\le C_p B_t ,
                 \qquad p\ge1 ,
 \tag{204}
$$
donde las rutas duran toda la losa y el origen es libre.

Primero supongamos $4/t\le h_t\le h_0$, con $h_0$ suficientemente pequeño según el margen de los compactos. En (182) a radio $h_t$ centrado en $r$, la escala de altura está acotada por $C B_t$, ya que por (202)
$$
     t h_t \mu([r-h_t,r+h_t])
        \le C_0 B (t/T)^{1-\kappa(1+\alpha)}
        = C_0 B_t .
$$
Luego $U_z(t;c)\le C B_t$ para $|z-r|\le h_t/2$. También para $z=w\pm h_t/4$ se tiene
$$
     t|v(z)-v(w)-c(z-w)|\le C B_t
$$
por el mismo control de las secantes.

Para una ruta que permanezca en $|\xi-b'|\le4R_t$ se aplica (170) con uno de los extremos temporales fijo, usando $\sqrt{R_t}\,\ell(R_t)^{3/2}\le C B_t$. Si $sR_t\le D_{b'}(\pi)\le2sR_t$ con $s=4,8,16,\ldots$, cortemos la ruta en el máximo apartamiento. En el sufijo se cambia a $z=w\pm h_t/4$ con el signo del cambio de $\xi$ en ese sufijo. Este cambio tiene módulo al menos $(s-1)R_t$. Resulta
$$
       Z_w(\pi)\le P_1+P_2-(s-1)B_t/4+C B_t .
$$
Aquí $P_1$ es el máximo positivo de los prefijos con inicio temporal fijo a precio $w$ y $P_2$ el de los sufijos con final temporal fijo a los dos precios $z$, en la franja de radio $2sR_t$. Por (170) tienen todas sus normas $q$ acotadas por $C_q s^{3/4} B_t$, como en (172). Para $s$ grande, la norma $p$ de la parte positiva de la derecha es $\le C_p s^{-1}B_t$. Basta usar $\mathbb E[X^p\mathbf1_{X>b}]\le b^{p-q}\mathbb E X^q$ para $X=P_1+P_2$, $b$ un múltiplo pequeño de $sB_t$ y $q\ge8p$. La suma diádica prueba (204).

Si $h_t<4/t$ entonces $B_t>t L^3/4$. Si $h_t>h_0$, de $h_t\le C_0(L^3/t)^\kappa$ resulta $t\le C L^3$ y $B_t\ge C_0^{-1}t^\kappa L^{3(1-\kappa)}\ge c_1(t+L)$. En ambos casos basta la cota $C_p(t+L)$ para el premio positivo. En efecto hay un número polinómico en $T$ de posibles sitios terminales. Por 001 §1 la probabilidad de que la máxima longitud de lista hasta uno de ellos supere $l$ es $\le C T^C 3^l t^l/l!$. El premio y el desplazamiento en módulo están acotados por la longitud. La misma cota se aplica si se permiten rutas más cortas en esa losa con terminal en una franja de anchura polinómica, pues se puede esperar hasta el final y se puede empezar antes sin añadir marcas.

## 3. Dos tiempos libres en una franja fija

Para $A\ge4$ y cualquier centro $b'$, sea $P(b',w)$ el supremo de $Z_w^+$ sobre rutas de cualquier intervalo temporal en $[0,T]$ con $D_{b'}\le 3 A R$. Para cada $p$ suficientemente grande,
$$
                     \|P(b',w)\|_p\le C_p A^{1/p}B .
 \tag{205}
$$
En la partición binaria de $[0,T]$ paramos en las celdas de longitud $t_J\in[1,2)$. Todo intervalo es unión de a lo sumo dos celdas completas maximales de cada escala y a lo sumo dos trozos residuales en el último nivel. Para los intervalos completos de nivel $j$, se toman los máximos de (204) sobre $2^j$ losas y a lo sumo $C A\,2^{2j\kappa}$ celdas terminales por losa. La norma $p$ del máximo cuesta a lo sumo
$$
            C_p A^{1/p} B\,2^{j((1+2\kappa)/p-\kappa)}.
$$
Para las piezas residuales se usa en cada celda terminal a escala $t_J$ la cota por conteo de listas de §2, ampliando la celda por dos para cubrir la variación temporal del centro. Cuesta $C_p(1+L)\le C_p B_{t_J}$ antes de tomar los máximos. Esto da la misma estimación en el último nivel. Sumando con $p>(1+2\kappa)/\kappa$ se obtiene (205). Los cortes en tiempos de malla no tocan marcas casi seguramente. Ningún conjunto de relojes se vuelve a muestrear en esta suma.

## 4. Sucesiones ordenadas de cobros

Fijemos un $p$ admisible en (205), con $p>1$, y pongamos $K_A=C_* A^{1/p}$. Elijamos $C_*$ para que la probabilidad de $P(b',w)\ge K_A B$ sea a lo sumo $\delta=1/128$ uniformemente, y $K_A B\ge1+|w|$. Por (205) y Markov esto se logra con $C_*$ independiente de $A$.

Para una sucesión determinista de $k$ pares de centro y precio $(b'_j,w_j)$, la probabilidad de poder cobrar $k$ tramos en ese orden, en intervalos temporales sucesivos sin marcas compartidas, cada uno dentro de su franja y con $Z_{w_j}\ge K_A B$, es a lo sumo $\delta^k$. Para cada cobro se quitan las esperas inicial y final, lo que no disminuye el precio centrado pues $v(w)>0$. El tramo resultante empieza en la columna anterior a la primera marca, justo al usarla, y termina en su última marca. Tiene al menos una marca y conserva todos los sitios usados en su franja. Se puede elegir el primer tiempo en que se ha completado algún cobro del tipo exigido en la lista, usando sólo las marcas posteriores al anterior tiempo elegido. Es una parada, pues cada franja recorre un número finito de sitios en tiempo finito y para una sucesión finita de marcas se pueden comprobar todas las sublistas. Esta elección deja tiempo para los demás si había algún orden admisible. Dada la parada, el futuro usa relojes frescos por la propiedad de Markov de Poisson. El horizonte restante es menor o igual a $T$ y la traslación de los centros al nuevo origen de tiempo es conocida. La probabilidad condicional del cobro siguiente es a lo sumo $\delta$ por (205) en el horizonte completo. Inducción da la afirmación.

Por otro lado, cualquier tramo en una de esas franjas se puede dividir en $k_j$ cobros seguidos y un resto, con
$$
                         Z_{w_j}\le (2k_j+1)K_A B .
 \tag{206}
$$
Se corta desde el inicio del propio tramo al alcanzar $K_A B$ y se vuelve a empezar. Entre marcas el precio centrado decrece y cada salto hacia arriba es a lo sumo $1+|w_j|\le K_A B$. Los cobros no comparten marcas. Esta partición se hace sobre el camino dado y no necesita ser adaptada a la observación del ambiente. La estimación probabilística usa las paradas del párrafo anterior.

## 5. Salidas sucesivas de celdas

Sea $d=A R$. Desde el extremo exigido en (203) recorramos la ruta hacia atrás, comenzando con centro $b$. Se corta cada vez que la distancia de $\xi$ al centro vigente llega a $2d$ o lo supera en un salto. El nuevo centro se obtiene sumando $\pm2d$ al anterior en la dirección de la salida. El punto del corte queda a distancia a lo sumo uno de ese nuevo centro. Los saltos pertenecen al tramo que los acaba de atravesar, y se conserva en el nuevo tramo el sitio del corte por el lado que falta recorrer. Si se recorre hacia adelante desde el inicio exigido se hace lo mismo. Una ruta finita produce una cantidad finita de salidas, pues cada una consume variación de $\xi$ de al menos $d$, y la variación total está acotada por la cantidad de marcas usadas más $T$.

Si hay $m$ salidas, se tienen $m$ tramos con cambio de $\xi$ de módulo $\ge d$ y un resto, cada uno en la franja de radio $3d$ de su centro. En cada tramo de salida se toma $w_j=r\pm h/4$ según el signo del cambio de $\xi$ leído de pasado a futuro. El signo está determinado por la salida y el sentido de recorrido. En el resto se toma $r$. Para cada salida, por (202),
$$
       Z_r\le Z_{w_j}-hd/4+T|v(w_j)-v(r)-c(w_j-r)|
                    \le Z_{w_j}-A B/4+C B.
$$
Además $D_b\le(2m+3)d$. Tomemos $\theta'=1/64$. Por (206) y $k=\sum k_j$ resulta, para $A$ suficientemente grande y fijo,
$$
    Z_r(\pi)+\theta' h D_b(\pi)
          \le C_A B + 2 k K_A B - 2 m K_A B .
 \tag{207}
$$
Aquí se ha usado $K_A/A\to0$ y los términos por salida $-A/4+2\theta'A+C+K_A$ se hacen $\le-2K_A$.

A $m,k$ fijos hay a lo sumo $2^m$ sucesiones de centros y precios para el sentido elegido y $\binom{k+m}{m}$ formas de repartir los cobros en los $m+1$ tramos. Para cada elección, el orden cronológico de los $k$ cobros y sus pares de centro y precio están determinados, también al explorar desde el final. La estimación de §4 da probabilidad a lo sumo $\delta^k$. Si el miembro izquierdo de (207) supera $C_A B+2xK_A B$, se requiere $k\ge m+x$. Para $x\ge0$ la suma de probabilidades es a lo sumo
$$
       \sum_{m\ge0}\sum_{k\ge m+x} 4^m (2\delta)^k
                       \le C(2\delta)^x .
$$
Integrando con un exponente suficientemente pequeño se prueba (203), en las dos orientaciones. La exploración inversa se usó para clasificar las rutas, sin alterar la regla ni invertir el orden de cobro en la estimación de probabilidad.
