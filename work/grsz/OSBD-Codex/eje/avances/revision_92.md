# Revisión independiente del costo de las visitas sin logaritmos

**13 de diciembre de 2026. Dictamen favorable a [92, §§1–4 y (1)–(6)](92_cota_de_la_perdida_sin_logaritmos.md)**, versión de prefijo SHA-256 4bb4c33ea86b. Tomé como entrada [91, §2, (3) y (6)](91_dos_tableaux_y_el_indice_del_salto.md), versión 5d55adf6de27, cuya prueba se revisa por separado. Verifiqué las hipótesis y el uso de esa entrada. No encontré una implicación inválida en [92]. Los puntos principales son la suma en las etiquetas a $b$ fijo, la elección de la espera por ensayos deterministas y la compatibilidad de los cortes después de todas las operaciones.

El resultado es para $1\le m\le\ell^\nu$, $\nu\ge1$ fijo, en un intervalo determinista de longitud $T=m\ell$, con los mismos relojes de tasa uno para el libre $L$, las visitas $V$ con piso cero y el conteo $N$ de la cadena óptima libre con más omisiones. No se requiere independencia entre esos tres valores. Para el paso de la media finita a la forma en (2) se usa también [67, (1)] o la alternativa de §5 de este dictamen.

## 1. Geometría y elección de los alfabetos

Trabajo en el acierto $\mathcal G$ de [92, §1]. La cota de duración de [90, §2](90_costo_de_visitar_todas_las_filas.md) es simultánea para todas las cadenas óptimas libres y todas las particiones compatibles en filas. La de [44, (4a)](44_base_de_la_induccion.md) es simultánea para los intervalos cerrados, incluidos los de puntas elegidas con las marcas. Se tiene $2M\le\lfloor\ell^{1/20}\rfloor$ para $\ell$ grande. Para las pruebas de conteos y huecos basta redondear hacia afuera y hacia adentro, respectivamente, en malla entera con costo de duración $\le 2$. Hay un número polinómico de intervalos redondeados y filas y se puede tomar $D=\lceil C_A\Lambda\rceil$ para el fallo prescrito. Se puede imponer que ninguna marca coincida con las puntas deterministas de la familia finita de intervalos efectivamente utilizados. No se impone esa condición en los cortes aleatorios.

Para una cadena óptima, sea $p(u)$ la etiqueta de [92, §1], con valor nuevo en el instante de un salto. Para $1\le j<m$ denoto por $c_j$ el corte entre las filas $j$ y $j+1$. Vale cero si $p(0)>j$, vale $T$ si $p(T)\le j$ y en otro caso es el primer instante de $p>j$. También $c_0=0,c_m=T$. Son cortes compatibles, incluidos los repetidos en saltos de varias etiquetas. Para $U=[s,t]$ y $a=p(s),d=p(t)$ se tiene
$$
 c_{d-1}\le t,\qquad c_a\ge s,\qquad
 c_{d-1}-c_a\le t-s\quad\text{si }d>a .
$$
Cuando $d-1\ge M$ resulta $(d-1)\ell/2\le t$ y cuando $m-a\ge M$ resulta $(m-a)\ell/2\le T-s$. Si $d-a-1\ge M$, entonces $M\ell/2\le t-s\le 2D+1$, imposible para $\ell$ grande. Estas implicaciones y los casos complementarios dan (3) con los $l,r$ propuestos. El recorte por $1,m$ conserva $l\le r$. Cada marca elegida en $U$ usa una de a lo sumo $M+2$ filas, luego la cota $B$ es válida pues $2D+1\le4D$ para $D\ge1$.

## 2. Hipótesis de [91] y suma temporal

Para $n\le T/2$, de $T-t\ge T/2-D-1\ge T/3$ y $m-l+1\le m$ resulta $w_+\ge\sqrt{\ell/3}$. Bajo esta misma hipótesis, si $n>2D$,
$$
 s\ge n/2,\qquad r\le C(M+D+n/\ell),\qquad
 w_-\ge c\min\{\sqrt{\ell},\sqrt{n/(M+D)}\}.
$$
Si $n\le2D$ basta $1+w_-\ge1$ para la misma comparación con uno añadido a ambos lados. Para $n>T/2$ se tiene $s\ge T/3$, luego $w_-\ge\sqrt{\ell/3}$. Escribiendo $v=T-n$, cuando $v>2(D+1)$ se tiene
$$
 T-t\ge v/2,\qquad m-l+1\le C(M+D+v/\ell),\qquad
 w_+\ge c\min\{\sqrt{\ell},\sqrt{v/(M+D)}\}.
$$
Para $v\le2(D+1)$ se usa otra vez el uno. Esto cubre tanto $s=0$ como $t=T$ y la última unidad de tiempo de longitud no entera.

Para $h=2,3$ se tiene $w\ge c\sqrt\ell$ y $B=O_A(\Lambda^{C_A})=o(\sqrt\ell)$, por lo que todos los enteros $0\le b\le B$ son admisibles en [91, (3)]. Sea $u=\min(n,T-n)$. La cota resultante en el denominador es
$$
 \frac1{(1+w_-)^h(1+w_+)^h}
 \le C\ell^{-h/2}
         \left(\ell^{-h/2}+(1+u/(M+D))^{-h/2}\right).
$$
Se obtiene (4), incluso si la suma de índices es vacía. Si $d-a\ge h$ en $U$, la parte de la cadena anterior a $s$ usa filas a lo sumo $a$, la posterior a $t$ usa filas al menos $a+h$ y el peso interior está acotado por $B$. Como $l\le a\le r-h$, [91, §2] da $G_a(B)$. Esto sólo da una inclusión en la unión de eventos de [91] sobre los índices deterministas. La estimación de la suma de las probabilidades usa la ley exterior sin condicionar en $\mathcal G$.

Al agrupar los $n$ según la parte entera de $u$ hay a lo sumo dos por grupo. Para $H=M+D$ y $T\ge1$,
$$
 \sum_{0\le n<T}(1+u/H)^{-h/2}
  \le \begin{cases}
        C H(1+\log(2+T)),&h=2,\\
        C H,&h=3.
      \end{cases}
$$
Como $\lceil T\rceil\le 2m\ell$ y $\log(2+T)\le C_\nu\Lambda$, esto comprueba (5), en particular
$$
 \sum_n F_2(n)\le C m/\ell+C\Lambda^C/\ell,\qquad
 \sum_n F_3(n)\le C m/\ell^2+C\Lambda^C/\ell^{3/2}.
$$
La parte uniforme $m/\ell$ de la primera suma no lleva un factor de unión en $i$ ni un factor $B^4$ en las reparaciones aisladas, como se verifica a continuación.

## 3. Omisiones aisladas y esperas

### 3.1. Unidad interior

Sea $n\ge4D$, $n+1\le T-4D$. Un salto en la unidad que deja alguna fila sin visitar ya aumenta la etiqueta en al menos dos. Si el aumento de $p$ en $[n-D,n+1+D]$ es menor que tres, ese salto es el único de la ventana y es exactamente $i\to i+2$. En $[n-D,n-D/2]$ se toman todas las marcas de $i$ por optimalidad. En efecto cualquiera que faltara sería compatible con las etiquetas anterior y siguiente, también si no se hubiera recogido todavía ninguna marca. Hay al menos una por los huecos en $\mathcal G$.

El primer entero $q\ge1$ para el cual $[n-q,n]$ contiene alguna marca de $i+1$ cumple $q\le\lceil D/10\rceil\le D/2$ para $\ell$ grande. Al insertar la última marca de esa fila en el intervalo, de tiempo $u$, y retirar las de $i$ posteriores a $u$, se conserva alguna marca de $i$ y toda la cola desde la llegada $\tau$ a $i+2$. Los cortes $c_i,c_{i+1}$ antes de esta operación eran ambos $\tau$. Ahora $c_i=u$, $c_{i+1}=\tau$ y $\tau-u\le q+1\le D$.

Para cada $n,q$ **deterministas** sea $U_q=[n-q,n+1]$. Se usan los $l_q,r_q$ de esa ventana y los eventos $G_{i,q}(b)$ de [91] con $h=2$. Si la operación se realiza, la cadena original pasa en $U_q$ de $i$ a $i+2$, usa dentro a lo sumo $H_{i,q}\le3C'D\le B$ marcas y obliga a $G_{i,q}(H_{i,q})$. También obliga al vacío $Z_{i,q}$ porque $q$ fue el mínimo. Para la unidad de $n$, un mayorante común de la cuenta de omisiones aisladas más el número de marcas eliminadas en estas operaciones, para cualquier óptimo en $\mathcal G$, es
$$
 C_n=\sum_{1\le q\le D/2}\sum_{i=l_q}^{r_q-2}\sum_{b=0}^B
  (1+b)\mathbf1_{G_{i,q}(b)}
        \mathbf1_{\{H_{i,q}=b\}\cap Z_{i,q}} .
$$
La cuenta incluye candidatos que no llegan a usarse. Todo es una suma de variables de los relojes, sin selección previa de la ley de la cadena.

Cada primer indicador se mide con los relojes exteriores a $U_q$. El segundo depende sólo de los interiores y su media es común a las ternas de filas disponibles. No se pide independencia entre ternas, entre $q$ distintos ni entre $H_{i,q}$ y $Z_{i,q}$. Para $m\ge3$, por (4) a $q,b$ fijos,
$$
 \sum_{i=l_q}^{r_q-2}\Pr(G_{i,q}(b),H_{i,q}=b,Z_{i,q})
 \le C(1+b)^4 F_2(n)\,\Pr(H_{1,q}=b,\ Z_{1,q}).
$$
Para $m<3$ la suma es vacía. Se tiene $\Pr(Z_{1,q})=e^{-(q-1)}$, y dado ese vacío, $H_{1,q}$ es Poisson de media $3(q+1)-(q-1)=2q+4$. También vale para $q=1$. Los momentos hasta orden cinco están acotados por $C(1+q)^5$, como se ve desarrollando en factoriales descendentes. Así
$$
       \mathbb E C_n
       \le C F_2(n)\sum_{q\ge1}(1+q)^5 e^{-(q-1)}
       \le C'F_2(n).
$$
Este es el paso de (6). La condición de que exista una marca en el tramo añadido al aumentar $q-1$ a $q$ se puede retirar en el mayorante.

### 3.2. Extremo inicial

Si la primera etiqueta es $2$ y la cadena permanece allí hasta $2D$, toda marca de la fila $2$ en $[D,2D]$ se recoge, y hay al menos una. Para el primer entero $q$ con alguna marca de $1$ en $[0,q]$ se tiene $q\le D/2$. Insertar la primera y retirar las de $2$ anteriores preserva la fila $2$. El cambio del corte $c_1$ desde cero al instante insertado es $\le D$.

Para el cobro se toma $q$ fijo y $H_q$ la cuenta en $[0,q]$ de las filas $1,2$. Si la reparación corresponde a ese $q$, se requiere el vacío $Z_q$ de $1$ hasta $q-1$ y
$$
 L_{[1,m]}([q,T])-L_{[2,m]}([q,T])\le H_q .
$$
En efecto el libre global domina al primero del lado izquierdo y el testigo tiene peso a lo sumo $H_q$ más el segundo. El suceso de la diferencia a tolerancia fija $b$ es independiente de $(H_q,\mathbf1_{Z_q})$ porque no hay marcas en $q$ casi seguramente. Para $m\ge2$, por [91, (6)] con $h=1$ y $(T-q)/m\ge\ell/2$, su probabilidad es $\le C(1+b)\ell^{-1/2}$. Se puede limitar $b$ a $B$ en el acierto y para valores mayores del umbral de [91] también basta la cota trivial ajustando $C$.

El mayorante $C_{\rm ini}$ del costo se forma como en §3.1, sumando $(1+b)$ por el suceso de la diferencia, $H_q=b$ y $Z_q$. Como $\Pr(Z_q)=e^{1-q}$ y la media de la cuenta Poisson condicionada es $q+1$,
$$
 \mathbb E C_{\rm ini}\le C\ell^{-1/2}\sum_{q\ge1}(1+q)^2e^{1-q}
                \le C'\ell^{-1/2}.
$$

### 3.3. Extremo final

Si la última etiqueta es $m-1$ desde $T-2D$, la fila $m-1$ tiene todas sus marcas de $[T-2D,T-D]$ en el óptimo. Insertamos la última marca de $m$ en $[T-q,T]$ con $q$ mínimo y eliminamos sólo las marcas elegidas de $m-1$ posteriores a la insertada. El corte $c_{m-1}$ se mueve desde $T$ al instante insertado, por $\le D$. La condición exterior es ahora
$$
 L_{[1,m]}([0,T-q])-L_{[1,m-1]}([0,T-q])\le H_q',
$$
con $H_q'$ la cuenta de las dos últimas filas en $[T-q,T]$. El vacío se pide en la fila $m$ en $[T-q+1,T]$. Los mismos cálculos usando la otra supresión de [91, (6)] dan $C\ell^{-1/2}$. Para $m=1$ no hay reparaciones de extremos. Este razonamiento no invierte la convención del tiempo de salto de una trayectoria seleccionada.

## 4. Residuales y simultaneidad de las operaciones

### 4.1. Un mismo mayorante para todos los óptimos

Sea $R_\pi$ la cantidad de omisiones de un óptimo $\pi$ que quedan por reparar después de las operaciones de §3. Se construye una variable $\mathcal R$ común con $R_\pi\le\mathcal R$ para todos los óptimos en $\mathcal G$.

* Si quedan omisiones iniciales, $p(2D)\ge3$. Esto incluye el caso de empezar en $2$ y salir de allí antes de $2D$. En $[0,2D]$ la cadena usa a lo sumo $B$ marcas por (3), que se puede aplicar con $n=D$. En el resto sólo usa las últimas $m-2$ filas. Se carga $M+2$ veces el indicador de que el precio de retirar las dos primeras en $[2D,T]$ es $\le B$. La cantidad de filas iniciales omitidas está acotada incluso por $M-1$, pues tienen duración cero. En la salida se requiere $p(T-2D)\le m-2$ y se cobra igual usando $[0,T-2D]$ y las primeras $m-2$ filas. Para (3) en $[T-2D,T]$ sirve $n=\lfloor T-D\rfloor$. Sólo surgen estos casos para $m\ge3$. Las esperanzas son $\le C\Lambda^C/\ell$ por [91, (6)] con $h=2$ y $(T-2D)/m\ge\ell/2$.
* En las $O(D)$ unidades cerca de los extremos, se toma $U=[n,\min(n+1,T)]$. El salto que deja una fila sin visitar exige un cruce de al menos dos. Por (3) las omisiones de todos los saltos de una misma cadena en la unidad suman a lo sumo $M+1$, pues los grupos de etiquetas saltadas son disjuntos. Se carga ese factor por la unión de los $G_i(B)$ con $h=2$ para cada unidad. Aquí $F_2(n)\le 2/\ell$ y la suma de las esperanzas cuesta $C\Lambda^C/\ell$.
* En las unidades interiores se usa $U=[n-D,n+1+D]$. Si hay un salto residual que deja alguna fila sin visitar, el cruce de $U$ suma al menos tres, pues el cruce dos corresponde exactamente al caso aislado de §3.1. Se carga $M+1$ por la unión de los $G_i(B)$ con $h=3$ en cada unidad. El mismo argumento de disjunción acota el total de omisiones de una unidad. Por (4)–(5) el costo esperado es $\le C\Lambda^C(m/\ell^2+\ell^{-3/2})$.

La suma de estos mayorantes cumple
$$
              \mathbb E\mathcal R
                     \le C\Lambda^C(m/\ell^2+\ell^{-1}).
$$
Las uniones sólo dan condiciones necesarias en $\mathcal G$. Para la esperanza se usaron sus leyes sin condicionar. La suma de los mayorantes de §3, que denoto por $\mathcal C$, cumple por (5)–(6) y las dos puntas
$$
              \mathbb E\mathcal C
                 \le C(m/\ell+\ell^{-1/2})+C\Lambda^C/\ell .
$$

### 4.2. Compatibilidad de las intervenciones

Dos reparaciones interiores en $n<n'$ requieren $n'-n>D$, porque de otro modo el salto en $[n',n'+1)$ estaría en la ventana ampliada de $n$, contradiciendo el cruce dos. El primer cambio afecta sólo tiempos en $[n-D/2,n+1)$ y el segundo sólo tiempos en $[n'-D/2,n'+1)$. El tramo de conservación de la fila de partida del segundo, $[n'-D,n'-D/2]$, empieza a partir de $n+1$. Por tanto no fue modificado por el primero, incluso si la llegada del primero y la partida del segundo usan la misma fila. La marca de llegada del primero también queda fuera del segundo cambio.

La primera intervención interior posible tiene su tramo de conservación a partir de $3D$, y la última se completa a más tardar en $T-4D$. Las intervenciones en las puntas y sus tramos de conservación están dentro de $[0,2D]$ y $[T-2D,T]$, disjuntos para $\ell$ grande. Si $m=3$ y la cadena sólo usa la fila $2$, ambas reparaciones de puntas pueden corresponder y son compatibles. Para $m=2$ no pueden corresponder ambas a la vez.

Los cambios de los cortes se indicaron en §3. El corte anterior al de entrada en la fila recuperada en un salto interior está a más tardar en $n-D$, porque la cadena ya estaba en $i$ y no había otro cambio en la ventana. El corte siguiente se mantiene en $\tau$. En las puntas el nuevo corte se sitúa antes de $D$ o después de $T-D$, con sus tramos de conservación específicos. Los cortes modificados siguen siendo no decrecientes, contienen todas las nuevas marcas en sus intervalos cerrados y cada uno se desplazó en a lo sumo $D$. La nueva cadena conserva toda fila visitada inicialmente y agrega precisamente las reparadas.

### 4.3. Bloques finales y costo

Para $m\ge M$ se usan $\lfloor m/M\rfloor$ bloques con el resto incorporado al último. Para una altura $d\in[M,2M]$, el cambio de duración es a lo sumo $2D$, luego la nueva duración pertenece a $[d\ell/4,4d\ell]$ por la cota inicial $[d\ell/2,2d\ell]$. En el caso $m<M$ el único bloque conserva sus dos puntas exteriores y la duración $T$. En los bloques con alguna omisión residual el libre a los tiempos nuevos domina al peso modificado. Por [44, (4a)] se puede reemplazar el recorrido por visitas completas perdiendo a lo sumo $C M^2\Lambda$ por bloque. Las filas de las partes son disjuntas y las marcas no coinciden en tiempo, aun si un corte es el de una marca en una de las partes. Por tanto se pueden hacer los reemplazos sin afectar la admisibilidad de las partes conservadas.

Para todo óptimo $\pi$, el número de reemplazos finales es $\le R_\pi$. El número de omisiones de $\pi$ tratadas en §3 más las marcas eliminadas en ese paso se acotaron juntos por $\mathcal C$. Aplicando la construcción a un óptimo que realiza $N$ resulta en $\mathcal G$,
$$
                   (L-V)+N\le \mathcal C+(1+C M^2\Lambda)\mathcal R .
$$
No se necesita que esa elección sea independiente de ningún evento. Hay una selección medible por orden lexicográfico entre las subsecuencias de la lista finita de marcas.

En el fallo se tiene $N\le m$ y $L-V$ está entre cero y la cuenta total, de ley Poisson de media $m^2\ell$. Por Cauchy–Schwarz el costo esperado es $O_A(\ell^{2\nu+1-A/2})$. Se puede fijar $A>4\nu+6$ al inicio. Los términos $C\Lambda^C m/\ell^2$ y $C\Lambda^C/\ell$ son respectivamente $o(m/\ell)$ y $o(\ell^{-1/2})$ uniformemente en el rango. Esto da (1), incluido el caso $m=1$ en que puede omitirse la única fila sólo si no hay marcas.

## 5. OSBD, forma y dependencia de la comparación de leyes

Por [59, §2](59_transferencia_osbd.md), en los mismos relojes y a las puntas deterministas, las visitas completas son alcanzables desde la semilla y toda cadena del plano es admisible para el libre. Por lo tanto
$$
        V\le\max(0,h_G(T,m))\le L
$$
simultáneamente en los perfiles entre semilla y plano. Los tiempos deterministas no son marcas casi seguramente. El piso cero cubre el caso de inviabilidad.

Con $m=\lfloor\ell^4\rfloor$, el término de duración fija de [67, (1)](67_defecto_medio.md) a $\lambda=\ell$ permite reemplazar $m^{-1}\mathbb E(L-V)$ por $v(\ell)$ con error $O_\gamma(\ell^{-13/6-\gamma})$. La aplicación de (1) en ese grado da (2). El signo inferior se sigue del orden en la caja y los dos límites de forma.

**Alternativa para independizar (2) de la inducción en ley.** Por [revisión de 90, §§5.1–5.5](revision_90.md), usando la concavidad de la media temporal del libre, la concentración por eliminación de letras, [56, (1)–(2)](56_forma_de_visitas.md) y el límite estacionario de [67, §2],
$$
 0\le v(\ell)\le
    \frac{\mathbb E(L-V)}m+
          C\sqrt{\frac{\ell\log(2+m\ell)}m}+C e^{-c m\ell}.
$$
Para el mismo grado cuatro, el costo adicional es $o(\ell^{-1})$. La geometría de [90, §2] que usa [92] también se puede obtener del §5.4 de esa revisión con $M=\lceil C_A\Lambda\rceil$. En esa vía no intervienen la comparación browniana ni el umbral de [89]. Es una alternativa separada a la prueba revisada.

## 6. Consecuencia adicional sobre esperas largas

La cuenta de §3 da una estimación exponencial de la parte del costo debida a esperas o cuentas locales grandes. Para cada intervención aislada $e$ efectivamente realizada sobre una cadena $\pi$ en $\mathcal G$, sea $q_e$ la espera entera usada y $H_e$ la cuenta local de tres filas o de dos en las puntas. Existe $\alpha>0$ absoluto tal que
$$
 \mathbb E\left[
   \mathbf1_{\mathcal G}\max_{\pi\ \text{óptima}}
      \sum_{e\ \text{aislada de}\ \pi}
                     (1+H_e)e^{\alpha(q_e+H_e)}
             \right]\le C_\nu(m/\ell+\ell^{-1/2}).
$$
Basta multiplicar por $e^{\alpha(q+b)}$ cada sumando de los mayorantes de §3 con cuenta $b$. Dado el vacío, la media Poisson de $H$ es a lo sumo $2q+4$. Usando su generadora y los momentos factoriales, el nuevo sumando tras integrar en $H$ y cobrar el vacío es a lo sumo
$$
 C_\alpha(1+q)^5
       \exp\big(-(1-\alpha-2(e^\alpha-1))q\big)
$$
antes del factor $F_2(n)$ o $\ell^{-1/2}$ de la posición temporal. Para $\alpha=1/10$ la serie converge, de modo que las mismas sumas temporales dan la afirmación. En particular el costo esperado de las intervenciones aisladas con $q_e+H_e\ge x$ está acotado por $C_\nu e^{-x/10}(m/\ell+\ell^{-1/2})$. La afirmación conserva la excepción y la estimación separada de los residuales de §4, sin presuponer ninguna ley de independencia de las intervenciones elegidas.
