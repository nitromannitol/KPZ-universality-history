# Copias independientes por separación en el número de columnas

**13 de diciembre de 2026.** Observamos los mismos relojes desde un origen común durante un tiempo físico común. Construimos aproximaciones independientes a separaciones prescritas. Para la altura puntual usamos que la trayectoria parte del origen y admitimos un tubo más estrecho en las primeras filas. Para los campos se requiere controlar a la vez todas las cajas de un compacto.

## 1. Datos de la comparación

Fijemos $0<a<b<1$, $B\ge2$, $B_0,P,A>0$. Sean $n$ un entero grande, $\Lambda=\log(2+n)$,
$$
    n^a\le K\le n^b,\quad K\le k\le 2K,\qquad
    \ell=n/K,\quad \ell_k=n/k,\quad
    w_k=2\ell_k k^{2/3},\quad s_k=\sqrt{\ell_k}\,k^{1/3}.
$$
$K,k$ son enteros. El origen común es $(U,I)\in\mathbb Z^2$ con $|U|,|I|\le n^P$. Las dos observaciones canónicas son
$$
 \begin{split}
      X_k&=\frac{K^{\rm raw}_{(I-1,I+k-1]}(U,U+n)
                             -k g(\ell_k)}{s_k},\\
      Y_k(z)&=\mathcal H_{\ell_k,k}(z)
                     \quad\text{con origen } (U,I).
 \end{split}                                                       \tag{1}
$$
Así $X_k$ utiliza exactamente las $k$ columnas desde $I$ inclusive. En $Y_k$ se usa [58, (1)] con un apoyo fijo en cada pendiente. Como variables reales se les asigna cero en la escala normalizada en caso de invalidez o no finitud. Todo lo que estimamos a continuación se verifica en eventos de finitud simultánea sin usar esa convención. Para el campo escribimos $\|Y\|_B=\sup_{z\in\mathcal D_B}|Y(z)|$, con $\mathcal D_B=[-B,B]^4\cap\{t-s\ge 1/B\}$.

Usaremos también observaciones en los relojes originales a cualquier $T\in[n,n+1]$, origen $(U',I)$ con $|U'-U|\le1$, y pendiente nominal $\ell_k'=T/k$. Se permite

* en $X_k'$ la altura de OSBD en las $k$ columnas desde $I$ en el intervalo nominal de origen $U'$ y duración $T$, centrada en $k g(\ell_k')$ y dividida por $\sqrt{\ell_k'} k^{1/3}$,
* en $Y_k'$ las visitas completas de [58, (1)] o la altura reiniciada de [59, (1)], siempre con los centros, columnas y escalas de la opción elegida a esos nuevos parámetros.

En ambas alturas de OSBD se admiten los perfiles y las perturbaciones temporales de [87, §1] para $B_0$ fijo. En el campo de OSBD se admiten también las unidades con desviaciones relativas $\le B_0(\ell_k')^{-1/2}$ de [87, §1], ajustando el centro según la unidad espacial. Los apoyos admitidos son arbitrarios. La finitud y las comparaciones que siguen valen aun para elecciones de estos datos según los relojes.

## 2. Conclusiones

Para todo entero $S$ con
$$
            C_0\Lambda^{1/3}\le l=S/K^{2/3}\le K^{1/3}
                                                                    \tag{2}
$$
construiremos $X_{k,S},Y_{k,S}$ con las leyes marginales de $X_k,Y_k$ respectivamente. Se toma $C_0$ suficientemente grande según los parámetros fijos. Para cada $n,K,U,I,S_*$ deterministas, en una familia de índices $k$ a distancias mutuas $\ge S_*$, los vectores
$$
                         (X_{k,S}: S\le S_*)
$$
son independientes entre distintos $k$, restringiendo los índices $S$ a (2). Lo mismo vale por separado para los vectores de $Y_{k,S}$. En el campo basta entender la independencia de los sistemas de relojes que lo producen y, en particular, la de cualquier lista numerable de evaluaciones o interpolaciones. No se presupone independencia al seleccionar los índices según el resultado.

Para cada $n$ la construcción conjunta con una única familia de relojes originales verifica, con probabilidad $\ge 1-O_A(n^{-A})$, simultáneamente en todos los parámetros de §§1–2,
$$
 \begin{split}
    |X_k-X_{k,S}|&\le C_A\Lambda/l,\\
    \|Y_k-Y_{k,S}\|_B&\le C_A\Lambda^{7/9}l^{-1/3},
 \end{split}                                                       \tag{3}
$$
y
$$
 \begin{split}
    |X_k'-X_k|&\le C_A\Lambda/s_k,\\
    \|Y_k'-Y_k\|_B&\le C_A(\Lambda K^{-1/3}
                                      +\sqrt\Lambda\,\ell^{-1/4}).
 \end{split}                                                       \tag{4}
$$
En particular se mantiene una ley común de los originales si se realizan las construcciones para todo $n$ a la vez. La primera y segunda línea de (3) usan diferentes zonas del plano de filas y tiempos y no se pide una ley conjunta dada entre esas dos copias.

## 3. Tubos para la altura

En todos los usos de [61], [167]–[169] elegimos los grados suficientemente grandes en el parámetro $\ell$. En efecto $n^{1-b}\le\ell\le n$ y $\log(2+\ell)\asymp\Lambda$. Las ventanas contienen todos los orígenes, tiempos y filas requeridos, con margen. Los índices enteros de todos los sistemas a construir son de cardinal polinómico. Se fija un exponente de fallo suficientemente grande para que baste una unión para todos ellos. En la elección de constantes se puede contar de antemano todo $1\le S\le K$. Las propiedades que pedimos se aplican a cada sistema por su ley marginal.

Para la primera línea de (3) numeramos las filas $I-1+r$, $1\le r\le k$ y escribimos $t$ para el tiempo físico menos $U$. Usaremos el tubo
$$
       |t-r\ell_k|\le M\ell(\Lambda^{1/3}r^{2/3}+\Lambda).
                                                                    \tag{5}
$$
Con una constante $M$ suficientemente grande, (5) contiene las marcas de toda trayectoria óptima de la caja puntual en el evento de [168, (4)]. Se estiman los cortes de prefijo de $r$ y $r-1$ filas y se incluye el extremo inicial.

Pongamos $q=\lceil M_1 K\Lambda/l^3\rceil$ con $M_1$ suficientemente grande según $M$. Por (2) se tiene $M_1\Lambda\le q\le K/2$ haciendo grande $C_0$. En el sistema para $X_{k,S}$ copiamos los relojes originales en la parte de (5) con $r>q$ y fuera usamos otros relojes de Poisson independientes de los originales, privados para cada $k$. Se puede usar el mismo sistema privado en todos los $S$ de cada $k$. Las restricciones se hacen en conjuntos deterministas, preservando la ley. Entre $k,k'$ separados al menos $S_*$ la distancia entre los centros de los tubos en una fila común es
$$
       r|\ell_k-\ell_{k'}|\ge\ell r S_*/(4K).
$$
En las partes copiadas para $S\le S_*$ se tiene $r>M_1 K\Lambda/(S_*/K^{2/3})^3$. Así $\ell r S_*/(4K)> 2M\ell(\Lambda^{1/3}r^{2/3}+\Lambda)$ para $M_1$ grande. Esto prueba la independencia de §2 para los vectores de alturas, por incrementos independientes de Poisson, antes de imponer cualquier evento de acierto.

Fijemos un óptimo de la caja original y su corte tras $q$ filas. Por (5) y la cota de prefijo, la duración hasta ese corte es comparable con $q\ell$ aumentando $M_1$. Se conservan las marcas de las filas posteriores y se sustituye el tramo inicial por un óptimo de las nuevas filas entre las mismas puntas. Por [167, (1)] en ambos sistemas, como los centros a esa duración son idénticos, el costo dividido por $s_k$ es a lo sumo
$$
         C_A\Lambda^{2/3}(q/K)^{1/3}\le C_A'\Lambda/l .
$$
La sustitución inversa vale igual. Se concatenan en el sistema de destino, con marcas distintas en filas distintas, sin condicionar en el corte.

## 4. Tubos para el campo

Numeramos ahora las filas $I+r$. Para $Y_k$ todas las cajas de $\mathcal D_B$ parten y terminan a distancia $O_B(\ell K^{2/3})$ de la recta $t=r\ell_k$, con $m\asymp_B K$ filas y pendientes efectivas comparables con $\ell$. Por [168, (4)] en todos los prefijos óptimos y la interpolación de las dos puntas, el tubo
$$
          |r|\le (2B+2)K,\qquad
          |t-r\ell_k|\le M\ell\Lambda^{1/3} K^{2/3}
$$
contiene las marcas de todos esos óptimos. En esta ocasión conservamos relojes originales sólo en la parte del tubo con
$$
                 |r|>q,\qquad q=\lceil M_1 K\Lambda^{1/3}/l\rceil .
$$
Con sistemas privados como en §3 y las constantes aumentadas, las zonas copiadas de los distintos $k$ con separación al menos $S_*$ y $S\le S_*$ son disjuntas. En efecto la separación de centros es al menos $\ell |r|S_*/(4K)$, mayor que la suma de los dos radios.

La intersección de las filas exceptuadas con cada caja es vacía o se puede ampliar dentro de la caja a una banda de $2q+1$ filas porque $q\le K/(10B)$ al elegir $C_0$. En una cadena óptima los cortes que delimitan esa banda tienen desviaciones temporales respecto de la recta acotadas por $M\ell\Lambda^{1/3}K^{2/3}$, aumentando $M$ desde el principio. Por $l\le K^{1/3}$ se tiene $q\ge M_1 K^{2/3}\Lambda^{1/3}$, así que la duración de la banda es comparable con $q\ell$. Reemplazamos en los dos sentidos como en §3, con costo a lo sumo
$$
         C_A\Lambda^{2/3}(q/K)^{1/3}\le C_A'\Lambda^{7/9}l^{-1/3}.
$$
Se obtiene (3) sin restringir el número de cajas. En el caso de intersección vacía el costo es cero.

## 5. Redondeo de los datos externos

Para $X_k'$ comparamos los pesos crudos por [61, (1)] a costo $C_A\Lambda$. El centro cambia en $O(1)$ por [57, (2)], y el divisor tiene variación relativa $O(1/n)$. Esta última se multiplica por una variable acotada por $C_A\Lambda^{2/3}$ en el evento de [167]. Resulta (4) porque $s_k\le\sqrt n$.

Consideremos $Y_k$ en $z=(x,s;y,t)\in\mathcal D_B$, con $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$, $m=j-i$ y duración $V$. Las primeras y últimas filas son $I+i+1,I+j$. Para comparar con $Y_k'$ si éste representa OSBD, primero añadimos al principio la fila $I+i$ y movemos el tiempo inicial en $-\ell_k$. Se suman $g(\ell_k)$ y un error de módulo $\le C_A\sqrt\ell\,\Lambda$ por [169, (2)] con $q=1$, pues $V/m=\ell_k(1+O_B(K^{-1/3}))$. Para visitas no se agrega fila. Escribamos $m'=m+1$ y $V_*=V+\ell_k$ en el primer caso, $m'=m$ y $V_*=V$ en el segundo.

Las puntas físicas así obtenidas difieren de las nominales de $Y_k'$ en
$$
                   H\le C_{B,B_0}(\ell+\sqrt\ell K^{2/3}).
$$
Aquí se usaron los pisos de $ks,kt$, $|T-n|,|U'-U|\le1$ y la hipótesis sobre la unidad espacial. Aplicamos [169, (1)] con $m'$ filas para ese cambio. Se admite la sustitución final por cualquiera de los pesos de OSBD por [61]. Podemos usar la pendiente $b_{\ell_k}$ en el término lineal, con error adicional $O_B(H/(\sqrt\ell K^{1/3}))$ según [64, (1)] para $V_*/m'$ y $\ell_k$, con exponente de precisión suficientemente grande según $a,b$.

Si $V'$ es la nueva duración nominal, hasta aquí del segundo peso crudo se ha restado
$$
                    m'g(\ell_k)+b_{\ell_k}(V'-m'\ell_k).
$$
El centro pedido usa $d=m'$ en las visitas, $d=k(t-s)$ en OSBD, y la expresión $d g(\ell_k')+b_{\ell_k'}(V'-d\ell_k')$. Cambiar primero $m'$ por $d$ cuesta $O(\sqrt\ell)$ por [57, (2)], porque $|m'-d|\le2$. Cambiar después $\ell_k$ por $\ell_k'$ cuesta $O(1)$ por [57, (2)] y [64, (1)], ya que $|\ell_k'-\ell_k|\le1/k$, $|V'-d\ell_k'|\le C_B w_k$ y $|b_{\ell_k'}-b_{\ell_k}|\le C/(\sqrt\ell\,n)$.

Los errores anteriores divididos por $s_k$ quedan acotados por
$$
       C_A\left(\Lambda K^{-1/3}+
       \frac{\sqrt{\Lambda H}}{\sqrt\ell K^{1/3}}
           +\frac{H^2}{\ell^2 K^{4/3}}
           +\frac{H}{\ell K^{2/3}}\right)
             \le C_A'(\Lambda K^{-1/3}+\sqrt\Lambda\,\ell^{-1/4}).
$$
Por (1)–(2) de [168], $\|Y_k\|_B\le C_A\Lambda^{2/3}$ en el evento elegido, pues el error de pendiente relativa es $O_B(K^{-1/3})$. La variación relativa $O(\ell^{-1/2})$ en el divisor cabe en la última cota. Esto completa (4).
