# Revisión de la dispersión simultánea de pasos rápidos

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [112, (1)–(8)](112_dispersion_en_todas_las_cadenas_casi_optimas.md), versión de prefijo SHA-256 f834d101da1f63c5, tomando como entrada [111, §§1–3](111_ventanas_multiples_con_un_presupuesto_global.md), b2c131a821b60e95. Comprobé la modificación para $r$ filas y el uso de la estimación de tuplas. No encontré una implicación inválida. Para cada $r$ fijo la cota vale en un mismo evento para todas las cajas, cadenas, listas de cortes compatibles, subintervalos, presupuestos y umbrales indicados. La cuenta se hace en cada cadena por separado.

## 1. La carrera de $r$ filas en una ventana

Pongo $l=r+1$. Para que la carrera sea interior a la oferta de $n$ filas se necesita $1\le i<i+l\le n$, con filas rápidas $i+1,\ldots,i+r$. Si $n<r+2$ el evento es vacío. Sea $z$ el último punto de la malla de [111, §2] hasta $u_i$. El prefijo anterior a $z$ usa filas $\le i$ y la parte estrictamente posterior a $u_{i+r}$ usa filas $\ge i+l$. Se puede reemplazar todo $[z,u_{i+r}]$ por la fila $i+l$. Su longitud es $\le 2w^2$. Las duraciones retiradas suman esa longitud, aunque varias sean nulas. La condición de regularidad acota la pérdida por
$$
 (n+1)\Lambda^{c_1}(1+\sqrt 2\,w)\le \Lambda^e w-w .
$$
Si en el corte final hay una marca, se la trata dentro del intervalo reemplazado y se retoma la cola estrictamente después. Esto cubre también saltos múltiples a ese tiempo. Los puntos de malla son deterministas, sin marcas casi seguramente. Se obtiene $X_i+Y_{i+l}\ge X-B$ y $B/J=O(\Lambda^{3e-20el})=o(1)$ con (3).

Al probar las etiquetas $i,i+l$ en $X=\max_a(X_a+Y_a)$ resulta
$$
 0\le X_{i+l}-X_i\le B,\qquad 0\le Y_i-Y_{i+l}\le B .
$$
En [91, §3](91_dos_tableaux_y_el_indice_del_salto.md) se usan aquí $l$ incrementos por lado. Para $a\le i$ el aumento de la suma es el total derecho $f\ge(l+3)J$. Para $a>i$ se pierde al menos el último incremento derecho y se gana a izquierda a lo sumo $lJ$, quedando un aumento $\le f-3J$. Por tanto $X'\ge X+f-B\ge X+J$. La suma nueva en $i$ dista a lo sumo $B$ de $X'$, mientras que a derecha la distancia es al menos $3J-B>B$. Se recupera $i$ aun con empates. Con $X_i,Y_{i+l}$ intactos, las $2l$ primeras longitudes alteradas en los niveles de incremento tienen a lo sumo $(1+B)^{2l}$ configuraciones iniciales. Éstas fijan todas las elecciones, incluidas las prolongaciones.

A cada lado, de duración $t_0\ge\ell$, el aumento final es $\le (2l+3)J$. Las cotas terminales retenidas de [111, §2] y $n\le M$ dan $z'_1\le t_0+2\Lambda^e D$ incluyendo la escalera. Por [69, (4)](69_bordes_colas_superiores.md) la razón de la masa inicial a la de la imagen es $\le\exp(C_r J\Lambda^e D/\ell)=O_r(1)$. Se ha dejado de exigir regularidad a la imagen. Dividiendo por $(1+J)^{2l}$ y sumando en los tiempos de malla se paga a lo sumo
$$
 C_r (\ell/w^2)(\Lambda^{3e}w/D)^{2l}
 =C_r\Lambda^{6el}(w^2/\ell)^r\le\delta_w .
$$
La comparación conserva el aumento $J$ para cualquier umbral de $X$. El evento sigue dependiendo sólo del rectángulo de la oferta. Son las propiedades requeridas por [111, §3].

## 2. Selección de ventanas y costo probabilístico

Cada familia de un residuo usa ventanas con interiores disjuntos. Para una selección determinista de $p$ de ellas vale [111, (4)]. La unión sobre selecciones multiplica por el binomial de (4) de [112]. Para $q=\min(p,\lfloor b_*/J\rfloor)$ la suma de multiplicidades es $\le(1+pm^2)^q$, también si $q=0$. El logaritmo del lado derecho de (4), cuando $p$ supera el umbral impreso, es a lo sumo
$$
 p\big(\log C''-2\log\Lambda+C_P/\Lambda\big).
$$
Como $p\ge\Lambda^2$, este fallo admite la unión sobre cualquier lista polinómica fija de cajas, los valores de $p$, las tres familias y los diádicos de $b_*,w$. Al volver a las unidades de (5), $D/J=O(\Lambda^{2e})$ y $M^2\Lambda^{8el}$ son polilogarítmicos. Los ensayos se hacen sin condicionar en la geometría ni en la selección de la cadena.

## 3. Duraciones y cobro de los terminales malos

El alcance de [90, §2](90_costo_de_visitar_todas_las_filas.md) para la ventana ampliada se obtiene de [44, (6a)–(6b)](44_base_de_la_induccion.md), simultáneas en ventanas polinómicas y con factores de comparabilidad prefijados. La cota superior admite duración cero y pendientes efectivas arbitrarias en las partes. Basta cerrar las puntas para esa cota y usar visitas en el interior para la inferior del todo. Al dividir las bandas largas en partes equilibradas de altura comparable a $\ell^{1/20}$ se paga por fila en unidades $D$ un error $O(\Lambda^{C_A}\ell^{-1/30})$. Para la cota superior se suman las tangentes y se usa convexidad de $(\sqrt x-1)^2$. Para la inferior los tiempos se reparten proporcionalmente. El compacto se puede fijar desde el comienzo incluyendo las pendientes de las cajas redondeadas de §5 con margen.

Para tramos disjuntos en filas, la suma de los déficits $\Delta_j$ es $\le b$ por sustitución simultánea. Esto requiere conservar toda exclusión en una punta original, aun si varios tramos alcanzan ese mismo tiempo. En los demás extremos se permiten marcas y los tramos ordenados no pueden producir dos marcas a un mismo tiempo por la ausencia de coincidencias entre filas distintas.

En $j$ filas de duración $j\theta$, la suma de tangentes superiores de las hasta tres partes es $j\theta+2j\sqrt\theta$. La cota inferior para el peso usado resta al mismo valor el error de [90, §2] y $\Delta_j$. Para alturas positivas $d_k$ de las partes se cumple $\sum_k d_k e(d_k)\le3j e(j)$ con $e$ de [90]. Así, para $i\ge j/4$,
$$
 c i\sqrt\theta\,(\sqrt{\theta_i/\theta}-1)^2
          \le C_A jD e(j)+\Delta_j ,
$$
que da (6) sin asumir que el subtramo sea óptimo.

Se fija $c_2$ con $2c_2/3>C_A+4$ para el exponente de (6). Hasta cada padre examinado, las raíces de las razones aceptadas pertenecen a $[1-\Lambda^{-2},1+\Lambda^{-2}]$. Hay $O(\Lambda)$ pasos, luego la pendiente del padre difiere de la inicial por un factor $1+O(\Lambda^{-1})$. Los dos hijos ensayados tienen altura al menos $j/4$. Si uno falla, (6) obliga a $\Delta_j\ge c'jD\Lambda^{-4}$ en el **padre**, y se detiene su subdivisión. Esos padres son disjuntos, por lo que resulta (7). Todos los terminales tienen altura $\ge m_0$ y duración $>10\ell$, incluidos los malos. Sólo después se necesita $M\ge10m_0+10r$.

## 4. Etiquetas, fronteras y suma de déficits locales

Consideré los tramos temporales de los terminales con ambos extremos incluidos al decidir si una ventana los toca. Una ventana de duración $3\ell$ sólo puede tocar dos terminales consecutivos. Si toca uno malo, la fila inicial de toda carrera asignada pertenece a un malo o a un vecino suyo, incluso si la entrada es exactamente una frontera. Cada malo mide al menos $2m_0$ filas y tiene a lo sumo dos vecinos buenos de hasta $2m_0$ filas cada uno. Los dos terminales extremos cubren los comienzos sin tercio central disponible. La cuenta descartada es así $O(m_0+\sum_{\rm malos}j)$ por haber un solo comienzo por fila. En las demás ventanas las ofertas miden a lo sumo $4m_0$.

Para una ventana $[z,z']$ sean $a',b'$ las etiquetas extremas de §4. Antes de $z$ las marcas elegidas tienen etiqueta $\le a'$, dentro de $(z,z')$ pertenecen a $[a',b']$ y después de $z'$ tienen etiqueta $\ge b'$. En efecto, una fila menor que $a'$ termina a más tardar en $u_{a'-1}\le z$, y una mayor que $b'$ comienza después de $z'$. Las otras dos exclusiones se obtienen del mismo orden de los cortes. Si $z$ o $z'$ es punta de la caja se usan $1,m$ respectivamente. No hay marcas en las divisiones deterministas de la lista.

Para una carrera de primera fila $k$ se tiene
$$
                z<u_{k-1}\le u_{k+r-1}<z'
$$
por el tercio central y $w^2<\ell$. Luego $a'<k$ y $k+r-1<b'$, también si todos esos cortes coinciden. La lista local conserva los cortes internos de la oferta y usa $z,z'$ como puntas. Recoge al menos el peso de las marcas elegidas en la ventana y conserva la duración total de la carrera.

Las etiquetas son monótonas y coinciden en divisiones compartidas. En cada familia se pueden sustituir simultáneamente todos los tramos de ventana por los libres respectivos. El déficit local aquí se mide respecto del peso elegido en la ventana. La suma es $\le b$ y hay a lo sumo $b/w$ ventanas con déficit $>w$. Entre las restantes se retienen las que tienen carrera. La cadena original satisface todas las restricciones exteriores de esa sublista por las desigualdades de etiquetas, aun si se descartaron ventanas intermedias. De ahí $Y_{\mathbf I}\ge L-b_*$ y la aplicabilidad de (5). Con el máximo de $M$ comienzos por oferta se obtiene (8).

## 5. Optimización y uniformidad en la subcaja

Para $w_*$ de §4 se cumple
$$
 m(w_*^2/\ell)^r=
 \max\left\{m(a_*^2/\ell)^r,(m b_*^{2r}/\ell^r)^{1/(2r+1)}\right\}.
$$
El diádico elegido es menor que $2w_*$. Si excede el máximo de (3), el lado izquierdo ya domina $m$ salvo el factor $2^{2r}\Lambda^{40elr}$. En el rango permitido, $b_*/D\le b_*/w\le(m b_*^{2r}/\ell^r)^{1/(2r+1)}$. Para $b<1$ se usa $x^{1/(2r+1)}\le1+x$ con $x=m/\ell^r$. Esto también permite absorber un aumento fijo de presupuesto al redondear la caja.

Si $b\ge hD/\Lambda^6$, el tercer término de (1) es al menos $h\Lambda^{-12r/(2r+1)}$. Si $h<m_0$ basta la constante polilogarítmica. En el caso restante, el descenso de [90, §2] conserva el intervalo buscado en uno de los dos tramos extremos de altura $\lceil3j/4\rceil$ mientras $j>4h$. El último paso retiene $h\ge j/4$. Siempre $\Delta_j/(jD)\le\Lambda^{-6}$, y el producto de las razones de (6) conserva la pendiente dentro del margen requerido. Se obtiene la duración heredada y el déficit local $\le b$ antes de modificar las puntas.

En una celda de la malla final la cuenta total tiene media $O(\ell^{P-B})$. La probabilidad de alguna colisión es $O(\ell^{3P-B})$ y no hay marcas en puntos de malla casi seguramente. Cada extensión agrega a lo sumo una marca, incluso contando una antigua punta excluida. El nuevo libre aumenta a lo sumo dos, la cadena permanece admisible y sólo pueden perderse los comienzos que incluyen la primera o la última fila, a lo sumo dos. La lista de cajas redondeadas tiene tamaño polinómico fijo. El acierto de geometría ya es simultáneo en la ventana ampliada y el fallo de (5) admite esa unión. Así se obtiene (1) para extremos seleccionados con el ambiente.

Finalmente, las filas omitidas pueden recibir duración cero prolongando las visitadas hasta cortes comunes en los huecos, también al inicio y al final. Para una cadena vacía concentrar toda la duración en una fila cuesta a lo sumo $r$ comienzos. Esto justifica la afirmación de omisiones y (2), sin requerir que toda fila de duración cero carezca de marca.
