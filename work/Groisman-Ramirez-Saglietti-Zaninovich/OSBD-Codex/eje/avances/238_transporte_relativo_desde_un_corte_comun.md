# Transporte en presencia de masa desde un único corte anterior

**14 de diciembre de 2026.** Las altas probabilidades bajo la ley ordinaria de [218] no bastan cuando la discrepancia que se quiere observar es extremadamente rara. Comparamos todos los destinos con un mismo corte anterior. Esto también permite tiempos negativos y ambas lecturas laterales.

## 1. Resultado

Se usan las pendientes $r+\delta,r$ y los parámetros $N,\ell,\nu$ de [219], con $N,\ell\to\infty$, $N\le\ell^\nu$. Escribimos $h^+,h^-$ en ese orden y
$$
 Z_i(u)=h_i^-(u)-h_i^+(u),\qquad c=1/\ell,\qquad
 M=\sqrt\ell,\quad \rho=r+\delta/2,\quad w=v(r)+c\delta/2,\qquad
 Y_i^\pm(u)=h_i^\pm(u)-h_0^\pm(0)+\rho i-wu .
$$
Se conserva el ancla de cada altura en todas las comparaciones de niveles de $Z$. Para $1\le n\le N$ entero, $B\ge2$ fijo, ponemos
$$
      z=\sqrt{n/N},\qquad
      \mathcal B=\{(i,u):i\in\mathbb Z,\ |i|\le B n,\
                                      |u|\le B\ell n\}.
$$
Consideremos $V=\{Z_y(t)>Z_x(s)\}$ con dos puntos deterministas de $\mathcal B$. En particular se admite la presencia de masa entre dos sitios o la de pagos en un intervalo. Sea $0<\epsilon<1/6$ y $a=n^{2/3+\epsilon/4}$.

Para cada $p\ge1$ hay una constante $C$ según $\epsilon,p,B,\nu$ tal que, salvo fallo de probabilidad **en intersección con $V$** a lo sumo $C z n^{-p}$, simultáneamente para $(i,u),(j,v)\in\mathcal B$,
$$
 \begin{array}{ll}
 i-cu+a\le j-cv &\Longrightarrow\quad Z_i(u)\le Z_j(v),\\
 |i-cu-j+cv|\le 3a &\Longrightarrow\quad
       \max_\pm|Y_i^\pm(u)-Y_j^\pm(v)|\le C M n^{1/3+\epsilon}.
 \end{array}                                                       \tag{1}
$$
Ambas lecturas en tiempos de marca están incluidas. Más aún, si $L_n$ es el supremo de la segunda diferencia en (1) sobre los pares ahí definidos, para cada $b\ge1$ fijo
$$
        \mathbb E[\mathbf1_V L_n^b]\le C_b z (M n^{1/3+\epsilon})^b .
                                                                    \tag{2}
$$
Se incluye el costo de mover las posiciones en el margen $3a$. Los resultados sirven también para $n\le A N$ con $A\ge1$ fijo, ajustando constantes.

## 2. Aislar el pasado

Podemos suponer $B$ entero redondeando hacia arriba. Denotamos por $u_0=-B\ell n$ el menor tiempo y tomamos
$$
      K=40 B n,\quad T=\ell K,\quad W=2K^{2/3},\quad
                t_* =u_0-T,\qquad D=n^{\epsilon/8}.
$$
En la malla de tiempos $\ell m$ con $|m|\le B n$ consideramos todos los destinos de la caja para ambas pendientes. Pedimos el evento $G$ de que los orígenes en $t_*$ estén a distancia $\le DW$ del centro propio $i-c_\pm(\ell m-t_*)$, donde $c_-=c$ y $c_+$ es una dirección de $r+\delta$. Incluimos en $G$ los dos puntos de $V$ con ambas pendientes. Para todo $p$ fijo
$$
              \Pr(V\cap G^c)\le C_p z n^{-p}.                    \tag{3}
$$
Para $n\le N$ usamos [226, (2)] con $m_0=1$, tras trasladar el inicio a $u_0$, y [228, §2] agregando un destino por vez. El intervalo de tiempos de la caja es de longitud $\le T/10$ y $D W\le K/8$ para $n$ grande. El parámetro $L$ de [226] es $O_B(n)$, pues $|c_+/c-1|\le C N^{-1/2}$ por [218, (3)] en escala $N$ (se puede tomar la parte entera). Sumamos $O_B(n^2)$ pruebas después de aumentar el orden en $D$. Usamos $A_0\le C_\nu$ por [227]. Para $N<n\le A N$ basta [217, (1)] por destino, porque $z\ge1$.

En $G$ se pueden centrar todas las lecturas en $i-c(u-t_*)$ al precio de aumentar el radio a $2DW$ para $n$ grande. El desplazamiento adicional es $O_{A,B}(\sqrt n)$. En $V\cap G$, [226, (3)] implica el evento $U$ de que hay masa en un intervalo determinista de longitud $O_B(n)$ en $t_*$ cubriendo los dos radios de los testigos. Se tiene $\Pr(U)\le C z$ por [227]. Para $n>N$ basta uno. El evento $U$ es independiente de los relojes posteriores a $t_*$. No condicionamos en $G$.

## 3. Comparación en la malla

En $G$, para cualesquiera dos puntos de la malla con $i-cu+a/2\le j-cv$, todos los orígenes del primero están estrictamente a la izquierda de todos los del segundo, pues $4DW=o(a)$. Aplicamos [218, (6)] con el corte $t_*$ y el crecimiento de $Z$ en ese corte. Resulta $Z_i(u)\le Z_j(v)$. Para tiempos intermedios se usa que $Z$ decrece débilmente en tiempo. Redondeamos $u$ hacia abajo y $v$ hacia arriba en la malla, modificando cada coordenada trasladada en a lo sumo uno. Esto prueba la primera afirmación de (1) para $n$ grande. Casi seguramente no hay marcas en los tiempos de malla.

Para las alturas, en cada destino de malla $(i,u)$ y desde cada columna entera $k$ tal que
$$
             |i-k-c(u-t_*)|\le 6a
$$
pedimos acceso de semilla y
$$
      |H_{t_*,u}(k,i)-(u-t_*)v(r)+r(i-k)|
                                    \le C M n^{1/3+\epsilon}.     \tag{4}
$$
Se trata de una lista determinista de tamaño $O_B(n^3)$ en los relojes posteriores a $t_*$. Su falla tiene probabilidad $\le C_p n^{-p}$ para todo $p$. En efecto la duración corresponde a $K'=c(u-t_*)\asymp_B n$ y $i-k\in[K'/2,2K']$ para $n$ grande. La falta de acceso cuesta $C e^{-c_1\ell n}$ por el tiempo gamma del avance inmediato. Por [217, (3)] y [208, (6)] el módulo centrado con $H^+$ tiene norma de cualquier orden fijo $h$ a lo sumo
$$
               C_h M ((K')^{1/3}+a^2/K')
                           \le C'_h M n^{1/3+\epsilon/2}.
$$
Se usa un grado polinómico fijo ampliado para el error aditivo en [208, (6)], como en [228, (4)]. Aumentando $h$ se concluye por Markov y unión. Por §2 en intersección con $V$ se paga por este fallo a lo sumo $C_p z n^{-p}$, incluyendo (3). Cambiar en (4) $v(r),r$ por $w,\rho$ agrega a lo sumo $3\delta a\le C_A M n^{1/6+\epsilon/4}$.

Para dos destinos en la malla con $|i-cu-j+cv|\le4a$, todo origen en $t_*$ de un ganador hacia uno de ellos satisface la condición de (4) hacia ambos por $2DW=o(a)$. En la fórmula de máximo para una misma pendiente tomamos un origen ganador para el primero y lo usamos como competidor para el segundo. Restando los dos valores centrados con ese origen común se acota superiormente la diferencia de las alturas centradas por $C M n^{1/3+\epsilon}$. Para la cota inferior se intercambian los papeles. Las alturas de entrada se cancelan exactamente. No intervienen incrementos del perfil del pasado condicionados por $U$.

## 4. Tiempos intermedios

En cada intervalo de malla $[u,u+\ell]$ y columna $i$ sea
$$
 P_{i,u}=\sup_{0\le d\le\ell}
        |\#\{\text{marcas en }i\text{ en }(u,u+d]\}-d|.
$$
Por la desigualdad maximal del Poisson compensado, $\|P_{i,u}\|_h\le C_h M$ para todo $h\ge1$ y $\ell\ge1$ (se puede tomar primero un orden par mayor). Se pide $P_{i,u}\le M n^{1/3}$ simultáneamente, con fallo de cualquier potencia de $n$ por unión. Se multiplica por $\Pr(U)$ al imponer $V\cap G$ como en §3.

La evolución de cada altura durante el intervalo suma ese conteo y un exceso no decreciente, inicialmente cero. El exceso final está acotado por el módulo del incremento centrado entre los extremos más $\ell|w-1|+P_{i,u}$. Los extremos a la misma columna están en el margen de §3. Además $\ell|w-1|\le C M$ por [208, (4)] y el valor de $\delta$. Por tanto la oscilación centrada hasta cualquier instante del intervalo está acotada por $C M n^{1/3+\epsilon}$ con las mismas excepciones. Así se pasa de $4a$ en la malla a $3a$ en todos los tiempos, incluyendo límites por izquierda. No se suma sobre $\ell$ pruebas por sitio.

## 5. Momentos y dependencias

Para $h\ge1$ en cada sitio e intervalo de malla se tiene incluso
$$
          \mathbb E[\mathbf1_V P_{i,u}^h]\le C_h z M^h .           \tag{5}
$$
Por [226, (2)] en su tercera línea con parámetros de §2 y potencia uno, para un suceso de esos relojes de probabilidad $b$ se tiene costo en $V$ a lo sumo $C z(\sqrt b+N^{-1})$. A la vez es a lo sumo $b$. El mínimo es $\le C' z\sqrt b$ por $\min(b,zN^{-1})\le\sqrt{b z N^{-1}}$ y $N^{-1}\le z$. Al integrar la cola de $P_{i,u}$ con momentos de orden mayor que $2h$ resulta (5). Para $n$ acotado en ese argumento se puede fijar $D=1$ y aumentar $K$ a $C_B n$ con constante grande para tener $DW\le K/8$. Para $n>N$ se usa directamente el momento ordinario.

Para los valores de malla, [228, (1)] trasladado a $u_0$ da
$$
      \mathbb E[\mathbf1_V|Y_i^\pm(u)|^h]\le C_h z(M\sqrt n)^h .
$$
Se resta en ambas lecturas la altura en $(0,u_0)$. Las correcciones de pendiente y velocidad en cada una cuestan $O_B(\delta n)=O_{A,B}(M\sqrt n)$, por [218, (3)] y las definiciones. Si $N<n\le A N$, se puede usar [228] con tamaño $\lfloor N\rfloor$ y caja ampliada por factor constante. La misma alternativa sirve en (5) por el argumento ordinario ya dado.

Sumando esas cotas y (5) en la malla y usando el exceso de §4 obtenemos
$$
          \mathbb E[\mathbf1_V L_n^h]
                         \le C_h n^2 z (M\sqrt n)^h .
$$
En el fallo de (1) usamos esta cota con $h=2b$ y Cauchy–Schwarz, tomando $p>2+b/3$. Fuera del fallo usamos (1) y $\Pr(V)\le C z$ por [228, §2]. Resulta (2), también para $n$ acotado, donde se ajustan las constantes.

El problema de [tomo IX, cap. 198 §§1–3](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7, [revisión §§6 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, se trata aquí sin la estimación interior para el techo con origen libre ni una unión sobre tiempos físicos enteros. Ambas darían costos sin control al variar $\ell$. La localización desde un solo corte es [226] con el agregado de destinos de [228]. El argumento del exceso es el de [218, (5)]. La prueba no utiliza [237] ni el coeficiente de presencia que se busca transferir al tiempo.
