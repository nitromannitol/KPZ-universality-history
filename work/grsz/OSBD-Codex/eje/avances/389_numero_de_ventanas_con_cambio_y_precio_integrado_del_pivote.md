# Número de ventanas con cambio y precio integrado del pivote

**15 de diciembre de 2026. Objetivo A.** En las restas de [380, §2] por etapas, el hueco y el número de filas retiradas son comparables. Cada par de celdas ensayado para detectar una omisión sólo puede justificar un cambio en un tramo corto de la malla. Estimamos la primera media de la suma simple antes de aplicar el precio del residuo.

## 1. Enunciado

Usamos [367, §1] para la raíz determinista de $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$. Tomamos $A=A^+$, $A^-,J$, $f$ y $m$ con las condiciones de distancias y tamaños de [374, §1], y $R$ últimas filas $I$ de $A$ retiradas al pasar a $A^-$. Imponemos los siguientes márgenes en lugar de los exponentes de esa nota,
$$
 \ell^{4/5}\le H\le\ell^{7/5},\qquad
 \ell^{3/5}\le m\le\min(R,H/4),\qquad R\le\min(\ell,H),
             \qquad f-\max A\le C_0R .
$$
Todas las elecciones de filas y de mallas son deterministas. La frontera $f$ deja al menos $m$ filas libres a cada lado entre $A$ y $J$. Se conservan las convenciones de [117] y las de [368, §1] sobre los pasos $d,e$, topes y precios, con cargos iguales para $A^+$ y $A^-$ como en [379, §2]. Para $H>\ell$ se usa $b_0$ de [379, §1], que aquí es $\asymp\ell^\xi$. Escribimos
$$
 \begin{gathered}
 q_H=H/\ell,\quad Q_H=\min(1,q_H),\quad
 s_h=\sqrt\ell h^{1/3},\quad w_h=s_h^2,\quad
 \theta=b_0/b,\quad T_d=b s_H/d^2,\\
              P_R^*=\min(1,q_H(R/H)^{2/3}).
 \end{gathered}
$$
Para cada $\epsilon>0$ y entero fijo $n\ge2$ se cumple
$$
 \boxed{\begin{aligned}
 &|\mathbb E\{\delta(A^+,J)-\delta(A^-,J)\}|\\
 &\quad\le C_{\epsilon,n}\ell^\epsilon
     \bigg[q_H\theta T_d(d/s_m)(P_R^* H^{-2/3}+1/s_H)\\
 &\qquad\quad+q_H T_d^2(Q_H H^{-2/3}+1/s_H)\\
 &\qquad\quad+\theta\frac{b^2Q_H^2}{s_m}
          \{(d/s_m)^4+b/d+T_d^n\}+\mathcal W\bigg].
 \end{aligned}}                                                    \tag{1}
$$
Aquí $\mathcal W$ es el de [368, §1]. Todas las constantes admiten dependencia de los márgenes fijos. El exponente de $R/H$ en el primer sumando sube de $1/3$ a $2/3$.

## 2. Contar las ventanas

En las particiones de [156, §2] con $p_0=\max J-f+m$ como en [368, §2], usamos todos los nodos seleccionados en alguna de ellas. Aparte, dividimos el eje temporal en intervalos semiabiertos de ancho $w_R$ con un origen determinista. Sea $N_R$ el número de estos intervalos que contienen algún nodo seleccionado $x_j$ con $C^-(x_j)>C^+(x_j)$ en la notación de [367, §1]. Se puede contar también la inviabilidad como cambio. Para cada $\alpha>0$,
$$
                \mathbb E N_R\le C_\alpha\ell^\alpha
                                     q_H(R/H)^{1/3}.                \tag{2}
$$
Esto será útil incluso si el lado derecho es grande.

Sea $l=\max A^-$. Salvo fallo de potencia arbitraria, para todo nodo del corredor, el óptimo que visita $A^-$ tiene frente al libre del prefijo a ese nodo déficit $\le\ell^{9/20}$ por [138, (1)], pues $q_H\le\ell^{2/5}$ y $v_2=O(\ell^{-1})$. Usamos un óptimo con el sufijo desde el corte tras $l$ libre y canónico de últimos cruces. Por [08, (2)] tenemos [367, (4)] para toda subfranja de $h$ filas entre $\ell^{1/30}$ y $10H$ en ese prefijo. A saber, si $v$ es su duración,
$$
                         |v-h\lambda|\le K w_h                       \tag{3}
$$
con $K$ polilogarítmico. En efecto $\ell^{9/20}=o(s_h)$ y el cambio de pendiente de la cara cuesta a lo sumo $K w_h(h/M)^{1/3}$. En particular el tramo $I$ tiene pendiente comparable y vale [367, (2)] por la imposición local de todas las visitas. Al completar el prefijo en la raíz reducida de $M-p_0$ filas, para cada nodo seleccionado el déficit es $\le K s_H$ por [367, §2], ya que $p_0\asymp H$ y las condiciones de [152, §2] se mantienen.

Un cambio exige una omisión en alguna $i\in I$ de la cadena elegida. Para $i-l>\ell^{1/20}$ usamos $r=\lfloor\min(i-l,f-i)/20\rfloor$ y la primera prueba de [367, §3] en una banda de $9r$ filas centrada en $i$. Para $i-l\le\ell^{1/20}$ tomamos $r=\lfloor R/40\rfloor$ y la segunda prueba, pues la banda puede cortar $A^-$. En este caso podemos usar **déficit local** $\le\ell^{1/10}$ en esa prueba. En efecto (3) garantiza pendiente comparable en la banda. Imponer todas las visitas en ella entre sus extremos propios cuesta a lo sumo $\ell^{1/10}$ por [138, (1)] y $9r\le\ell$. El óptimo con $A^-$ tiene ahí pérdida a lo sumo ésa, pues la sustitución local con todas las visitas respeta el resto de las exigencias. Para obtener este déficit local, la cota del prefijo entero sólo se utilizó en (3).

Remuestreamos una banda por vez en la raíz reducida. Para cada $i$ construimos la lista de pares de [367, §3] en la caja nueva, con celdas de ancho $\le w_r$ en la entrada y en la salida. Recordemos que por (3) y [113, §1] se pueden reoptimizar las filas remuestreadas para esos cortes a costo $\le K s_r$ y que el libre total aumenta a lo sumo $K s_r$ por la comparación inversa con un óptimo nuevo. En particular todos los cortes de entrada buscados se encuentran a déficit $\le K' s_H$ en la caja nueva. Con $0<\zeta$ fijo pequeño, [119, (3)] para $w_H\ell^\zeta$ y la subdivisión de [367, §3] permiten recortar la lista a $C K\ell^{2\zeta}(H/r)^{2/3}$ pares. La caja nueva y la lista son independientes de la banda original. La probabilidad del ensayo en esta última por par de la lista es a lo sumo $K/\ell$ por [08, (6)] en el primer caso y $C_\zeta\ell^{-1+\zeta}(1+\ell^{1/10})^4$ por [341, (2)] en el segundo.

Sea $a$ el centro de la celda de entrada en un par y sea $h$ el número de filas desde la correspondiente frontera hasta $f$. Entonces $h\ge\ell^{1/30}$ y $h\le C'R$ por la distancia a $f$ en §1. Si un nodo seleccionado tuvo una omisión testigo de ese par, (3) aplicada desde esa entrada hasta el nodo exige
$$
                       |x_j-a-h\lambda|\le C''K w_R .
$$
Para $h>10H$ por alguna elección de la constante de distancias en §1 se usa la misma prueba de (3) hasta $C'H$. Por tanto un par con ensayo positivo da cuenta de a lo sumo $C K$ intervalos temporales. El conteo de ensayos positivos fuera de las excepciones se mayoriza por el conteo sin imponer esas regularidades, conservando la independencia. Todas las excepciones se pagan con potencia arbitraria, pues las listas y el total de nodos son polinómicos.

Sumamos en $i$ usando [367, §4]. El primer caso da a lo sumo $C_\alpha\ell^{-1+\alpha} H^{2/3}R^{1/3}$ por las dos sumas a potencia $-2/3$, con $3\zeta<\alpha$ y absorbiendo $K$. El segundo cuesta esa misma cota con un factor $C\ell^{1/20+4/10}/R=O(\ell^{-3/20})$. Se obtiene (2).

## 3. Amplitud media de la suma simple

Consideremos $U$ de [368, §3] con una de las selecciones y sus filtros, y sea
$$
                        F=\theta T_d d/s_m.
$$
En la regularidad simultánea, para cualquier $\alpha>0$ tenemos el tope de [368, (2)] y otro al subdividir en los intervalos de §2,
$$
 \begin{aligned}
         |U|&\le C_\alpha\ell^\alpha(F+T_d^2),\\
         |U|&\le C_\alpha\ell^\alpha N_R
                 \big\{F(R/H)^{1/3}+T_d^2(R/H)^{2/3}\big\}.
 \end{aligned}                                                     \tag{4}
$$
En efecto un intervalo sin cambio contribuye cero por la igualdad de los cargos. Uno con cambio intersecta a lo sumo dos celdas de ancho $w_H$ en la partición seleccionada, con $O_n(1)$ segmentos de índices consecutivos tras las demás restricciones de [156, §2]. Cada segmento tiene longitud $\le 2+w_R/d^2$. Para [346, (6)] en [368, §3] usamos ahora $R$ en lugar de $H$, que en [338, §1] sólo parametriza la extensión de la suma, con $R\ge m$. La función $[g^+-g^-]_{b_0}$ conserva la constancia y la invariancia exigidas con el tope $B$ en todo el corredor por [124, §5]. En los nodos la diferencia ya está acotada por $b_0$ por §2 y la proyección. El costo del término lineal es $b_0s_R/(d s_m)$. Los errores cuadráticos, incluidos los de [338, (3)] con los dos signos, cuestan a lo sumo $K b^2w_R/d^4$ por $w_R/d^2\ge1$. Esto prueba la segunda línea de (4). La primera usa la lista de celdas seleccionadas de [156, §2] y la misma prueba a escala $H$.

Como $q_H R/H=R/\ell\le Q_H$, por (2) y la segunda línea de (4) se obtiene
$$
      \mathbb E|U|\le C_\alpha\ell^\alpha
                       (F P_R^*+T_d^2 Q_H).                         \tag{5}
$$
Se eligen pérdidas menores previamente. Cuando $q_H(R/H)^{2/3}\ge1$ se usa la primera línea de (4), pues entonces $Q_H=1$. Los momentos polinómicos cubren el costo de las excepciones.

## 4. Integración en el nivel

Denotemos por $X_J$ la expresión entre llaves en [348, (1)]. Si $Y$ es acotado y tiene la información allí indicada, esa fórmula aplicada a $\operatorname{sgn}(Y){\bf1}_{|Y|>u}$ e integrada en $u$ da, para $|J|\asymp H$,
$$
        |\mathbb E Y X_J|\le C_\epsilon\ell^\epsilon q_H
             \big(H^{-2/3}\mathbb E|Y|+s_H^{-1}\|Y\|_\infty\big).
                                                                    \tag{6}
$$
La constante de [348, (1)] es uniforme en el test. Usamos $U$ recortado al primer tope de (4), que sólo lee hasta $f$ y desde $\max J+m+1$, y aplicamos (5). El recorte se retira a costo de potencia arbitraria en la media. El conteo $N_R$ y las regularidades no se insertan dentro del test. Esto da las primeras dos líneas de costos en (1) para la suma simple.

El resto del argumento sigue [368, §4] para $H\le\ell$ y [379, §§3–4] para $H>\ell$. En el primer caso se cumplen las condiciones de [374, §1]. En el segundo, con $R$ eventualmente menor que $\ell^{18/25}$, la coincidencia de cargos sigue permitida por $R\le\ell$. El control del desplazamiento en todo el corredor de [379, (2)] se verificó en §2 por (3) para todos los extremos, incluso fuera de los nodos, ya que [138, (1)] y [08, (2)] son simultáneas. También se reemplazó la estimación de soporte en [379, §4]. En [379, §3] basta $H\le\ell^{7/5}$, $m^3/H\ge\ell^{2/5}$ y los márgenes de los pasos de §1. Así se mantienen el factor $\theta$ de malla, el precio de los órdenes desde dos y la duración en ambas mallas. Resulta (1). $\square$
