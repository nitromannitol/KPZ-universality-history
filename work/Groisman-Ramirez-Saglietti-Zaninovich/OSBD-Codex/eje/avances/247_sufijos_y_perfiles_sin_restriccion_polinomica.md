# Sufijos y perfiles sin restricción polinómica

**14 de diciembre de 2026. Objetivo B.** Reemplazamos [59, §§3–5] y la parte de costo logarítmico de [61] para ventanas de tiempo arbitrariamente grandes. Se usa un equilibrio de pendiente **fija** en la recta. Se indican los insumos interiores en §2. No se utiliza convergencia de las alturas.

## 1. Afirmación simultánea

Sea $t_*>2$ y $A>0$. Hay constantes $a,\delta>0$ absolutas y $C_A$ tales que, salvo un evento de los relojes de probabilidad $\le C_A t_*^{-A}$, se cumple lo siguiente. En todas las bandas enteras $[i,j]\subset[-t_*,t_*]$ de $m=j-i+1$ columnas y todos los intervalos de tiempo $I\subset[-t_*,t_*]$ de largo $t$ con
$$
                   t\ge C_A\log t_*,\qquad 1\le m\le\delta t ,
$$
hay acceso para visitas completas. Denotemos por $K[i,j](I)$ el máximo crudo con al menos una marca en cada una de esas columnas, con el convenio habitual $-\infty$ en inviabilidad. Para el intervalo de columnas vacío el valor es cero. Simultáneamente para $h,l$ enteros no negativos, $h+l\le m$,
$$
         K[i+h,j-l](I)
             \le K[i,j](I)-a(h+l)+C_A\log t_* .                  \tag{1}
$$
En cada extremo temporal se permite elegir incluir o excluir la marca, si la hay. Se pueden escoger los parámetros y los índices con los relojes. En (1) el precio por columna perdida es constante. No se afirma que sea del orden de $\sqrt\ell$ como en [61, (2)] para ventanas más pequeñas.

Sean $I'\subset I$ no vacío con longitud $t'$ y sean $t',m$ admisibles para la misma cota. Para OSBD [59, §1] en $[i,j]$ con perfil $S\le P\le F$, sea $H^P[i,j](J)$ su altura cruda en $j$ en el intervalo $J$. En el mismo acierto, ajustando constantes,
$$
 0\le H^P[i,j](J)-K[i,j](I')
          \le C_A(\log t_*+t-t')\qquad (I'\subset J\subset I).     \tag{2}
$$
Esto incluye $I=I'$ y elecciones del perfil según el ambiente. Las inclusiones de intervalos se entienden como inclusiones de conjuntos, también cuando tienen extremos numéricos iguales.

## 2. Un único equilibrio auxiliar

Utilizamos los siguientes resultados a una única pendiente $r_0<0$ interior de la [línea de densidad fija, tomo III](../../avances/objetivo_2/manuscrito_forma.md), versión 1c082de9ff1a19bb leída el 14 de diciembre. Los capítulos 57 y 88, (BernsteinLibre) y (CorrienteLibre), dan una entrada estacionaria ordinaria con incrementos de altura de media $-r_0$ independiente de los Poisson posteriores. Si $V_p(u)$ son sus alturas, hay $d,C>0$ fijos tales que
$$
 \begin{split}
 \Pr\big\{|V_{p-n}(u)-V_p(u)-nr_0|>x\big\}
     &\le C\exp[-d\min(x^2/n,x)],\\
 \Pr\big\{|V_p(t)-V_p(0)-t v(r_0)|>x\big\}
     &\le C\exp[-d\min(x^2/t,x)] .                               \tag{3}
 \end{split}
$$
Aquí $n\ge1$ es entero, $u\ge0$, $t\ge1$ son deterministas y $x\ge0$. En particular la primera fila vale en la entrada y la salida. Se tiene $v(r_0)>1$ por III.57 o por [208, §2] eligiendo $r_0$ suficientemente negativo. Se fija cualquier $r_0$ así en el rango interior. No se le hace tender a $-\infty$.

El [dictamen del tomo III](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a, apartados 53–60, 86–91 y dictamen final, es favorable en pendientes interiores. El cap. 88 antecede a la identificación de la curvatura puntual, con referencias al control de puentes de esa línea. La comparación de III.76 con [167]–[168] trata otro método de desviaciones y no utiliza el resultado de esta nota. Sólo entran aquí las dos cotas a parámetros fijos y estacionariedad. Se puede leer toda la prueba como implicación de (3) en un único equilibrio. No se toma una constante uniforme del otro manuscrito al aproximarse al eje, ni se usa allí el límite de semilla para esta conclusión.

## 3. Un cruce que compara todos los sufijos

Fijemos por ahora la banda y un intervalo temporal deterministas, con $t\ge1$ y $m\le2\delta t$, y revirtamos tiempo y columnas, enviando $i$ a $-i$ y $j$ a $-j$. Las cadenas de visitas completas bajo inversión siguen siendo cadenas de visitas completas y conservan el premio. Pueden incluir todas las marcas de cada fila entre sus propios cortes. En los relojes invertidos en $[0,t]$ propagamos la entrada de §2. Denotamos por $p=-i$ la fila terminal en esos relojes. Los orígenes de los óptimos de $V_p(t)$ pertenecen casi seguramente a una lista finita, por el cono de marcas al retroceder siempre que se pueda, de longitud de ley Poisson de media $t$.

Afirmamos que salvo probabilidad $\le C e^{-d' t}$ todo óptimo de $V_p(t)$ parte de $k<-j$. Sea $\varepsilon=(v(r_0)-1)/5$. Por (3),
$$
 V_p(t)-V_p(0)\ge(1+4\varepsilon)t,\qquad
       \max_{-j\le k\le p}\{V_k(0)-V_p(0)\}\le\varepsilon t
$$
con ese costo, pues la deriva $r_0$ de los incrementos hacia la izquierda es negativa y $m\le t$. La ganancia de una cadena desde cualquiera de esas filas está acotada por el libre en las $m$ filas. Su centro es $t+2\sqrt{tm}\le(1+\varepsilon)t$ si $2\sqrt{2\delta}\le\varepsilon$. Superar $(1+2\varepsilon)t$ cuesta $\le C e^{-d't}$ por [113, (1)], pues el desplazamiento en unidades de cola es de orden $\sqrt t\,m^{1/6}$, y su producto por $m^{1/3}$ podría ser menor que $t$ si $m$ es muy chico. Para tener la cota exponencial en $t$ en todos los casos se **amplía primero** a $\lceil2\delta t\rceil$ filas de Poisson, usando monotonicidad. Se elige $\delta$ con $2\sqrt{3\delta}<\varepsilon$ y $3\delta<1$ y se toma $t\ge1/\delta$. Las dos potencias del exponente en [113, (1)] son entonces de orden $t$. Los valores acotados de $t$ se cubren por ajuste de constantes. Esto prueba la afirmación.

Sea $h<m$ y consideremos una cadena de visitas óptima $Q$ entre $-j$ y $p-h$ en los relojes invertidos, si existe. Sea $P$ una óptima para $V_p(t)$ con origen $k<-j$. Ambas tienen marcas en todas las filas de $-j$ a $p-h$. Se les pueden asignar intervalos de permanencia consecutivos, cortando en los huecos entre la última marca tomada de una fila y la primera tomada en la otra. Para $Q$ tomamos como extremos $0,t$. Elegimos los cortes interiores fuera de las marcas. Al recorrer las filas comunes, el extremo izquierdo de $P$ en la primera fila queda después del de $Q$ y el derecho de $P$ en la última queda antes o a la par del de $Q$. Hay una primera fila con extremo derecho de $P$ menor o igual que el de $Q$. El intervalo de $P$ en esa fila está contenido en el de $Q$. Una marca de $P$ en él también pertenece a $Q$, pues de lo contrario se podría aumentar el óptimo de visitas.

Intercambiamos las colas después de esa marca. La cadena desde $k$ es admisible para $V_{p-h}(t)$, incluido el pago de la entrada, según [59, §2]. La otra realiza al menos una visita en cada fila de $-j$ a $p$. La suma de sus premios es la misma. En las coordenadas originales,
$$
   K[i+h,j](I)-K[i,j](I)\le V_{p-h}(t)-V_p(t).
$$
Por la primera cota de (3) y la suma sobre $h\ge1$ se obtiene, salvo probabilidad $C e^{-d't}+C e^{-d''x}$, la cota $r_0 h/2+x$ para cada diferencia finita, simultáneamente en $0\le h<m$, para $x\ge0$. En efecto el desvío $x+|r_0|h/2$ cuesta $\le C e^{-d''(h+x)}$. La existencia de $P$ ya implica la de una cadena de visitas completas. El fallo de este enunciado sobre los pesos de visitas solos se acota por la misma probabilidad, por proyección desde la ley aumentada. No se necesita compartir entradas entre cajas distintas.

Para $h=m$ basta pedir $K[i,j](I)\ge t/4$, que se cumple salvo probabilidad $Ce^{-d't}$ al reducir $\delta$. Se visitan las $m$ filas en orden con el primer reloj disponible de cada una, sumando $m$ exponenciales independientes de tasa uno en tiempo $\le t/2$, y se toman todas las marcas de la última en la segunda mitad. Se usan Chernoff para esa suma y la cola inferior del Poisson de media $t/2$. Podemos tomar $a=\min(|r_0|/2,1/4)$ y suponer $2\delta<1/4$. Por simetría de las cadenas de visitas bajo inversión se tiene la misma conclusión para quitar filas al final.

## 4. Simultaneidad y cambios de duración

Para pasar a tiempos reales tomamos una malla determinista de paso $\Delta=t_*^{-A-6}$ en $[-2t_*,2t_*]$. Fuera de un evento de probabilidad $\le C t_*^3\Delta$ cada celda contiene a lo sumo una marca, contando todas las columnas del enunciado. Se usa la esperanza del número de pares. Casi seguramente no hay marcas en los puntos de la malla. Todo intervalo de longitud $\ge C_A\log t_*$ con los extremos admitidos se representa por otro de malla, desplazando los extremos a lo sumo $\Delta$, con **exactamente la misma lista** de marcas. Sigue valiendo $m\le2\delta |I_{\rm nuevo}|$. Unimos sobre los a lo sumo $C t_*^{2A+16}$ pares de columnas y de tiempos de malla, con $x=C'_A\log t_*$ y umbrales de duración de malla $\ge(C_A/2)\log t_*$. Así hay acceso simultáneo y ambas cotas de §3. Aplicamos primero el recorte de la izquierda y luego el de la derecha a la banda que queda. El caso vacío está incluido en el recorte unilateral de todas las columnas. Se obtiene (1).

En cada intervalo de duración $D\ge0$ de la ventana, toda cadena no vacía con pasos de columna cero o uno cobra a lo sumo $C_A(\log t_*+D)$, salvo el mismo orden de fallo simultáneo. Para un intervalo de malla y una palabra dada de $n$ columnas se eligen las marcas sucesivas en los primeros tiempos disponibles. Esperar a esas marcas lleva una suma de $n$ exponenciales independientes de tasa uno por la propiedad de Markov fuerte, incluso con repeticiones de la misma columna. Es la primera terminación posible. La probabilidad de que quepa es a lo sumo $e^{3D}4^{-n}$, aplicando Chernoff. Hay a lo sumo $C t_*2^n$ palabras de longitud $n$ con los dos pasos admitidos. Se elige $n=\lceil C_A(\log t_*+D)\rceil$, se une sobre los intervalos de malla y se extiende por inclusión a los restantes, pagando $2\Delta$ en duración.

Una cadena de OSBD para $J$ cobra una entrada no positiva, y sus marcas en $I'$ están en una banda consecutiva, posiblemente vacía, visitando todas las columnas de esa banda. Sus marcas fuera de $I'$ ocupan a lo sumo dos partes de duración total $\le t-t'$. Aplicamos (1) y la cota de las palabras. La cota inferior de (2) sigue realizando las visitas completas desde la semilla.

## 5. Alcance para los campos

Tomemos sólo $K,\ell\to\infty$ deterministas, $T=K\ell$, $s_K=\sqrt\ell K^{1/3}$ y $w_K=2\ell K^{2/3}$. En cada compacto de $U$ los campos [58, (1)], [59, (1)] y [209, (1)] tienen filas en una ventana de tamaño $O(K)$ y tiempos en una de tamaño $O(T)$, con duraciones comparables a $T$. Así (2) con $t_*=C T$ da un costo simultáneo de perfiles, convenciones y perturbaciones de tiempo $\le D_K=o(s_K)$ de orden
$$
                 O\big((\log(2+T)+D_K)/s_K\big)=o(1)
$$
en las unidades normalizadas de cada uno, con fallo $O_A(T^{-A})$. Para comparar dos realizaciones en la misma banda se toma un subintervalo común y un intervalo contenedor con longitudes que difieren a lo sumo en $4D_K$ e inclusión estricta de los extremos cuando haga falta. Se usan los tiempos nominales en el centro. El mismo argumento sirve en la caja de $k$ columnas de [59, (3)] con $K=k$. El cambio de $k$ columnas a $k-1$ avances en el argumento de la forma cuesta $O(\sqrt\ell)$ por [208, (3)–(4)].

En particular, en cualquier sucesión, si se tiene la convergencia acoplada uniforme en compactos de **uno** de los campos siguientes, se tiene la de los tres con los mismos relojes. Se refiere al supremo en probabilidad frente a un único paisaje continuo, reflejado como en [209] en el tercero.

- Visitas de [58, (1)].
- Semilla de [59, (1)] con $\tau=w_K$, $\sigma=s_K$.
- Semilla en tiempos físicos de [209, (1)] con índices nominales.

En todos los casos de OSBD se obtiene simultaneidad sobre los perfiles $S\le P\le F$, elegibles con el ambiente, en las convenciones recién indicadas. Para el segundo se admiten además $\tau/w_K,\sigma/s_K\to1$, usando $\tau$ en el centro. Para el tercero se admiten errores de $o(K^{2/3})$ columnas en cada índice, usando el avance efectivo en el centro. Las tolerancias están acotadas por sucesiones deterministas. Se incluye convergencia en ley de las interpolaciones de [58, §5] para cualquier selección medible.

En efecto, representemos cada caja nominal $((u,i);(v,j))$ usando la banda **cerrada** de columnas $[i,j]$ y el centro
$$
                        b_\ell(v-u)+c_\ell(j-i),\qquad
                    c_\ell=g(\ell)-\ell b_\ell.
$$
El valor de visitas completas se representa en [58] con la primera punta $((u-(i-1)\ell)/w_K,(i-1+1/2)/K)$ y la segunda $((v-j\ell)/w_K,(j+1/2)/K)$. El centro de [58] suma $c_\ell$ al escrito, pues allí las columnas son abiertas por la izquierda. La semilla de [59] se representa en $((u-i\ell)/w_K,i/K)$ y $((v-j\ell)/w_K,j/K)$, con el centro escrito. En [209] tomamos $((i-Ku/T)/(2K^{2/3}),u/T)$ y la punta correspondiente con $j,v$. Éstas dan las columnas exactas y el mismo centro.

Al empezar con un campo dado, se toman sus tiempos nominales y las columnas efectivas. La diferencia con el centro escrito es $\le C\sqrt\ell$ por [208, (4)], incluido el redondeo de [59, (5)], que es algebraico. Las coordenadas de cada representación están a $o(1)$ de las iniciales, con la reflexión de espacio cuando cambia la unidad. Para verlo, en la primera punta se comparan $i/K$ y $u/T$, cuya diferencia es $O(K^{-1/3})$ en compactos. Las coordenadas espaciales $(u-i\ell)/w_K$ e $(i-Ku/T)/(2K^{2/3})$ son opuestas. Desplazar la columna en uno cuesta $O(K^{-2/3})$, y los errores admitidos en la tercera carta cuestan $o(1)$ en esa comparación. Lo mismo en la segunda punta. Se aplica la convergencia supuesta en un compacto ligeramente ampliado, (2), la continuidad uniforme del paisaje allí y $c_\ell/s_K=O(K^{-1/3})$. El paso a interpolaciones se sigue por convexidad y la misma continuidad. El control simultáneo se puede medir con los dos perfiles extremos y las listas finitas de marcas, como en [58, §5] y [59].

Este paso elimina la dependencia del grado en el **traslado** de los límites y en la comparación puntual de perfiles. La ley central de uno de los campos o de la altura puntual para toda sucesión sigue por demostrar. No se ha afirmado una tasa de convergencia al paisaje en dominios crecientes.
