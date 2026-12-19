# Calibración y grupos separados hasta altura cúbica

**15 de diciembre de 2026. Objetivo A.** Extendemos las partes de [138] y [248] que no usan dos omisiones protegidas. Se emplea una sola raíz tan alta como la de [265]. Así se puede hacer el cambio a la pareja de referencia con dos filas consecutivas dentro de la propia raíz y no se necesita [135, (4)].

## 1. Precios de centro y de los cortes

Mantenemos los relojes independientes de Poisson de tasa uno, los grados polinómicos fijos de [08] con compactos ampliables de $\lambda/\ell$ en $(0,\infty)$, los lados de los cortes y el convenio de [128] en inviabilidad. Escribimos
$$
  q_h=h/\ell,\quad B_h=1+\sqrt{q_h},\quad
  s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\quad
  v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda).
$$
Usamos la canónica inferior de últimos cruces. Nos bastan los lemas [115, (1), (2), (6)], previos a la expansión de tres términos. De (2) por integración y de la primera cota de (1) con [115, (3)], junto a las cotas de forma de [56], [67], se tiene $0\le v\le C/\ell$ y $|v(\mu)-v(\lambda)|\le C\ell^{-2}|\mu-\lambda|$ en estos compactos.

Para todo intervalo de filas $I$ de longitud $h\le 20\ell^3$ en una caja de pendiente comparable, sin restricción adicional de altura de la caja, se cumple simultáneamente salvo fallo de potencia arbitraria
$$
              |D_I-hv(\lambda)|\le C_\epsilon\ell^\epsilon B_h .   \tag{1}
$$
Aquí se usa la pendiente de la caja en que se impone $I$. Basta [10, §1] con $\xi=1$, pues [115, (6)] da (D) y $q_h/\ell\le\sqrt{20}\sqrt{q_h}$. Se eligen los márgenes en la ventana antes de los redondeos.

Bajo los márgenes de [128, §1], para un bloque $I$ de $h$ filas con $\ell^{1+c_2}\le h\le\ell^3$ y $h/M\le\ell^{-c_1}$ en una raíz determinista de $M$ filas se tiene
$$
            0\le\mathbb E\big[D^\pi(I)-D_I\big]
                         \le C_\epsilon\ell^\epsilon q_h/s_h        \tag{2}
$$
tomando la diferencia cero si falla la viabilidad conjunta. Primero, [138, (2)] vale hasta padres de altura $3\ell^3$. Se verifican (H), (B), (V) de [14] con (1), $B_h$ multiplicado por $\ell^\xi$ con $\xi>0$ arbitrariamente pequeño y $\omega=0$. Se usa $q_h h^{-1/3}\le C B_h$, $q_h\ell^{-3/2}\le C B_h$ y $B_h/s_h\le C\ell^{-1/2}$ para $\ell\le h\le 3\ell^3$. En alturas hasta $4\ell$ basta (1). La suma en [14, (7)] se mantiene como en [138, §1] porque $B_u^2/s_u\le4q_u/s_u$ para $u\ge\ell$. Se trata del corte en un padre entre los cruces de la canónica, también con las visitas de un intervalo intersecado con el padre. Este paso incluye los padres de vértices de [135, §3] a la escala del bloque, donde el cociente de alturas no tiene por qué ser pequeño como potencia.

Para (2) se usa el bloque ampliado $I^+$ de [128, §1]. El paso del costo $D^+$ en ese bloque a $D^\pi(I)$ usa dos veces el precio de corte anterior. Para el paso de $D_I$ a $D^+$ hay que revisar el déficit antes de liberar las visitas de $I$. Para un óptimo que las impone, sea $b'$ su déficit libre global **después** de reoptimizar libremente $I$ entre sus propios cortes. El déficit anterior es $\le Cq_h+C_\xi\ell^\xi B_h$. En [08, (2)] esto basta para que la duración $h\mu$ en $I$ tenga $\mu\asymp\ell$, pues $q_h/(\sqrt\ell h)=\ell^{-3/2}$ y $h$ es de potencia. Como se mantienen los cortes, resulta
$$
    |\mu-\lambda|/\ell
       \le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell h)} ,
$$
con $K$ polilogarítmico. El peso recuperado es el costo local de las visitas completas por sustitución. Usamos (1) allí y en la raíz. Así
$$
       b'\le C_\xi K\ell^\xi B_h+Cq_h\sqrt{b'/(\sqrt\ell h)}
         \le C_\xi K\ell^\xi B_h+\tfrac12 b'+ C' q_h\ell^{-3/2}.
$$
Esto da $b'\le C_\xi' K\ell^\xi B_h$, incluso si $q_h$ supera $s_h$. Cuando $D_I<D^+$ se conserva la disjunción con la canónica en al menos un margen de $h$ filas de $I^+$ por [128, §1]. Su probabilidad se controla con [119, (2)] a ese presupuesto. Por (1) y [08, (2)] en los cruces libres, la amplitud $D^\pi(I)-D_I$ está acotada por $C_\xi K\ell^\xi B_h$. Con $B_h^2\le4q_h$, tomando $\xi$ suficientemente pequeño y pagando las excepciones por momentos del total de marcas, se sigue (2).

## 2. Un solo árbol en la raíz alta

Tomemos en esta sección $M=\lceil\ell^{120}\rceil$ y $R_* = 2^{\lfloor 5\log_2\ell\rfloor}$. Elegimos un bloque determinista $U_*$ de $R_*$ filas con márgenes $\ge M/5$. Si $R$ es diádico y $\ell^{1+c_2}\le R\le\ell^3$, para las hojas $U$ de una partición de $U_*$ por mitades hasta altura $R$ se cumple
$$
 \boxed{\displaystyle
 \left|v(\lambda)-\frac{1}{R_*}\sum_{U}\mathbb E_M D_U\right|
                 \le C_\epsilon\ell^\epsilon/(\ell s_R).}         \tag{3}
$$
No se afirma que todas las medias de hojas coincidan.

Entre los cortes canónicos de $U_*$, [115, (6)] y [08, (2)] a esa altura dan
$$
 \left| \mathbb E_M D^\pi(U_*)/R_* - v(\lambda)\right|
       \le C_\epsilon\ell^\epsilon
                (B_{R_*}/R_*+\ell^{-1}R_*^{-1/3})
       \le C_\epsilon'\ell^{-8/3+\epsilon}.
$$
El factor de pendiente usa el módulo de §1. Como en [138, §3], para cada padre de altura $h=2R,\ldots,R_*$ en esta partición, [22, (8)] a referencia $\lambda$ da un precio en media $\le C_\epsilon\ell^\epsilon q_h/s_h$ por el corte. Se elige $Y=11/2$ y en (A) y (D) de [22] se usa el centro auxiliar de [115, (1)] con la pérdida necesaria. Las visitas son completas en cada tramo. Al dividir el padre las duraciones se suman, por lo que la sustracción afín se cancela exactamente. Los padres se encuentran entre los cruces de la misma canónica de la raíz y tienen los márgenes de esa prueba. Por generación se paga así $\le C_\epsilon\ell^\epsilon/(\ell s_h)$ por fila. La suma geométrica y (2) en cada hoja prueban (3), ya que $1/(\ell s_R)\ge\ell^{-5/2}$. Todos los usos de topes y convenciones en inviabilidad difieren a lo sumo en las excepciones de viabilidad y duración ya cubiertas por momentos, incluso sumando sobre el árbol de tamaño polinómico.

## 3. Residuo centrado en los dos exteriores

En [155, (1)] se puede usar $H\le\ell^3$ en lugar de $H\le\ell^{2-\zeta}$, con el resto de las condiciones de [151, §1]. Detallamos los cambios.

* En [155, §2] el radio $n$ de [133] cumple $n\le r^{2/3}\le\ell^2$. De allí $p^4\le C p^2/n$ para $p=(1+\sqrt\lambda)^{-2}$. Se pueden mantener literalmente las cuatro letras de [155] y el mismo promedio. La regularidad y la prueba de lectura en la fibra usan $n\le r^{2/3}\ell^{-\rho}$, $r\le c_0 M/4$ y alturas de grado fijo, como en esa sección. La cota de puntas y [151, (3)] conservan los mismos precios. Así [155, (2)] sigue valiendo hasta la altura indicada.
* En [155, §4] el caso corto no cambia. En los árboles que empiezan con $H\ge\ell^{1+2\rho}$ se usa (2) de aquí al pasar a $D^\pi(J)$. Para retirar los topes de $X$ se aplica (1) y el módulo de $v$ en las pendientes efectivas, con error de centro $\le K q_h h^{-1/3}\le C K B_h$. En cada vértice del recorte de (TRm) se usa el precio de corte de §1 en los padres de altura $h\le H$. Da [12, (G)] con $g_X=q_h/s_h$ como en [155, §4]. En los vértices no se necesita (2) de aquí.
* Las reglas $F$ siguen en altura comparable a $\ell^{1+\rho}$ y $W$ en radios de grado fijo hasta $H$, con margen de potencia respecto de la raíz por $H/M\le\ell^{-c_2}$. [12, (1)–(2)], [20, §3] y [155, (3)] no exigen un grado inferior a tres. Se conservan el retardo menor que ambos semimárgenes y los mismos precios al sumar según [155, §5]. No se ensaya la suma de costos individuales fuera de la ley de su pivote.

## 4. Grupos con una banda libre

En las condiciones de [248, §1], usamos ahora
$$
      \ell<H\le\ell^3,\qquad \ell^{c_1}\le m\le H/4
$$
y retiramos $m\le\ell^{6/5}$. Se mantienen los demás márgenes de [152], $T_d=b s_H/d^2\le1$, $L_H=b^2/s_m$, $2b\le d\ell^{-\eta}$, $d\le s_m\ell^{-\eta}$, $B=o(s_M)$ y los topes de [248]. Esta última condición sobre $B$ se cumple en la raíz de §2. Redondeamos los cargos enteros a partir de $|A|v(\lambda),|J|v(\lambda)$, aumentando si hace falta la constante determinista de $B$. Entonces, para cualquier entero fijo $n\ge1$,
$$
 \begin{split}
 |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\big[
    &T_d q_H(H^{-2/3}+1/s_H)\\
    &+ L_H\big((d/s_m)^4+b/d+T_d^n\big)
           + q_H H^{-1/3}b/s_H\big].                              \tag{4}
 \end{split}
$$
Si además $d\ge\sqrt\ell\,\ell^\eta$ se puede reemplazar **sólo en la primera línea**
$$
                        T_d\quad\text{por}\quad
                      T_d\big(\sqrt{d/s_m}+T_d\big).              \tag{5}
$$

En efecto la regularidad [248, (2)] se obtiene de (1) antes de truncar en las fibras. El cargo de una cara cambia a lo sumo en $K q_H M^{-1/3}\le K B_H$ al variar el corte en el corredor de presupuesto $50B$, por [08, (2)] y $H\le\min(M,\ell^3)$. Así se conserva [248, (3)] y todo el argumento de pago en la entrada de la banda. El tope de $2b$ es el que ve la inversión [124, §5]. Las identidades y cálculos de [125], [126, §§2–3] y [130, §§1,6] requieren $d$ separado de $s_m$ y de $2b$, la ventana polinómica y los márgenes de la banda. No usan un máximo absoluto en $m$. El mismo alcance tiene la selección [152, §§2–3], que usa $p_0=\max J-f\asymp H$, $b=o(s_m)$ y $H/M\le\ell^{-c_2}$. El tope de $m$ en [138, §1] se usaba al aplicar [134, (1)] por piezas de tamaño a lo sumo $\ell^{3/2}$. En [156] se usa en su lugar [155, (1)] directamente sobre $J$, justificado aquí por §3. El cambio de duración de [156, §5] exige disjunción en bandas de alturas entre $m$ y $p_0$ a presupuesto $20b$, con precio de [119, (2)] y [08, (2)] a estas alturas. Ese cálculo tampoco usa la partición de [138]. Quedan [156, §§2–4] con $Q_H=1$ y la conclusión de [248, §3], lo que da (4).

Para (5) se conserva [156, (2)] en los órdenes $r\ge2$, que cuestan $T_d^2$ o menos en la primera línea después de normalizar el test. En el orden uno el pago de entrada de [248] verifica las condiciones de [338, §1] y se usa [338, §5] para truncar las sumas simples en [156, §6], antes de aplicar §3 de aquí. Se mantienen las potencias de $T_d$ previas en los restantes cálculos. $\square$
