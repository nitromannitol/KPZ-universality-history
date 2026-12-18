# Perfiles y contactos de OSBD cerca del eje

**Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes**

**Manuscrito de investigación · Tomo VIII · 14 de diciembre de 2026**

## Resumen

El teorema del tomo I centra la altura con la forma exacta y obtiene el directed landscape en compactos cuando el número de filas crece a lo sumo como una potencia fija del tiempo por fila. Estudiamos dos pasos para retirar la restricción de grado.

Primero controlamos la diferencia entre la regla de visitas, la semilla y el plano en todas las ventanas de baja densidad suficientemente largas. La comparación vale para cualquier ritmo de crecimiento. Deja por probar la ley central de un solo campo en el rango que falta.

Luego medimos la contribución de los contactos de dos trayectorias al coeficiente de varianza espacial. Se obtiene una cota decreciente para el exceso integrado sobre edades que pueden crecer exponencialmente en una potencia del tiempo por fila. La cola de edades sigue abierta.

Se emplean insumos interiores puntuales según [247, §2], [254, §1], [255, §3] y [257, §2]. Sigue en curso la auditoría integral de la línea de densidad fija.

## Modelo y dos escalas

Trabajamos con relojes independientes de tasa uno y actualización $h_i\gets1+\max(h_i,h_{i-1})$. Para la altura tomamos $k$ columnas en tiempo $t=k\ell$ con $k,\ell\to\infty$, centro $kg(\ell)$ de [56] y escala $\sqrt\ell\,k^{1/3}$. Para el campo usamos $K,\ell\to\infty$ y las unidades
$$
        T=K\ell,\qquad w_K=2\ell K^{2/3},\qquad
                   s_K=\sqrt\ell\,K^{1/3}.
$$
Entre tiempos $u,v$ y columnas $i,j$ el centro para los avances es
$$
          b_\ell(v-u)+(g(\ell)-\ell b_\ell)(j-i),\qquad
                          b_\ell\in\partial^+g(\ell).
$$
Al contar las columnas de la banda cerrada se agrega una unidad de $g(\ell)-\ell b_\ell=O(\sqrt\ell)$. En el cambio de cartas de [247, §5] se controla este costo antes de pasar al límite.

## Qué implica el traslado

Fijamos el mismo apoyo $b_\ell$ en las tres cartas. Si uno de los campos crudos de visitas de [58], semilla de [59] o semilla en tiempos físicos de [209] converge al paisaje en un acoplamiento, con el supremo en probabilidad en cada compacto de $s<t$, los tres convergen de ese modo en el mismo acoplamiento. La última carta lleva reflexión espacial. Para OSBD se admite cualquier perfil entre semilla y plano, incluso elegido con el ambiente, y se conserva el límite en ley para las interpolaciones de [58].

## Un equilibrio para todas las ventanas

En [247] usamos el cruce de los óptimos en el ambiente invertido y un equilibrio de pendiente negativa fija. En ventanas de radio $t_*$, para intervalos de longitud mayor que $C_A\log t_*$ con razón de columnas por tiempo suficientemente chica, la pérdida al cambiar de perfil está acotada por $C_A\log t_*$. El suceso simultáneo tiene probabilidad de fallo $O_A(t_*^{-A})$. En un compacto del campo se toma $t_*$ proporcional a $T$. El precio es despreciable frente a $s_K$, sin una comparación polinómica entre $K$ y $\ell$.

## La varianza espacial

Para el equilibrio ordinario se escribe $\eta_i=h_{i-1}-h_i$, $\rho=\mathbb E\eta_i<0$, $v(\rho)=1+\mathbb E\eta_i^+$ y $c=v'(\rho)$. El coeficiente $\chi(\rho)$ es el límite de la varianza de la suma de $n$ gradientes dividida por $n$. Bajo las identidades interiores precisadas en [254, §1], para los destinos en $0,n$ al tiempo cero,
$$
        c\chi(\rho)=v(\rho)+2\lim_{n\to\infty}\int D\,d\lambda,
                     \qquad \int(B-E)\,d\lambda=v(\rho)-1.
$$
Aquí $D$ y $B-E$ son los pesos no negativos de [254]. La integral suma sobre aristas, integra el tiempo pasado y promedia en la ley ordinaria. Para $\rho=r(c)$ y $M=c^{-1/2}\to\infty$, se tiene $v-1\sim1/M$. El equivalente buscado en estas convenciones es $\chi\sim1/c$.

## Control del exceso

En [254] se fuerza una palabra de marcas ordinarias para que en otro instante de ensayo se tenga $B=1$ y $E=0$. Esto excluye la separación elegida en ese ensayo. Al restringir $1+\eta_i^+$ y la cantidad de marcas del cono reciente a valores $\le L$, el costo de transferir el peso $D$ es a lo sumo $(CL)^{CL}$. En [255] se prueba la rareza de gradientes positivos grandes bajo las medidas de candidatos. En [256] se agregan marcas sobre un solo óptimo en tiempos en que el predecesor no supera a la fila ocupada. La selección depende de los relojes. En [257] se acota la masa de los fallos bajo la medida de candidatos cuando escasean los tiempos admisibles.

## Límite del control por edades

Escribamos $d\lambda_N$ para la restricción al intervalo $(-N,0)$. Con $b,\kappa>0$ suficientemente pequeños y $M$ grande, [258] prueba
$$
 \sup_{n\ge1,\ 0<N\le\exp(M^\kappa)}
    \int D\,d\lambda_N
        \le C\exp\left(-\frac{b\log M}{\log\log M}\right).
$$
El horizonte puede crecer con $M$. Sin embargo, a $M$ fijo toda edad finita contribuye cero en el límite de separación $n\to\infty$ de la identidad de varianza. La estimación faltante para la cola es [258, (4)]. Incluso un control completo de la varianza requeriría pasos adicionales para concluir la ley de semilla.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[DFE]** OSBD a densidad fija, tomo I. Equilibrio, versión 2e10e3e000ea06df. Dictamen de la edición edcb723099e1a333. Las dependencias puntuales se enumeran en [254].

* **[DFF]** OSBD a densidad fija, tomo III. Forma y curvatura, versión 1c082de9ff1a19bb. Dictamen de la edición ccadfc8c44ba228a. En [247] se usan las cotas del capítulo 88 a una sola pendiente.

* **[DFP]** OSBD a densidad fija. Prueba reunida, versión 7aee037f6303ef62, §§79–81 y parte VI. Consultada para [254]–[256].

* **[F]** Línea de densidad fija. *OSBD a densidad fija. Bernstein en equilibrio y apertura de la interfaz*. Versión f9f0033dcfd40ca4. En [255] se precisa el uso del testigo de gradiente a una pendiente fija.

## Índice de la demostración

### I. Perfiles y cartas del campo

- [247 · Sufijos y perfiles sin restricción polinómica](#capitulo-247)

### II. El exceso de contacto

- [254 · Exceso de contacto con gradiente y cono acotados](#capitulo-254)
- [255 · Rareza relativa uniforme para la parte positiva de los gradientes](#capitulo-255)

### III. Inserción y control de edades

- [256 · Amplificación sobre un solo óptimo entrante en la arista](#capitulo-256)
- [257 · Losas aptas para amplificar y comparadores de semilla lejanos](#capitulo-257)
- [258 · Exceso de contacto hasta edades exponenciales en una potencia de la pendiente](#capitulo-258)

---

<a id="capitulo-247"></a>

## [247] Sufijos y perfiles sin restricción polinómica

Reemplazamos [59, §§3–5] y la parte de costo logarítmico de [61] para ventanas de tiempo arbitrariamente grandes. Se usa un equilibrio de pendiente **fija** en la recta. Se indican los insumos interiores en §2. No se utiliza convergencia de las alturas.

### 1. Afirmación simultánea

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

### 2. Un único equilibrio auxiliar

Utilizamos los siguientes resultados a una única pendiente $r_0<0$ interior de la línea de densidad fija, tomo III [DFF], versión 1c082de9ff1a19bb leída el 14 de diciembre. Los capítulos 57 y 88, (BernsteinLibre) y (CorrienteLibre), dan una entrada estacionaria ordinaria con incrementos de altura de media $-r_0$ independiente de los Poisson posteriores. Si $V_p(u)$ son sus alturas, hay $d,C>0$ fijos tales que
$$
 \begin{split}
 \Pr\big\{|V_{p-n}(u)-V_p(u)-nr_0|>x\big\}
     &\le C\exp[-d\min(x^2/n,x)],\\
 \Pr\big\{|V_p(t)-V_p(0)-t v(r_0)|>x\big\}
     &\le C\exp[-d\min(x^2/t,x)] .                               
 \end{split} \tag{3}
$$
Aquí $n\ge1$ es entero, $u\ge0$, $t\ge1$ son deterministas y $x\ge0$. En particular la primera fila vale en la entrada y la salida. Se tiene $v(r_0)>1$ por III.57 o por [208, §2] eligiendo $r_0$ suficientemente negativo. Se fija cualquier $r_0$ así en el rango interior. No se le hace tender a $-\infty$.

El dictamen del tomo III [DFF], ccadfc8c44ba228a, apartados 53–60, 86–91 y dictamen final, es favorable en pendientes interiores. El cap. 88 antecede a la identificación de la curvatura puntual, con referencias al control de puentes de esa línea. La comparación de III.76 con [167]–[168] trata otro método de desviaciones y no utiliza el resultado de esta nota. Sólo entran aquí las dos cotas a parámetros fijos y estacionariedad. Se puede leer toda la prueba como implicación de (3) en un único equilibrio. No se toma una constante uniforme del otro manuscrito al aproximarse al eje, ni se usa allí el límite de semilla para esta conclusión.

### 3. Un cruce que compara todos los sufijos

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

### 4. Simultaneidad y cambios de duración

Para pasar a tiempos reales tomamos una malla determinista de paso $\Delta=t_*^{-A-6}$ en $[-2t_*,2t_*]$. Fuera de un evento de probabilidad $\le C t_*^3\Delta$ cada celda contiene a lo sumo una marca, contando todas las columnas del enunciado. Se usa la esperanza del número de pares. Casi seguramente no hay marcas en los puntos de la malla. Todo intervalo de longitud $\ge C_A\log t_*$ con los extremos admitidos se representa por otro de malla, desplazando los extremos a lo sumo $\Delta$, con **exactamente la misma lista** de marcas. Sigue valiendo $m\le2\delta |I_{\rm nuevo}|$. Unimos sobre los a lo sumo $C t_*^{2A+16}$ pares de columnas y de tiempos de malla, con $x=C'_A\log t_*$ y umbrales de duración de malla $\ge(C_A/2)\log t_*$. Así hay acceso simultáneo y ambas cotas de §3. Aplicamos primero el recorte de la izquierda y luego el de la derecha a la banda que queda. El caso vacío está incluido en el recorte unilateral de todas las columnas. Se obtiene (1).

En cada intervalo de duración $D\ge0$ de la ventana, toda cadena no vacía con pasos de columna cero o uno cobra a lo sumo $C_A(\log t_*+D)$, salvo el mismo orden de fallo simultáneo. Para un intervalo de malla y una palabra dada de $n$ columnas se eligen las marcas sucesivas en los primeros tiempos disponibles. Esperar a esas marcas lleva una suma de $n$ exponenciales independientes de tasa uno por la propiedad de Markov fuerte, incluso con repeticiones de la misma columna. Es la primera terminación posible. La probabilidad de que quepa es a lo sumo $e^{3D}4^{-n}$, aplicando Chernoff. Hay a lo sumo $C t_*2^n$ palabras de longitud $n$ con los dos pasos admitidos. Se elige $n=\lceil C_A(\log t_*+D)\rceil$, se une sobre los intervalos de malla y se extiende por inclusión a los restantes, pagando $2\Delta$ en duración.

Una cadena de OSBD para $J$ cobra una entrada no positiva, y sus marcas en $I'$ están en una banda consecutiva, posiblemente vacía, visitando todas las columnas de esa banda. Sus marcas fuera de $I'$ ocupan a lo sumo dos partes de duración total $\le t-t'$. Aplicamos (1) y la cota de las palabras. La cota inferior de (2) sigue realizando las visitas completas desde la semilla.

### 5. Alcance para los campos

Tomemos sólo $K,\ell\to\infty$ deterministas, $T=K\ell$, $s_K=\sqrt\ell K^{1/3}$ y $w_K=2\ell K^{2/3}$. En cada compacto de $U$ los campos [58, (1)], [59, (1)] y [209, (1)] tienen filas en una ventana de tamaño $O(K)$ y tiempos en una de tamaño $O(T)$, con duraciones comparables a $T$. Así (2) con $t_*=C T$ da un costo simultáneo de perfiles, convenciones y perturbaciones de tiempo $\le D_K=o(s_K)$ de orden
$$
                 O\big((\log(2+T)+D_K)/s_K\big)=o(1)
$$
en las unidades normalizadas de cada uno, con fallo $O_A(T^{-A})$. Para comparar dos realizaciones en la misma banda se toma un subintervalo común y un intervalo contenedor con longitudes que difieren a lo sumo en $4D_K$ e inclusión estricta de los extremos cuando haga falta. Se usan los tiempos nominales en el centro. El mismo argumento sirve en la caja de $k$ columnas de [59, (3)] con $K=k$. El cambio de $k$ columnas a $k-1$ avances en el argumento de la forma cuesta $O(\sqrt\ell)$ por [208, (3)–(4)].

En particular, en cualquier sucesión, si se tiene la convergencia acoplada uniforme en compactos de **uno** de los campos siguientes, se tiene la de los tres con los mismos relojes. Se refiere al supremo en probabilidad frente a un único paisaje continuo, reflejado como en [209] en el tercero.

* Visitas de [58, (1)].
* Semilla de [59, (1)] con $\tau=w_K$, $\sigma=s_K$.
* Semilla en tiempos físicos de [209, (1)] con índices nominales.

En todos los casos de OSBD se obtiene simultaneidad sobre los perfiles $S\le P\le F$, elegibles con el ambiente, en las convenciones recién indicadas. Para el segundo se admiten además $\tau/w_K,\sigma/s_K\to1$, usando $\tau$ en el centro. Para el tercero se admiten errores de $o(K^{2/3})$ columnas en cada índice, usando el avance efectivo en el centro. Las tolerancias están acotadas por sucesiones deterministas. Se incluye convergencia en ley de las interpolaciones de [58, §5] para cualquier selección medible.

En efecto, representemos cada caja nominal $((u,i);(v,j))$ usando la banda **cerrada** de columnas $[i,j]$ y el centro
$$
                        b_\ell(v-u)+c_\ell(j-i),\qquad
                    c_\ell=g(\ell)-\ell b_\ell.
$$
El valor de visitas completas se representa en [58] con la primera punta $((u-(i-1)\ell)/w_K,(i-1+1/2)/K)$ y la segunda $((v-j\ell)/w_K,(j+1/2)/K)$. El centro de [58] suma $c_\ell$ al escrito, pues allí las columnas son abiertas por la izquierda. La semilla de [59] se representa en $((u-i\ell)/w_K,i/K)$ y $((v-j\ell)/w_K,j/K)$, con el centro escrito. En [209] tomamos $((i-Ku/T)/(2K^{2/3}),u/T)$ y la punta correspondiente con $j,v$. Éstas dan las columnas exactas y el mismo centro.

Al empezar con un campo dado, se toman sus tiempos nominales y las columnas efectivas. La diferencia con el centro escrito es $\le C\sqrt\ell$ por [208, (4)], incluido el redondeo de [59, (5)], que es algebraico. Las coordenadas de cada representación están a $o(1)$ de las iniciales, con la reflexión de espacio cuando cambia la unidad. Para verlo, en la primera punta se comparan $i/K$ y $u/T$, cuya diferencia es $O(K^{-1/3})$ en compactos. Las coordenadas espaciales $(u-i\ell)/w_K$ e $(i-Ku/T)/(2K^{2/3})$ son opuestas. Desplazar la columna en uno cuesta $O(K^{-2/3})$, y los errores admitidos en la tercera carta cuestan $o(1)$ en esa comparación. Lo mismo en la segunda punta. Se aplica la convergencia supuesta en un compacto ligeramente ampliado, (2), la continuidad uniforme del paisaje allí y $c_\ell/s_K=O(K^{-1/3})$. El paso a interpolaciones se sigue por convexidad y la misma continuidad. El control simultáneo se puede medir con los dos perfiles extremos y las listas finitas de marcas, como en [58, §5] y [59].

Este paso elimina la dependencia del grado en el **traslado** de los límites y en la comparación puntual de perfiles. La ley central de uno de los campos o de la altura puntual para toda sucesión sigue por demostrar. No se ha afirmado una tasa de convergencia al paisaje en dominios crecientes.

---

<a id="capitulo-254"></a>

## [254] Exceso de contacto con gradiente y cono acotados

En la convención de densidad fija el exceso buscado es $c\chi-v$. Mostramos por una modificación local que, uniformemente en la separación de los destinos, cualquier exceso que persista al eje debe escapar a valores grandes de dos variables locales en la medida de contacto.

### 1. Insumos y cuantificadores

Consultamos en sólo lectura el tomo I de densidad fija [DFE], versión 2e10e3e000ea06df, caps. 1, 3, 14, 19 y 21, el tomo III [DFF], 1c082de9ff1a19bb, caps. 101–103, y la prueba reunida [DFP], 7aee037f6303ef62, §§79.2–79.4. Los dictámenes de la edición, equilibrio [DFE], edcb723099e1a333, y forma [DFF], ccadfc8c44ba228a, son favorables en compactos interiores con las hipótesis indicadas allí. El primero emplea (CU) y el segundo la da en el interior. La auditoría integral ulterior de esa línea sigue en curso. Separamos las implicaciones desde esas entradas. La comparación que sigue no usa curvatura ni convergencia al paisaje. La hipótesis de coalescencia para cada par a pendiente fija es la de I.21 §1, anterior a la comparación de etiquetas. No se usa B para probarla.

Sea $\mu_\rho$ el equilibrio ordinario, en una pendiente interior $\rho<0$, con relojes de tasa uno posteriores a cada corte independientes de la entrada. Las alturas $h_i$ se anclan antes de la losa en cada cálculo, $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$, $v=\mathbb E f_i$. Fijamos destinos $a=0,b=n$ en tiempo cero, $n\ge1$ entero. Usamos
$$
        \int Y\,d\lambda=\int_{-\infty}^0\mathbb E\sum_i Y(i,u)\,du
$$
en la ley ordinaria. En $u$ y la arista $i,j=i+1$ usamos las alturas previas y escribimos $P_k,Q_k$ para los premios futuros hacia $a,b$ desde $k$, con $-\infty$ sin acceso. Los valores originales son $F,G$. Usamos los símbolos locales de I.3. Para un vector de alturas finales en los dos destinos, los superíndices indican marcas añadidas en $u$ y el orden de proceso. Sean
$$
 H^{\rm vec}=h^{ji}=h^i\vee h^j,\quad X=H^{\rm vec}-h^j,\quad
 d=h^{ij}-H^{\rm vec},\qquad r=(d_b-d_a)^+,
$$
$$
 B=\min\{r,(X_a-X_b)^+\},\quad
 D=\sum_{z=0}^{r-1}\min(X_a,X_b+z),\qquad I=D+B/2 .
$$
Sea $E$ el indicador de que al añadir sólo $j$ se produce allí la separación elegida de los dos caminos, como en I.14, con desempate inferior. Justo antes deben estar ambos en $i$, y después en $i,j$. En particular $E=1$ exige $h_i\ge h_j$. Usamos
$$
     B\ge E,\qquad \int E\,d\lambda=1,\qquad
     \int B\,d\lambda=v,\qquad \int D\,d\lambda=D_n(\rho).
                                                                    \tag{1}
$$
Son respectivamente (Borrar) de I.14, Mecke y coalescencia a cada $n$ fijo en I.21 §1, e I.3 §1. En particular **la medida no negativa de densidad $B-E$ tiene masa $v-1$**. Bajo I.19, (VarLim), en la convención $\chi(\rho)=\lim_N\operatorname{Var}(\sum_{j=1}^N\eta_j)/N$ y $c=v'(\rho)$,
$$
                     c\chi(\rho)=v+2\lim_{n\to\infty} D_n(\rho).  \tag{2}
$$
Para (1) y (2) sólo se necesitan resultados a cada pendiente fija. No se extrapola una constante de sus demostraciones.

### 2. El truncamiento local

Sea $k_i(u)$ el número de marcas en $(u-1,u)$ desde las cuales sale una cadena **de dependencia** que llega a la fila $i$ o $j$ en $u$, con pasos de módulo $\le1$ en filas, tiempos estrictamente crecientes y permitiendo como último paso el que llega al punto ficticio. Se cuentan sólo marcas reales. Son finitas casi seguramente, por la cuenta factorial de cadenas de un largo dado hacia dos puntas en una unidad. Es la versión con dos puntas del conjunto de §79.3 de la prueba reunida.

Para todo entero $L\ge2$ y cualesquiera $n,\rho$ indicados,
$$
 \boxed{\displaystyle
     \int D\,{\bf1}_{\{f_i\le L,\ k_i(u)\le L\}}\,d\lambda
                         \le (C L)^{C L}(v-1).}                     \tag{3}
$$
Aquí $C$ es absoluto. La variable $f_i$ se evalúa en $u-$.

**Preparación algebraica.** Si $D>0$, tenemos $X_a>0$ y $d_b\ge d_a+1$. Sea
$$
               H=1+\max(h_{i-1},h_i)=h_i+f_i,\qquad
               J=1+\max(h_i,h_j).
$$
El óptimo de $H^{\rm vec}$ en $a$ se logra estrictamente frente a $h^j$ desde $i$ y la mejora de $h^{ij}$ en $b$ se logra desde $j$. De aquí $P_i,Q_j$ finitos,
$$
 \begin{split}
 F&\le H+P_i-1,\qquad G\le H+1+Q_j-d_b,\\
 d_a&=(1+P_j-P_i)^+,\qquad 1+Q_j-Q_i\ge d_b,\\
                  1&\le d_b\le H+1-J\le f_i .
 \end{split}                                                       \tag{4}
$$
En efecto $H^{\rm vec}_b\ge H+Q_i$ y $H^{\rm vec}_b\ge J+Q_j$. Se admite premio cruzado inexistente. Además $X_a\le f_i$. Si $f_i=1$ se tiene $d_b=1$, $J=H$, $d_a=0$ y $X_b=0$, pues $H^{\rm vec}_b=J+Q_j$ en ese caso. Daría $D=0$. En consecuencia
$$
              f_i\ge2,\qquad h_i\le H-2,\qquad
              h_{i-1}=H-1,\qquad h_j\le H-1,\qquad D\le f_i^2 .
                                                                    \tag{5}
$$

### 3. Una palabra que fuerza $B$ sin separación

Supongamos primero los cuatro relojes de $i-1,i,j,j+1$ vacíos en $(u-\tau,u)$, con $0<\tau<1$. En un ambiente con $D>0$ en $i,u$ fijamos los enteros
$$
                   l=H-J,\qquad t=d_a+1 .
$$
Por (4)–(5), $0\le l\le f_i-1$, $1\le t\le f_i$. Manteniendo el exterior, sustituimos el vacío por las siguientes marcas ordinarias y ninguna otra en ese rectángulo.

* En $(u-\tau,u-\tau/2)$, exactamente $l$ marcas de $j$.
* En $(u-\tau/2,u)$, una marca de $j$ seguida de $t$ marcas de $i$.

El ensayo nuevo se hace en la **misma arista**, al tiempo $u'=u-\tau/2$. Hasta allí, si $l>0$ la altura en $j$ quedó en $J+l-1=H-1$. Si $l=0$ ya valía $H-1$ pues $h_i\le H-2$. La altura en $i$ no varió. Por tanto $E(i,u')=0$ en el nuevo ambiente. Los dos relojes de guarda siguen vacíos. Así las marcas exteriores que caen en el intervalo no cambian las cuentas en $i,j$ y las alturas de las demás filas en $u$ son las originales en todas las variantes. Los precios $P,Q$ desde $u$ se conservan.

Consideremos en $u'$ los tres ensayos de las definiciones de $X,d$. Las alturas al llegar a $u$ son
$$
\begin{array}{c|cc}
 \text{marcas de prueba en }u' & i & j\\ \hline
 j & H+t-1 & H+1\\
 j,i & H+t & H+1\\
 i,j & H+t & H+2
\end{array}
$$
La primera marca de $i$ en la fila superior de la tabla usa $h_{i-1}=H-1$. En las otras dos la prueba en $i$ ya había elevado esa altura a $H$. En la lectura hacia $a$, por (4),
$$
                 H+t+P_i\ge H+2+P_j .
$$
Los demás sitios originales cobran a lo sumo $H+P_i-1$. Por tanto en la tabla los valores hacia $a$ son $H+t-1+P_i,H+t+P_i,H+t+P_i$. Hacia $b$ se tiene $1+Q_j-Q_i\ge d_b\ge t$, es decir $H+1+Q_j\ge H+t+Q_i$. Los sitios originales cobran a lo sumo $H+1+Q_j-d_b$. Los valores hacia $b$ son $H+1+Q_j,H+1+Q_j,H+2+Q_j$. De este modo en el nuevo ensayo
$$
                    X_a=1,\quad X_b=0,\quad d_a=0,\quad d_b=1.
$$
Se cumple $B-E=1$. Los empates en las desigualdades sobre precios no cambian estos valores.

Para una arista y tiempo fijos se puede comprobar el suceso original con vacío y el valor de $l,t$ a partir del exterior, evaluando las alturas con la caja sin marcas desde un ancla anterior. La razón de la probabilidad de la palabra a la del vacío es exactamente
$$
                   \frac{(\tau/2)^l}{l!}
                          \frac{(\tau/2)^{1+t}}{(1+t)!}.
$$
Para $f_i\le L$ es al menos $(\tau/(2L+2))^{2L+1}$. Por integración del exterior, la probabilidad del contacto $D>0,f_i\le L$ con el vacío queda acotada por $((2L+2)/\tau)^{2L+1}\mathbb E(B-E)(i,u')$. No se necesita un factor por la cantidad de palabras porque el exterior determina la prescrita en el ensayo de partida.

### 4. Obtener el vacío y sumar

Fijamos $\tau=1/(L+1)$. Para cada $i,u$ contraemos los tiempos de las $k_i(u)$ marcas del cono de §2 por
$$
                s\longmapsto u-1+(1-\tau)(s-u+1).
$$
Como en §79.3 de la prueba reunida se mantiene el orden de todas las parejas de marcas de filas a distancia cero o uno. Una marca exterior anterior que fuera vecina de otra movida en la misma unidad pertenecería al cono. Las demás parejas no cambian su orden relevante. Luego el cono se recupera en la imagen por la misma regla desde sus dos puntas. Los operadores que pueden permutarse conmutan, de modo que el perfil en $u$ se conserva y todos los ensayos de contacto en $u$ dan los mismos valores. Quedan vacíos los cuatro relojes requeridos en $(u-\tau,u)$.

En $k_i(u)\le L$ la búsqueda hasta la marca número $L+1$ sólo usa filas a distancia $\le L+1$ de las puntas, y la contracción es inyectiva. Condicionando en los conteos de esas filas en la unidad y su exterior, los tiempos ordenados tienen densidad constante. Se parte en los símplices por órdenes y marcas a mover. Cada jacobiano es $(1-\tau)^{k_i(u)}$. Por inyectividad la densidad de la imagen restringida es $\le (1-\tau)^{-L}\le e$ en la ley ordinaria. Los cálculos con el ancla anterior se hacen primero en una losa finita. Las coincidencias adicionales de tiempos son nulas.

Multiplicamos el resultado del §3 por $e L^2$, usando (5), sumamos en $i$ e integramos en $u<0$. El cambio a $u'=u-\tau/2$ deja un subintervalo de los tiempos negativos. Por no negatividad y (1) se obtiene (3), con el mismo argumento por monotonía si se usaron horizontes finitos.

### 5. Lo que se reduce para la varianza

Sea $\rho=r(c)$, $c\downarrow0$, y
$$
  R_n(c,L)=\int D\,{\bf1}_{\{f_i>L\ {\rm o}\ k_i(u)>L\}}\,d\lambda .
$$
Por [208, (4)] se tiene $v-1\sim\sqrt c$. En particular de (3) se deduce, para
$L(c)=\lfloor\sqrt{\log(1/c)}\rfloor$ y $c$ suficientemente pequeño,
$$
           0\le D_n(r(c))-R_n(c,L(c))\le c^{1/2-o(1)}
                                      \qquad(n\ge1).                \tag{6}
$$
También se admite $L(c)\log L(c)=o(\log(1/c))$ con $L(c)\to\infty$. Por (2), para probar $\chi(r(c))\sim1/c$ basta, por ejemplo,
$$
         \lim_{L\to\infty}\limsup_{c\downarrow0}
                          \limsup_{n\to\infty}R_n(c,L)=0.           \tag{7}
$$
Bastaría incluso una sucesión $n$ divergente por cada $c$, pues el límite de $D_n$ existe a $c$ fijo. El truncamiento en (6) es uniforme en $n$, sin elegir un umbral de validez de la comparación entre escalas de la línea interior. La misma estimación no se obtiene para (7) de las colas ordinarias de $f_i,k_i$. En $R_n$ se integra sobre una arista y fecha seleccionadas por el contacto. I.3 (Peso) y §79.4 de la prueba reunida usan constantes de compactos interiores o un costo que crece con el horizonte. Falta una estimación para retirar este truncamiento. Incluso el equivalente de $\chi$ por sí solo no daría el de $v''$ ni la ley de semilla.

---

<a id="capitulo-255"></a>

## [255] Rareza relativa uniforme para la parte positiva de los gradientes

Adaptamos el argumento de arista estricta a una familia de pesos. Usamos el orden en las pendientes y una comparación de entrada en un solo sentido. La estimación relativa se mantiene en todo horizonte finito y en todo el intervalo de pendientes suficientemente negativas.

### 1. Candidatos y pesos

Usamos la ley ordinaria, la orientación, las alturas enteras y los premios de [254, §§1–2]. Para cada $n\ge1$, horizonte $N>0$, $-N<u<0$, arista $i,j=i+1$ y entero $z\ge0$ ponemos
$$
 \begin{split}
 J_i&=\{P_i,Q_j>-\infty,\ P_i+Q_j>P_j+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad
 d_i(h)=\max_k(h_k+b_{i,k})-h_i,\\
 C_i(z)&=J_i\cap\{P_j-P_i\le z,\ d_i(h(u))\le z\},\\
 \mu_z(X)&=\int_{-N}^0 \mathbb E\sum_i {\bf1}_{C_i(z)} X_i(u)\,du .
 \end{split}                                                        \tag{1}
$$
Sólo se evalúan las diferencias de precios en $J_i$. La restricción $P_j-P_i\le z$ es parte de esta elección, adicional a la de la prueba superior. El déficit es no negativo. El cono de acceso da $\mu_z(1)\le N+N^2/2$ pues las filas con acceso al primer destino forman un intervalo de largo en ley $1+\mathrm{Pois}(-u)$, siguiendo hacia atrás los relojes sucesivos. Por [254, (4)] se tiene
$$
       D>0,\ f_i\le z\quad\Longrightarrow\quad C_i(z).
                                                                    \tag{2}
$$
En efecto $1+Q_j-Q_i\ge d_b>d_a=(1+P_j-P_i)^+$. En particular hay desigualdad estricta si ambos precios cruzados son finitos. Las cotas de $F,G$ en esa misma fórmula dan el déficit requerido.

Sean $d\ge1$ fijo, $0\le\lambda_0\le1$ y $0<\beta<\beta_0$, con $\beta_0>0$ absoluto que fijamos en §3. Definimos
$$
             w(z)=(1+z)^d e^{\lambda_0 z^\beta},
       \qquad A=\sup_{z\in\mathbb Z_{\ge0}}\frac{\mu_z(1)}{w(z)}.
                                                                    \tag{3}
$$
En lo que sigue $C,b>0$ sólo dependen de $d,\beta$ y de una pendiente auxiliar fijada una vez. En particular ni $\lambda_0$ ni el horizonte ni la distancia ni la pendiente $\rho$ por debajo de la auxiliar afectan esas constantes. Escribimos $\mathcal G_u$ para los relojes posteriores a $u$ hasta los destinos, $\mathcal F_t$ para el pasado hasta $t$, incluyendo el equilibrio a ese tiempo.

Para $L\ge1$ y un ensayo $T_i(u)$ con
$\Pr(T_i(u)\mid\mathcal G_u\vee\mathcal F_{u-L})\le\delta$ en $J_i$, $0\le\delta\le1$, se tiene
$$
               \mu_z({\bf1}_T)\le C e^{C L^{2\beta}}\sqrt\delta\,
                                    w(z) A .                        \tag{4}
$$
Para cualquier fila $p_i(u)$ elegida de manera medible con el futuro $\mathcal G_u$, $a\ge0$ determinista y $y\ge0$,
$$
      \mu_z\big({\bf1}_{\{\eta_{p_i(u)}^+(u-a)>y\}}\big)
                     \le C e^{C(1+a)^{2\beta}-b y} w(z) A .
                                                                    \tag{5}
$$
Finalmente para el cono de dos puntas de [254, §2],
$$
                       \mu_z({\bf1}_{\{k_i(u)>y\}})
                             \le C e^{-b y} w(z) A .                 \tag{6}
$$
Estas desigualdades aún no acotan $A$.

### 2. Retroceso de la entrada

La fuente del método es la prueba reunida [DFP], 7aee037f6303ef62, parte VI §§1–2, (RecienteEstricto). Rehacemos la cota con el peso (3). La independencia del perfil en diferencias y de $\mathcal G_u$ y la estacionariedad permiten reemplazar $h(u)$ por $h(u-L)$ en (1) si también trasladamos a $u-L$ todos los observables del perfil y sólo conservamos el futuro original. Es igualdad de integrales para funciones de esas dos entradas, manteniendo $i,u$ y la lista de precios, con $\{P_j-P_i\le z\}$ fija. No se desplazan los destinos.

Introducimos el supremo auxiliar
$$
        B_*=\sup_{z,p}
           \frac{\mu_z(\exp(\sqrt{\eta_{p_i(u)}^+(u)}))}{w(z)} .
$$
Es finito por el cono, la independencia del perfil y la cota ordinaria exponencial de [216, §5], uniforme por orden. En particular $A\le B_*$. Para retroceder, consideremos la mayor cantidad de marcas de una trayectoria desde un origen cualquiera en $u-L$ hasta $i$ en $u$. La probabilidad de al menos $m$ es a lo sumo $2^m L^m/m!$ por enumeración hacia atrás de los pasos y medida factorial. Para $m\ge16L$ es $\le e^{-b m}$, también dados $\mathcal G_u,\mathcal F_{u-L}$.

Separamos los conteos hasta $v_0=\lceil16L\rceil$ y las clases $(v/2,v]$, $v=2^j v_0$, $j\ge1$. En cada clase de extremo superior $v$,
$$
  h_i(u)\le h_i(u-L)+v(1+Y),\qquad
             Y=\max_{0\le j<v}\eta_{i-j}^+(u-L).
$$
En efecto el origen está entre $i-v$ e $i$. Mientras tanto $\max_k(h_k+b_{i,k})$ no decrece con las alturas, por las verticales. Así $C_i(z)$ exige en la entrada
$$
             d_i(h(u-L))\le z+v(1+Y).
$$

En $Y=y$ entero se amplía a $z+v(1+y)$ también la restricción sobre $P_j-P_i$. Tras el retroceso, unión sobre $v$ filas y Markov, la integral de estas condiciones previas y $J_i$ cuesta a lo sumo
$$
 v e^{-\sqrt y} B_*\,w(z+v(1+y)).
$$
La razón del peso al de $z$ es a lo sumo
$$
       (1+v)^d(1+y)^d
           \exp\big((v^{2\beta}+(1+y)^{2\beta})/2\big),
$$
por subaditividad y $2ab\le a^2+b^2$. Para $2\beta<1/2$ se suma en $y$ a costo $\le C e^{C v^{2\beta}} B_* w(z)$ incluyendo el factor $v$. Antes de integrar se multiplica por la cota condicional de la clase y $T_i$, que vale $\delta$ en la inicial y es $\le C\sqrt\delta\,e^{-b'v}$ en las siguientes. Es legítimo pues el nuevo candidato y el valor de $Y$ se miden con la información condicionante. La suma da (4) con $B_*$ en lugar de $A$.

### 3. Testigo a una sola pendiente y absorción

Fijamos la pendiente auxiliar $\rho_*$ correspondiente a la dirección $1/2$ en [216, §5]. Para cada $\rho\le\rho_*$ usamos el acoplamiento de los dos equilibrios ordinarios con gradientes ordenados y relojes comunes. Basta una realización estacionaria en toda la recta temporal, obtenida desde la ley conjunta invariante en cada corte por consistencia. También basta que cada marginal use una entrada estacionaria independiente del futuro en cada horizonte. En particular una excedencia de la parte positiva a $\rho$ implica la misma a $\rho_*$. No acotamos la parte negativa de este modo.

Usamos la parte VI §4 de la prueba reunida [DFP] ya citada, (TestigoEstricto), para $m=1$ a **la sola pendiente** $\rho_*$. Recordamos su contenido preciso. Para $y$ grande, en un sitio y corte fijos, el suceso $\eta^{\rho_*}>y$ queda cubierto salvo un nulo por ensayos en los relojes anteriores a ese corte, en número acotado por nivel $j\ge0$, con
$$
   \text{duración}\le C L_0^{j+1} y,\qquad
   \text{probabilidad}\le C\exp(-b_0 y\,2^j),\qquad L_0>1 .
$$
Se toma allí inclinación auxiliar pequeña fija y horizonte inicial un múltiplo fijo de $y$, absorbiendo $|\rho_*|$ en el margen. La comparación final de la prueba en el nivel creciente es sólo en probabilidad ordinaria y se elimina **antes** de ponderar, dando la inclusión salvo un nulo. Se usa (CU) en un compacto fijo con margen alrededor de $\rho_*$, disponible según III.102–103 y los dictámenes consignados en [254, §1]. Las estimaciones de la parte VI §4 proceden de la nota [F], (OrdP), (ColPu), (EspP), y del ajuste de orígenes antes de la comparación de contactos. No se aplica un resultado de compactos en una pendiente variable, ni un equivalente de varianza al eje. La revisión integral de la línea superior permanece pendiente.

Por unión numerable en los sitios y Tonelli en $u$ esta cobertura basta para $p_i(u)$ a la antigüedad $a$. Los ensayos se prueban a futuro fijo, usando cada uno la losa determinista de longitud $L=1+a+C L_0^{j+1} y$. Fijamos
$$
             \beta_0=\min(1/4,\log 2/(4\log L_0)).
$$
Entonces $L_0^{2\beta}<\sqrt 2$ y la suma de (4) con $B_*$ sobre los niveles, absorbiendo $C L_0^{2\beta(j+1)} y^{2\beta}$ en el exponente negativo, da (5) con $B_*$ en lugar de $A$. A $a=0$, para $y_0$ fijo grande la parte $\eta^+>y_0$ del numerador de $B_*$ es a lo sumo
$$
      C w(z) B_* \sum_{y>y_0,\ y\in\mathbb Z}e^{\sqrt y-b(y-1)}
                      \le w(z)B_*/2 .
$$
La otra parte es $\le e^{\sqrt{y_0}} w(z) A$. Esto prueba $B_*\le C A$ y por tanto (4)–(5), ampliando las constantes a valores pequeños de $y$.

Para (6) basta (4) con $L=1$. En efecto la probabilidad ordinaria de una cadena de dependencia de $m$ marcas reales es $\le 2\cdot3^m/m!$. Si no existe y $m=\lfloor y/10\rfloor$, todo el cono cabe en $\le 2m+2$ filas en una unidad y su conteo se domina en el suceso por el de ese rectángulo. La cola sobre $y$ es exponencial por Chernoff. Esta prueba es la de §79.3 (TamanoPasado) para dos puntas y se hace en relojes solos. $\square$

El crecimiento subexponencial de $w$ en (3) permite sumar (5)–(6) en las clases $f_i+k_i$. Para controlar el exceso de [254] resta conseguir una cota absoluta de $A$ con $\lambda_0$ adecuado. El paso de (4) con una losa grande a un costo pequeño exige comparar explícitamente $L^{2\beta}$ con el exponente de su probabilidad de fallo.

---

<a id="capitulo-256"></a>

## [256] Amplificación sobre un solo óptimo entrante en la arista

Usamos las definiciones (1) de [255], en particular el corte $u$, la arista $i,j=i+1$ y la restricción $P_j-P_i\le z$. Mostramos una cota absoluta para la parte de $\mu_z$ donde hay suficiente tiempo disponible para agregar marcas con costo controlado. Las filas elegidas dependen de los relojes. No confinamos los ganadores de los máximos laterales.

### 1. Enunciado

Sea $S\ge2$ determinista y considérese la losa $[u-S,u]$. Cada camino lleva la altura de su origen en $u-S$ más una unidad por marca cobrada. En cada marca de la fila $p$ puede llegar a $p$ desde $p$ o $p-1$. Un óptimo que lleva la altura en $(i,u)$ realiza las alturas en todos sus prefijos y cobra cada marca de la fila ocupada mientras permanece allí. De otro modo se podría mejorar el premio total. La longitud de su lista es el número de marcas cobradas, incluidos los avances.

Para un tal óptimo $\gamma$ llamamos admisibles los tiempos $t\in(u-S,u-1)$ sin marca en la trayectoria en que
$$
          h_{\gamma(t)-1}(t-)\le h_{\gamma(t)}(t-).
$$
Sea $V_i(S,\epsilon)$ el suceso de que existe al menos un óptimo de longitud $\le S(1+\epsilon)$ con un conjunto de tiempos admisibles de longitud de Lebesgue $\ge(S-1)(1-\epsilon)$. Suponemos $0\le\epsilon\le1/2$. La selección puede hacerse de modo medible, por el cono finito de antecesores, la lista finita de caminos allí y la lectura de las historias de alturas en las filas vecinas. Se pueden ordenar los caminos primero por longitud y luego por la lista de pasos leída hacia atrás.

Para $z\ge0$, $K\ge1$ enteros y $m=4(z+1)$,
$$
 \boxed{\displaystyle
 \mu_z\big({\bf1}_{\{k_i(u)\le K\}}{\bf1}_{V_i(S,\epsilon)}\big)
  \le C(K+1) S (z+1)^2
    \left(\frac{S(1+\epsilon)+m}{(S-1)(1-\epsilon)}\right)^m .}     \tag{1}
$$
El cono $k_i$ es el de [254, §2]. La constante es absoluta. Por ejemplo, si $S\ge 2(z+1)^2$ y $\epsilon\le1/(2(z+1))$ el último factor es acotado.

### 2. Los dos máximos

Recordamos, dando la prueba para los dos tiempos finales iguales, el conteo de la prueba reunida [DFP], 7aee037f6303ef62, §§81.7–8 y del tomo III [DFF], 1c082de9ff1a19bb, cap. 78 §§1 y 6. Es determinista y no requiere las cotas interiores sobre tubos o curvatura. Para cada entero $l$ dividimos las filas viables de cada corte $t$ según
$$
         Q_p(t)\le P_p(t)+l,\qquad Q_p(t)>P_p(t)+l.
$$
Los máximos respectivos de $h_p(t)+P_p(t)$ y $h_p(t)+Q_p(t)$ se denotan por $L_l(t)$ y $R_l(t)$, con $-\infty$ en vacío. En cada ambiente son no decrecientes y están acotados por los valores finales $F,G$. En efecto, si se sigue desde una fila izquierda un óptimo de su premio $P$, éste sigue a la izquierda en cada corte posterior por empalme, pues un precio $Q$ allí estrictamente mayor que el de $P$ más $l$ contradiría la comparación inicial. El mismo argumento con la desigualdad complementaria vale a la derecha. La altura posterior domina la que lleva el prefijo.

Por intercambio de caminos cruzados los precios $Q_p-P_p$ están ordenados en la lista viable, admitiendo un infinito de cualquiera de los dos signos. Si el precio de la fila menor hacia el destino derecho y el de la mayor hacia el izquierdo son finitos, los caminos se encuentran y se pueden intercambiar, incluidos los accesos a las dos puntas. Por eso para cada corte y nivel $l$ hay a lo sumo una arista $J_i$ con $i$ a la izquierda y $j$ a la derecha.

En $C_i(z)$ elegimos en el intervalo $[Q_i-P_i,Q_j-P_j)$ el entero $l$ más cercano a $Q_j-P_i$. Existe por la desigualdad estricta y la integralidad, incluso con extremos infinitos. Cumple
$$
                  |l-(Q_j-P_i)|\le z+1.                            \tag{2}
$$
En efecto $Q_i-Q_j\le z$ por $d_i\le z$, y $P_j-P_i\le z$ por definición. Este nivel sólo usa los relojes posteriores a $u$.

### 3. Inserciones admisibles

Fijados $i,u$, partimos del suceso en (1) con $C_i(z)$. Anclamos el proceso antes de $-N-S$. Primero contraemos como en [254, §4] el cono de las dos puntas en la última unidad para vaciar $i-1,i,j,j+1$ en $(u-\tau,u)$ con $\tau=1/(K+1)$. La densidad imagen respecto de la ley ordinaria es $\le e$. Se mantiene el perfil en $u$ y también $V_i(S,\epsilon)$. En efecto, toda lista óptima hasta $u$ conserva sus pasos y su puntaje al permutar marcas de filas no vecinas. En dos operadores consecutivos permutables el camino no puede cobrar ambas marcas y no se modifica la posibilidad de los pasos. Alternativamente se conservan en cada extremo todas las parejas de fila de origen y longitud realizables, por conmutación de las actualizaciones de conjuntos en filas a distancia al menos dos. Las trayectorias hasta $u-1$ y sus tiempos admisibles no cambian. Se trabaja en los conos finitos, como en la prueba citada.

En el ambiente ya contraído elegimos un óptimo $\gamma$ del enunciado. Agregamos $m$ marcas, con tiempos independientes uniformes en el conjunto admisible, en las filas ocupadas por $\gamma$ en esos tiempos. Agregamos además una marca en $j$ a tiempo uniforme independiente en $(u-\tau,u)$. No tocamos el futuro de $u$. Usamos prima para el nuevo ambiente y $Y=h_i(u)$ antes de las inserciones.

**Control de cualquier camino.** Sin la última marca especial, en todo prefijo de la losa el puntaje de un camino nuevo es a lo sumo la altura original en su extremo más el número de las $m$ marcas agregadas que cobró. En una marca antigua esto sigue por la regla de máximo. En una agregada de fila $p$, tanto la altura anterior en $p-1$ como la de $p$ en el ambiente original se acotan por la de $p$ por admisibilidad. Así la cota vale incluso si el camino avanza en la marca agregada. La trayectoria $\gamma$ puede cobrarlas todas sin alterar su ruta y gana $m$. En particular la altura en $i$ queda exactamente en $Y+m$, y **cada** óptimo hacia $i$ debe cobrar las $m$ marcas. En cambio en una fila y tiempo arbitrarios agregar una sola marca puede ganar más de una unidad, de modo que un simple borrado de las marcas de avance no justificaría esta cuenta.

La última marca sólo afecta a $j$ en el perfil en $u$, por el vacío. Como $h_j(u)\le Y+z$, se cumple
$$
 h'_i(u)=Y+m,\qquad Y+m+1\le h'_j(u)\le Y+m+1+z .
$$
Se tiene por tanto
$$
 \begin{split}
 0&\le F'-(Y+m+P_i)\le 2z+1,\\
 0&\le G'-(Y+m+1+Q_j)\le z .
 \end{split}                                                       \tag{3}
$$
En efecto las filas distintas de $j$ dan a lo sumo $F+m,G+m$ y se usan $C_i(z)$ y $P_j-P_i\le z$ para la contribución de $j$. Por (2) el nivel elegido cumple
$$
 |l-(G'-F')|\le 4(z+1),\qquad
 F'-L'_l(u)\le 2z+1,\qquad G'-R'_l(u)\le z.                        \tag{4}
$$

Todo camino que lleva la altura de un ganador del lado izquierdo en $u$ debe haber cobrado al menos $m-z$ de las primeras $m$ marcas. En efecto, termina fuera de $j$ y si cobró $p$ de ellas da a lo sumo $F+p\le Y+z+P_i+p$, frente al competidor $i$. Para un ganador derecho fuera de $j$ se compara $G+p$ con $Y+m+1+Q_j$. En $j$ el camino da una altura a lo sumo $Y+z+1+p$, incluyendo la última marca especial sea que permanezca o avance. También a la derecha hacen falta al menos $m-z$.

Por tanto **uno de los dos máximos laterales tuvo que crecer estrictamente entre $u-S$ y $u$**. De permanecer constantes, desde sendos ganadores en $u-S$ se pueden seguir óptimos de sus premios futuros. Se mantienen en lados diferentes en todos los cortes y en $u$ llevan las alturas de ganadores de cada lado, pues toda mejora aumentaría el máximo correspondiente. Los dos caminos deben tener una marca agregada común, ya que $2(m-z)>m$. Inmediatamente después de ella estarían en la misma fila, en contradicción con las dos clases disjuntas. Las cuentas se pueden efectuar en los cortes inmediatamente posteriores o en un intervalo sin marcas relevantes a continuación.

### 4. Multiplicidad e integración

Llamamos $W(i,u)$ al suceso en un ambiente ordinario de que hay un $l$ que separa $i,j$ en $J_i$, con las propiedades (4) sin primas y un aumento estricto de al menos un máximo en $[u-S,u]$. En una única realización anclada antes de $-N-S$,
$$
           \int_{-N}^0 \sum_i {\bf1}_{W(i,u)}\,du\le C S(z+1)^2 .   \tag{5}
$$
En efecto hay a lo sumo $8(z+1)+1$ niveles, pues $G-F$ es fijo. Para cada nivel y máximo, los últimos aumentos antes del corte cuyo valor posterior ya está a distancia $\le 2z+1$ de la cota final son a lo sumo $2z+2$, por integralidad y monotonía, contando el que llega desde $-\infty$ si corresponde. Cada uno cubre a lo sumo $S$ unidades. Se usa la unicidad de la arista por nivel y corte de §2 y basta el cono finito desde ambas puntas.

Falta comparar con la probabilidad de la imagen para $i,u$ fijos. Tras la contracción integramos las $m+1$ marcas etiquetadas. Respecto del producto de conteo en filas y Lebesgue en tiempos, su densidad condicional se acota por
$$
                 \tau^{-1}[(S-1)(1-\epsilon)]^{-m}.
$$
La fórmula factorial de Mecke a entrada fija transforma la integral en esperanza sobre el ambiente con las marcas, contando las listas ordenadas distintas que se pueden retirar para obtener una preimagen admisible. El factor $e$ de la contracción se pagó antes, sin invertirla de nuevo. La última marca especial sólo puede ser la última de $j$ antes del corte. Una vez retirada elegimos un óptimo de longitud mínima hacia $i$ en la losa resultante, con cualquier desempate medible común a todas las listas inversas. Para cada inversa posible las $m$ marcas están en ese mismo óptimo por §3. Su longitud es $\le S(1+\epsilon)+m$, pues la $\gamma$ de la preimagen aumentada en esas marcas ya es óptima. Así el número de listas ordenadas es $\le [S(1+\epsilon)+m]^m$. No se multiplica por otro factorial. Este argumento usa Mecke en el proceso de Poisson a ancla determinista, con filas numerables y probabilidad cero de coincidencias, sin suponer que las filas seleccionadas sean independientes de la lista.

Toda imagen pertenece a $W(i,u)$. Multiplicando su probabilidad por estos costos, sumando en $i$ e integrando en $u$, (5) da (1). $\square$

Para aplicar (1) queda probar $V_i$ con error bajo la medida de (1) de [255]. Un intervalo del camino que termina cobrando sin avance es admisible en su interior. Durante él la altura de la fila ocupada permanece constante y el predecesor es no decreciente. Si la superase antes de esa marca el óptimo podría mejorar. Los intervalos que terminan en avances y el intervalo terminal requieren otra cota.

---

<a id="capitulo-257"></a>

## [257] Losas aptas para amplificar y comparadores de semilla lejanos

Se trabaja bajo la ley ordinaria y con la medida de aristas de [255, (1)]. La condición de [256] se comprueba para déficits pequeños frente a la pendiente. Conservamos un error aditivo con su dependencia del horizonte.

### 1. Enunciado

Sean $M=c^{-1/2}$, $\rho=r(c)$ de [208], $d\ge1$ fijo y $w,A$ los de [255, (3)] con
$$
         0<\beta<\min(\beta_0,1/10000).
$$
Fijamos un entero $r$ suficientemente grande tal que $r\le M^{1/10}$. Se trata de un parámetro de recorte, distinto de la pendiente $\rho$. Tomamos
$$
               S=r^{200},\qquad \epsilon=1/r.
$$
Para todo $q,H>0$ fijos, $M$ bastante grande y todo $z\ge0$ entero,
$$
 \boxed{\displaystyle
 \mu_z({\bf1}_{V_i(S,\epsilon)^c})
       \le C_{q,H} r^{-q} w(z) A
                    + C(1+N)^2 e^{-M^H}.}                          \tag{1}
$$
Las constantes admiten la dependencia de [255] en $d,\beta$, y son uniformes en $n,N,z$ y en $\lambda_0\in[0,1]$. Se puede usar en particular $H=1$. El segundo término se controla por la ley ordinaria, sin la medida relativa. Para edades arbitrarias se precisaría una mejora.

### 2. Estimación terminal ordinaria

Para cada $H>0$ existe $B_H$ fijo suficientemente grande tal que para $m\ge M^{B_H}$ entero y $M$ suficientemente grande,
$$
   \Pr\big\{|h_m-h_0+\rho m|> M m/8\big\}
                         \le \exp(-3M^H).                           \tag{2}
$$
Todas las alturas de un incremento están a un mismo tiempo. Esta es una variante de [223, §§2–4] con número de pasos que puede crecer. Verificamos las dependencias.

Denotamos $\ell=M^2$, elegimos $A_0=10(H+2)$, y tomamos $B_H$ mayor que $400(A_0+2)$ y que $100(H+2)$. En la prueba de [223, (4)] para $m\ge M^{B_H}$, $m\le T\le m^{8/5}$, $c/2\le j/T\le 2c$, usamos el parámetro $m^{1/20}$ en [223, (3)] y una tolerancia constante por $M m^{9/10}$ en [223, (2)]. Se obtiene
$$
   \Pr\{|H(T,j)-T G(j/T)|>M m^{9/10}\}\le C e^{-b m^{1/20}} .       \tag{3}
$$
En esta fórmula $H(T,j)$ es la semilla con $j$ avances. La erosión temporal es $\le C\sqrt{T}m^{1/40}=o(m^{9/10})$ y su cociente por $T$ es $o(c)$. Para la dirección erosionada basta un apoyo de módulo $\le C M$ por [208, (4)]. La cola superior en la escala de (2) de [223] tiene exponente al menos de orden $m^{1/5}$. Las únicas entradas superiores para esta parte son las de [223, §2], (Gauss) para rectas a pendientes arbitrarias y (Erosion) antes de restringir a un compacto interior, en las versiones y con el alcance de revisión allí señalados.

Usamos los comparadores de [223, §4] con $u\in[\ell^{-A_0},1/8]$, $m'=\lceil m^{3/2}\rceil$ y $T=\ell\lceil128 m'/u\rceil$. Están en los rangos de (3), con $m^{9/10}\le um/32$. La cota de secantes de esa prueba usa [208, (7)] con $P>A_0+2$ fijo en todo el argumento. Por tanto, para $p(m,u)=\Pr\{|h_m-h_0+\rho m|>u M m\}$,
$$
              p(m,u)\le C e^{-b m^{1/20}}+p(m',u/4).              \tag{4}
$$
Se suman las desigualdades de los dos signos con sus fallos. El $u$ terminal por debajo aún debe verificarse para usar [223, (5)].

Tomamos $s=\lceil(H+1)\log M/\log(3/2)\rceil$ pasos desde $u=1/8$. Todos los umbrales, incluido el de salida, son $\ge \ell^{-A_0}$ por elección de $A_0$. La distancia final $m_s$ satisface $\log m_s\ge M^{H+1}\log m$. Por [223, (5)] la probabilidad terminal es $\le C_{A_0}m_s^{-1/12}$. La suma de los $s$ errores de (4) es $\le C s e^{-b m^{1/20}}$. Esto da (2) sin aplicar una constante de momentos de orden creciente.

### 3. Incrementos de entrada que inclinan poco

Sea $D_0$ entero con $S/r^4\le D_0\le4S$. En la entrada a $u-S$ queremos excluir
$$
                  h_i-h_{i-D_0}<r^3 D_0.                          \tag{5}
$$
Escribimos $D_{j+1}=\lceil D_j^{6/5}\rceil$, $b_j=4^{j+1}r^3$ y paramos en el primer $J$ con $D_J\ge M^{B_H}$. La estimación $\log D_j\ge(6/5)^j\log D_0$ da $J=O_H(1+\log\log M)$ y
$$
      b_j\le M^{1/2},\qquad b_j\le D_j^{1/40}\qquad (0\le j\le J).
$$
La segunda se verifica en el primer paso por $D_0\ge r^{196}$ y después por inducción pues $D_j^{1/200}\ge4$ al aumentar el inicio de $r$. La primera usa $r\le M^{1/10}$ y que $4^J$ crece a lo sumo como una potencia de $\log M$.

En el nivel $j<J$ escribimos $m=D_j$, $m'=D_{j+1}$ y $b=b_j$. Trasladamos la pareja a $(0,m)$ (se mantiene su orden) en el corte $u-S$. Ponemos
$$
             k=100m',\qquad a=-k,\qquad T=k b^2.
$$
Probamos las tres semillas desde $a$ a los extremos $-m',0,m$ a duración $T$, terminando en ese corte. La razón de avances a duración se halla entre $0.99 b^{-2}$ y $1.01 b^{-2}$. El centro $T G((y-a)/T)$ tiene todas las secantes en $y$ en $[0.8b,1.2b]$ en este intervalo, por [208, (3)–(4)]. Se pide acceso y error $\le bm/10$ en cada extremo. El fallo cuesta
$$
                      C\exp(-b' m^{1/20})                          \tag{6}
$$
con $b'>0$ absoluto. En efecto $m\le T\le m^{13/10}$ para $r$ grande. La erosión de [223, (3)] con parámetro $m^{1/20}$ es $\le C\sqrt T m^{1/40}=o(m)$, así que la dirección erosionada sigue siendo comparable con $b^{-2}$ y la pérdida es $o(bm)$. Por arriba se usa el máximo afín con apoyo de módulo $\le C b$ y [223, (2)]. No se invoca aquí (3) para un parámetro $b$ fuera de su rango.

En el acierto, si $h_m-h_0<bm/2$, todo origen ganador hacia cero en ese horizonte está a la izquierda de $a$. De haber uno a la derecha o igual, el intercambio con la semilla desde $a$ hacia $m$ daría $h_m-h_0\ge 0.6bm$. El origen a la izquierda, intercambiado con la semilla a $-m'$, obliga a
$$
             h_0-h_{-m'}\le 1.2b m'+bm/5< b_{j+1}m'/2 .
$$
Así se fija la pareja siguiente como el intervalo de longitud $m'$ que termina en el sitio izquierdo anterior. Todas las parejas resultan deterministas dado $i,u$. Los intercambios son los de [216, §3] sobre semilla física, con los relojes de la misma losa para todos los sitios de ese ensayo. No se requiere independencia entre niveles.

La condición (5) inicia la iteración. Cada fallo (6) sólo usa relojes de duración $S+T\le C m^2$ desde el corte original, con $S\le D_0^{200/196}$. Por [255, (4)], para su costo bajo $\mu_z$ basta multiplicar $C w(z) A$ por
$$
                    \exp(C m^{4\beta}-b'm^{1/20}/2).
$$
La suma en los niveles es $\le C e^{-b''D_0^{1/20}}$ en ese factor, pues $4\beta<1/20$ y las distancias crecen al menos geométricamente. Si llegamos al nivel terminal con la desigualdad de incremento, (2) la excluye salvo probabilidad ordinaria $\le e^{-3M^H}$, pues $b_J\le M^{1/2}$ y $-\rho\sim M$. Esto vale también condicionalmente en el futuro de $u$. Olvidando en el candidato todo salvo el acceso $P_i>-\infty$, la integral de este último error es $\le (N+N^2/2)e^{-3M^H}$. Tras sumar sobre $D_0$ hay a lo sumo $4S\le4M^{20}$ términos y se obtiene el costo del lado derecho de (1) para la unión de (5).

### 4. Conteos en la losa

Damos las pruebas adicionales que sólo requieren relojes en $[u-S,u]$. Sus probabilidades ordinarias, a futuro y entrada anterior fijos, son en total $\le C e^{-b r^{1/2}}$. Los techos y pisos se absorben para $r$ suficientemente grande.

1. El cono de acceso inverso de $i$ se limita a desplazamientos $\le4S$ por la cola de Poisson. La vertical de $i$ da al menos $S-S/(4r)$ marcas, salvo fallo de coste $\le e^{-bS/r^2}$.
2. Para $S/r^4\le D_0\le4S$ no hay un camino hacia $i$ con $D_0$ avances y $S+r^3D_0/2$ o más marcas. Para $D_0<S/r^4$ exigimos en su lugar que no alcance más de $S(1+1/r)$ marcas.
3. En todas las filas entre $i-4S$ e $i$ los huecos sin marcas en la losa, incluidos los terminales, tienen duración $\le r^{1/2}$. En caso contrario alguna celda entera de una malla de paso $r^{1/2}/3$ estaría vacía. Se paga $C(1+S)^2 e^{-r^{1/2}/3}$.

Para el segundo punto, si un camino tiene al menos $p$ marcas, leemos las últimas $p$ hacia atrás desde $i$. Para una palabra fija de $p$ pasos (vertical o retroceso) el tiempo mínimo requerido es suma de $p$ exponenciales de media uno, buscando siempre la última marca disponible. Esto vale al repetir fila por incrementos independientes y al cambiarla porque la nueva fila no fue usada. Su probabilidad de caber es $\Pr(\mathrm{Pois}(S)\ge p)$. Para $p\ge S$ se acota por $\exp(-b\min((p-S)^2/S,p-S))$. Si se admiten a lo sumo $D$ retrocesos, $1\le D\le p/2$, la cantidad de palabras es a lo sumo $(e p/D)^D$.

En la primera clase usamos $p=\lceil S+r^3D_0/2\rceil$, $D=D_0$. El logaritmo de la cuenta es $\le C D_0\log r$ y el exponente negativo tiene módulo $\ge b r^2 D_0$, ya que $r^6 D_0^2/S\ge r^2 D_0$. En la segunda clase tomamos $p=\lfloor S(1+1/r)\rfloor+1$ y $D=S/r^4$, con costo logarítmico $\le C S r^{-4}\log r$ frente a $b S/r^2$. Esto incluye la vertical. La unión en la losa satisface la cota anunciada y por [255, (4)] cuesta $\le C_q r^{-q}w(z)A$, pues $S^{2\beta}=r^{400\beta}$ y $400\beta<1/2$.

Fuera de los fallos de §§3–4 un camino de desplazamiento $D_0\ge S/r^4$ da, incluyendo la entrada, menos que
$$
             h_i(u-S)+S-r^3 D_0/2\le h_i(u-S)+S-S/(2r),
$$
inferior al premio de la vertical. Todo óptimo tiene entonces menos de $S/r^4$ avances y longitud $\le S(1+1/r)$. Los intervalos entre marcas que terminan con cobro sin avance son admisibles por la observación final de [256], incluido el inicial si corresponde. La longitud perdida en los demás, contando el terminal, es a lo sumo $(1+S/r^4)r^{1/2}\le(S-1)/r$. Al restringir a $(u-S,u-1)$ tampoco se pierde más que esa cantidad dentro de dicho intervalo. Esto prueba $V_i(S,1/r)$ y concluye (1). $\square$

---

<a id="capitulo-258"></a>

## [258] Exceso de contacto hasta edades exponenciales en una potencia de la pendiente

Primer cierre del método de [254]–[257]. No exige que las distancias de los destinos estén acotadas por una potencia ni por una exponencial. La restricción nueva es de edad del contacto.

### 1. Resultados

Consideramos $\rho=r(c)$, $M=c^{-1/2}$, la ley estacionaria ordinaria y los ensayos $D,B,E,f_i,k_i$ de [254] en los sitios $0,n$ en tiempo cero. Se usan los insumos interiores puntuales de [254, §1] y [255, §3] según sus revisiones. En particular no se pide a priori una cota uniforme sobre $\chi$ o $v''$. Escribimos $d\lambda_N$ para la restricción de $d\lambda$ a $-N<u<0$. Hay $\kappa,b,C>0$ fijos tales que para $M$ suficientemente grande,
$$
 \sup_{\substack{n\ge1\\0<N\le\exp(M^\kappa)}}
         \int {\bf1}_{\{D>0\}}e^{b(f_i+k_i(u))}\,d\lambda_N
                 \le C .                                           \tag{1}
$$
En particular, para los mismos $n,N$, y cambiando las constantes,
$$
 \boxed{\displaystyle
        \int D\,d\lambda_N
               \le C\exp\left(-\frac{b\log M}{\log\log M}\right).}   \tag{2}
$$
El integrando de (1) se puede extender al evento $X_a>0,\ d_b>d_a$ en la notación de [254]. Esto incluye también el término $B$ de esa nota.

### 2. Cierre del supremo de [255]

Tomamos $d=210$, $0<\beta<\min(\beta_0,1/10000)$ y $\lambda_0=1$ en [255, (3)], de modo que
$$
               w(z)=(1+z)^{210} e^{z^\beta}.
$$
Fijamos $\kappa=\beta/100$. Cuando $z>M^{1/20}$, la cota del cono da
$$
       \frac{\mu_z(1)}{w(z)}
       \le (1+N)^2 e^{-M^{\beta/20}}\le 1                           \tag{3}
$$
para $M$ grande, uniformemente en $n,N$ del enunciado. Para $0\le z\le M^{1/20}$ elegimos
$$
          r=r_0(1+z),\qquad K=r,\quad S=r^{200},\quad\epsilon=1/r
$$
con $r_0$ entero grande fijo a elegir. Entonces $r\le M^{1/10}$ para $M$ suficientemente grande tras elegir $r_0$. Aplicamos [256, (1)] y [255, (6)] para el cono, y [257, (1)] con $q=H=1$ para el tiempo admisible. Obtenemos
$$
 \mu_z(1)\le C r^{203}
       + (C e^{-b r}+C r^{-1}) w(z) A + C(1+N)^2 e^{-M}.
$$
En efecto la razón de [256] elevada a $4(z+1)$ es acotada por la elección de $S,\epsilon$. Los coeficientes de $A$ son independientes de $r_0$. Lo fijamos para que su suma sin $w(z)$ sea $\le1/2$ para todo $r\ge r_0$. Ahora $r^{203}\le r_0^{203} w(z)$ y el último costo es acotado. Tomando el supremo junto con (3) obtenemos
$$
                            A\le C'+A/2 .
$$
Era finito para cada $N$ desde el principio. Por consiguiente $\mu_z(1)\le C w(z)$ sin dependencia de los parámetros del supremo de (1).

### 3. Las dos colas

Sobre $X_a>0,\ d_b>d_a$ la cuenta de [254, (4)] vale aun cuando $D=0$. Así tenemos $C_i(f_i)$ en [255, (1)–(2)]. Para $L\ge4$ entero, en la clase $f_i+k_i(u)=L$ basta exigir $C_i(L)$ y que $\eta_i^+(u)>L/2-2$ o $k_i(u)>L/2-1$. Por [255, (5)–(6)] y §2 se paga
$$
                         C w(L)e^{-b' L}.
$$
Para las clases menores basta la misma cota ampliando $C$, por §2. Como $\log w(L)=o(L)$ se sigue (1), incluso con el evento ampliado. La suma sobre clases sólo usa aristas y cortes de la medida ordinaria, sin suponer la ley de un gradiente típico en el punto seleccionado.

Por $D\le f_i^2$ y [254, (3)], simultáneamente para $L\ge2$ entero,
$$
                \int D\,d\lambda_N
              \le (C L)^{C L}(v(\rho)-1)+C e^{-b' L}.
$$
El primer sumando usa la masa total no negativa de $B-E$ en todo horizonte. Como $v(\rho)-1\sim1/M$ por [208, (4)], elegimos $L=\lfloor a\log M/\log\log M\rfloor$ con $a>0$ fijo suficientemente pequeño. El costo de la palabra en el primer sumando es $\le M^{1/2}$ para $M$ grande, y se deduce (2). $\square$

### 4. Alcance exacto

Por [254, (1)] resulta también
$$
   0\le 2\int I\,d\lambda_N-\int E\,d\lambda_N
       \le C\exp(-b\log M/\log\log M).
$$
La integral de $E$ es la probabilidad de origen común en $-N$ para los dos destinos, con el desempate de [254]. Puede ser pequeña si $n$ es muy grande. En particular no se deduce $\lim_{c\downarrow0}c\chi(r(c))=1$. Bajo las identidades de [254], el paso faltante para ese equivalente se reduce ahora a
$$
  \limsup_{c\downarrow0}\limsup_{n\to\infty}
        \int_{\{u<-\exp(M^\kappa)\}}D\,d\lambda=0 .                  \tag{4}
$$
No se puede intercambiar aquí la restricción de edad con el límite en $n$. Para el método del §2 haría falta reemplazar el uso del volumen del horizonte en (3) y en el último fallo de [257]. Según la revisión, §§4–5 de `revision_258.md`, para $N\le\exp(M^H)$ se admite cualquier $H<\beta/10$ fijando primero $r_0$ y dividiendo en $z_*=M^{1/10}/(2r_0)$. En (3) el costo para $z>z_*$ es entonces $\le 4\exp(2M^H-(2r_0)^{-\beta}M^{\beta/10})$. Para $H$ arbitrariamente grande se resuelve sólo la segunda dificultad escogiendo en [257] un exponente mayor. Además, a $c$ fijo en cualquier $N(c)<\infty$ el acceso simultáneo exige $i\le0$ e $i+1\ge n-Z_u$ con $Z_u$ de ley $\mathrm{Pois}(-u)$. Hay a lo sumo $(Z_u-n+2)^+$ aristas. Por independencia de los gradientes y el futuro, la cota $D\le f_i^2$ da $\int D\,d\lambda_{N(c)}\to0$ al crecer $n$. Por tanto toda la masa límite queda en la cola y (4) es equivalente a $c\chi(r(c))\to1$. La ley de semilla con centro exacto y su versión conjunta son problemas adicionales.
