# Retorno de cuatro letras por tablas

**13 de diciembre de 2026.** Refinamos la estimación de la primera contribución en [149, (2)]. Los cálculos enteros se pueden reproducir con `python3 -B avances/verificar_pareja.py` desde el directorio de esta línea.

## 1. Una serie positiva

Tomamos los saltos de la palabra libre de cuatro letras de tasas uno en [146, §1], desde el estado cero. Las letras equiprobables son, en orden, $Q,N_1,N_2,P$. La muerte es el primer paso con $P-T_2<0$. Para $G_4$ de [149, §3], probabilidad de muerte por una letra $Q$, se tiene
$$
  G_4=\frac14\sum_{m\ge r\ge z\ge0}
     \frac{(r-z+1)\,f^{(m,m,r,z)}}{4^{2m+r+z}},\qquad
      f^\rho=|\rho|!\frac{\prod_{i<j}(y_i-y_j)}{\prod_{i=1}^4 y_i!},
                  \qquad y_i=\rho_i+4-i .                         \tag{1}
$$
En efecto, por la actualización de [146, §1] sólo se muere por $Q$ desde el estado $(0,0,0)$. Antes de esa letra final la palabra tiene libre igual a la cuenta de $P$ por [146, §2], y las cuentas de $P,Q$ coinciden. Recíprocamente si esas cuentas son $m$ y el libre vale $m$, hay supervivencia en todo el prefijo. Al final $Q\le T_1\le T_2\le P=Q$ y el estado es cero.

En la correspondencia de [69, §2], la forma tiene $m$ columnas, cada una con una letra $Q$ en el primer lugar y $P$ en el último. Las columnas son estrictas y cada letra extrema aparece $m$ veces. Por tanto la forma es $(m,m,r,z)$ con $0\le z\le r\le m$. Al quitar las dos letras extremas de cada columna queda una tabla semiestándar de forma $(r,z)$ en $N_1,N_2$. Hay $r-z+1$ posibilidades, según el número de letras $N_1$ entre las $r-z$ columnas de altura uno. La operación es reversible porque las alturas originales decrecen débilmente de izquierda a derecha. Al reponer $P$ en cada pie, sus apariciones en cada fila forman un segmento final. Por [69, (4)] hay $f^\rho$ tablas de registro posibles. Se multiplica la probabilidad de cada palabra por $1/4$ para la siguiente letra y se suman los tiempos disjuntos de muerte. Así se prueba (1).

## 2. Un encierro finito

Sea $n_k(e)$ la cantidad de palabras vivas de longitud $k$ con holguras $e=(a,b,c)$ al final, sin desplazamiento. Se inicia con un uno en $(0,0,0)$, todas las demás cuentas nulas. Por cada estado se añade la cuenta completa al sucesor de cada letra de [146, §1] con primera coordenada no negativa. El conteo con muerte previa por $Q$ se actualiza por
$$
                    d_0=0,\qquad d_{k+1}=4d_k+n_k(0,0,0).
$$
Se tiene, para cualquier $k$,
$$
               4^{-k}d_k\le G_4\le 4^{-k}\left(d_k+\sum_e n_k(e)\right).
$$
En efecto para morir después de $k$ pasos se requiere la supervivencia hasta $k$. No hay hipótesis de tasa de convergencia. La recurrencia entera, comprobando también los sumandos $n_k(0,0,0)$ con (1) para $0\le k<60$, da
$$
 \begin{split}
        d_{60}&=380046639885429356628282727276149252,\\
        \sum_e n_{60}(e)&=6532358949880308703638794600346620.
 \end{split}
$$
Así, con $p_1$ de [149, §2],
$$
 \begin{split}
     0.28591531&<G_4<0.29082972,\qquad
                    p_1=(4-G_4)^{-1}>0.269245,\\
     J_*^+&\le (2+\sqrt3-G_4)^{-1}<0.290595 .
 \end{split}                                                       \tag{2}
$$
Usamos [149, (5)–(6)] y $\sqrt3>1.732050$.

## 3. Una contribución positiva

Damos también una cota en la otra dirección,
$$
                           J_*^+\ge 5/1024 .                        \tag{3}
$$
Para un nivel entero $l\ge0$ escribimos $\mathcal M_l=H_1[l]\mathbb R_{1,l}$ en un solo semieje crítico. Trabajamos por saltos. Los tiempos no modifican el orden de las palabras y hay infinitos saltos casi seguramente en la ley transformada. Por [146, (2)] o la descripción de un paso, al restringir a un prefijo de $k$ letras su masa es $4^{-k}H_1(\mathbf d+l\mathbf 1)$ si sobrevivió con el desplazamiento $l$, donde
$$
               \mathbf d=(P-T_2,P-T_1,P-Q),
               \qquad \mathbf 1=(1,1,1).
$$
Tras un prefijo fijo de longitud $k$ legal a nivel $l$, la masa de requerir además $\mathbf d_1\ge r$ desde entonces para siempre es al menos
$$
                4^{-k}H_1(\mathbf d-r\mathbf 1)
                                 \qquad (r\ge-l).                   \tag{4}
$$
La función se pone cero en estados con primera coordenada negativa. Se exige la condición hasta cualquier número finito de letras posteriores y se minora el valor terminal por la función trasladada. El resultado es el lado derecho por armonicidad y la conmutación de las actualizaciones con las traslaciones comunes. Se toma límite decreciente bajo la medida finita. Esta comparación sólo necesita la legalidad con desplazamiento antes del tiempo elegido.

Pedimos en el pasado el prefijo $P,P,P,N_1,N_2$, con $N_1=j,N_2=i$, y desde entonces $P-T_2\ge1$. Al final del prefijo el estado sin desplazar es $(1,2,3)$, el orden exterior se cumple y la ganancia máxima unilateral es $-1$, alcanzada usando ambas letras interiores. El requisito posterior impide que sea superada por [147, (3)]. Su masa con $\mathcal M_b$ es al menos $4^{-5}H_1(0,1,2)=5/1024$. En el futuro pedimos desde el origen $P-T_2\ge0$, con masa al menos uno para $\mathcal M_{b+1}$ por (4). Ahí la ganancia unilateral es a lo sumo $-1$ por la caída en cero. También se cumple el orden exterior. Las palabras que usan marcas interiores en ambos semiejes no mejoran el valor por la partición de [147, §2]. Así para $b\ge1$ se tiene $G=0$, $z=-1$ y $x,y\le-1$ antes del piso, con lo que $F_b(\infty)=1$. Multiplicando las masas y pasando al límite de [147, (1)] se obtiene (3).
