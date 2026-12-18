# Alturas en los comienzos de los grupos de exclusión

**Resultados a período fijo.** Se amplía [objetivo.md](objetivo.md) §51 incluyendo datos de las dos alturas y la enumeración entera de los visibles. Se obtiene una expresión lineal en los gradientes directos, con coeficientes de alcance exponencial para densidades interiores de huecos en el muestreo por intercambio. No se presume independencia de los gradientes y la palabra de exclusión. Se explica también qué da una modificación que conserva esa independencia. El control asintótico de (CostoGrupos) queda abierto.

## 1. Los datos que permanecen en cada grupo

Trabajamos con las convenciones de §51. Hay $n\ge2$ visibles, $p\ge1$ huecos, $P=n+p$, con pendientes directas y reflejadas $r,s$ respectivamente. La enumeración $e=(x_j)$ de los visibles cumple $x_{j+n}=x_j+P$ y se toma módulo la traslación común por $Pp$. Escribimos $d_j=x_j-j$, $k_j=d_j-d_{j-1}$, $q=(Pr-ns)/p$ y
$$
    g_j=h_{x_j}+qd_j,\qquad b_i=\max(a_i,a_{i+1}),\qquad
    J=J(e)=\{j\bmod n:k_j>0\}.
$$
Tomamos el equilibrio conjunto de §51.1 de los gradientes directos y $e$, independiente del equilibrio de los gradientes reflejados. Con $j\in J$, sea $\ell_j$ la distancia al próximo índice en $J$ hacia la derecha, usando la copia a distancia $n$ si hay un solo índice. Es el largo del grupo de visibles consecutivos que comienza en $x_j$. En el levantamiento ponemos
$$
       M_j=\max_{j\le i<j+\ell_j}(g_i+b_i),\qquad
       H_j=g_j+a_j\qquad (j\in J).
$$
Los dos son independientes del representante de $j$ por la cancelación de las torsiones. Un cambio en el levantamiento de $e$ agrega una constante común a todos ellos.

Se puede reunir más información en el dato $\mathcal D$. Registramos $e$, las dos listas $M_j,H_j$ y además todas las diferencias $g_j-g_l,a_j-a_l$ para $j,l\in J$ en representantes fijos de $[0,n)$. La normalización $\widehat{\mathcal D}$ resta $\max_{j\in J} M_j$ sólo de las dos listas, dejando intactos $e$ y las diferencias. Una función $F$ de $\mathcal D$ será equivariante si al subir las dos listas en $\alpha$ su valor sube en $\alpha$.

En la Palm de §51.2, con índice $j$ escogido entre los comienzos, $\mathcal D_+$ denota el dato después del intercambio directo en $x_j$, incluida la actualización de $h$, y $\mathcal D_\leftarrow$ el de la marca reflejada en $j$, dejando intactos $h,e$. Todas las comparaciones se calculan con el mismo levantamiento inicial, siguiendo a los visibles en el intercambio. Entonces
$$
 \boxed{\begin{aligned}
      \widehat{\mathcal D}_+&\ \stackrel{\rm ley}=\ 
                         \widehat{\mathcal D}_\leftarrow,\\
      \mathbb E_{\rm int}\left[F(\mathcal D_+)-F(\mathcal D_\leftarrow)\right]
           &=\frac{v_P(r)-v_n(s)+n(s-r)/(P-1)}{\Lambda},
       \qquad \Lambda=\frac{pn}{P-1}.
 \end{aligned}}
\tag{PrimerosGrupos}
$$
La primera igualdad vale en la unión de los espacios para todas las enumeraciones. La segunda admite toda $F$ equivariante medible con $F(\widehat{\mathcal D}_+)$ integrable.

**Prueba.** Sea $i\notin J$. En la marca directa de $x_i$ la enumeración no cambia y $g_i$ se actualiza a $1+\max(g_i,g_{i-1})$, pues $x_{i-1}=x_i-1$. En la marca reflejada de $i$ los dos cambios de $b$ dan $b_i'=1+b_i$, $b_{i-1}'=\max(b_{i-1},1+b_i)$. Los dos índices pertenecen al mismo grupo, por lo que el máximo de ese grupo tiene el mismo valor posterior en las dos operaciones. Los otros máximos y todas las alturas de comienzos quedan fijos. Una marca directa en hueco deja todos los datos intactos.

Para una función acotada arbitraria de $\widehat{\mathcal D}$ compensamos las dos evoluciones. Su crecimiento medio es cero en cada una por estacionariedad. Al restar sólo quedan los términos de $j\in J$, que se evalúan en la Palm de intercambio, con estados posteriores distintos según la operación. Esto da la igualdad en ley. En particular no hay que restringir los potenciales a funciones deterministas de $d_j\bmod p$. Por ejemplo se puede tomar el máximo de $M_j+V_j$ con $V$ acotado función de $e$ y de las diferencias entre los comienzos de las dos líneas. En el lado reflejado hay que usar las diferencias **después** de la marca reflejada.

Para la segunda igualdad basta tomar $F=\max_j M_j$, pues se puede sustraer $F(\widehat{\mathcal D})$ con contribución media nula por la primera igualdad. Con el levantamiento seguido sin reanclar, $\max_j M_j-h_0-a_0-(q-r)d_0$ es integrable y estacionaria bajo cada evolución. Esto usa los momentos a tiempo fijo del rango de cada perfil periódico y el hecho de que en un período el rango de los $d_j$ es a lo sumo $p$. Cada transferencia reduce en uno la suma de $d_j$ en un período. Por estacionariedad de sus diferencias, la velocidad media de cada $d_j$ es $-\Lambda/n=-p/(P-1)$. Por tanto el crecimiento medio directo es $v_P(r)-(q-r)p/(P-1)$ y el reflejado $v_n(s)$. La misma cancelación anterior al compensar da la fórmula. Este argumento no impone (CU).

## 2. Un promedio de comienzos con fórmula lineal

Tomamos $p\ge2$. La función
$$
                       F=\frac1n\sum_{j\in J}\ell_j H_j
$$
es equivariante y cumple las condiciones de §1. En el intercambio de índice $j$ escribimos $i=x_j$, $\ell=\ell_j$ y definimos
$$
       A=\begin{cases}
            0 & k_j>1,\\
            j-\max\{l<j:k_l>0\} & k_j=1 .
          \end{cases}
$$
En el segundo caso existe otro comienzo en el período porque $p\ge2$. Con los gradientes directos $\eta_i=h_{i-1}-h_i$ anteriores, se obtiene
$$
 \boxed{\displaystyle
    v_P(r)=\frac p{P-1}\mathbb E_{\rm int}
          \left[\sum_{u=0}^{A}(\eta_{i-u}-r)
                          -(\ell-1)(\eta_{i+1}-r)\right].}
\tag{LinealExclusion}
$$
Aquí se ha eliminado el perfil reflejado. Para $P=2n$ la Palm de este enunciado es exactamente la del lado izquierdo de (CostoGrupos). El factor $p/(P-1)$ es explícito.

**Cálculo.** Se puede tomar $s=r$, de modo que $q=r$. Vemos $nF$ como la suma sobre los $n$ visibles del $H$ del comienzo de su grupo. Tras el intercambio el visible $j+1$ es un comienzo. Si $\ell>1$, las $\ell-1$ posiciones de $j+1$ hasta el final del antiguo grupo cambian su $H$ común en
$$
              -\eta_{i+1}+a_{j+1}-a_j .
$$
Si $k_j>1$, el visible $j$ sigue siendo comienzo y cambia su contribución en $\eta_i-r$. Si $k_j=1$ se une al grupo anterior. Su contribución cambia en
$$
              H_{j-A}-H_j
          =\sum_{u=0}^A\eta_{i-u}-r+a_{j-A}-a_j ,
$$
pues $x_j-x_{j-A}=A+1$ y sólo se cruzó un hueco. No cambia la contribución de ningún otro visible. Por independencia del perfil reflejado, condicionalmente en los datos directos las diferencias de $a$ tienen medias $r$ y $-Ar$, respectivamente. En el lado reflejado el cambio medio de $nF$ es $\ell v_n(r)$ dados los mismos datos directos. Finalmente
$$
              \mathbb E_{\rm int}\ell
           =\Lambda^{-1}\mathbb E\sum_{j\in J}\ell_j
           =n/\Lambda .
$$
Al aplicar (PrimerosGrupos) se cancela $v_n(r)$ y queda (LinealExclusion).

**Localización de los coeficientes.** Si $p/P$ permanece en un compacto de $(0,1)$, tanto $\ell$ como $A$ tienen cola exponencial uniforme bajo $\mathbb P_{\rm int}$. En efecto el sitio $i$ es un visible distinguido inmediatamente posterior a un hueco en una palabra uniforme. Fijado $i$, las otras $P-2$ posiciones son una muestra sin reemplazo con $n-1$ visibles. Para $\ell>m$ hacen falta $m$ visibles más a derecha, y para $A\ge m$ hacen falta $m$ visibles inmediatamente a izquierda de ese hueco. Las probabilidades son a lo sumo $((n-1)/(P-2))^m$ para $m\le P-2$ y se anulan para $m>P-2$. Este cálculo sólo usa la marginal de la palabra. Los gradientes que la acompañan tienen una ley condicional, y reemplazarlos por sus medias ordinarias en (LinealExclusion) daría erróneamente cero.

### Un hueco

Con $p=1$ hay un único comienzo $j$ y a cada intercambio pasa a serlo $j+1$. Sea $Y=x_j-1$ el hueco antes de la marca. Ahora $\Lambda=1$ y $F=H_j$. El cambio directo es $-\eta_{Y+2}+a_{j+1}-a_j$, pues $x_{j+1}=x_j+1$ y $d_{j+1}=d_j$. En la otra evolución el cambio medio es $v_n(r)$. La fórmula exacta es
$$
                   v_P(r)=r-\mathbb E\eta_{Y+2}\qquad(P\ge3).
\tag{UnHuecoMovil}
$$
El estado previo visto desde el hueco se toma en la ley ordinaria con ese marcador. Su salto a derecha tiene tasa constante uno. También se puede seguir la altura en $Y+1$. Sólo cambia cuando el hueco avanza a la marca en ese mismo sitio, y el incremento de la altura seguida es $-\eta_{Y+2}$. Su velocidad media es $v_P(r)-r$ al levantar el hueco con velocidad uno.

## 3. Qué ocurre si la palabra es independiente de la altura

Una modificación conserva la independencia exacta. En toda marca en $i$ intercambiamos $\sigma_{i-1}$ y $\sigma_i$, tanto para $10$ como para $01$. En el segundo caso el visible de $i-1$ se mueve a $i$. Se actualiza siempre la altura directa en $i$. Cada intercambio en el cociente de enumeraciones es involutivo. La ley uniforme de $e$ es invariante incluso condicionando en todas las marcas directas, porque se aplican permutaciones. Cada palabra tiene el mismo número de enumeraciones, al elegir el rótulo de un visible inicial y su levantamiento. Así se puede tomar $e$ uniforme independiente de los dos perfiles y de los relojes iniciales. En media los desplazamientos de $d_j$ se anulan por la involución a cada marca. La velocidad directa para un máximo de las listas pasa a ser $v_P(r)$.

En esta variante las contribuciones $10\to01$ se cancelan al reindexarlas por la enumeración de llegada junto con el término previo de la operación inversa. La identidad restante es la del **borrado estático** de los huecos. Para explicitarlo tomamos cualquier función de las listas que cumpla las condiciones de §1 con integrabilidad a e fijo, por ejemplo una combinación de los $M_j,H_j$ con pesos de suma uno dependientes de $e$. En el cambio directo $10\to01$ las alturas visibles de la enumeración de llegada coinciden con las que se verían en esa misma enumeración antes de actualizar $h$, pues el sitio actualizado es el abandonado. Se empareja el término con la enumeración $01$ anterior a la operación inversa, de igual peso e independiente de $h$. Las dos direcciones del intercambio se pueden levantar consecutivamente, de modo que se vuelva exactamente al representante inicial de $e$. Así se cancelan también las constantes de levantamiento en la suma de estos dos incrementos.

En lo que queda del par, $01\to10$ lleva al visible hacia el sitio $i$ marcado y lo actualiza a $1+\max(h_{i-1},h_i)$. La enumeración final tiene $i=x_j$ como comienzo. Al restar el valor previo del intercambio $10\to01$ sólo quedó actualizar la altura en $i$ **sin mover la enumeración**. Las marcas en $00$ se cancelan al compensar contra el lado reflejado como en §1, y las de $11$ no aportan. Por tanto se recupera, en promedio uniforme sobre $e$, la fórmula que se obtiene fijando desde el comienzo cada enumeración, conservando sólo sus alturas visibles y enfrentando las marcas en sus comienzos a las reflejadas de esos índices. En particular la independencia así obtenida no permite sustituir la ley de (LinealExclusion) por la ley producto.


## 4. Un marcador que siempre se aparta del camino

El caso de un hueco admite una variante en cualquier período $P\ge2$ y pendiente $r$. El marcador $M$ vive en los sitios. En toda marca directa de su sitio actual salta a la derecha en uno al mismo tiempo que se actualiza $h$. Además salta en uno a tasa privada $w-1$, con $w\ge1$, independientemente de los relojes directos, sin cambiar $h$. Para $w=1$, $M=Y+1$ en (UnHuecoMovil). Usamos una ley conjunta estacionaria por promedios temporales, con simetría cíclica conjunta y relojes futuros independientes. Se levantan los desplazamientos del marcador a la recta.

### 4.1. Proyección sobre el pasado directo

El marcador tiene velocidad $w$, pues sigue la primera marca propia o privada disponible y se reinicia la espera. La altura seguida $h_{M(t)}(t)$ crece en promedio a velocidad $v_P(r)-rw$ por estacionariedad del perfil corregido. Sólo cambia al saltar el marcador. En ambos tipos de salto el cambio es $-\eta_{M+1}$ antes del salto. En particular
$$
      \mathbb E\eta_{M+1}=r-v_P(r)/w .
\tag{SesgoMarcador}
$$
Sea $\mathcal C$ el pasado de todos los relojes directos hasta cero y $\rho_i^w=P\,\mathbb P(M=i\mid\mathcal C)$ a tiempo cero. Para $w>1$ se cumple
$$
     \boxed{\displaystyle
      \mathbb E[(\rho_i^w-1)(\rho_j^w-1)]
                  =\frac{P\mathbf1_{\{i=j\}}-1}{P(w-1)+1}.}
\tag{GramMarcador}
$$
La fórmula también vale para $w=1$. En efecto se toman dos marcadores con la ley condicional dada $\mathcal C$ y se usan relojes privados independientes en adelante. La ley condicional se propaga con los relojes directos revelados y las transiciones privadas. Es la nueva ley condicional dado el pasado directo en cada corte posterior por la independencia de los futuros. Las dos copias permanecen por tanto independientes condicionalmente y su diferencia módulo $P$ es estacionaria. Fuera de cero las tasas de los dos sentidos son $w,w$. En cero son $w-1,w-1$ pues la marca propia mueve a los dos. Para $P=2$ se suman las tasas de los dos sentidos. Por balance su masa en cero es $w/(P(w-1)+1)$ y la de cada otro sitio $(w-1)/(P(w-1)+1)$. Para $w=1$ la única ley estacionaria está en cero. Usando simetría cíclica conjunta se obtiene (GramMarcador).

Se puede elegir el perfil directo como función de $\mathcal C$. A período fijo basta una palabra que fuerce coincidencia de los gradientes para todas las entradas con la misma torsión. Dos barridos consecutivos acotan el rango corregido por una constante de $P,r$, como en [multilineas.md](multilineas.md) §1. Luego se marca cero suficientes veces para que domine a todos los representantes en $[0,P)$ aun tras pagar $2P|r|+P$, y se marcan en orden $1,\ldots,P-1$. Todas las diferencias quedan fijadas. La palabra aparece casi seguramente al remontar épocas del reloj superpuesto y las actualizaciones siguientes preservan la coincidencia. En toda ley estacionaria bilateral las coordenadas directas son así funciones del pasado de los relojes. Por tanto para toda prueba del perfil directo $F$ de segunda norma finita,
$$
     \sum_{i\bmod P}|\mathbb E[(\rho_i^w-1)F]|^2
                    \le \frac{P}{P(w-1)+1}\operatorname{Var}(F).
$$
Se aplica (GramMarcador) a combinaciones lineales de coeficientes de norma euclídea uno y se usa Cauchy. En particular (SesgoMarcador) identifica el coeficiente de $\eta_{i+1}$ frente a $\rho_i^w$ como $-v_P(r)/w$.

### 4.2. Un núcleo para la subida de altura

En la ley estacionaria anterior condicionada en $M(0)=0$, añadimos una marca directa en cero en ese instante. Sea $U_j(t)$ la diferencia no negativa de las dos alturas terminales en $j$ a duración $t$, con los mismos relojes directos posteriores y el mismo anclaje inicial. Ponemos
$$
       u_j(t)=\mathbb E[U_j(t)\mid M(0)=0],\qquad
       b_j(t)=\mathbb P(U_j(t)>0\mid M(0)=0).
$$
Aquí $b_j(t)$ es una probabilidad y no denota el reflejado de §1. Se admiten torsiones reales. Sea $p_t(j)=\mathbb P(\operatorname{Pois}(wt)\equiv j\bmod P)$. Entonces
$$
 \boxed{\displaystyle
       v_P(r)=w\int_0^\infty
         \sum_{j\bmod P} u_j(t)
               [p_t(j)-2p_t(j-1)+p_t(j-2)]\,dt .}
\tag{NucleoMarcador}
$$

**Prueba.** Sean $\mathsf P_t$ el semigrupo marginal de gradientes directos, $R_t$ el del marcador y $\partial_i$ el cambio al insertar una marca en el perfil. Con $F=\eta_1-r$, $G(M)=\mathbf1_{\{M=0\}}$, la derivada de $\mathbb E[(\mathsf P_t F)(R_tG)]$ en la ley conjunta estacionaria es
$$
      -\mathbb E\left[
         (\partial_M\mathsf P_t F)
                         \left((R_tG)(M+1)-(R_tG)(M)\right)\right].
$$
Al aplicar el generador conjunto al producto las dos partes marginales dan la derivada y sólo la marca en $M$ aporta el cambio simultáneo. Esto se justifica directamente por la serie de Poisson del número total de marcas en tiempo acotado. El rango corregido crece a lo sumo linealmente en ese número y tiene todos los momentos iniciales a $P$ fijo. La media del producto tiende a cero porque $R_tG$ converge uniformemente a $1/P$ y $\mathsf P_tF$ permanece centrada con primera norma acotada. A tiempo cero la media vale $-v_P(r)/(wP)$ por (SesgoMarcador). Al integrar y multiplicar por $P$ obtenemos
$$
     -v_P(r)/w=\int_0^\infty\sum_{i\bmod P}
            [u_{-i}(t)-u_{1-i}(t)]
            [p_t(-1-i)-p_t(-i)]\,dt.
$$
En efecto, $F$ lee la diferencia de alturas en $0,1$ y trasladamos la marca en $i$ a cero. La suma por partes prueba la fórmula. La convergencia absoluta a $P$ fijo resulta del decaimiento exponencial de las diferencias de $p_t$ y de $U_j(t)\le f(\eta_0(0-))$ por la contracción del máximo en norma uniforme.

### 4.3. Una cota integrada sin pérdidas para la probabilidad

Se tiene para todo $T>0$
$$
       \boxed{\displaystyle
       \int_0^T\frac1P\sum_{j\bmod P} b_j(t)\,dt
                            \le 1+\frac{wT}{P}.}
\tag{CrucesMarcador}
$$
Esto también acota el mismo promedio de $\mathbb E[\min(1,U_j(t))\mid M(0)=0]$. No necesita (CU) ni hipótesis sobre el tamaño del rango de los gradientes.

Fijemos el destino cero a tiempo $T$. Entre las marcas directas en $(0,T]$ contamos aquellas que ocurrieron en el sitio que ocupaba el marcador justo **antes** del salto y cuya eliminación baja estrictamente la altura terminal. Por Mecke la media de ese conteo es el lado izquierdo. La marca insertada en tiempo $s$ se elige con el marcador anterior, de ley uniforme por traslación. El estado visto desde él tiene la ley condicional que define $b$, y los relojes posteriores son independientes. El destino relativo es $-M(s-)$, que recorre los $P$ residuos con pesos iguales. Las posiciones posteriores del marcador no intervienen en la comparación de las dos alturas.

Toda marca que al eliminarla baja el premio terminal es usada por cualquier camino óptimo fijado de antemano en la realización completa. Para cada cobro contado, la posición levantada del camino en el cobro es $M(s-)+kP$ para algún entero $k$. Justo después de ese instante está estrictamente a la izquierda de $M(s)+kP$. Sigue estándolo para todo tiempo posterior. Para empatar en una marca tendría que avanzar al sitio ocupado por el marcador, lo que hace avanzar también a éste. Los saltos privados lo alejan todavía más. Así, entre los cobros contados en orden temporal, los enteros $k$ son estrictamente decrecientes. Como el camino es no decreciente, entre el primero y el último la diferencia en posiciones del marcador es al menos el descenso en $k$ por $P$. El conteo queda acotado por $1+(M(T)-M(0))/P$. Promediar prueba (CrucesMarcador).

El núcleo de (NucleoMarcador) pesa el incremento completo. Un salto que mejora el premio puede mejorar en más de una unidad por el uso del predecesor izquierdo. (CrucesMarcador) controla la cantidad de mejoras, sin acotar la multiplicidad ni el cambio con el período del perfil condicionado en el marcador.


## 5. Velocidad interior por olvido aleatorio

Sea $0<\beta<1$. En el período $P$ mantenemos un marcador $M$. La configuración directa sigue su evolución usual, sin intervención. Cuando una marca directa suena en $M=i$, avanzamos el marcador con probabilidad predecible $a_i\in[0,\beta]$ utilizando una moneda privada nueva. Añadimos avances privados de intensidad $\beta-a_i$ cuando $M=i$. Se admite que $a_i$ dependa del perfil y que se utilice un estado interno. Se trabaja en una realización estacionaria en tiempo y traslaciones cíclicas no anticipativa, con relojes futuros y aleatorios privados nuevos independientes del pasado. Para probabilidades constantes basta la construcción del §4. En el caso de reglas con memoria se formula la afirmación para cualquier tal realización.

El efecto de un avance es pasar de $M$ a $M+1$. Para las aristas con destino $M+i$, $1\le i\le P-2$, las marcas interiores son las usuales y un avance olvida la primera arista. Si hay marca directa en $M$ y no se avanza, la transferencia $f(\eta_M)$ se suma a la primera arista. El reloj de olvidos tiene intensidad constante $\beta$ incluso respecto del pasado completo, y las marcas en índices interiores móviles tienen tasa uno en la misma filtración. Los conteos de esos tipos son Poisson independientes, por las intensidades deterministas y ausencia de simultaneidad entre tipos. Se puede verificar superponiéndolos y usando sucesivamente la espera exponencial y las probabilidades constantes de cada tipo. Esto no da independencia de las transferencias rechazadas.

### 5.1. Preservación de la estimación en segunda norma

Sea $\rho_i=P\mathbb P(M=i\mid\mathcal C)$ con $\mathcal C$ el pasado directo como en §4.1. En la versión dinámica usamos las versiones anteriores a cada época para definir
$$
         J_i=P\mathbb E[\mathbf1_{\{M=i\}}a_i\mid\mathcal C].
$$
Entonces se tiene
$$
 \boxed{\displaystyle
      \mathbb E[(\rho_i-1)(\rho_j-1)]
         =D(\mathbf1_{\{i=j\}}-1/P),\qquad
      D=\mathbb E J_0^2/\beta\le
                     \frac{\beta}{1-(1-1/P)\beta}.}
\tag{GramAdaptativa}
$$
En efecto, al promediar la ecuación del indicador de posición en los aleatorios privados, la deriva es el transporte usual de tasa $\beta$. Los únicos incrementos aleatorios en la filtración de los relojes directos proceden de las marcas directas. Con $\widetilde N_i$ los conteos compensados se obtiene
$$
     d\rho_i=\beta(\rho_{i-1}-\rho_i)\,dt+
                 J_{i-1}\,d\widetilde N_{i-1}-J_i\,d\widetilde N_i .
$$
Esto se comprueba también condicionando un intervalo finito en los relojes directos hasta su extremo derecho. Entre marcas sólo contribuyen en media los traslados privados, de tasa proyectada $\beta\rho_i-J_i$. En cada marca de $i$ se traslada en media $J_i$ porque la moneda es nueva. Por no anticipación, condicionar los datos anteriores en los relojes directos posteriores a esos datos no los modifica. Para decisiones predecibles se toman las proyecciones predecibles en las integrales compensadas.

Para $z^P=1$, $z\ne1$, la deriva de $R_z=\sum_i z^i\rho_i$ es $\beta(z-1)R_z$. El término de variación cuadrática en la media de $|R_z|^2$ es $|z-1|^2 P\,\mathbb E J_0^2$ por unidad de tiempo. Por estacionariedad y $2\operatorname{Re}(z-1)=-|z-1|^2$ resulta $\mathbb E|R_z|^2=P\,\mathbb E J_0^2/\beta$. Las distintas frecuencias son ortogonales por invariancia cíclica, y $\sum_i\rho_i=P$. Fourier inversa da la igualdad. Como $0\le J_i\le\beta\rho_i$ y $\mathbb E\rho_i^2=1+D(1-1/P)$, se obtiene la cota.

Por la misma dualidad que en §4, para $r$ en compactos interiores de (CU) y $\beta$ separado de uno,
$$
      \sum_{j\bmod P}|\mathbb E\eta_{M+j}-r|^2
           \le D\operatorname{Var}\eta_0\le C,\qquad
      \left|\sum_{j=1}^n(\mathbb E\eta_{M+j}-r)\right|
            \le C\sqrt n\quad(1\le n\le P).
\tag{PerfilConEntrada}
$$
Se usa $\mathbb E\eta_{M+j}=\mathbb E[\rho_{-j}\eta_0]$ y el momento uniforme de [multilineas.md](multilineas.md) (MomN). Para límites locales de estos procesos móviles la cota persiste. Hay momentos uniformes de cada arista vista desde el marcador por Cauchy con $\|\rho_0\|_2\le C$ y los momentos superiores de (MomN). Esta es una frontera **con** transferencias rechazadas.

### 5.2. Radio exacto para la familia constante

Para dos parámetros constantes $a,b\in[0,\beta]$ y la misma deriva $\beta$, la polarización del cálculo de Fourier da
$$
   \mathbb E[(\rho_i^a-1)(\rho_j^b-1)]
                     =(\mathbf1_{\{i=j\}}-1/P)
                       \frac{ab}{\beta-(1-1/P)ab}.
\tag{RadioMarcador}
$$
Se usan los mismos relojes directos. El corchete cruzado incluye $ab\mathbb E[\rho_0^a\rho_0^b]$ en vez de $\mathbb E J_0^2$. La ecuación resultante determina el coeficiente. Las densidades proyectadas son únicas para cada parámetro en estos relojes, pues aplicar la misma cuenta a dos versiones con $b=a$ da diferencia de segunda norma cero.

Para $i$ fijo, $a\mapsto\rho_i^a-1$ admite una serie en $L^2$ de radio exactamente
$$
                        \sqrt{\beta/(1-1/P)} .
$$
En efecto (RadioMarcador) identifica el producto escalar con el de los vectores $(a^k (1-1/P)^{k/2}\beta^{-k/2})_{k\ge1}$ de $\ell^2$. Éstos engendran un subespacio denso al variar $a$ en el intervalo físico, por unicidad de series de potencias. La isometría de su clausura a la de los vectores de densidades da coeficientes ortogonales con las normas indicadas. Para $\beta<1$ fijo y $P$ grande el radio es menor que uno. Por tanto llevar formalmente el parámetro a $a=1$ para eliminar la entrada rechazada no funciona por convergencia de las densidades en segunda norma. Esto no excluye continuación de proyecciones particulares.

### 5.3. Lo que bastaría controlar en las transferencias

En el semieje de [frontera_critica.md](frontera_critica.md) §1, supongamos que además de los olvidos y relojes interiores se admite una entrada al primer sitio de lotes en $\{0,1\}$. Basta que sus tiempos sean un subconjunto de las épocas de un Poisson de tasa uno independiente de los olvidos y de los relojes interiores. Los tamaños y la elección del subconjunto pueden depender del pasado. Iniciando las tres versiones con restricciones desplazadas de la misma ley ordinaria de pendiente $r$, se tiene un encaje entre el semieje sin entrada y el sufijo desde la segunda coordenada de otro semieje sin entrada. En el superior se usa el Poisson adicional como reloj de la primera arista que se conserva por delante del sufijo. En cada una de sus marcas la transferencia es al menos uno. Por orden de las transferencias y olvidos comunes, el encaje persiste. En la versión superior el olvido también descarta la primera coordenada del sufijo al tomar el nuevo sufijo.

Por tanto, para una frontera intermedia construida **desde esa entrada inicial** y con $\beta=c_r$, cualquier límite de sus medias queda entre las medias críticas $\mathbb E_{\nu_r}\eta_i$ y $\mathbb E_{\nu_r}\eta_{i+1}$. La diferencia en las sumas de déficits hasta $n$ es a lo sumo $e_1(r)$. Habría que justificar asimismo la comparación de las leyes iniciales si se parte de un marcador estacionario. En (GramAdaptativa) la restricción $a_i\le\beta<1$ permite rechazos de lotes de tamaño mayor que uno. La estimación no basta para aplicar este encaje.


## 6. Una regla de reserva y su cadencia exacta

En la recta o en un período $P\ge3$, con sólo los relojes directos, probamos la regla siguiente para el marcador $M$. Se avanza únicamente en una marca del sitio $M$ y se avanza si y sólo si
$$
                        \eta_{M+1}+f(\eta_M)>0 .
\tag{Reserva}
$$
Es la regla mínima entre las que en cada rechazo requieren que la primera coordenada después de recibir la transferencia sea no positiva. Se puede usar también el desempate débil, avanzando en la igualdad.

**Efecto de los rechazos.** En la recta mantengamos un segundo perfil de semieje a derecha de $M$, iniciado con los mismos gradientes, usando los relojes interiores y olvidando cuando $M$ avanza, pero suprimiendo la entrada de toda marca de $M$. Las aristas a distancia al menos dos son siempre iguales en ambos procesos. En la primera la diferencia es no negativa, y cuando es positiva el gradiente mayor es no positivo. En efecto, todo rechazo deja esa coordenada no positiva en el proceso completo. En una marca interior de esa coordenada se transfiere exactamente uno en ambas versiones mientras haya diferencia y la coordenada mayor sigue siendo no positiva. Al olvidar se elimina toda diferencia, incluida la transferencia en la marca de olvido. Esto prueba por inducción el enunciado, que se aplica a cada horizonte finito por recorte a los prefijos necesarios. Los tiempos de olvido se toman del proceso completo, por lo que no se identifica la ley resultante con $Q^\beta$.

### 6.1. Anticipar el movimiento de una frontera

Sea $X$ el marcador que avanza en una marca de su propia posición cuando $\eta_X>0$. Entonces
$$
           \boxed{\displaystyle
                   M=X-1+\mathbf1_{\{\eta_X>0\}}}
\tag{Anticipo}
$$
sigue (Reserva). Si se usa $\ge0$ en los tres sitios de las dos reglas y la fórmula, la identidad sigue siendo válida.

En efecto, cuando $\eta_X\le0$ y $M=X-1$, una marca en $X$ deja el gradiente negativo y no mueve $X$. Sólo una marca en $M$ puede volver positivo ese gradiente. Lo hace precisamente bajo la condición de (Reserva), con lo que adelanta $M$ a $X$. Cuando $\eta_X>0$ y $M=X$, la positividad se conserva hasta la marca de $X$, que adelanta $X$ en uno. En esa marca la nueva coordenada en $X+1$ es $\eta_{X+1}+f(\eta_X)$ con índices y valores anteriores. Según su signo, la fórmula adelanta $M$ también o lo deja inmóvil. Para el caso débil se usa que una marca en un sitio de gradiente negativo lo deja estrictamente negativo.

Cualquier $M$ inicial, incluso si no tiene la representación en ese instante, la adquiere tras su primera marca propia. Se toma como $X$ el sucesor de su posición anterior. Alternativamente, para $M(0)=m$ fijo se puede encerrar su trayectoria entre las dos versiones de (Anticipo) iniciadas con $X(0)=m,m+1$, ya que la actualización de posiciones bajo (Reserva) preserva el orden. Bajo (Anticipo) las cantidades de olvidos y de avances del corte $X$ difieren en módulo a lo sumo en uno sobre **cualquier** intervalo.

### 6.2. Velocidad y escala de la desviación

En la recta en equilibrio ordinario bajo (CU), para $M(0)=m$ determinista, la velocidad de (Reserva) es $c_r=v'(r)$ en ambos desempates. Más precisamente, si se dispone localmente de la potencia $p>2$ y $\xi=(p+1)/(2p)$,
$$
             \|M(t)-m-c_rt\|_q\le C_{K,q}(1+t)^\xi ,
                        \qquad 1\le q<\infty .
\tag{CadenciaReserva}
$$
En efecto, al seleccionar en cada actualización el predecesor izquierdo si $\eta_i>0$, y el del sitio propio en otro caso, el mapa de orígenes en el tiempo inicial es no decreciente en el destino. La posición de $X$ es el primer destino cuyo origen es al menos $X(0)$. Esto se mantiene marca a marca, pues la única oportunidad de variar esa frontera es una marca de su sitio actual, y el criterio de elegir el predecesor izquierdo es el indicado. Para el desempate débil se selecciona la izquierda también en los empates. Consultando destinos deterministas a distancia $D t^\xi$ a ambos lados de $X(0)+c_rt$, [G] (OriM) da probabilidad $\le C_lD^{-l}$ de quedar fuera de ellos para $t\ge1$, $D\ge2$, ajustando constantes por redondeos. El encaje de §6.1 y la integración de la cola dan (CadenciaReserva). Para duraciones acotadas basta el conteo de oportunidades sucesivas de tasa uno. La convergencia casi segura de la velocidad se sigue por Borel–Cantelli en tiempos enteros con $q$ grande y monotonía temporal. La cota en (CadenciaReserva) también se extiende al máximo de la desviación hasta $t$ por (TubM) aplicado a los dos destinos anteriores. Los caminos óptimos elegidos hacia ellos dejan a la frontera entre ambos a todo tiempo si sus orígenes quedaron a sus lados, porque la posición de cada camino en un corte tiene el mismo origen elegido.

En período finito con gradientes enteros y $r=k/P$, las velocidades medias estacionarias en ambos desempates son, respectivamente,
$$
          P(v_P(k/P)-v_P((k-1)/P)),\qquad
          P(v_P((k+1)/P)-v_P(k/P)).
$$
Para la regla estricta se quita una unidad de gradiente en $X$ y se usan los mismos relojes en la configuración con masa inferior. La unidad de diferencia avanza precisamente si $f(\eta_X)-f(\eta_X-1)=1$, equivalente a $\eta_X>0$. Para la débil se añade en $X$ una unidad al perfil dado. En cada caso la diferencia total de las corrientes de todas las filas cuenta los movimientos. Existe ley estacionaria conjunta por promedios temporales, o se usa directamente la fórmula de velocidad de [multilineas.md](multilineas.md) §1 en ambos períodos de igual tamaño y masas distintas. La diferencia acotada de los dos conteos por (Anticipo) concluye. En compactos de (CU) estas dos secantes convergen a $c_r$ cuando $P$ crece y $k/P$ se aproxima a $r$, por convexidad y convergencia de $v_P$ a $v$.

### 6.3. Dos obstrucciones a identificar los olvidos

La velocidad de §6.2 coincide con la crítica de [frontera_critica.md](frontera_critica.md) §2. Esto no da la independencia ni la cadencia de Poisson que se emplean en esa construcción.

Primero, cuando $\eta_{M+1}>0$ la intensidad instantánea de avance es uno, aun si sólo se conoce el primer gradiente y la historia previa de olvidos. La condición obliga a aceptar la siguiente oportunidad en el estado actual, por $f\ge1$. Este estado tiene probabilidad positiva en el equilibrio conjunto del anillo para $P\ge4$. Desde cualquier entrada se pueden hacer muchas marcas en $M+1$ sin mover $M$ para tener $h_{M+1}>h_{M+2}$. Después se hacen suficientes marcas en $M-1$ para que en la marca de $M$ se avance. Al hacerlo, la posición nueva tiene como siguiente gradiente el de $M+2$ anterior, estrictamente positivo. Todo esto se puede imponer en una unidad de tiempo con probabilidad condicional positiva, fijando las cantidades según la entrada y prohibiendo otras marcas. Por estacionariedad se obtiene la afirmación. En particular (Reserva) no tiene una intensidad constante menor que uno en esa filtración.

Segundo, la ley estacionaria del marcador determinista en el anillo tiene densidad proyectada de norma cuadrada $P$. En efecto $X$ es función de los relojes directos del pasado. Una palabra que sincroniza todas sus posiciones es la de [etiqueta_marcador.md](etiqueta_marcador.md) §1, usando dominaciones estrictas para las dos reglas. Tras los barridos y la repetición de cero, en las marcas de $1,\ldots,P-1$ todos los cortes que alcanzan la marca avanzan y terminan en el residuo cero. Para $M$ se usa el encaje de §6.1, pues después de la sincronización de los dos cortes sus posiciones en (Anticipo) coinciden módulo $P$. Así $\rho_i=P\mathbf1_{\{M=i\}}$ y en (GramAdaptativa) el coeficiente de la matriz de covarianzas sería $P$, sin el control uniforme de esa fórmula. Esta obstrucción concierne a la densidad dada la historia de relojes, no decide la magnitud del sesgo de un gradiente particular.

### 6.4. Alcance de la regla

Se puede escoger en la igualdad de (Reserva) entre avanzar y no avanzar, incluso con una decisión privada que dependa del pasado. La posición queda entre las dos reglas extremas por orden. Por ello (CadenciaReserva) permanece válida desde $m$ determinista, y la protección del primer sitio también. El argumento de sincronización de §6.3 se refiere a cada desempate determinista fijo. No demuestra la misma conclusión para desempates aleatorios. Para transferir el resultado al criterio de frontera aún habría que controlar el sesgo creado por ver el perfil desde esa posición y la modificación de la ley de olvidos.


## 7. Cuánto cuesta la parte que necesita reserva

Ahora trabajamos en la **recta**, en la ley ordinaria $\mu$ del perfil entero de pendiente $r$ con sus relojes bilaterales. Sea $\beta=c_r$ y $Q_t=Q_t^\beta$ el semigrupo del semieje con olvidos independientes de tasa $\beta$ de [frontera crítica](frontera_critica.md) §1. Para $n\ge1$ definimos
$$
  F_n=\sum_{i=1}^n\eta_i,\quad
  A_n(T)=nr-\mu Q_T F_n,\qquad
  Z_t=\partial_0 Q_t F_n ,
$$
donde $\partial_0$ actúa **antes** del semigrupo, en el perfil completo. Para $Z_t$ se añade $f(\eta_0)$ al primer sitio del semieje y se compara la masa en los primeros $n$ sitios después de evolucionar con idénticos relojes y olvidos. Así $0\le Z_t\le f(\eta_0)$ por orden y conservación de las diferencias hasta su olvido. Escribimos
$$
                     B_{n,T}=\int_0^T Z_t\,dt.
$$
La entrada de esta prueba es la ordinaria $\mu$. En particular el lote y el sufijo difieren en ley de los de [objetivo.md](objetivo.md) §53 en la inyección desde la ley crítica.

### 7.1. Marcadores vistos en el origen

Construimos pesos $\rho_i^a(t)$ en la recta para $0\le a\le\beta$, poniendo peso uno en todos los sitios al tiempo $-T$. En cada marca directa de $i$ trasladamos una fracción $a$ de su peso al sitio siguiente. Entre marcas también hay transporte continuo de intensidad $\beta-a$ por unidad de masa hacia el sitio siguiente. Usaremos esta construcción en el límite $T\to\infty$.

Una justificación a tiempo finito es iniciar un marcador de §5 por sitio, usar aleatorios privados auxiliares y tomar sus probabilidades de transición condicionadas en los relojes directos. Se suman las que terminan en el índice pedido. El movimiento de cada marcador tiene conteo Poisson de tasa $\beta$. Las normas de cualquier orden $q<\infty$ de estas sumas son finitas en horizonte acotado, porque cada probabilidad condicional desde distancia $m$ tiene norma $q$ a lo sumo $\mathbb P(\operatorname{Pois}(\beta T)\ge m)^{1/q}$. Las cotas en un intervalo de tiempo usan el mismo mayorante. Por traslación y Tonelli la esperanza es uno. Las ecuaciones proyectadas de §5.1 son válidas por truncación de la lista inicial y paso al límite con esos mayorantes.

Precisamos las cotas y damos la versión para controles predecibles $a_i(t)\in[0,a_*]$ covariantes por traslación, $a_*\le\beta$, funciones de la historia directa hasta $t-$. Los pesos tienen la ecuación de §5.1 con $J_i=a_i\rho_i$. Con $p_u(j)=\mathbb P(\operatorname{Pois}(\beta u)=j)$ para $j\in\mathbb Z$, entendida nula para $j<0$, la solución desde tiempo $-T$ cumple
$$
 \rho_i(t)-1
     =\sum_{k\in\mathbb Z}\int_{-T}^t
       [p_{t-w}(i-1-k)-p_{t-w}(i-k)]\,J_k(w-)\,d\widetilde N_k(w).
\tag{PesoRecta}
$$
Se aplica la variación de constantes al transporte de tasa $\beta$. La convolución determinista actúa en los campos con norma $\sup_i\|\cdot\|_2$ y conserva las constantes. La deriva es un operador acotado allí, y la integral estocástica se justifica por isometría, la cota uniforme en segunda norma a horizonte finito y la suma cuadrática de los coeficientes. Equivale a multiplicar la ecuación de cada sitio por el núcleo hacia el destino $i$ y sumar, cancelando las derivadas de los coeficientes con la deriva. La cola de Poisson justifica el paso desde sumas finitas.

Para cualquier vector determinista $\theta$ de soporte finito,
$$
 \sum_k\int_0^\infty
    \left|\sum_i\theta_i[p_u(i-1-k)-p_u(i-k)]\right|^2du
              =\frac1\beta\sum_i\theta_i^2.
\tag{CalorMarcador}
$$
En efecto la derivada de la norma cuadrada de la convolución de $\theta$ por $p_u$ es menos $\beta$ por la norma cuadrada de sus diferencias. La norma tiende a cero por Fourier o por $\sup_j p_u(j)\to0$. Por (PesoRecta), si $L$ es el supremo de $\mathbb E\rho_i(t)^2$ hasta un instante finito dado, se tiene $L\le1+(a_*^2/\beta)L$. Por tanto
$$
 \left\|\sum_i\theta_i(\rho_i(t)-1)\right\|_2^2
                         \le \frac{a_*^2}{\beta-a_*^2}\sum_i\theta_i^2 .
\tag{GramRecta}
$$
Todo esto vale también para controles dependientes del horizonte de la prueba.

A $a$ constante, al remontar cada vez más el instante inicial, los pesos forman una martingala en la información creciente de las losas de relojes directos hasta $t$. Para verlo se condiciona en la parte final del intervalo. El transporte es lineal, y en el corte los pesos anteriores son independientes de esa parte y tienen media uno. Se obtiene el límite en segunda norma. Los campos así obtenidos son estacionarios y siguen (PesoRecta) desde $-\infty$ por isometría y (CalorMarcador). Para $a=\beta$ escribimos $\rho_i^*$. En ese caso
$$
       \mathbb E\rho_i^*=1,\qquad
       \mathbb E[(\rho_i^*-1)(\rho_j^*-1)]
                   =\frac{\beta}{1-\beta}\,\mathbf1_{\{i=j\}}.
\tag{PesoEstacionario}
$$
La isometría en (PesoRecta) da el coeficiente $\beta\mathbb E(\rho_i^*)^2$ sobre la diagonal y cero fuera de ella, por polarización de (CalorMarcador). Esto prueba la fórmula.

### 7.2. La masa proyectada de los rechazos

Para una prueba $\Psi$ del perfil entero y cualquier peso de §7.1,
$$
   \left|\mathbb E\left[(\rho_0(t)-1)\sum_i\theta_i \tau_i\Psi(\eta(t))\right]\right|
        \le\frac{a_*}{\sqrt{\beta-a_*^2}}
                     \|\theta\|_{\ell^2}\sqrt{\operatorname{Var}_\mu\Psi}.
\tag{ProyeccionPeso}
$$
Se traslada cada sumando a $\Psi$ en el origen y se usa (GramRecta).

En los controles de §7.1 iniciamos ahora con todos los pesos iguales a uno al tiempo cero y escribimos $\rho_0(u),J_0(u)$ para sus valores posteriores. Se tiene
$$
 \begin{aligned}
   A_n(T)&=\mathbb E B_{n,T},\\
   A_n(T)+\mathbb E[(\rho_0(T)-1)F_n(\eta(T))]
        &=\int_0^T\mathbb E[
              (\rho_0(u)-J_0(u)) Z_{T-u}(\eta(u))]\,du .
 \end{aligned}
\tag{ReservaProyectada}
$$
Para la segunda identidad, seguir un marcador desde cero y promediar al tiempo $u$ en la configuración relativa a su posición es lo mismo que pesar por $\rho_0(u)$ y observar en el origen. En efecto, en la suma de los destinos se traslada cada término al origen y las posiciones iniciales recorren una vez todos los sitios. La identidad usa la invariancia por traslación de la ley completa y no presupone que el marcador sea independiente del perfil. Igual con un factor de aceptación se obtiene $J_0$.

En ese marco el semieje tiene las evoluciones interiores y olvidos de $Q_t$, y recibe las transferencias rechazadas a tasa $1-a_M$. Al comparar el valor final de $F_n$ con el que daría $Q_T$, se telescopa sobre los rechazos. En cada uno se conserva toda la evolución real previa y se prolonga después únicamente por los olvidos y las marcas interiores. La esperanza del cambio condicional al estado y al rechazo en $u$ es $Z_{T-u}$ visto desde el marcador. Esto se debe a que los conteos móviles de esos tipos tienen intensidades constantes y por tanto el futuro de esos conteos es independiente del pasado también en los tiempos de rechazo. Se puede justificar para cada lista finita de sitios por la ley exponencial de las elecciones sucesivas de esos tipos y pasar a todos por consistencia. Sólo se necesitan los primeros $n$ sitios más la cantidad de olvidos futuros para cada comparación. El número de rechazos en el horizonte es finito y los términos positivos se integran por compensación. La integrabilidad resulta de $Z_t\le f(\eta_0)$, (GramRecta) y los momentos locales. Esto prueba la segunda línea. La primera es el caso de aceptación nula.

Se puede comenzar también con el peso estacionario de $a=\beta$ en vez de uno. La misma comparación da
$$
 (1-\beta)\mathbb E[\rho_0^* B_{n,T}]
       =\mathbb E[\rho_0^* F_n]-\mathbb E[\rho_0^* Q_TF_n].
\tag{ReservaEstacionaria}
$$
El primer sumando del lado derecho difiere de $nr$ en $O_K(\sqrt n)$ por (ProyeccionPeso). Para el segundo importa que la dependencia de la entrada ordinaria desaparece al hacer $T\to\infty$ para cada $n$ fijo. En efecto, acoplando en orden la entrada ordinaria y la crítica $\nu_r$ con los mismos relojes de semieje, el número esperado de diferencias en ese prefijo en tiempo $T$ tiende a cero por [frontera crítica](frontera_critica.md) §2. La segunda norma también tiende a cero por los momentos superiores uniformes. 
Para la entrada crítica misma se tiene $\|Q_T F_n-\nu_r F_n\|_{L^2(\nu_r)}\to0$. Para comprobarlo realizamos la pared hacia atrás anclada en cero con su Poisson de olvidos independiente de los relojes directos. En cada instante inicial $-m$ entero se toma la entrada del perfil ordinario en el sufijo a derecha de esa pared y se suprimen las marcas de la pared y a su izquierda hasta cero. Los gradientes resultantes en cero decrecen coordenada por coordenada en $m$, por el orden con el proceso completo en la duración añadida y el orden posterior. El límite es finito con ley $\nu_r$ por la convergencia en prefijos. Se puede construir simultáneamente en los cortes enteros intermedios. La compatibilidad con la evolución entre cortes se verifica en cada prefijo usando sólo un prefijo inicial de largo finito casi seguramente por la cantidad de olvidos.

En coordenadas móviles, las losas unitarias formadas por los olvidos y los relojes de todas las filas, trasladados según la posición de la pared al final de cada losa, son independientes e idénticamente distribuidas. Condicionalmente en el proceso de olvidos se aplican traslaciones espaciales deterministas a los relojes independientes de cada losa. La transformación permite reconstruir hacia atrás las posiciones respecto del borde en cualquier corte usando sólo las losas anteriores a él. Como el equilibrio ordinario de [A] es función del pasado directo compatible con traslaciones, el perfil crítico en cada corte es así función de estas losas anteriores. En particular la esperanza condicional de $F_n$ en cero dadas las losas hasta $-m$ es $Q_m F_n$ en el perfil crítico de ese corte. Por trivialidad de la cola de losas independientes y convergencia de martingalas inversas en segunda norma, se obtiene la afirmación para tiempos enteros. Los demás se siguen por contracción en la ley invariante. Junto con el acoplamiento anterior y Jensen esto da $Q_TF_n\to\nu_r F_n$ en $L^2(\mu)$ también.

Por lo tanto, con $B_n=\int_0^\infty Z_t\,dt$ y $A_n(r)$ como en (CriterioFrontera), el límite en (ReservaEstacionaria) da
$$
 \boxed{\displaystyle
    \mathbb E B_n=A_n(r),\qquad
    (1-\beta)\mathbb E[\rho_0^*B_n]=A_n(r)+O_K(\sqrt n).}
\tag{CostoReserva}
$$
Se usa convergencia monótona para las integrales no negativas. Si $B_n$ tiene segunda norma finita, Cauchy y (PesoEstacionario) dan
$$
      \beta A_n(r)
           \le \sqrt{\beta(1-\beta)\operatorname{Var}_\mu B_n}
                     +C_K\sqrt n .
\tag{DispersionReserva}
$$
En particular, en un fallo cúbico existe una sucesión con $A_n(r)/\sqrt n\to\infty$ y allí la razón $\operatorname{Var} B_n/A_n(r)^2$ es al menos $\beta/(1-\beta)-o(1)$, admitiendo varianza infinita. Una separación estricta uniforme por debajo de ese umbral, hasta un error aditivo de orden $n$ en la varianza, bastaría para (Objetivo). No se demuestra esa separación.

### 7.3. Obstrucción a controlar sólo el peso

El coeficiente de (DispersionReserva) está ligado a una identidad de todos los controles estacionarios. Supongamos que $\rho_i,J_i$ satisfacen (PesoRecta) desde $-\infty$, son estacionarios con $\mathbb E\rho_i=1$ y de segunda norma finita. Entonces
$$
                 \mathbb E[(\rho_i-J_i)\rho_i^*]=1 .
\tag{PuntoCiego}
$$
En efecto se multiplica (PesoRecta) para $\rho_i-1$ y para $\rho_i^*-1$, usando la isometría cruzada con los mismos relojes. El integrando esperado de los coeficientes de marca es $\beta\mathbb E[J_0\rho_0^*]$ por estacionariedad. La integral de la suma de cuadrados de los coeficientes deterministas vale $1/\beta$ por (CalorMarcador). Así $\mathbb E[(\rho_i-1)(\rho_i^*-1)]=\mathbb E[J_i\rho_i^*]$ y se obtiene la fórmula.

Esto impide conseguir un factor estrictamente menor que uno acotando $\rho_i-J_i$ punto a punto por una constante universal. Incluso combinar varias pruebas de este tipo con coeficientes de suma uno conserva la identidad. En (CostoReserva) es esencial aprovechar que $B_n$ es una función concreta del perfil y no una variable no negativa arbitraria del pasado de relojes. La identidad (PuntoCiego) no afirma que $B_n$ sea proporcional a $\rho_0^*$.

### 7.4. La contribución de variar la aceptación en el perfil completo

En el sistema completo escribimos $P_t$ para el semigrupo de gradientes y $R_t^\beta=\sum_j p_t(j)\tau_j P_t$ para el observado desde un desplazamiento de Poisson independiente de tasa $\beta$. Para $F$ de segunda norma finita y $\theta$ de soporte finito,
$$
  \int_0^\infty \mathbb E_\mu\left|
       \partial_0(\tau_1-I)R_t^\beta\sum_i\theta_i\tau_i F\right|\,dt
         \le \beta^{-1/2}\|\theta\|_{\ell^2}
                         \sqrt{\operatorname{Var}_\mu F}.
\tag{CambiarAceptacion}
$$
El operador interior es la diferencia entre hacer juntos la marca en cero y el olvido, y contabilizar por separado sus dos efectos. Para ver la cota directamente, al abrir el convolucionado los coeficientes de $\partial_0\tau_j P_tF$ son las diferencias del núcleo de (CalorMarcador), con una posible inversión del índice. Sus cuadrados integrados y sumados valen $\|\theta\|_2^2/\beta$. Por traslación y la estimación de energía de las marcas,
$$
  \int_0^\infty \sum_j\|\partial_0\tau_j P_t F\|_2^2\,dt
       =\int_0^\infty \sum_i\|\partial_iP_t F\|_2^2\,dt
       \le \operatorname{Var}_\mu F .
$$
En efecto en un horizonte finito las diferencias son los saltos de la martingala de predicción de $F$ desde el estado corriente, con el tiempo restante como argumento de $P_t$. Basta primero tomar $F$ cilíndrica acotada y sumar en un conjunto finito de filas. La fórmula de saltos se comprueba por el cono finito o por aproximación en cajas, y la desigualdad se obtiene compensando sus cuadrados. El límite en las filas, el tiempo y las aproximaciones de $F$ se obtiene por monotonía y continuidad en la norma de energía. Para identificar las diferencias en el límite basta la absoluta continuidad de una marca terminal por [borde_condicional.md](borde_condicional.md) (PalabraTerminal) o interpretar la fórmula en el espacio de los integrandos de la martingala. Cauchy–Schwarz en tiempo e índices prueba (CambiarAceptacion). Así la diferencia entre dos lecturas vecinas de una marca integrada admite una cota directa. La respuesta sin esa diferencia en el semieje sigue siendo la de (CostoReserva).


## 8. Contactos al desplazar el ancla

Usamos las convenciones de [objetivo.md](objetivo.md) §§55–57 y [frontera_critica.md](frontera_critica.md) §9, en la recta bajo (CU). Tomamos $s$ en un compacto interior, $\beta=c_s$, $l=s-\epsilon$, $\epsilon>0$ pequeño, $g$ de gradientes $X\sim\nu=\nu_s^\beta$ en el semieje y $a$ máscara reflejada independiente de pendiente $l$. Escribimos
$$
 M_j=\max_{i\ge j}(g_i+b_i),\quad
 S_j=g_j+b_j-M_{j+1},\quad I_j=\mathbf1_{\{S_j\ge0\}},\quad
 P_j=(S_j)^+,\qquad b_i=\max(a_i,a_{i+1}).
$$
Los índices de $I_j,P_j$ representan posiciones, sin promedio en la máscara. Los $p_i^l(X)=\partial_i V_l(X)$ para $i\ge1$ sí incluyen tal promedio $\mathbb E_a$. En particular
$$
 p_i^l=\mathbb E_a(g_i+f(\eta_i)+b_i-M_0)^+,\qquad
 \sum_{i\ge1}p_i^l=v(l)-\mathbb E_a I_0 .
$$
Ponemos $C_j=\mathbb E(I_j+\beta P_j)$, $d=F_\beta(l)-F_\beta(s)$, $L=1+\log(1/\epsilon)$. Todas las cotas que siguen son uniformes en el compacto.

### 8.1. La entrada que resta al exponer una arista

Para $j\ge1$ se tiene
$$
 \boxed{\displaystyle
 C_j=d+\mathbb E(f(\eta_j)-S_j^-)^+,\qquad
 \mathbb E p_j^l\le C_j-d.}
 \tag{EntradaContacto}
$$
En efecto se compensa $U^jV_l$ en el semieje estacionario de tasa $\beta$. Los términos de filas $>j$ y el olvido tienen suma media $F_\beta(l)+\beta\mathbb E\eta_{j+1}-C_j$ por (PotencialFrontera). Las filas $<j$ no influyen. Al actualizar $j$, el ancla sube $f(\eta_j)$ y el máximo con esa ancla sube $(f(\eta_j)-S_j^-)^+$. Por (PerfilFrontera), $\mathbb E f(\eta_j)=F_\beta(s)+\beta\mathbb E\eta_{j+1}$. Restando resulta la identidad. La cota usa $M_0\ge M_j$. Las compensaciones se justifican por truncación como en (PotencialFrontera), para cada $j$ fijo. Las estimaciones sobre las alturas ancladas en $j$ se deducen de (PerfilesContacto), con constantes que pueden depender inicialmente de $j$.

Se tiene $C_0=d\asymp\epsilon^2$ y $C_j$ no decrece en $j$ por el orden de los sufijos en la ley crítica y la monotonía de $I_0,P_0$ en los gradientes directos. También $C_j\le C\epsilon L^3$ para todo $j$. Para verlo, se domina el sufijo por el perfil ordinario de pendiente $s$. En éste la media de $P_0=M_0-M_1$ es $\epsilon$ por estacionariedad espacial de los gradientes y las medias de las anclas. Tras una marca reflejada en cero, el nuevo $P_0$ es al menos el antiguo $I_0$. La densidad de (PalabraTerminal) de [borde_condicional.md](borde_condicional.md) §5 tiene norma $q$ a lo sumo $Cq^3$ bajo la ley ordinaria reflejada. Por Hölder e interpolación entre normas uno y dos,
$$
  \mathbb E I_0 \le C q^3 (\mathbb E P_0)^{1-2/q}
                                     \|P_0\|_2^{2/q}
                  \le C'\epsilon L^3
$$
en la ley ordinaria, tomando $q=2+L$. El momento local es uniforme pues $P_j\le|\eta_{j+1}|+|a_{j+1}-a_j|$.

### 8.2. Una estimación cerca de la pared

Se cumple con una constante $C$ del compacto
$$
 \boxed{\displaystyle C_{j+1}\le C L^3 C_j\quad(j\ge0).}
 \tag{TrasladarContacto}
$$
Sea $A=I_j$ o $P_j$ y llamemos $\partial_i^a$ a la diferencia en una marca reflejada. Todas las diferencias directas $\partial_i A$ para $i>j$ son no positivas. Para $i\ge j+2$ son exactamente $\partial_i^a A$, pues la marca produce idéntico incremento en $M_{j+1}$ por trasposición y deja $g_j+b_j$ fijo. Para la máscara las únicas filas restantes que intervienen son $j,j+1$. Por estacionariedad de la máscara y positividad de $A$,
$$
 \sum_{i\ge j+2}\mathbb E|\partial_i A|
   =\mathbb E(\partial_j^a A+\partial_{j+1}^a A)
   \le \mathbb E[A(g,\Phi_j^a a)+A(g,\Phi_{j+1}^a a)].
$$
Para justificar la suma se trunca $M_{j+1}$ en $m>j+1$. La marca extra en $m+1$ tiene efecto despreciable al crecer $m$ por el mismo argumento de §55.2 de la referencia. En los demás índices grandes una alteración sólo puede venir de competir con $g_{j+1}+b_{j+1}$ tras la actualización, de probabilidad menor que cualquier potencia inversa del índice para $j,\epsilon$ fijos por (PerfilesContacto). Los momentos locales de los incrementos bastan para pasar a la suma. La misma justificación vale para la compensación directa posterior.

Cada uno de los dos términos finales es $\le C L^3 C_j$ aplicando (PalabraTerminal) a la máscara como en §8.1. Más precisamente $\mathbb E A\le C C_j$, $\|A\|_2\le C$ y $C_j\ge d\ge c\epsilon^2$, de modo que $C_j^{1-2/q}\le C' C_j$ para $q=2+L$. Además $|\partial_{j+1} A|\le A$. En la compensación directa $\partial_j A\ge0$ si $j\ge1$ y no hay tal marca si $j=0$. El olvido da en media la diferencia entre los valores en $j+1$ y en $j$ por estacionariedad espacial de la máscara. Así
$$
  \beta(\mathbb E A_{j+1}-\mathbb E A_j)
     \le\sum_{i>j}\mathbb E|\partial_i A_j|
     \le C L^3 C_j,\qquad A_j=I_j\ \text{o}\ P_j.
$$
Como $\beta$ queda separado de cero, esto prueba (TrasladarContacto).

### 8.3. Una consecuencia en la norma de la energía

Para $m\ge1$ se tiene
$$
 \boxed{\displaystyle
 \mathbb E_\nu\left[\sum_{i=1}^m p_i^l+
    \sum_{i\ge1}|p_i^l(U^mX)-p_{i+m}^l(X)|\right]
         \le 2\sum_{i=1}^m(C_i-d)
         \le C'\epsilon^2(C L^3)^m.}
 \tag{TrasladarIncrementos}
$$
En efecto, para el sufijo desde $m$ se puede usar la misma máscara trasladada al calcular su promedio. Se reemplaza $M_0$ por $M_m\le M_0$, por lo que la diferencia del módulo es no negativa. Al sumar y usar la identidad de la suma de los incrementos, la segunda suma tiene media
$$
          \mathbb E(I_0-I_m)+\mathbb E\sum_{i=1}^m p_i^l .
$$
El primer término es no positivo por orden de los sufijos. Ahora se usan (EntradaContacto) y (TrasladarContacto).

Denotemos por $W(X)$ el vector $(p_i^{s-\epsilon}(X)-p_i^{s-2\epsilon}(X))_{i\ge1}$ y por $\mathcal R$ el desplazamiento en secuencias que antepone un cero. Se deduce
$$
 \mathbb E_\nu\|W(X)-\mathcal R^m W(U^m X)\|_{\ell^2}^2
   +\left|\mathbb E_\nu\|W(X)\|_{\ell^2}^2-
                 \mathbb E_\nu\|W(U^m X)\|_{\ell^2}^2\right|
       \le C'\epsilon^2(C L^3)^m.
 \tag{MoverEnergia}
$$
En efecto cada vector de incrementos tiene norma $\ell^1$ acotada por $v(l)$ y se aplica (TrasladarIncrementos) a ambas pendientes, usando la cota uniforme de las coordenadas para las diferencias de cuadrados. En particular para $0<\delta<1$ fijo y
$$
            m\le\frac{(1-\delta)\log(1/\epsilon)}
                           {3\log L+\log C}
$$
el error es $O(\epsilon^{1+\delta})$, despreciable frente a la energía requerida en (DosCostosPared) para $p=3$. La comparación vale para un número creciente de desplazamientos del ancla. No controla por sí sola el tamaño de la energía a esa distancia.


## 9. Insertar olvidos a una edad elegida por la cuenta del reloj

La primera estimación de esta sección mejora la de §8 para $P_j$. Seguimos bajo (CU). El proceso se muestrea a tiempo ordinario y los parámetros son los de §8. Sea $J^{\rm m}$ el último ganador y $\lambda_{\rm caida}$ la intensidad por eventos de [objetivo.md](objetivo.md) §57. Entonces para todo entero $h\ge1$,
$$
 \boxed{\displaystyle
  \mathbb P(J^{\rm m}<h)\le C_K\lambda_{\rm caida}\, h^2,\qquad
  \sum_{j=0}^{h-1}\mathbb E P_j\le C_K d\, h^2 .}
 \tag{OlvidosExtra}
$$
Por el orden de las leyes de los sufijos y $d\asymp\epsilon^2$, tomando $h=2(j+1)$ resulta
$$
                 \mathbb E P_j\le C_K\epsilon^2 (j+1)
                                      \quad(j\ge0).
 \tag{PendienteContacto}
$$
Por otra parte $\mathbb E P_j\le\epsilon$ por la comparación ordinaria de §8.1. Las estimaciones no presuponen ninguna potencia nueva.

### 9.1. Comparación entre la pérdida espacial y la temporal

Usamos la realización física de §57 de la referencia, de tiempo $-u$ a tiempo cero, con pared inicialmente en cero, entrada estacionaria $\nu$ e independientes el proceso de olvidos, los relojes físicos y la entrada directa. La máscara reflejada usa todos los relojes físicos posteriores al corte donde se la lee. Se mantienen las anclas físicas hasta el final. El resultado en el corte cero, recentrado en la pared, da la ley producto de §8.

Insertamos $h$ olvidos adicionales en instantes distintos de $(-u,0)$ sin tocar la entrada, las filas ni la máscara. En todo momento la nueva pared está al menos tan a la derecha como la antigua. En las filas comunes que quedan, las alturas directas nuevas son menores o iguales a las originales. Esto se verifica en cada marca por orden de las actualizaciones y porque toda marca suprimida en una fila que queda sólo habría aumentado su altura. Cada prefijo físico se verifica con una lista finita de marcas. Por ello el máximo final en la historia modificada es a lo sumo el máximo en el sufijo desde $h$ de la original, escrito con las mismas anclas. Ambos máximos iniciales eran iguales. Por (RegistroPared) el máximo original no subió. Se obtiene
$$
  \sum_{j=0}^{h-1}P_j=M_0-M_h
             \le\text{masa de las caídas en la historia modificada}.
$$
Aquí $M_0,M_h$ son los máximos **espaciales en el corte final**, en la historia original. Si el último ganador original es menor que $h$, el lado izquierdo es positivo y hay al menos una caída modificada. Esta comparación no requiere descartar caídas en la historia original.

### 9.2. Elección del horizonte sin pérdida logarítmica

Tomamos horizontes $u_k=2^k h^2/\beta$, $k\ge0$, y escribimos $n_k$ para los olvidos en $(-u_k,0]$ y $\mu_k=\beta u_k$. Fijamos $z\in[1,2]$ y elegimos el primer $k$ con
$$
                    n_k\le r_k(z)=\mu_k(1+z/h).
$$
Es finito casi seguramente por la ley de grandes números. Para la contribución del evento de elección $k$ basta trabajar desde $-u_k$ en la realización de §9.1. En efecto el evento sólo usa los olvidos desde ese corte, y las leyes del corte final junto a los olvidos recientes son consistentes al extender la historia hacia el pasado por estacionariedad e independencia del futuro. También se puede sumar primero hasta un índice finito, pagando la cola con Cauchy–Schwarz y los momentos del corte final a $h$ fijo.

En el horizonte elegido insertamos $h$ instantes uniformes independientes. En el horizonte determinista $u_k$, sin la restricción de elección, la densidad resultante respecto del proceso original de los olvidos es
$$
                   (n_k)_h/\mu_k^h ,
$$
con $(n)_h=n(n-1)\cdots(n-h+1)$ y valor cero si $n<h$. Se comprueba condicionando en la cantidad final y usando la uniformidad de las épocas. Restringiendo la medida de entrada al evento de elección $k$, la medida de salida es menor que la anterior y está soportada en
$$
       A_k(z)=\{n_i>r_i(z)\ \text{para }i<k,\quad n_k\le r_k(z)+h\}.
$$
Ahora las cuentas son las de la historia de salida. En ese soporte la densidad es a lo sumo $(1+3/h)^h\le e^3$, pues $\mu_k\ge h^2$. Así la comparación de §9.1 se puede integrar bajo la ley original con peso $e^3\mathbf1_{A_k(z)}$ aplicado a las caídas.

Para cualquier lista de cuentas se tiene
$$
            \int_1^2\sum_{k\ge0}\mathbf1_{A_k(z)}\,dz
                 \le 1+\sum_{k\ge0}\frac{h^2}{\mu_k}=3 .
 \tag{MultiplicidadOlvidos}
$$
En efecto para $z$ fijo puede haber a lo sumo un índice admitido con $n_k\le r_k(z)$. Los restantes requieren $r_k(z)< n_k\le r_k(z)+h$, que recorta en $z$ un intervalo de longitud a lo sumo $h^2/\mu_k$. Para cualquier índice $a\ge1$, si $k\ge a$ y se cumple $A_k(z)$ también se tiene
$$
              n_{a-1}>\mu_{a-1}(1+1/h).
 \tag{ExcesoReciente}
$$

### 9.3. Integración de las caídas

Sea $D_a$ la masa de las caídas con edades en $(u_{a-1},u_a]$, poniendo $u_{-1}=0$. Se puede trabajar igualmente con su cantidad. Por (IntensidadCaida), $\mathbb E D_a\le d u_a$ para masa y $\mathbb E D_a\le\lambda_{\rm caida} u_a$ para cantidad. Para $a\ge1$, $D_a$ es independiente del evento (ExcesoReciente). En efecto usa la entrada directa al comienzo del tramo, los olvidos hasta el fin del tramo y los relojes físicos, incluso los físicos futuros para la máscara. Los olvidos posteriores a ese fin son independientes de todos ellos. El reciente exceso tiene probabilidad $\le\exp(-c 2^{a-1})$ por la cota exponencial de Poisson.

Sumamos las estimaciones de §9.2 en el horizonte elegido e integramos en $z$. Para una caída de la franja $a$ los horizontes que contribuyen tienen $k\ge a$. Por (MultiplicidadOlvidos) y (ExcesoReciente) el resultado para la masa está acotado por
$$
  3e^3\left[\mathbb E D_0+
           \sum_{a\ge1}\mathbb E D_a\,\exp(-c 2^{a-1})\right]
             \le C d h^2/\beta .
$$
Al sumar hasta un índice finito se pueden evaluar todos los productos en la misma historia más larga. En el corte de entrada de cada subintervalo la ley de los gradientes relativos es $\nu$ e independiente del futuro, y en los relojes físicos futuros la traslación por la posición en ese corte no altera la ley. Los productos no usan las anclas absolutas. Se pasa al límite por positividad. Para contar eventos el mismo cálculo da $C\lambda_{\rm caida} h^2/\beta$. Queda demostrado (OlvidosExtra).

### 9.4. Costos al mover el ancla

Como en §8.1, una marca reflejada en $j$ aumenta en uno $b_j$ sin modificar $M_{j+1}$. Así $I_j\le P_j(g,\Phi_j^a a)$. Aplicando (PalabraTerminal) con $q=2+L$, la cota uniforme del segundo momento y (PendienteContacto) obtenemos
$$
              C_j\le C_K L^3\min\{\epsilon,\epsilon^2(j+1)\}.
 \tag{BordePorOlvidos}
$$
En especial la prueba de (TrasladarIncrementos) y (MoverEnergia) permite reemplazar en las dos conclusiones el último mayorante por $C_K L^3\epsilon^2(m+1)^2$. El error es $o(\epsilon)$ si $m=o(\epsilon^{-1/2} L^{-3/2})$. En esas mismas longitudes (OlvidosExtra) controla la masa espacial de sobrepasos sin logaritmos. Queda pendiente estimar la energía del sufijo restante.


### 9.5. Una consecuencia para la suma de déficits

Para $e_i=s-\mathbb E_\nu\eta_i$, con la misma $\nu$ para todas las pendientes de máscara,
$$
             e_n\ge c_K/n,\qquad \sum_{i=1}^n e_i\ge c_K\log(n+1).
 \tag{PisoDeficit}
$$
Por el orden de los sufijos, $\nu U^{j+1} V_l\le\nu U^j V_l$ pues $V_l$ no aumenta al aumentar los gradientes. La identidad $(U-I)V_l=\eta_1-l-\mathbb E_a P_0$ implica $e_{j+1}\ge\epsilon-\mathbb E P_j$. Se toma $\epsilon=c/(j+1)$ con $c>0$ uniforme suficientemente pequeño en (PendienteContacto), y se suma. Esto prueba divergencia de la suma a la velocidad crítica. Sigue faltando la cota **superior** de escala $\sqrt n$.

## 10. Restar las caídas originales al insertar los olvidos

Usamos la notación de [frontera_critica.md](frontera_critica.md) §§11–12. Partimos en tiempo cero de la pared estacionaria de etiqueta cero, y en paralelo restringimos su perfil a las filas desde $h\ge1$ para iniciar la pared adelantada que evoluciona con las mismas épocas de olvido y las mismas marcas físicas. Con los máximos de esa referencia,
$$
 \boxed{\begin{aligned}
 \mathbb P(0\le H_T<h)
      &\le \mathbb E[\mathcal M_0(T)-\widetilde{\mathcal M}_h(T)]\\
      &=h\epsilon-R_{[h],l}(T)
       \ \le\ C_K d h(h+\sqrt T),\qquad T\ge0 .
 \end{aligned}}
 \tag{MargenDifusivo}
$$
La igualdad y la primera cota son (MargenParalelo). Para recordar la comparación, sobre $\{H_T\ge0\}$ no se pierde el nivel original en la pared cero. La trayectoria del último ganador conserva ese nivel en la pared adelantada exactamente si $H_T\ge h$, incluyendo al inicio. Si el último ganador ya no está en el sufijo inicial, el máximo de la pared adelantada parte estrictamente por debajo. La integralidad da la cota. La igualdad se obtiene comparando cada máximo con el de la pared adelantada estacionaria. En tiempo cero la restricción tiene gradientes de ley $\nu U^h$, ordenados por encima de los de ley $\nu$, y la diferencia de alturas se anula en la cola. La contribución media de su diferencia al máximo en $T$ es por definición $R_{[h],l}(T)$, mientras la diferencia de los máximos estacionarios tiene media $h\epsilon$ por (Paralelas).

**Prueba de la última desigualdad.** Tomamos $b=h+\sqrt T$, $u_k=2^k b^2/\beta$ y $\mu_k=\beta u_k$. Los horizontes de inserción ahora terminan en cero, antes del tramo de prueba $(0,T]$. Hacemos la elección de §9.2 con $r_k(z)=\mu_k(1+z/b)$, $z\in[1,2]$. En la historia modificada, el perfil en el corte cero es menor o igual en alturas que el restringido. Después de cero ambas paredes adelantadas conservan la misma posición, luego el orden persiste por monotonía. Al comparar los máximos en $T$, se puede mayorar su diferencia por
$$
   \big[\text{masa de caídas modificadas en }(-u_k,T]\big]
       -\big[\text{masa de caídas originales en }(-u_k,T]\big].
$$
Se usa aquí que los dos máximos en el instante $-u_k$ eran iguales. La prueba no requiere que los tiempos de caída de las dos versiones coincidan.

Sea $v_k(z)$ la indicadora de elección de $k$ en una historia dada. La medida de salida al insertar los $h$ olvidos, a partir de la medida de entrada restringida por $v_k(z)$, tiene densidad $w_k(z)$ en el proceso de olvidos. Se puede tomar una versión medible conjunta sumando sobre los subconjuntos de $h$ épocas que al quitarlas dejan la selección indicada, o limitarnos a su mayorante explícito
$$
 w_k(z)\le(1+3/b)^h\mathbf1_{A_k(z)}
             \le (1+C h/b)\mathbf1_{A_k(z)}
$$
con $A_k(z)$ como en §9.2 pero los umbrales nuevos. Aquí se usan $h\le b$ y $h/\mu_k\le 1/b$.

Para $a\ge0$ y un límite superior finito $K'\ge a$ se tiene, en cada historia,
$$
  \int_1^2\sum_{k=a}^{K'}(w_k(z)-v_k(z))\,dz
   \le C\frac hb
       \begin{cases}
          1,& a=0,\\
          \mathbf1_{\{n_{a-1}>\mu_{a-1}(1+1/b)\}},& a\ge1 .
       \end{cases}
 \tag{ExcesoDensidad}
$$
En efecto la parte de $A_k(z)$ donde $n_k\le r_k(z)$ coincide exactamente con $v_k(z)=1$, y a $z$ fijo ocurre para a lo sumo un $k$. El costo neto allí es a lo sumo $C h/b$. La parte restante de $A_k(z)$ tiene longitud en $z$ a lo sumo $bh/\mu_k$. La suma de esas longitudes es a lo sumo $2h/b$. Si $a\ge1$ cada $A_k(z)$ que contribuye exige el exceso indicado.

Se agrupan las masas de caídas por las franjas de §9.3, agregando las de $(0,T]$ a $D_0$. Cada franja entra para $k\ge a$. Al pesar las caídas con (ExcesoDensidad) usamos la misma independencia de los olvidos posteriores para $a\ge1$. Igual que allí la probabilidad del exceso es a lo sumo $\exp(-c2^{a-1})$. La suma de los términos netos queda acotada por
$$
   C d\frac hb
      \left[T+u_0+\sum_{a\ge1}u_a\exp(-c2^{a-1})\right]
        \le C_K d h b .
$$
Para cada suma finita los productos con las masas se leen en una sola historia larga como en §9.3. El paso al límite en la cantidad que se está mayorando usa su no negatividad y la elección casi seguramente finita. Así queda (MargenDifusivo).

Para la masa de discrepancias $M_{[h]}(T)$ de §12.1 de la referencia resulta
$$
                   M_{[h]}(T)\ge c_K\,\frac{h}{h+\sqrt T}.
 \tag{PisoSupervivencia}
$$
En efecto $R_{[h],l}(T)\le M_{[h]}(T)$ pues al máximo no puede contribuir más que la masa total. Esta última no depende de $l$. Se usa (MargenDifusivo) con $\epsilon=c/(h+\sqrt T)$ y $c>0$ suficientemente pequeño, recordando $d\le C_K\epsilon^2$. El control decreciente en $T$ va en sentido inferior y no establece la escala temporal del extremo de (DuracionContacto).


## 11. La sensibilidad del potencial a una época del reloj de olvidos

Mantenemos las paredes paralelas de [frontera_critica.md](frontera_critica.md) §12 y tomamos $l_1<l_2<s$, $\delta=l_2-l_1$ y $\beta=c_s$. Ahora se condiciona en la **historia entera de los olvidos** $N$ hasta el corte cero. La posición de la pared de referencia en el corte es cero. Sean
$$
 Z=V_{l_2}(X)-V_{l_1}(X),\qquad Y(N)=\mathbb E[Z\mid N],\qquad
 D=C_{l_1}^\beta-C_{l_2}^\beta,
$$
donde $X$ tiene ley crítica y $C_l^\beta=\mathbb E_a(I_0+\beta P_0)$ depende de los gradientes directos. Denotamos por $D_t^N Y=Y(N+\delta_{-t})-Y(N)$ el cambio al insertar un olvido a edad $t>0$.

### 11.1. Masa media en las paralelas con reloj dado

Sea $g^{(i)}$ la altura de la pared de etiqueta $i$ y $X_j^{(i)}=g^{(i)}_{i+j-1}-g^{(i)}_{i+j}$ su gradiente número $j\ge1$ en el corte. Con la máscara de pendiente $l$, escribimos $B_i^l$ para la diferencia de los máximos de las paredes $i$ e $i+1$. Vale
$$
                \mathbb E[B_i^l\mid N]=s-l .
 \tag{MasaCondicional}
$$
Para precisar la realización, se puede iniciar simultáneamente cada pared desde el equilibrio ordinario completo de pendiente $s$ a un tiempo entero remoto, restringiéndolo al dominio de cada una y compartiendo las filas. Para cada etiqueta sus gradientes en cero decrecen al remontar más el tiempo de entrada, por orden con el completo en la duración añadida. Su límite finito tiene ley $\nu$ por la convergencia de [frontera_critica.md](frontera_critica.md) §2. Los gradientes conservan el orden entre paredes en el dominio común. En cada corte entero se tiene la misma construcción y entre cortes se usa la evolución con las marcas físicas, compatible con el límite por la cantidad finita de olvidos y la dependencia sobre prefijos finitos. A tiempo fijo la ley de los gradientes es la estacionaria. Las alturas relativas entre dos paredes se fijan exigiendo diferencia cero en la cola. En efecto
$$
 \mathbb E \sum_{j\ge2}\big(X_j^{(i)}-X_{j-1}^{(i+1)}\big)
        =\sum_{j\ge2}(e_{j-1}-e_j)=e_1
$$
y cada sumando es no negativo. La diferencia de alturas así definida coincide con la de §12.1 de la referencia al comparar una pared con la siguiente. También se conserva el anclaje en la cola sobre cada intervalo acotado. Las diferencias iniciales de gradientes tienen masa finita y las nuevas diferencias sólo entran por las finitas marcas del borde adelantado. Una cadena de transferencias desde cualquiera de esos sitios no alcanza distancia infinita en tiempo acotado.

La ley condicional de los gradientes en su propio marco es la misma para cada pared, por traslación de los relojes físicos dados los olvidos. Escribimos $a_j(N)=\mathbb E[X_j^{(i)}\mid N]$. La secuencia es no decreciente por el orden anterior y está acotada por $s$ por la comparación con el perfil ordinario, que es independiente de $N$. Como $\mathbb E a_j(N)=s-e_j\to s$, el límite es $s$ casi seguramente. Con $G_i=g_i^{(i)}$, por el anclaje en la cola se obtiene
$$
 \mathbb E[G_i-G_{i+1}\mid N]=a_1(N)+
                \sum_{j\ge2}(a_j(N)-a_{j-1}(N))=s .
$$
Al restar los máximos se agrega la diferencia de las anclas reflejadas, de media $-l$, y se cancelan los dos valores medios de $V_l$ por traslación condicional. Esto demuestra (MasaCondicional).

### 11.2. Orden en la edad para dos máscaras

En las realizaciones anteriores una versión de la derivada satisface
$$
 \boxed{\displaystyle
     0\le -D_t^N Y\le\delta,\qquad
     t\longmapsto -D_t^N Y\quad\text{no creciente}.}
 \tag{EdadCondicional}
$$
La versión se entiende para casi todo $N$ y casi toda edad respecto de Lebesgue. Se puede tomar un representante monótono en edad. Además, para $m=\nu(U-I)$, $Q_t=Q_t^\beta$ y los $R$ de §9 de la referencia,
$$
 \boxed{\displaystyle
   -\mathbb E D_t^N Y
        =R_{\beta,l_1}(t)-R_{\beta,l_2}(t),\qquad
           m Q_t D\ge0.}
 \tag{EdadPromedio}
$$
La primera identidad a edades deterministas se lee mediante la construcción de la inserción de abajo.

En efecto, dada la lista de olvidos y manteniendo fija la posición terminal, insertar a edad $t$ significa usar hasta ese instante la pared $-1$, restringirla a la pared cero y continuar como esta última. Se pueden usar las mismas filas físicas en todas las versiones. La realización condicional de §11.1, integrada sobre las filas, define una función de la lista. Para las listas con una época insertada y edades integradas coinciden las versiones por la fórmula de inserción de Poisson en cada ventana de edades acotada. Para una edad determinista se puede aplicar directamente la restricción a la versión estacionaria de las dos paredes en ese tiempo. En particular no se cambia el pasado directo por un perfil tomado con sesgo de caída.

Si la restricción se hace más tarde, se obtienen a tiempo cero alturas y gradientes mayores o iguales. Esto se debe a que en el tiempo extra la pared más a la izquierda permite todas las marcas de la otra y aporta transferencias adicionales. Después de la restricción tardía se continúa en orden con el mismo dominio. En la comparación final todas las versiones quedan entre la pared cero y la $-1$, esta última además con el candidato extra en $-1$.

Para dos listas directas ordenadas así, la diferencia de alturas es no creciente en la fila sobre el dominio común. El aumento del máximo al pasar a la lista mayor es por tanto mayor o igual para $l_1$ que para $l_2$. Se usan las máscaras ordenadas en pendientes, de modo que $b_i(l_2)-b_i(l_1)$ es no decreciente en $i$. Para una comprobación en listas finitas se interpola entre las dos máscaras y se diferencia el máximo en cada tramo lineal. El último ganador de la lista directa mayor está a la izquierda o coincide con el de la menor, pues el cambio de puntajes es no creciente y sólo pueden agregarse candidatos por la izquierda. Por ello la derivada del primer máximo es menor o igual. Se integra y se pasa al límite de las listas finitas. La integrabilidad de los aumentos en el caso con dominio común se sigue de la diferencia de alturas en el borde, acotada por la de las dos paredes. En el caso con candidato extra se usa (MasaCondicional).

Al tomar la diferencia de los potenciales $V_{l_2}-V_{l_1}$, la diferencia de las anclas directas se cancela. Así $-D_t^N Y$ es la diferencia, en el orden $l_1,l_2$, de los aumentos medios de máximo entre la pared cero y la versión restringida. Es no negativa y no crece al aumentar la edad. Se mayora por la misma diferencia entre las paredes cero y $-1$ sin restricción, que es $\delta$ por (MasaCondicional). Esto prueba (EdadCondicional). Los órdenes se pueden tomar simultáneamente para casi todo par de edades por Fubini, o construir las restricciones sobre cada intervalo acotado usando el mismo pasado de las dos paredes.

Al integrar resulta $-\mathbb E D_t^NY=-mQ_t Z$, pues la restricción inicial da gradientes de ley $\nu U$. La fórmula de §9.2 de la referencia identifica el resultado con la diferencia de los $R$. Por (CostoMascara) su derivada en tiempo es $-mQ_tD$ casi en todas partes. Se concluye el signo y se extiende a todo $t\ge0$ por continuidad. Para esto último se aproximan los dos contactos por sus versiones en prefijos. La ley $\nu U Q_t$ queda entre $\nu$ y la ordinaria por orden, por lo que sus momentos locales son uniformes y el máximo exterior se controla por comparación con $\nu$ anclada en cero y (PerfilesContacto). Los recortes a prefijos son continuos en tiempo en media por la tasa finita de marcas que los afectan y los momentos superiores. 

### 11.3. Consecuencias para la proyección

Por la desigualdad de varianza de Poisson y la proyección sobre las integrales con funciones deterministas,
$$
 \beta\int_0^\infty (R_{\beta,l_1}(t)-R_{\beta,l_2}(t))^2\,dt
 \ \le\ \operatorname{Var}Y\
 \le\ \beta\delta\int_0^\infty
          (R_{\beta,l_1}(t)-R_{\beta,l_2}(t))\,dt .
 \tag{VarianzaReloj}
$$
La última integral puede leerse en sentido extendido. Para la cota inferior se calcula la covarianza con el reloj compensado integrado contra una función determinista de soporte compacto por inserción. Para la superior se revela una ventana finita del proceso de olvidos en orden temporal. La representación por la martingala compensada tiene como integrando la esperanza del costo de inserción dada la parte ya revelada, como en [objetivo.md](objetivo.md) §25. Se usa Jensen y $(D_t^NY)^2\le-\delta D_t^NY$. Al extender la ventana a todo el pasado se recupera la varianza de $Y$ por convergencia en segunda norma. El potencial es de segunda norma finita por (PerfilesContacto) a separaciones de pendiente fijas.

El signo en (EdadPromedio) se refiere a la diferencia especial de leyes $m$ y a las máscaras ordenadas. No se infiere monotonía de $D$ como función de los gradientes. (VarianzaReloj) sólo mide la proyección al reloj de olvidos.


## 12. Reparto de la ley del último ganador entre una eliminación y una inyección

Tomamos cualquiera de las leyes $\rho=\nu_s^{\beta,\lambda}$ de [frontera_critica.md](frontera_critica.md) §14, con $\beta=c_s$ y $0\le\lambda\le1$. Para $\lambda=1$ se permiten todos los cobros verticales en la pared y para $\lambda=0$ se recuperan las secciones anteriores. Con máscara ordinaria reflejada independiente de pendiente $l=s-\epsilon$, escribimos $J$ para el último ganador e $I_1^{\rm pos}$ para el último ganador del sufijo desde uno, manteniendo el índice físico inicial. Así $I_1^{\rm pos}$ es el $I_1$ de [objetivo.md](objetivo.md) §59. Usamos $S=S_0$ de §8. Sea
$$
    c_n^\lambda=\mathbb P_\rho(S>0,\ I_1^{\rm pos}\ge n),
                               \qquad n\ge1 .
$$
En este evento la victoria inicial del borde es estricta.

En el experimento de (LoteVertical), para una entrada de ley $\rho$ se usa su sufijo y se añaden en el primer gradiente del sufijo $a=0,\ldots,b$ unidades, $b=f(\eta_1)$. Se evoluciona con el mismo semigrupo y los mismos relojes de $Q^{\beta,\lambda}$ durante $u$. Sean $J_a(u)$ los últimos ganadores en esos perfiles frente a una máscara común independiente en el corte final, numerados desde el borde móvil en cero. Se cumple $J_{a-1}(u)\ge J_a(u)$ por orden en los gradientes. Ponemos $w_1=1-\lambda$ y $w_a=1$ si $a\ge2$, y
$$
  G_j^\lambda(u)=
   \mathbb E\sum_{a=1}^b w_a
       \mathbf1_{\{J_a(u)<j\le J_{a-1}(u)\}} .
$$
Entonces, para $j\ge0$,
$$
 \boxed{\displaystyle
      \mathbb P_\rho(J=j)=c_{j+1}^\lambda+
                             \int_0^\infty G_j^\lambda(u)\,du .}
 \tag{RepartoGanador}
$$
Por suma,
$$
 \mathbb E_\rho[I_1^{\rm pos}\mathbf1_{\{S>0\}}]
      +\int_0^\infty\mathbb E
            \sum_{a=1}^b w_a[J_{a-1}(u)-J_a(u)]\,du=1 .
 \tag{LongitudGanador}
$$

**Prueba.** Escribamos $F_j(X)=\mathbb P_a(J\ge j\mid X)$ donde se integra sólo la máscara a gradientes directos $X$ dados. Entonces
$$
 \rho U F_j=\mathbb P_\rho(I_1^{\rm pos}\ge j+1)
            =\mathbb P_\rho(J\ge j+1)+c_{j+1}^\lambda .
$$
En efecto el último ganador cambia al retirar el primer candidato únicamente si éste era el único máximo. Aplicando el conmutador integrado de §14.1 de la referencia a $F_j$, acotada y decreciente en los gradientes, se tiene
$$
         \rho U Q_T^{\beta,\lambda}F_j-\rho U F_j
                     =\int_0^T G_j^\lambda(u)\,du .
$$
La primera cantidad evaluada en la izquierda tiende a $\rho F_j$. En efecto los gradientes desde $\rho U$ quedan entre los de $\rho$ y los de $\mu_s Q_T^{\beta,\lambda}$, por lo que en prefijos sus leyes convergen a las de $\rho$. Los ganadores están dominados por el último ganador desde $\rho$, finito casi seguramente por (PerfilesContacto) y el orden con $\nu_s^{\beta,0}$. Esto permite aproximar por máximos en prefijos con error uniforme. Al pasar al límite y restar resulta (RepartoGanador). La segunda fórmula se sigue por Tonelli.

Para $\lambda=0$ se tiene incluso
$$
    \mathbb P(S>0,\ I_1^{\rm pos}\ge j+1\mid N)
                   \le\mathbb P(J=j\mid N).
$$
En efecto la restricción a la pared siguiente tiene gradientes mayores que los de esa pared, cuya ley condicional en su marco coincide con la de la pared inicial. Se aplica el mismo argumento de la primera igualdad de la prueba condicionalmente en $N$.

**Alcance.** Como criterio suficiente para $c_n^\lambda\le C_K n^{-3/2}$ bastaría probar, por ejemplo,
$$
        \int_0^\infty G_j^\lambda(u)\,du
                    \ge c_K\sqrt j\, c_{j+1}^\lambda
                       \qquad(j\ge1).
$$
Se sumaría para $\lceil n/2\rceil\le j<n$ y se usaría monotonía de $c_n^\lambda$. No tenemos tal minorante. Una unidad a la izquierda de $j$ puede también cambiar el ganador de un índice lejano a uno menor que $j$. El simple conteo de posiciones de (LoteVertical) no localiza el cambio. En $\lambda=0$ aún habría que tratar los empates de (SegundoGanador) si se utilizase sólo la parte estricta. En $\lambda=1$, en cambio, los saltos por caída del máximo tienen intensidad $\beta c_n^1$ para distancias al menos $n$. En una marca física de la pared el cobro directo compensa exactamente la reducción de $b$ allí, y los olvidos son las únicas causas de caída.

## 13. Qué ve el cambio de medida al observar sólo los olvidos

En el marco de [objetivo.md](objetivo.md) §56 volvemos a la supresión completa de las marcas en la pared y tomamos $l_1=s-2\epsilon,l_2=s-\epsilon$, $\beta=c_s$. Sean $Z,D,D_P,b$ como allí. Para la historia $N$ de olvidos hasta el corte actual escribimos
$$
 Y=\mathbb E[Z\mid N],\qquad
 \overline D=\mathbb E[D\mid N],\qquad
 \overline P=\mathbb E[D_P\mid N],\qquad
                   k=\epsilon-\overline P .
$$
Se cumple $0\le k\le\epsilon$. Para toda $f$ Lipschitz en la recta,
$$
 \boxed{\displaystyle
     b\,\mathbb E f(Y)-\mathbb E[\overline D f(Y)]
        =\beta\,\mathbb E\int_{Y-k}^Y(f(Y)-f(x))\,dx .}
 \tag{ProyectarContacto}
$$
En particular para la ley $\mathbb P_D$ con densidad $D/b$ se tiene
$$
 \boxed{\displaystyle
  \mathcal L_D(Y)\le_{\rm est}\mathcal L(Y),\qquad
      \mathbb E Y-\mathbb E_D Y
       =W_1(\mathcal L_D(Y),\mathcal L(Y))
       =\frac{\beta}{2b}\mathbb E k^2\asymp_K1 .}
 \tag{CostoProyectado}
$$
Aquí $W_1$ es el ínfimo de la distancia absoluta media entre variables acopladas. Esto muestra que sustituir $Z$ por su predicción $Y$ en el primer costo de (DosCostosPared) ya exigiría controlar la media ordinaria de $Z$ a la escala buscada.

**Prueba.** El sobrepaso $P_0$ es la pérdida al restringir a la pared contigua el perfil de la pared cero en el corte actual. Es parte del aumento del máximo al pasar de la pared estacionaria contigua a la actual. La diferencia entre la lista restringida y esa otra pared es no creciente en la fila, por orden de los gradientes. Por el argumento de las dos máscaras de §11.2, la diferencia de sus aumentos al usar $l_1$ en vez de $l_2$ es no negativa. En consecuencia
$$
     0\le D_P\le\mathbb E_a[B_0^{l_1}-B_0^{l_2}]
$$
en el acoplamiento de paredes, promediando sobre las máscaras comunes. Por (MasaCondicional) se obtiene $0\le\overline P\le\epsilon$.

Para ver la evolución de la predicción denotamos por $Y(u)$ su versión al tiempo $u$ en el proceso estacionario. Condicionando en todos los olvidos de la realización bilateral, las marcas físicas siguen siendo independientes de tasa uno. Se puede compensar en ellas, pues el perfil directo es función de los relojes físicos anteriores y de los olvidos anteriores. En las expresiones de $Z$ y $D$ las máscaras están ya integradas. Por (DerivaMascara), la suma de los incrementos de $Z$ en las marcas interiores es
$$
        v(l_2)-v(l_1)+D-\beta D_P,
$$
y el incremento por olvido es $D_P-\epsilon$. Por tanto, para $T>0$,
$$
 Y(T)-Y(0)=
   \int_0^T [v(l_2)-v(l_1)+\overline D(u)-\beta\overline P(u)]\,du
        -\int_{(0,T]} k(u-)\,dN_u .
$$
Las cantidades evaluadas antes de un olvido usan la historia anterior, es decir, se integra en las filas físicas con esa historia fijada. La notación $k(u-)$ señala esta evaluación predecible. La fórmula se obtiene primero con máximos truncados. Las aproximaciones de §56.1 de la referencia dan convergencia en primera norma de la suma de los incrementos y de los términos de olvido en la ley de un corte ordinario. Por estacionariedad y compensación de las épocas de olvido se puede pasar al límite después de integrar en el horizonte fijo. También se puede compensar directamente la serie de las marcas interiores, pues la suma de los módulos de los incrementos está acotada por $v(l_1)+v(l_2)$ por (DerivaMascara). La expresión integrada da una versión con trayectorias continuas entre olvidos y saltos en éstos. En las épocas de olvido la evaluación del estado anterior coincide con el límite izquierdo de esa versión, por igualdad en cortes deterministas y la compensación de las evaluaciones predecibles. 

Se toma una primitiva $F$ de $f$. Tiene crecimiento a lo sumo cuadrático y $Y$ tiene segunda norma finita. La deriva continua de $Y$ está acotada y los saltos tienen módulo a lo sumo $\epsilon$. Por estacionariedad, aplicando la fórmula de cambio de variable a $F(Y)$ y compensando los olvidos resulta
$$
    \mathbb E[(v(l_2)-v(l_1)+\overline D-\beta\overline P) f(Y)]
                 =\beta\mathbb E\int_{Y-k}^{Y} f(x)\,dx .
$$
Como $v(l_2)-v(l_1)=\beta\epsilon-b$, esto prueba (ProyectarContacto). El miembro derecho de esa identidad es no negativo para $f$ no decreciente. Aproximando indicadoras de semirrectas se obtiene el orden de (CostoProyectado), y tomando $f(x)=x$ se obtiene la distancia de las medias. La igualdad con $W_1$ se verifica acoplando por un uniforme común en las dos funciones cuantiles. Finalmente $\mathbb E\overline P\le b/\beta$, de modo que $(\epsilon-b/\beta)^2\le\mathbb E k^2\le\epsilon^2$ para $\epsilon$ pequeño, y $b\asymp_K\epsilon^2$.

Por resta de (EnergiaPared) y (ProyectarContacto) con $f(x)=x$ se tiene en especial
$$
 \mathbb E\sum_{i\ge1}(p_i^{l_2}-p_i^{l_1})^2
     =-2\mathbb E\operatorname{Cov}(Z,D\mid N)
                         -\beta\mathbb E\operatorname{Var}(D_P\mid N).
 \tag{EnergiaCondicionada}
$$
El último término está controlado por (CostoOlvido) de la referencia. Para el primero queda por acotar la covarianza condicional. El control de la proyección no da esa estimación.


## 14. Revelar una fila más en la cola de dos servicios

Pasamos a $\lambda=1$ y al observador de la fila física cero de [frontera_critica.md](frontera_critica.md) §15. Usamos exactamente $Z,Z',B,d_v,d_F,w_j$ de §15.2, de manera que $Z(UX)=Z-\epsilon+B$, $\sum_{j\ge0}w_j=d_v$, $\beta\mathbb E B=d_F$ y $B\ge0$. Las máscaras ya se han promediado. La familia de paredes paralelas se realiza como en §11.1 con los cobros verticales, según §14.6 de la referencia.

Para $k\in\mathbb Z$ denotamos por $\mathcal F_k$ la información del proceso de olvidos y de todas las filas físicas de índice $\le k$ **hasta el corte actual**, y por $\Pi_k$ la esperanza condicional en ella. Ponemos
$$
 \begin{aligned}
 H_k&=\Pi_k Z,\quad B_k=\Pi_k B,\quad
 a_k=H_k-H_{k-1},\qquad b_k=B_k-B_{k-1},\\
 E_k&=\sum_{0\le j\le k}\|\Pi_k w_j\|_2^2
                         \qquad(E_k=0\text{ si }k<0).
 \end{aligned}
$$
El $B_k$ es aquí la proyección de $B$ y no la masa de la pared $k$. Para todo entero $k$ se tiene la identidad
$$
 \boxed{\displaystyle
          \|a_{k+1}+b_{k+1}\|_2^2
               +\beta^{-1}(E_k-E_{k-1})=\|a_k\|_2^2 .}
 \tag{EnergiaPorFila}
$$
La diferencia de energías es no negativa. La suma en todos los enteros da $E_\infty=\mathbb E\sum_{j\ge0}w_j^2$ para los términos $E_k-E_{k-1}$.

**Prueba.** Trabajamos con las mismas proyecciones a cada tiempo, manteniendo fija la fila física cero y todas las filas reveladas. En la evolución de $Z$ cada marca física en $j\ge0$ aporta $w_j$. En los olvidos se cambia $Z$ por $Z'$ y entre las marcas no hay deriva adicional. Antes de proyectar se puede escribir
$$
 Z(T)-Z(0)=T d_v+
       \sum_{j\ge0}\int_{(0,T]}w_j(u-)\,d\widetilde N_j(u)
       +\int_{(0,T]}(Z'(u-)-Z(u-))\,dN_u
$$
donde $\widetilde N_j$ son los relojes físicos compensados y $N$ son los olvidos sin compensar. Se usan las justificaciones por truncación de §15.2 de la referencia, con convergencia de la parte compensada en segunda norma como en (EnergiaPared) de [objetivo.md](objetivo.md). En particular los módulos de los incrementos de las dos máscaras están dominados en suma por $v(l)+v(l')$. Para $Z'$ basta el orden $0\le Z'\le Z$.

Proyectando en $\mathcal F_k$ a tiempo $T$, sólo quedan en la suma los $j\le k$ y se reemplazan los integrandos por sus predicciones en la información de esas filas y los olvidos justo antes de cada época. Esto se comprueba para integrandos simples predecibles, usando la independencia de los incrementos futuros respecto del pasado físico y de los olvidos. Los relojes ocultos compensados tienen media condicional cero al condicionar también en las épocas futuras de los relojes visibles. Las aproximaciones por isometría dan la fórmula, separando si se desea el compensador de $N$. Como en §13 esta expresión da una versión de $H_k$ en el tiempo con los integrandos anteriores entendidos en sentido predecible.

En particular al olvidar se pasa de $H_k$ a $\Pi_k Z'$. Esta última variable tiene la misma ley que
$$
                      H_{k+1}-\epsilon+B_{k+1}.
$$
En efecto $Z'$ se calcula en el sufijo de la pared anterior, que al trasladarla una fila hacia la derecha tiene los mismos datos de la pared de referencia. La información de las filas hasta $k$ se traslada a la de las filas hasta $k+1$, con el mismo reloj de olvidos. En esa pared se evalúa $Z(UX)$. La igualdad de leyes es incluso conjunta al hacer esta traslación para varios $k$ simultáneamente.

Compensando el cuadrado de $H_k$ y usando estacionariedad temporal se obtiene
$$
       E_k+2d_v\,\mathbb E Z
           +\beta\left(\|H_{k+1}-\epsilon+B_{k+1}\|_2^2
                        -\|H_k\|_2^2\right)=0 .
 \tag{CuadradoPorFila}
$$
La fórmula sólo requiere segundos momentos. Por ejemplo para el término de producto con los martingalas físicos los integrandos de los saltos están acotados en módulo, y para el término de olvido la diferencia de cuadrados es integrable. Restando la misma igualdad con $k-1$ y usando ortogonalidad de las innovaciones se obtiene (EnergiaPorFila). La no negatividad de $E_k-E_{k-1}$ se sigue de la proyección y la ampliación de la suma. Al aumentar $k$ se agota la información de la entrada, que es función de los relojes del pasado.

### 14.1. Qué costaría propagar el control hasta otra fila

De (EnergiaPorFila) por inducción se sigue, para $m\le n$,
$$
 \boxed{\displaystyle
    \left(\|a_{n+1}\|_2^2+\beta^{-1}(E_n-E_{m-1})\right)^{1/2}
           \le \|a_m\|_2+\sum_{j=m+1}^{n+1}\|b_j\|_2.}
 \tag{PropagarEnergia}
$$
En efecto se sustituye $a_{k+1}+b_{k+1}$ por $a_{k+1}$ en la primera componente del vector con segunda componente $\sqrt{(E_k-E_{m-1})/\beta}$. Se paga a lo sumo $\|b_{k+1}\|_2$ en la norma del vector. Por ortogonalidad $\sum_k\|a_k\|_2^2\le\operatorname{Var}Z<\infty$, así que $\|a_m\|_2\to0$ al enviar $m$ a $-\infty$. Resulta el criterio suficiente
$$
          \sum_{j\in\mathbb Z}\|b_j\|_2=O_K(\sqrt\epsilon)
            \quad\Longrightarrow\quad E_\infty=O_K(\epsilon).
 \tag{SumaServicios}
$$
Este último costo implica (Objetivo) por [energía en una corona](energia_corona.md) §§1–5. Lo que tenemos directamente es una cota para la suma de **cuadrados**. Para $\delta>0$ fijo,
$$
   \sum_j\|b_j\|_2^2\le \mathbb E B^2
            \le C_{K,\delta}\epsilon^{2-\delta}
$$
por la media de $B$ y los momentos locales de todos los órdenes. Al sumar en un conjunto de $m$ índices esto paga $O_{K,\delta}(\sqrt m\,\epsilon^{1-\delta/2})$. Falta el control de las innovaciones a distancias grandes en ambos sentidos.


### 14.2. Las filas positivas y una obstrucción con el segundo ganador

Para una sola pendiente $l=s-\epsilon$, sea $P=(S)^+$ el sobrepaso **antes** de promediar en la máscara y $B_l(X)=\mathbb E_a P$. Denotamos las innovaciones por $b_k^l=(\Pi_k-\Pi_{k-1})B_l(X)$. Para $j\ge1$ sea
$$
 P^{[j]}=\left(g_0+b_0-\max_{1\le i\le j}(g_i+b_i)\right)^+ ,
$$
donde ahora $b_i=\max(a_i,a_{i+1})$ son los valores de la máscara de §8. Denotemos por $\mathcal G_j$ la ampliación de $\mathcal F_j$ con la máscara entera, y por $\widetilde P$ la evaluación de $P$ en otra continuación de los datos directos, independiente de la primera condicionalmente en $\mathcal G_j$. Para todo $\delta>0$ pequeño,
$$
 \begin{aligned}
 \sum_{k>j}\|b_k^l\|_2^2
   &\le\mathbb E[P(P^{[j]}-\widetilde P)]-
                       \mathbb E[P(P^{[j]}-P)],\\
 0\le\mathbb E[P(P^{[j]}-P)]
   &\le C_{K,\delta}\,(c_{j+1}^1)^{1-\delta}.
 \end{aligned}
 \tag{DosContinuaciones}
$$
El $c_{j+1}^1$ es el de §12, en la notación de [objetivo.md](objetivo.md) §62 es $C_1(j+1,\epsilon)$.

**Prueba.** Los gradientes directos hasta $j$ son medibles en $\mathcal F_j$. Para verlo se inicia en el pasado físico con el perfil ordinario, con la posición terminal de la pared fijada en cero. Las filas hasta $j$ sólo usan las filas anteriores o iguales a $j$ tanto en el perfil ordinario de [A] como al evolucionar desde el inicio. Se pasa al límite hacia atrás. Se ha incluido el reloj de olvidos. La máscara se puede realizar con una fuente aleatoria independiente de todos esos datos. Denotemos por $\mathcal G_j$ la ampliación de $\mathcal F_j$ por la máscara entera. Así $P^{[j]}$ es $\mathcal G_j$ medible y $0\le P\le P^{[j]}$.

La suma de la izquierda es $\|(I-\Pi_j)B_l\|_2^2$. La proyección en los datos directos completos de $P-\mathbb E[P\mid\mathcal G_j]$ es precisamente $(I-\Pi_j)B_l$ por independencia de la máscara. Por contracción,
$$
 \|(I-\Pi_j)B_l\|_2^2
   \le \mathbb E\operatorname{Var}(P\mid\mathcal G_j)
   =\mathbb E[P(P-\widetilde P)].
$$
Se suma y resta el término con $P^{[j]}$. La segunda línea se sigue de que $P(P^{[j]}-P)>0$ requiere victoria estricta del borde y un ganador del sufijo en $j+1$ o más lejos. Se usa Hölder con $P^{[j]}\le|\eta_1|+|a_1-a_0|$ y los momentos locales.

El término que admite el control del segundo ganador aparece con signo negativo. Para el positivo una realización puede tener un ganador lejano que supere al borde y la otra victoria del borde con el segundo candidato cerca. Acotar la varianza por el producto entre la media condicional y la distancia de esa media a $P^{[j]}$ conserva precisamente el término de dos continuaciones.

**Consecuencia condicional.** Si se pudiera probar para el producto con $\widetilde P$ el mismo mayorante de la segunda línea de (DosContinuaciones), entonces, bajo una potencia previa $p$ y con $\xi=(p+1)/(2p)$,
$$
          \sum_{k>0}\|b_k\|_2\le C_{K,\delta}\epsilon^{1-\xi-\delta}
$$
para cada $\delta>0$. En efecto por [objetivo.md](objetivo.md) §§59 y 62 se tiene $c_n^1\le C\min(\epsilon^2,n^{-1/\xi})$. Hasta $k=\lceil\epsilon^{-2\xi}\rceil$ basta la suma de cuadrados de §14.1 y Cauchy. Para cada bloque posterior de $j<k\le2j$ se pagaría $C\sqrt j\,j^{-(1-\delta')/(2\xi)}$ con $\delta'>0$ suficientemente pequeño, sumable por duplicaciones. Se aplica el argumento a ambas pendientes. La cota para el producto de dos continuaciones y el control de $\|a_0\|_2$ en (PropagarEnergia) quedan abiertos.

## 15. El tiempo entre la entrada y la salida de la fila cero

Continuamos con cobro vertical y las convenciones de [objetivo.md](objetivo.md) §64. Sea $-A$ el último olvido antes del corte cero. Entonces $A$ es exponencial de tasa $\beta$. La fila física $-1$ está disponible hasta ese olvido. Anclamos $g_{-1}(-A-)=0$ y escribimos $G(w)=g_{-1}(w)$ para $w<-A$. La función $G$ y $A$ son $\mathcal F_{-1}$ medibles. Denotemos por $\mathcal P$ el reloj de marcas físicas de cero en el pasado. La máscara hacia atrás de pendiente $l<s$ está anclada por $a_0(0)=0$. Usamos el proceso
$$
           X_l(w)=a_1(w)\quad(w<0),\qquad X_l(0)=0 .
$$
El valor en cero es un premio terminal especial. La función $X_l$ se construye a partir de las filas físicas positivas y de la máscara inicial en el corte cero, y es independiente de $\mathcal F_0$. Con esas convenciones, el máximo en el corte de §64 es exactamente
$$
 \boxed{\displaystyle
 \mathcal M_l=
       \max_{\substack{\sigma\in\mathcal P,\ \sigma<-A\\
                  \tau\in\mathcal P\cup\{0\},\ \tau\ge\sigma}}
          \big\{G(\sigma)+\mathcal P[\sigma,\tau]+X_l(\tau)\big\}.}
 \tag{EntradaSalidaFila}
$$
Así en (FilaTemporal) se tiene
$$
       \mathcal I_\epsilon=(I-\Pi_{-1})
          \mathbb E[\mathcal M_{s-\epsilon}-\mathcal M_{s-2\epsilon}
                                                  \mid\mathcal F_0].
 \tag{InnovacionTramo}
$$
Al integrar sólo los $X_l$ se calculan las esperanzas condicionales del lado derecho. La información previa $\mathcal F_{-1}$ y el reloj adicional $\mathcal P$ quedan fijos.

**Prueba.** Hacia atrás desde cualquier destino $j\ge0$ fijo, todo camino directo óptimo llega a usar alguna marca de cruce de $-1$ a cero cuando se extiende suficientemente en el pasado. En efecto el argumento de §64.2 con (VolverAlCorte) se aplica ahora a las filas $0,\ldots,j$. La permanencia en ellas cobra a lo sumo $m+o(m)$ sobre una duración entera $m$ grande casi seguramente, mientras que las alturas iniciales en ellas son a lo sumo $g_0(0)-m v(s)+o(m)$ con $v(s)>1$. Es simultáneo en los destinos enteros, luego se aplica también a un ganador del máximo terminal, que es finito. El cruce debe usar una marca $\sigma<-A$, por la supresión de las entradas desde $-1$ cuando la pared ya está en cero. Desde ese cruce se puede seguir toda trayectoria libre que parte en cero, pues el cobro vertical está permitido. Por (TranspuestaLibre) la contribución óptima desde la marca inclusive es $1+b_0(\sigma)=a_0(\sigma-)$, con $b_0$ evaluado después de la marca en sentido físico. Para la parte anterior basta el valor $G(\sigma)$, y a cada marca admisible se puede concatenar la continuación óptima. Por tanto $\mathcal M_l=\max_{\sigma\in\mathcal P,\sigma<-A}(G(\sigma)+a_0(\sigma-))$.

La recursión de $a_0$ en las marcas de $\mathcal P$ reemplaza cada vez su valor por uno más el máximo de su valor y el de $a_1$. La escribimos en sentido cronológico inverso. Al abrir la recursión desde la marca $\sigma$ hasta el corte se obtiene exactamente la segunda maximización de (EntradaSalidaFila). Si se elige la alternativa $a_1$ en una marca $\tau$, se cuenta esa marca. Si se llega hasta el corte se usa el ancla $a_0(0)$ y se cuentan todas las marcas desde $\sigma$. Esto explica ambas convenciones de extremos. La integrabilidad del máximo con las anclas elegidas se sigue de (PerfilesContacto) y de que $g_0(0)$ es la suma del negativo de un gradiente al olvido y los cobros propios desde entonces. En particular tiene momentos uniformes de todos los órdenes, usando inserción de olvido con la independencia del futuro. Al restar las dos versiones de (CruceTemporal) se cancela $g_0(0)$ y se obtiene (InnovacionTramo).

### 15.1. Dos realizaciones con la misma fila

Dado $\mathcal F_0$, tomamos ahora dos realizaciones independientes de $X_l$, ambas de la misma pendiente $l$. Esto quiere decir que se usan copias nuevas tanto del perfil terminal como de las marcas pasadas de filas positivas. Se conservan $G,A,\mathcal P$. En cada una de las realizaciones sea $\sigma_l$ la época de entrada de un ganador de (EntradaSalidaFila), por ejemplo la más reciente, con la salida más reciente para ese desempate. Es posible elegirlas así por la finitud de las listas en cada intervalo acotado y la existencia del máximo. Escribimos $\sigma_l^{(1)},\sigma_l^{(2)}$ para las de las dos realizaciones.

**Reducción sin suponer la potencia buscada.** Para $\delta>0$ y $D>0$ fijos, uniformemente en compactos interiores,
$$
 \boxed{\displaystyle
     \mathbb E\mathcal I_\epsilon^2\le C_{K,\delta,D}\epsilon^D+
       C_{K,\delta,D}\epsilon^{-\delta}
        \sum_{l\in\{s-\epsilon,s-2\epsilon\}}
              \mathbb P\!\left(
                |\sigma_l^{(1)}-\sigma_l^{(2)}|\le\epsilon^{-\delta}
                          \right) .}
 \tag{DosEntradas}
$$
La escala de cercanía se puede hacer una potencia arbitrariamente pequeña. No se estima aquí la probabilidad de dos entradas próximas.

**Prueba.** Para una sola pendiente denotemos por $T_l(\mathcal P)=\mathbb E[\mathcal M_l\mid\mathcal F_0]$ el funcional del reloj a información $\mathcal F_{-1}$ fija. Para $w\in\mathcal P$ usamos la notación
$$
      L_l(w)=\mathcal M_l(\mathcal P)-\mathcal M_l(\mathcal P\setminus\{w\}),
$$
manteniendo $G,A,X_l$. Es no negativo por (EntradaSalidaFila) y sólo puede ser positivo si $w$ pertenece al intervalo $[\sigma_l,\tau_l]$ del ganador escogido. Las igualdades para listas con una marca borrada valen simultáneamente para todas las marcas originales por Mecke en intervalos acotados y agotamiento. Con dos copias como arriba,
$$
  \mathbb E\operatorname{Var}(T_l\mid\mathcal F_{-1})
        \le \mathbb E\sum_{w\in\mathcal P} L_l^{(1)}(w)L_l^{(2)}(w).
 \tag{DosBorrados}
$$
En efecto la desigualdad de varianza de Poisson condicional como en §11.3 usa el cuadrado del cambio al insertar una marca, integrado respecto del tiempo. El cambio de $T_l$ ya promedia $X_l$ independiente de $\mathcal P,\mathcal F_{-1}$. Se abre el cuadrado con las dos copias y se usa Mecke. La cota en sentido extendido es válida antes de las estimaciones siguientes.

Tomemos una potencia previa $p>2$ disponible, $\alpha=2/(p+1)$, $\gamma=1/(1-\alpha)$ y $U=\lceil\epsilon^{-\gamma-1}\rceil$. Los dos controles que necesitamos se detallan a continuación.

1. La contribución del lado derecho de (DosBorrados) desde edades mayores que $U$ es $O(\epsilon^D)$ para todo $D$ fijo. En la integral de inserción, para que importe la nueva marca de edad $u>U$ debe haber un ganador que entre a edad $v\ge u$. En el corte de su entrada $\sigma=-v$, su premio se acota por
$$
          G(-v)+a_0(-v-)+K(u),
$$
con $K(u)=1+(a_1(-u)-a_0(-u))^+$ del reflejado sin inserción. El valor reflejado puede subir a lo sumo $K(u)$ a causa de la marca adicional por contracción de la recursión. Si $-v$ es la marca nueva, la misma cota vale con los valores originales en esa época. Para $m\le v\le m+1$ sea $\eta(-m)$ el gradiente original en la fila física cero si ésta es interior. Podemos reemplazar $G(-v)$ por
$$
                        g_0(-m)+|\eta(-m)|
$$
cuando $-m<-A$, pues $g_{-1}$ crece hasta el olvido. Si $A\ge m$, se usa en cambio $G(-v)\le0$ cuando $-v$ es elegible. La excepción de $A\ge m$ tiene probabilidad $e^{-\beta m}$. En la primera alternativa el gradiente local tiene momentos uniformes, pues al condicionar en la cuenta de olvidos futura el índice relativo es determinista y la ley de los gradientes en su marco es estacionaria. Para el término reflejado se usa $a_0(-m-1)$ por monotonía en las edades. Los momentos de $K(u)$ son uniformes por equilibrio.

El nuevo máximo debe ser al menos el anterior $g_0(0)$, por el candidato en cero. Por (VolverAlCorte) y [I] (TubDos) con [F] (EspP), después de centrar las alturas, la parte positiva de la diferencia con ese nivel tiene, **antes de descontar** la deriva, norma $q$ a lo sumo $C_q m^\alpha$ para todo $q$ fijo, en $A<m$. La deriva a descontar es $(v(s)-v(l))m-O_K(1)\ge c_K\epsilon m-C_K$. Por Markov la probabilidad de que sirva algún $v\ge u$ es a lo sumo
$$
           C_q\sum_{m\ge\lfloor u\rfloor}
                    [e^{-\beta m}+(\epsilon m^{1-\alpha})^{-q}].
$$
El efecto de la propia inserción en el máximo también está acotado en toda norma fija, uniformemente en $u$. En la representación directa cambia al instante de la inserción sólo la fila cero, en una unidad si es la pared y en $1+\eta^+$ en caso contrario. Esa cota se conserva por contracción de las actualizaciones posteriores, pues la fila $-1$ no cambia y tampoco el ancla directa. Al aplicar Cauchy–Schwarz en la integral del producto de dos efectos y tomar $q$ arbitrariamente grande se obtiene el primer control, usando $\epsilon U^{1-\alpha}\ge\epsilon^{-1/\gamma}$. El mismo argumento sin insertar da $\mathbb P(-\sigma_l>U)=O(\epsilon^D)$ para todo $D$ fijo.

2. En el intervalo de edades hasta $U$, salvo probabilidad $O(\epsilon^D)$ para todo $D$ fijo, la duración del tramo ganador es a lo sumo $\epsilon^{-\delta/4}$ y el número de marcas por tramo de esa duración es a lo sumo $\epsilon^{-\delta/2}$. En efecto comparar la salida escogida en $\tau$ con la salida inmediata en $\sigma$ da
$$
         X_l(\sigma)\le \mathcal P(\sigma,\tau]+X_l(\tau).
$$
Pero $a_1(\sigma)-a_1(\tau)$ tiene deriva $v(l)(\tau-\sigma)$ estrictamente mayor que $\tau-\sigma$, por un factor uniforme en el compacto. En los dos extremos se redondea a tiempos enteros usando monotonía del proceso reflejado y de los conteos. Se pagan a lo sumo dos unidades de largo y, si $\tau=0$, el término adicional $|a_1(0)|$ por la convención de premio. La fluctuación del incremento entre tiempos enteros de distancia $m$ tiene norma $q$ a lo sumo $C_q m^\alpha$ por [I] (TubDos) y [F] (EspP), y la del conteo de Poisson tiene norma a lo sumo $C_q \sqrt m$. Con $m\ge\epsilon^{-\delta/4}-2$ la probabilidad de compensar la deriva es menor que cualquier potencia inversa de $m$. Una unión sobre $O((1+U)^2)$ pares de enteros da el control del largo. Para el conteo local basta la cola exponencial en las ventanas de extremos enteros de largo a lo sumo $\epsilon^{-\delta/4}+2$.

En esas mismas edades, salvo otra probabilidad menor que cualquier potencia de $\epsilon$, todos los costos de borrado son a lo sumo $\epsilon^{-\delta/4}$ en cada copia. Esto se sigue del mayorante en toda norma para la inserción y Mecke sobre el intervalo de largo $U$. En las excepciones de los controles anteriores la suma de los productos sobre esas marcas cuesta $O(\epsilon^D)$ en media para todo $D$ fijo. Para explicitar la integrabilidad, su segunda norma es a lo sumo la suma de las dos normas de $\sum_{w\in\mathcal P[-U,0]} L_l^{(i)}(w)^2$ por el mayorante del producto por los dos cuadrados. Al cuadrar cada suma, Cauchy da el conteo total por la suma de las cuartas potencias. Su esperanza es $O((1+U)^2)$ por Mecke, Cauchy y los momentos uniformes de orden ocho en la inserción. Es suficiente por la duración polinómica del intervalo.

Fuera de las excepciones la suma en (DosBorrados) sólo tiene términos si los dos intervalos ganadores se intersectan. Sus entradas distan entonces a lo sumo $\epsilon^{-\delta/4}$. Hay a lo sumo $\epsilon^{-\delta/2}$ términos y cada uno cuesta a lo sumo $\epsilon^{-\delta/2}$. Esta cota y la desigualdad de la varianza para la diferencia de dos variables dan (DosEntradas).


## 16. Un criterio de momentos de contacto en la ley ordinaria

Aquí se usa una estimación unilateral para el integrando de la isometría de Poisson de $\mathcal I_\epsilon$. El mayorante sólo utiliza un equilibrio ordinario y una máscara independiente, sin paredes. En contraste con (DosEntradas), los relojes **posteriores** a la marca donde se mide la sensibilidad se promedian también en la fila cero.

En un corte ordinario sea $h$ un perfil de gradientes de equilibrio de pendiente $s$, y $a$ el reflejado independiente de pendiente $l=s-\epsilon$. Escribimos $M_j^{\rm ord}=\max_{i\ge j}(h_i+b_i)$. Ponemos
$$
    q_{s,l}=\mathbb E\!\left[
       (h_0+f(\eta_0)+b_0-M_0^{\rm ord})^+
       \ \middle|\ \text{relojes directos de filas }i\le0
                         \text{ hasta el corte}\right].
 \tag{GananciaOrdinaria}
$$
Se entiende que $h$ es el equilibrio de [A] construido desde el pasado. En particular el condicionamiento no fija los gradientes de las aristas positivas. Para $l=s-2\epsilon$ se usa la misma notación.

Tomemos una potencia disponible $2<p\le3$ con $\gamma=(p+1)/(p-1)$. Para todo $m>2$, $\delta>0$ y $D>0$ fijos, uniformemente en compactos,
$$
 \boxed{\displaystyle
 \mathbb E\mathcal I_\epsilon^2
 \le C_{K,m,\delta,D}\left[
     \epsilon^D+\epsilon^{-\delta}
       \sum_{l\in\{s-\epsilon,s-2\epsilon\}}
              \big(\epsilon^{-\gamma}\mathbb E q_{s,l}^m
                                               \big)^{1/(m-1)}
                                    \right].}
 \tag{MomentoFila}
$$
Por tanto una cota de momentos $\mathbb E q_{s,s-\epsilon}^m\le C_K\epsilon^{\gamma+\sigma(m-1)+c}$ para algún $c>0$ implicaría (UnaFila) con exponente $\sigma$, si $0<\sigma\le1$. Esta hipótesis de momentos no está demostrada. En particular no se deduce de $\mathbb E q_{s,l}\le C_K\epsilon\log^3(2/\epsilon)$, que se obtiene aplicando (PalabraTerminal) al sobrepaso ordinario de media $s-l$ como en §8.1. En efecto la ganancia es el incremento del sobrepaso ordinario al actualizar directamente la fila cero.

**Límite del criterio.** La hipótesis no puede cumplirse con $\sigma=1$ y $m$ fijo. En efecto, si $S=h_0+b_0-\max_{j>0}(h_j+b_j)$, entonces $\mathbb E q_{s,l}\ge\mathbb P(S>0)$. El registro $S^+$ tiene media $\epsilon$ por estacionariedad de los máximos relativos y momentos de todo orden uniformemente acotados por comparación con el vecino. Hölder da $\mathbb P(S>0)\ge c_\tau\epsilon^{1+\tau}$ para todo $\tau>0$ fijo. Por Jensen, $\mathbb E q_{s,l}^m\ge c_\tau^m\epsilon^{m(1+\tau)}$, incompatible con un exponente estrictamente superior a $m$. El obstáculo vale incluso si ya se dispone de la potencia tres.

### 16.1. Isometría y dominación

Sea $u>0$ y denotemos por $d_l(u)$ el incremento de $\mathcal M_l$ en (EntradaSalidaFila) al agregar una época en $-u$ al reloj $\mathcal P$. En la información $\mathcal F_{-1}$ y con $\mathcal P$ revelado sólo hasta antes de $-u$, tomamos
$$
       y_l(u)=
         \mathbb E[d_l(u)\mid \mathcal F_{-1},
                                  \mathcal P|_{(-\infty,-u)}].
$$
Se cumple
$$
   \mathbb E\mathcal I_\epsilon^2
      =\int_0^\infty\mathbb E\left[
           (y_{s-\epsilon}(u)-y_{s-2\epsilon}(u))^2\right]\,du ,
       \qquad 0\le y_l(u)\le q_{s,l}(-u),
 \tag{IsometriaFila}
$$
donde el mayorante es la versión de (GananciaOrdinaria) en el corte de tiempo $-u$.

La isometría sigue de (InnovacionTramo) y la representación por martingala del reloj en orden cronológico dado $\mathcal F_{-1}$, como en [objetivo.md](objetivo.md) §25. En la prueba por inserción se puede empezar en intervalos finitos con pruebas predecibles simples y usar agotamiento. Los integrandos son localmente integrables por las cotas de inserción de §15.1 y el funcional es de segunda norma finita.

Para la dominación construimos $h$ en los mismos relojes directos. En $-u$ domina en gradientes al perfil de la pared en el dominio común, como en §11.1. Al insertar la marca en cero, la subida instantánea $k$ de la altura de esa fila en el semieje es a lo sumo $f(\eta_0)$ de la recta, incluso cuando sólo se permite subir en uno. Desde la fila cero toda trayectoria libre hasta el corte terminal está permitida porque la pared nunca pasa de cero y el cobro vertical está autorizado. Lo mismo vale desde cualquier fila positiva. En particular, con $g,h$ en el corte anterior a la inserción y $a$ la máscara reflejada del lado posterior, la contribución de las filas no negativas al máximo final es $\max_{i\ge0}(g_i+b_i)$ antes de subir $g_0$. Las filas negativas sólo pueden disminuir el efecto en el máximo, pues sus opciones no requieren usar la marca insertada. En efecto una marca en cero también permite **cruzar desde $-1$** si la pared aún no ha llegado a cero. Esta opción ya se contabiliza en la nueva altura $g_0+k$. Todos los caminos que mejoran gracias a la marca deben estar en cero tras ella. Así
$$
 0\le d_l(u)
    \le\left(k+b_0-\max_{i\ge0}(g_i-g_0+b_i)\right)^+
    \le (h_0+f(\eta_0)+b_0-M_0^{\rm ord})^+ .
$$
La máscara a derecha desde $a_0$ en el corte $-u$ utiliza el perfil terminal y los relojes posteriores de filas no negativas, independientes de los datos del condicionamiento y de los relojes directos completos anteriores al corte. La posición del máximo no depende de la elección del ancla de la máscara. El perfil ordinario anterior depende sólo de las filas pasadas, y los datos adicionales en $\mathcal F_{-1}$, que son los olvidos y las marcas posteriores de filas negativas, no modifican la ley condicional de ese perfil. Esto da la segunda cota de (IsometriaFila).

### 16.2. Integrar sin contar dos veces el horizonte

Fijamos $\tau>0$ y $U=\lceil\epsilon^{-\gamma-\tau}\rceil$. Las dos estimaciones de §15.1 son válidas con este $U$, cambiando el factor de la cola a $\epsilon U^{1-\alpha}\ge\epsilon^{-\tau/\gamma}$. Así las edades posteriores a $U$ cuestan $O(\epsilon^D)$ en la integral de (IsometriaFila). Además, para todo $\eta>0$,
$$
           \int_0^U \mathbb E y_l(u)\,du
               =\mathbb E\sum_{w\in\mathcal P[-U,0]}L_l(w)
               \le C_{K,\eta,\tau}\epsilon^{-\eta}.
$$
La igualdad es Mecke, y la cota usa que el tramo ganador tiene a lo sumo $\epsilon^{-\eta/2}$ marcas, cada una con costo de borrado a lo sumo $\epsilon^{-\eta/4}$, salvo los errores de §15.1 que allí se estimaron incluso para la suma de cuadrados. Por Hölder,
$$
   \int_0^U\mathbb E y_l(u)^2\,du
      \le
       \left(\int_0^U\mathbb E y_l(u)\,du\right)^{(m-2)/(m-1)}
       \left(U\,\mathbb E q_{s,l}^m\right)^{1/(m-1)} .
$$
Se toman $\eta,\tau$ pequeños según $\delta$. Esto prueba (MomentoFila).

