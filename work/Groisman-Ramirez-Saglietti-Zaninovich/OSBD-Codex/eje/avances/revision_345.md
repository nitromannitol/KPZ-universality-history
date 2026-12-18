# Revisión independiente de [345] · Tres correcciones y balance de los errores

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [345, §§1–5](345_tres_correcciones_con_resto_de_orden_487_sobre_222.md), SHA-256 `c0776eee1a580634d164159071e2b8e6d0b9a83d8b6b5c7dd302e662d2402dea`, y [balance_345.py](balance_345.py), SHA-256 `70ad12945f7d9fbaa9f519f0d148152305a759e2f3c9cf66b4053c85c3376c41`. No encontré objeciones pendientes al resto $487/222$, a los signos ni a las consecuencias sobre los centros. Rehice la cuenta de los precios sin usar el programa de la nota. Coinciden los 18 máximos de la tabla. Los dos márgenes negativos de menor módulo son $-1/3330$ y $-1/900$ junto al corte $x_0$. El máximo cero de la séptima fila se admite por la pérdida arbitraria del enunciado.

## 1. Raíz, árbol y exigencias en la esquina

Tomo como insumos las estimaciones ya revisadas, en sus rangos expresos. Se trabaja a $\lambda=\ell$ en la ley original de Poisson de tasa uno, con $M=\lceil\ell^{120}\rceil$ filas y ventana de grado fijo suficiente para $M\ell$, por ejemplo grado 122. Se anulan conjuntamente todos los costos de la raíz en inviabilidad completa para aplicar las identidades. Las convenciones individuales de otras notas difieren en errores menores que cualquier potencia por el fallo de viabilidad y los momentos del total de marcas. Los bloques, sus márgenes y todas las listas de visitas previas son deterministas.

Con $\Gamma=40/111$ se tiene $3\Gamma=40/37$, $1+3\Gamma=77/37$. El largo diádico $R$ está entre $\ell^{77/37}/2$ y $\ell^{77/37}$, de modo que satisface [340, (3)] incluso con $c_2=1$. Divide $R_*$, y $H_0$ divide $R$. Los padres de la segunda partición tienen $H\ge2H_0>\ell^{1/4}$ y $H\le R$. Todos están dentro del mismo $U_*$ con márgenes $\ge M/5$. En particular
$$
 -3/4 <x=\log_\ell H-1\le 40/37,\qquad
 P_H=\ell^{x-5/6-\Gamma},\qquad H/M\le\ell^{-117}.
$$
Ni la altura ni la posición del padre se escogen al observar los relojes.

Por [117, (1)] se resta $\delta$ al sumar los costos de las dos mitades. Recortando la derecha de la mitad izquierda y la izquierda de la mitad derecha, queda [129, (3)] con signos $+,+,-,+$. El último término es la interacción de las partes retiradas con las dos partes retenidas ya exigidas. [117, (2)] se desarrolla con la primera mitad en orden creciente y la segunda en orden decreciente. Así para cada pareja las exigencias previas son dos intervalos exteriores fijos, eventualmente vacíos. Se puede sumar la primera media de los módulos de esos términos aunque no se disponga de una cota para el máximo aleatorio sobre las exigencias. En las otras tres interacciones se acota el módulo de la media.

En distancia $h\le2l$ hay a lo sumo $h$ parejas. El precio por pareja $\ell^{-2}/s_h$ da $\ell^{-5/2}l^{5/3}$ por suma. Para $x\le1/2$ sirve [252, (2)] con $\zeta=1/4$ e $\iota=1/50$. Para $x>1/2$ la hipótesis de [344, (2)] queda con margen
$$
      2+2/15-1/25-77/37=34/2775>0 .
$$
El rango corto de esa nota suma $O(\ell^{-2}r^{4/3}(r\ell^\gamma)^2)$ con $r\asymp\ell^{1/5}$ y $\gamma=1/50$. Los dos precios sin $l$, divididos por $P_H$, tienen como exponentes máximos o supremos
$$
 -2+1/25+3/4+5/6+\Gamma=-181/11100,\qquad
 -2+1/25+2/3-1/2+5/6+\Gamma=-1664/2775 .
$$
El otro término tiene exponente relativo $2x/3+\Gamma$ si $l=H/2$. Esto termina los padres con $x\le-3\Gamma/2$ pues desaparecen los grupos separados. En los demás padres, con $y=3(x-\Gamma)/5$, la potencia relativa es $5y/3-x+\Gamma=0$.

## 2. Elegibilidad de todos los tamaños separados

Escribo $X=1+x$ y $Y=1+y$ para las potencias de $H$ y de $m$. En $-20/37<x\le40/37$ se cumple
$$
 17/37<Y\le53/37,\qquad Y\le X,\qquad
              3Y-X=2+4x/5-9\Gamma/5\ge34/37 .
$$
Por tanto $l\asymp\ell^Y$, $m\asymp\ell^Y$ uniformemente, incluidos los pisos y los divisores 16 y 4. De $l\le H/16$ resultan longitudes entre $7H/16$ y $H/2$ para las mitades recortadas o intactas. El hueco de los tres pares es $l$ o $2l$, así que su punto medio redondeado deja al menos $m$ filas sin exigir por lado. Las dos distancias externas desde $f$ son $O(H)$. La reflexión de [336] conserva los márgenes. Las filas $f\pm m$ son interiores en la raíz.

El caso corto cumple $m^3/H\gtrsim\ell^{34/37}$ y permite por ejemplo $\omega=1/2$ en [339]. En $x\ge x_0=-13/30$ se tiene $Y-1/2\ge22/925$, suficiente para $m\ge\sqrt\ell$ en [250]. En $x\le x_2=9/50$ se tiene $Y\le8249/9250<1$ y $H\le\ell^{59/50}$, de modo que sirven los techos de [152] y [138, §1]. Por encima de $x_2$ sólo se usa para los grupos separados [340, §4], que admite $m>\ell^{6/5}$ y $H\le\ell^3$.

Sea $S=1/2+X/3$, $\sigma=1/2+Y/3$, $p=x_+/2$, $u=\min(x,0)$. Salvo la pérdida $\xi$, el exponente de $b$ es $p$ y el de $Q_H$ es $u$. Como $2p+u=x$, el exponente relativo de $b^2 Q_H^2/s_m$ es
$$
       \Delta=2p+2u-\sigma-(x-5/6-\Gamma)=\Gamma+u-y/3.
$$
Es no negativo, con mínimo cero en el extremo inferior al cerrar el rango. Imponiendo que $L_H(d/s_m)^4/P_H$ tuviera potencia cero antes de las pérdidas, recupero
$$
 a=\Delta/4,\qquad D=\sigma-a=5/6+p/2-\Gamma/2,\qquad
 z=p+S-2D=x/3-5/6+\Gamma .
$$
Se verifican en todo el intervalo
$$
 D-1/2\ge17/111,\quad D-p\ge85/222,\quad
 0\le a\le4/37,\quad z\le-25/222,\quad z+a/2\le-19/222 .
$$
Con $d=s_m\ell^{-a-\theta}$, $\eta'=\theta/2$ y $\theta,\xi$ suficientemente pequeños se cumplen $d\ge\sqrt\ell\,\ell^{\eta'}$, $d\le s_m\ell^{-\eta'}$, $2b\le d\ell^{-\eta'}$ y $T_d\le1$. Con $x_1=-1/10$, en $[x_1,x_2]$ el paso $e$ tiene exponente $\sigma-1/20\ge7673/11100>1/2$ y su margen superior es $1/20$. Allí $B\lesssim\ell^{9/50+\xi}$ satisface la cota simultánea con $d,e$ de [336]. La misma cota con $d$ vale en todo $x\le x_2$. Para los grupos mayores basta $B\lesssim\ell^{40/37+\xi}=o(s_M)$ y la separación de $2b$ respecto de $d$.

Se pueden tomar cargos nulos y $b=B$ en $x\le0$ según [136, §1]. En $0<x\le x_2$ sirven los cargos de [126, §4] con $v_2$, en las dos orientaciones cuando se requieran. Los redondeos dan cargos en $[0,B-b]$ aumentando la constante. Para $x>x_2$ se redondea con $v$ por [340], cuya regularidad de §1 es anterior al nuevo desarrollo. No se usa (1) de [345] para estimar esos pagos.

## 3. Qué se multiplica por la mejora de [338]

En la malla original los dos desplazamientos de los extremos se dejan en cero. Para [338] se extiende la función de los nodos interiores al corredor ampliado y a las mallas dobladas. En [125, (3)] el peso de un nodo interior sólo consulta el desplazamiento en ese nodo, además de las alturas de la primera línea, su cuerda y el piso. Se conservan por ello todos los pesos que se suman. Para el costo de visitas usual con cargo $a_1$, truncar el déficit a $B$ antes de restar el cargo y recortar a $[-b,b]$ da el mismo valor, pues $a_1+b\le B$. Por [124, (3), (6)] se tiene la invariancia en las fibras y la constancia donde la brecha supera $B$. Esto incluye la variante de [338, §1] cuando $B>2b$. En el régimen de [340] se aplica en cambio [248, §§2–3] con pago de entrada en $[0,2b]$. Así la inversión usa $2b$ aun si $B>d$. En todas las mallas se cumplen los márgenes de [337], reduciendo el exponente fijo en las últimas duplicaciones como en [338].

La cota simultánea de [338, (1)] se aplica a segmentos antes de truncar y dividir un test por su tope. [152, §2] asigna índices consecutivos a cada celda. En [156, §2] cada término de inclusión y exclusión elimina a lo sumo los entornos de una cantidad acotada de puntos de partición en cada celda. Basta $2d^2<w_H/6$, que se sigue de $m\le H$ y del margen superior de $d$ con $n=5$. Resultan $O_n(1)$ segmentos por celda. El número de celdas seleccionadas cuesta una pérdida arbitraria. La selección se usa en la ley original, con invariancia en la fibra del nodo correspondiente. No se condicionan los momentos en la lista seleccionada. Un recorte escalar de una suma a tope determinista sigue leyendo los mismos relojes y lleva cero a cero.

* **Hasta $x_0$.** En [339, §2] se quitan $p_0=\max J-f+m\asymp H$ filas sólo al construir la lista. La raíz reducida conserva la pendiente, los márgenes y el prefijo. La lista sigue teniendo las propiedades anteriores. El test recortado y normalizado lee hasta $f$ y desde $\max J+m+1$. El retardo $m$ cabe en $|J|$, y el soporte cuesta $O_\alpha(\ell^\alpha q_H)$ por [339, (4)]. Se mantiene ese precio con el nuevo tope $O_\alpha(\ell^\alpha T_*)$. En [339, (1)] se obtienen respectivamente $m^{-2/3}\sqrt{q_H},m^{-4/3},q_H/H=\ell^{-1},1/s_m$, con factor $T_* q_H$. Se mantienen las cotas anteriores para nodos malos, sustitución de lecturas y duración de [339, (3)], cuyo último divisor es $s_m$. Esto da (4) de [345].
* **Desde $x_0$ hasta cero.** [250, (1)] controla la activación de todas las sumas seleccionadas bajo las hipótesis verificadas arriba. El nuevo recorte preserva ese soporte. Para el residuo centrado de [249, (1)] la suma simple tiene factor $T_*$ y las de orden $j\ge2$ conservan $T_d^j\le T_d^2\le T_*$. El precio de puntas de [250, (2)] es ahora $H^{-1}$, y el divisor de duración es $s_H$ por [156, (7)].
* **A la derecha de cero.** En $x\le x_2$ se usa [156, §§4–6] con $Q_H=1$ y sin pagar $H^{-1}$. En $x>x_2$ se obtiene lo mismo por [340, (4)–(5)]. Se mantiene el precio $L_H((d/s_m)^4+b/d+T_d^5)$ de los nodos malos, los vecinos y el resto de orden cinco. No se atribuye la cancelación simple a la suma de cuadrados.
* **Duración en $[x_1,x_2]$.** En [156, §6] se separa la duración antes de truncar los pesos del test de residuo centrado. La propia duración se trunca como en [156, §5] a costo de excepción arbitrario. [156, (4)] permite emplear $S_1\Theta(C)$ en su esperanza. Las constantes restadas se anulan salvo error de potencia arbitraria por la media de las sumas. Para $j\ge2$ queda $T_d^{j-1}W_H$ por [156, (7)], sumable a costo $O(W_H T_d)$. En orden uno sirve [336, (1)] en la misma raíz, con $e=s_m\ell^{-1/20}$. La reflexión sólo se necesita en el cambio de ley de esa nota. Los dos cargos satisfacen [126, (2)] también en la frontera exterior que corresponde a la orientación inversa. El costo de multiplicar por la duración es $|\kappa_{\sqrt\ell}p'(\ell)|w_H\lesssim\ell^{-2}\ell H^{2/3}=q_H H^{-1/3}$. Queda exactamente (6), sin recuperar $Q_H^2$ en la primera llave de [336]. La cota $1/s_H\le H^{-1/3}$ vale en todo el intervalo.

## 4. Cálculo independiente y cotejo del programa

Para reproducir los máximos usé primero las potencias de los precios sin simplificar en la notación de la tabla. Puse
$$
 \begin{gathered}
 P=x-5/6-\Gamma,\qquad L=2p+2u-\sigma,\qquad
 D=\sigma+(P-L)/4,\qquad D_e=\sigma-1/20,\\
 z=p+S-2D,\qquad z_e=S-2D_e,\qquad
 Z=z+\max((D-\sigma)/2,z),\\
 V=x-X/3,\qquad W=V+u+p-S .
 \end{gathered}
$$
Aquí $P,L,V,W$ sólo denotan exponentes. En particular $L$ es el de $L_H$ antes de dividir por $P_H$, mientras la variable `L` del programa ya representa $\Delta=L-P$. La comprobación $z+a/2\le-19/222$ asegura $Z=z-a/2$ sin puntos intermedios de cambio. Al sustituir,
$$
 Z+x-P=J_0,\qquad W-P=w,\qquad V+2p-\sigma-P=E.
$$
La contribución común a (4) y (5) de potencia $L+4(D-\sigma)$ da exactamente $P$. Para la primera suma en cada rango y sus demás precios obtuve esta tabla. La primera columna numérica muestra la potencia **antes** de restar $P$. La última da un punto en que se alcanza el máximo al cerrar los intervalos de uso.

| Origen | Potencia antes de dividir | Máximo relativo | Punto |
|---|---|---|---|
| (4) | $Z+x-2Y/3+x/2$ | $-1/3330$ | $x_0$ |
| (4) | $Z+x-4Y/3$ | $-8/111$ | $-20/37$ |
| (4) | $Z+x-1$ | $-391/900$ | $x_0$ |
| (4) | $Z+x-\sigma$ | $-3631/33300$ | $x_0$ |
| (4) | $L+z$ | $-4426/8325$ | $x_0$ |
| (4) | $2x-X/3+p-\sigma$ | $-1717/16650$ | $x_0$ |
| (5) | $Z+x-2X/3+u/2$ | $0$ | $0$ |
| (5), $x\le0$ | $Z+x-X$ | $-1/900$ | $x_0$ |
| (5) | $Z+x-S$ | $-37/300$ | $x_0$ |
| (5) | $L+p-D$ | $-1/6$ | $40/37$ |
| (5) | $L+5z$ | $-77/222$ | $40/37$ |
| (5), fuera de $[x_1,x_2]$ | $W$ | $-11/3700$ | $x_2$ |
| (6) | $W+z$ | $-1539/3700$ | $x_2$ |
| (6) | $V+2p-\sigma+4(D-\sigma)$ | $-1/5$ | $x_1$ |
| (6) | $V+2p-\sigma-1/5$ | $-469/27750$ | $x_2$ |
| (6) | $V+2p-\sigma+z$ | $-6379/27750$ | $x_2$ |
| (6) | $V+2p-\sigma+z_e$ | $-5801/13875$ | $x_2$ |
| (6) | $V+z_e+x-X/3$ | $-131/9250$ | $x_2$ |

Las expresiones son afines al fijar el signo de $x$. Para (4) se evalúa en $-20/37,x_0$. Para (5) en $x_0,x_1,0,x_2,40/37$ con las restricciones por fila. Para (6) en $x_1,0,x_2$. Hice esa cuenta con fracciones exactas en memoria y después ejecuté `python3 -B avances/balance_345.py` desde `eje/`. El programa trata correctamente las dos fórmulas en $x_0$ y los valores laterales en $x_1,x_2$. Evalúa `L+p-D` además en el intervalo corto, lo que conserva el máximo. Sus aserciones y su salida coinciden con los valores anteriores. El programa verifica las potencias relativas listadas y las conversiones finales. Los márgenes de los lemas, la esquina y la potencia común $L+4(D-\sigma)-P=0$ se verifican por separado.

Como control del punto activo, en $x=0$ el precio de esquina pide $y\le-3\Gamma/5$ y el de nodo malo pide $a\ge(\Gamma-y/3)/4$. En esas variables el exponente relativo de $T_d\sqrt{d/s_m}\,q_H H^{-2/3}$ es
$$
       \Gamma-2y/3+3a/2-2/3
             \ \ge\ 37\Gamma/20-2/3.
$$
La elección del texto da igualdad y el lado derecho es cero. Delimita la elección de parámetros con estos precios cobrados por separado. No da una cota inferior para la interacción verdadera.

**Pérdidas.** Con los techos enteros se puede tomar $T_d\lesssim\ell^{z+\xi+2\theta}$ y $T_*\lesssim\ell^{Z+2\xi+4\theta}$. El precio común de nodo malo, relativo a $P_H$, tiene potencia a lo sumo $2\xi-4\theta$. Las otras potencias de la tabla se incrementan a lo sumo en $7\xi+10\theta$ antes de las pérdidas de los lemas, usando el término de orden cinco como envolvente. Basta por ejemplo $0<\theta<\min(1/1000,\epsilon'/60)$, $0<\xi<\theta/8$ y pérdidas combinadas menores que $\epsilon'/3$, tomando las de regularidad también menores que $\xi$ cuando se requiera. Todas las elecciones son uniformes en $H$ y en la posición. Con el grado de ventana fijo se pueden elegir las potencias de los fallos para pagar los momentos y las uniones. Esto prueba el precio (2) incluso en los rangos que se acercan a un punto de corte con $\ell$.

## 5. Suma del árbol y signos físicos

Por [340, (3)] el error inicial por fila es $\ell^\alpha/(\ell s_R)$ salvo constante. La potencia de $\ell s_R$ es $3/2+(1+3\Gamma)/3=11/6+\Gamma$. Al abrir cada hoja del primer árbol hasta $H_0$, la identidad de [117] resta una vez la interacción de cada padre. Una generación aporta en módulo, después de tomar medias y dividir por $R_*$,
$$
               \frac{R_*}{H}\frac{C_{\epsilon'}\ell^{\epsilon'}P_H}{R_*}
                     =C_{\epsilon'}\ell^{-11/6-\Gamma+\epsilon'} .
$$
Hay $O(\log\ell)$ generaciones, absorbibles al escoger $\epsilon'$ menor que la pérdida final. No se comparan dos raíces ni se supone igualdad de las medias de bloques distintos.

[142, (1)] se aplica en cada hoja de tamaño $H_0\asymp\ell^{1/4}$, dentro de [141, §1]. Da $D_Q=\sum c_i-\sum Z_i+\mathcal R_Q$ para un residuo $\mathcal R_Q$, con precio por fila $O_\alpha(\ell^{-9/4+\alpha})$. La raíz es exactamente la de [160] y [265]. Los datos por fila y pareja de [265, §2] valen en todo $U_*$ por sus márgenes. También puede incluirse $U_*$ en un bloque determinista de $\lceil\ell^{60}\rceil$ filas con los mismos márgenes. Las medias por fila tienen error $O(\ell^{-30})$ y las de pareja error $O_\alpha(\ell^{-12+\alpha})$. No se transporta a tamaños pequeños la estimación de redistribución de [265, (3)].

Hay $R_*(1-H_0^{-1})$ parejas interiores a hojas. El paso al factor uno cuesta $H_0^{-1}\ell^{-2}|j(\ell)|=O(\ell^{-9/4})$ por [160, (1)], sin agregar parejas aleatorias a las diferencias ya cobradas. Como $9/4-(11/6+\Gamma)=25/444>0$, resulta
$$
 \begin{aligned}
 v(\ell)
 &=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
              -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-487/222+\epsilon})\\
 &=\kappa\ell^{-1}-b_P\ell^{-3/2}
       +(c_{\rm ind}-J_*)\ell^{-2}+O_\epsilon(\ell^{-487/222+\epsilon}).
 \end{aligned}
$$
En la segunda línea usé [143, (1)] y [160, (1)] con sus propios errores de orden cinco medios salvo pérdidas. Al pasar de $v$ a $g=\ell+2\sqrt\ell-v$ se invierten los tres signos y queda el $g_3$ de [161]. Por [265, (1)–(2)] el signo de $T$ en $g-g_3$ es negativo. Los demás términos de esa fórmula son $O_\alpha(\ell^{-5/2+\alpha})$, de donde sale la cota anunciada para $T$ en sus bloques de $\lceil\ell^{60}\rceil$ filas. No se determina el coeficiente de orden cinco medios ni la posible cancelación logarítmica.

## 6. Escalas y alcance del cambio de centro

Para la altura de $k$ columnas, con $\ell=t/k$, la distancia de los dos centros en la unidad $\sqrt\ell\,k^{1/3}$ es
$$
 \frac{k^{2/3}}{\sqrt\ell}|g-g_3|
 \le C_\epsilon k^{2/3}\ell^{-(487/222+1/2)+\epsilon}
 = C_\epsilon k^{2/3}\ell^{-299/111+\epsilon}.
$$
Aplicando [75, (1)] al umbral trasladado y [63, (1)] a $m=\infty$ con perfiles soportados en el origen, se obtiene la cota de Kolmogórov de [345] para $1\le k\le\ell^\nu$, $\nu\ge1$ fijo, $0<\gamma'<1/2$. Esto permite perfiles medibles entre semilla y plano, incluso seleccionados con los relojes.

Por [115, (2)] el error de apoyo al usar $1+\ell^{-1/2}+\kappa\ell^{-2}$ es $O_\epsilon(\ell^{-5/2+\epsilon})$. Esta estimación es independiente del nuevo resto. En cada compacto los coeficientes del error de valor y de apoyo en los tres centros de [326, (2)–(4)] son, respectivamente,

| Campo | Coeficiente del valor | Coeficiente del apoyo |
|---|---|---|
| Perfiles de [59] | $K(t-s)$ | $\widehat w(y-x)$ |
| Visitas de [58] | $j-i$ | $w_K(y-x)$ |
| Cortes físicos de [209] | $j-i$ | $T(t-s)-\ell(j-i)$ |

En la última fila se usa el avance de los índices efectivos y el tiempo nominal. El segundo coeficiente es $O_{\mathcal C}(\ell K^{2/3})$ por $j-i=K(t-s)+2K^{2/3}(y-x)+O(1+E_K)$ con $E_K=o(K^{2/3})$ en [326]. La misma cota vale en las otras dos cartas. Los coeficientes de valor son $O_{\mathcal C}(K)$. Dividiendo por las escalas equivalentes a $\sqrt\ell\,K^{1/3}$ se obtiene el precio
$$
 C_{\epsilon,\mathcal C}\left(
       K^{2/3}\ell^{-299/111+\epsilon}
             +K^{1/3}\ell^{-2+\epsilon}\right).
$$
Es determinista y uniforme en las elecciones admitidas. Se conserva el acoplamiento de [326, (5)], con $\mathcal L$ para perfiles y visitas y $\mathcal L(-x,s;-y,t)$ para cortes físicos.

El término de apoyo permite $\nu<6$. El de valor pide $\nu<(3/2)(299/111)=299/74$. Así para $K,\ell\to\infty$ o $k,\ell\to\infty$ de ese grado estricto basta tomar una pérdida suficientemente pequeña. Para grados menores que uno, [75] se usa con grado uno y se conserva el grado efectivo en el costo del centro. Con $k=t^{a+o(1)}$ y $0<a<1$ fijo se tiene $\log_\ell k\to a/(1-a)$ y análogamente en el campo. La condición suficiente es $0<a<299/373$. No se cubre la igualdad por este precio y no se reduce el alcance de [326] con el centro exacto.

## 7. Versiones de los insumos

Se indican prefijos SHA-256. La comparación con [253, §§1–2] concierne sólo al balance precedente.

* **Forma, ley y campo** · [56](56_forma_de_visitas.md) `86a13225ca7f4fb1`, [58](58_campo_de_visitas.md) `f7c333c22a9025e0`, [59](59_transferencia_osbd.md) `ee11e302642973a4`, [63](63_densidad_uniforme.md) `e0da2775f98d7d15`, [75](75_tasa_puntual.md) `4bee087ffeedde6f`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`, [209](209_campo_en_tiempos_fisicos.md) `a5a137f18955c4ec`, [260](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) `b0b83da01f3dc4da`, [326](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`.
* **Diferencias y calibración** · [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [141](141_interaccion_de_filas_no_consecutivas.md) `3278f133bd31a67e`, [142](142_reduccion_a_una_pareja_de_vecinas.md) `b6e1f399152abcd5`, [143](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [252](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`, [253](253_forma_con_resto_de_orden_13_sobre_6.md) `b70802f37078dbd2`, [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [344](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) `41b429163c066cef`.
* **Grupos, mallas y selección** · [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`, [249](249_test_exterior_de_soporte_pequeno.md) `ddaf3d3136cedcc1`, [250](250_probabilidad_de_activar_los_nodos_seleccionados.md) `bfe9a02ea9cba2c4`, [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [339](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`.
