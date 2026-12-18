# Plazo de retirada de una observación de corriente

El límite de [17, Retirada](../prueba/17_contactos.md) vale a lista fija. La [lectura N176, §§1 y 8](../lecturas/integral_aristas.md) preguntó por el diámetro móvil y descartó la uniformidad sin restricción. Aquí obtenemos la escala necesaria y suficiente. Es una consecuencia independiente de la primera aplicación de (Retirada). Las identidades de 17 se usan sólo **después de demostrarlas a lista fija**. El argumento llega hasta los lemas geométricos de 35–37. No usa (IB), la identificación del campo ni (CU).

## 1. Enunciado

Trabajamos en equilibrio de gradientes enteros, ley ordinaria en el instante determinista, muestreando por separado los relojes futuros. Usamos $r$ en un compacto interior, $c=v'(r)$, $j=v(r)$ y las unidades $B_t,R_t=B_t^2$ de [22](../prueba/22_escalas.md). Toda afirmación admite sucesiones deterministas de pendientes, posiciones y tamaños. Los supremos de tests son exteriores a las esperanzas.

Añadimos en la fila $i$ al tiempo $-T$ una marca y llamamos $A_i^x(T)$ al incremento de la altura en $(x,0)$, sin cambiar el ancla en el pasado. Escribimos $h$ para la altura a tiempo cero sin la marca, $A_i$ para el vector completo de incrementos a ese tiempo. Para $w\ge0$ ponemos
$$
                       h^{i,w}=h+(A_i-w)^+ ,
$$
con parte positiva coordenada a coordenada. Definimos la probabilidad $\Pi_T^a$ sobre perfiles módulo constantes por
$$
            j\Pi_T^a\phi=
              \mathbb E\sum_i\int_0^{A_i^a(T)}\phi(h^{i,w})\,dw .
 \tag{Capa}
$$
Se realiza como ley del perfil reanclado en $a$, con coordenadas reales. Es una probabilidad por (Masa) de [04](../prueba/04_listas.md), aplicada a la lista de premios venideros. Su acción multiplicada por $j$ es $K_{\mathcal P_a}(-T)$ de [09](../prueba/09_intercambio.md). Para comparar con $\mu_r$ leemos los perfiles reanclados en el mismo sitio. Usamos en variación total la norma dual de los borelianos de módulo $\le1$.

**Teorema.** Para enteros $D\ge1$ deterministas y $T\to\infty$,
$$
 \left\| \Pi_T^a-\mu_r\right\|_{\mathrm{TV},[a,a+D]}
                  \longrightarrow0
       \quad\Longleftrightarrow\quad D/R_T\longrightarrow0 .
 \tag{Diámetro}
$$
El sentido suficiente vale también en cualquier intervalo de diámetro $D$ que contiene $a$. Incluye la lista de **todas** sus filas, sin cota adicional de cardinal. Basta restringir para obtener listas parciales. Para la segunda fórmula de (Retirada), con $a<b$, el criterio exacto en supremo sobre los tests de módulo $\le1$ de cualquier lista que los contiene es $(b-a)/R_T\to0$.

Para las dos masas de contacto (notación de [17](../prueba/17_contactos.md)) la misma condición $(b-a)/R_T\to0$ equivale tanto a $\mathcal B_{b-a}(T)\to0$ como a $\mathcal I_{b-a}(T)\to0$, donde
$$
 \mathcal B_{b-a}(T)=\int_{u<-T} B_{ab}\,d\lambda,\qquad
 \mathcal I_{b-a}(T)=\int_{u<-T} I_{ab}\,d\lambda .
$$
Se trata de la medida ordinaria del fondo antes de la doble inserción, por Lebesgue y conteo. Al incorporar después (CU) se puede reemplazar $R_T$ por $T^{2/3}$ en todos los criterios.

## 2. Masas y necesidad

Como en N176 §1, al aplicar la segunda fórmula de (Potenciales) con test uno y mover la inserción desde $-T$ hasta cero, la resta de longitudes de [17.83–96](../prueba/17_contactos.md) da
$$
       j-\mathbb E\sum_i(A_i^b-A_i^a)^+
                     =\int_{-T}^0 B_{ab}\,d\lambda.
$$
Por (Masas) y las medias iguales a $j$,
$$
  \mathcal B_{b-a}(T)=\mathbb E\sum_i(A_i^b-A_i^a)^+
   =\mathbb E\sum_i(A_i^a-A_i^b)^+
   =\tfrac12\mathbb E\sum_i|A_i^a-A_i^b|.
 \tag{Distancia}
$$
Es exactamente el supremo del módulo de $K_{\mathcal P_{b\setminus a}}(-T)$ por positividad. Es también $2(j-j\Pi_T^a\phi)$ para $\phi(h)=(1+\cos(2\pi(h_a-h_b)))/2$. Mientras las dos coordenadas están activas la diferencia es entera. Al quedar activa sólo la de $a$ se recorren períodos enteros de media $1/2$. En la ley ordinaria $\mu_r\phi=1$.

Para $n=b-a$, se tiene
$$
 d\min(1,n/R_T)\le\mathbb P\{I_a(T)\ne I_b(T)\}
           \le\mathcal B_n(T)\le 2\mathcal I_n(T).
 \tag{Piso-remoto}
$$
En esta línea $I_x(T)$ denota la fila de origen elegida por el desempate inferior. Usamos (Orígenes) de [33](../prueba/33_ramas.md), la separación única de [34](../prueba/34_palabra.md), (Separación-interior) de [37](../prueba/37_borrar.md) en las épocas $u<-T$, y (Mitad). El cambio de origen significa que la separación ya ocurrió antes de $-T$. Las observaciones son deterministas, luego las marcas en sus cortes tienen probabilidad cero.

Si $n/R_T\to0$, entonces $T_n/T\to0$ para los tiempos definidos en (Zona), por (Reloj). De (Zona) y $M_n\le C$ se concluye $\mathcal I_n(T)\to0$. Así quedan probadas las equivalencias de masas, la del segundo potencial y la necesidad en (Diámetro). Si $a$ no es extremo de un intervalo completo, se usa un extremo a distancia al menos $D/2$, intercambiando las dos coordenadas en el test periódico y en (Distancia) si hace falta.

## 3. Perfil en un nivel de la respuesta

Probaremos uniformemente en la edad $u>0$ y la fila de anclaje $k$ que, para $x\ne y$,
$$
  \mathbb E_{\Pi_u^k}|h_x-h_y-r(y-x)|^p\le C_p |x-y|^{p/2}
                       \qquad (1\le p<\infty).
 \tag{Momento-capa}
$$
Además para $\phi$ Lipschitz de las alturas relativas de una lista finita, con costos por coordenada $L_z$,
$$
          |\Pi_u^k\phi-\mu_r\phi|
                    \le C \sum_{z\ne k}L_z .
 \tag{Prueba-capa}
$$
Las constantes no dependen del tamaño de la lista.

Para el segundo cálculo, primero con $\phi$ acotada, movemos el potencial que paga $k$ desde el pasado infinito al tiempo $-u$. Añadimos $k$ a la lista si no estaba en ella. A horizonte finito el costo por arista es a lo sumo $\sum_{z\ne k}L_z I_{kz}^{\circ}$ por [17.60–66](../prueba/17_contactos.md). El extremo remoto converge por (Retirada) a lista fija. Se obtiene (Prueba-capa) por (Contacto) y la cota inferior uniforme de $j$. Cortando las funciones, primero el valor absoluto, se extiende la conclusión a las no acotadas.

Para (Momento-capa) podemos tomar $p\ge2$ par. Denotemos $Y=h_x-h_y-r(y-x)$ en el fondo. Usamos el mismo cálculo con el test $\min(|Y|^p,H)$ para $H$ fijo. En el intercambio, los valores de todas las coordenadas intermedias difieren de las del fondo en a lo sumo $m_i$. Así por la desigualdad de incrementos del test el costo es
$$
          \le p (|Y|+2m_i)^{p-1}
                 \sum_{z\in\{x,y\},\,z\ne k} I_{kz}^{\circ}.
$$
En cada sumando se usa (Dos-pesos) de [16](../prueba/16_difusivo.md) con el peso $Y$ espacial. Esto es válido directamente por (Niveles-peso) de [09](../prueba/09_intercambio.md), ya que las dos lecturas del peso son posteriores a la operación. En $l-1<m_i+K_i\le l$ se aplica Hölder con exponentes $p/(p-1)$ y $p$. Sumando el resultado y usando (Difusivo) se acota la integral de cada sumando sin su factor $p$ por
$$
 C\sum_{l\ge1}e^{-d(l-1)/p} l^{3(1-1/p)}
             [C_p\sqrt{|x-y|}+4l]^{p-1}
    \le C'_p |x-y|^{(p-1)/2}.
$$
Se agrega el momento ordinario y se hace $H\to\infty$. Esto prueba (Momento-capa) sin extrapolar una cota de tests acotados a un peso sin corte.

Para $s\to\infty$ y $B=B_s$, $R=R_s$, en las dos leyes $\Pi_u^k,\mu_r$ formamos perfiles centrados
$$
   f(j'/R)=\frac{h_{k+j'}-h_k+r j'}{B},\qquad j'\in\mathbb Z ,
$$
con interpolación lineal. Son ajustados en $C_{\rm loc}$ por (Momento-capa) a orden mayor que dos e interpolación. En cada lista fija las leyes a escala $R$ se aproximan en tests Lipschitz acotados por (Prueba-capa), con suma de costos $O(1/B)$. Las evaluaciones interpoladas usan a lo sumo dos alturas por posición. Toda extracción tiene así subextracción con el **mismo** límite en ambas leyes. Se pueden acoplar los dos perfiles para que su distancia sobre cada compacto tienda en probabilidad a cero. Basta hacerlo por subextracciones con representación casi segura en $C_{\rm loc}$, tomando después los relojes futuros independientes de ambas entradas. No se pide que el límite común sea browniano.

Finalmente el máximo del módulo del perfil discreto centrado sin dividir en radio $l$ entero tiene norma $p$ a lo sumo $C_p\sqrt l$ para $p>2$, por suma diádica como en (Orden). Esta cota vale en las dos leyes y en las dos orientaciones. En radios dobles desde $R$ y con Markov se obtiene para cada $\kappa>0$
$$
        f(j'/R)\le Z+\kappa |j'|/R
             \quad (j'\in\mathbb Z),\qquad Z=O_{\mathbb P}(1).
 \tag{Envolvente-capa}
$$
Por ejemplo la probabilidad de violar la cota con $Z=H\ge1$ en la corona de radios $2^mR,2^{m+1}R$ es $\le C_p 2^{mp/2}/(H+\kappa 2^m)^p$, sumable uniformemente y de suma tendiente a cero.


## 4. Una salida fija con dos perfiles próximos

Consideremos una losa de longitud $s$ con una ventana inicial de radio fijo $D_0 R_s$ alrededor de la característica hacia un destino determinista. Sean dos listas de datos $f,g$ sobre todas las filas de esa ventana, independientes conjuntamente de la losa. Medimos precios del dato y premios a la misma escala, sin dividir por $B_s$. La evolución se calcula maximizando el dato más $Z_r$ de la trayectoria. En este apartado $f,g$ denotan precios y pueden absorber constantes por separado. Si
$$
             \max |f-g|=o_{\mathbb P}(B_s),
$$
entonces con probabilidad tendiente a uno los dos caminos de desempate inferior hacia el destino usan la misma posición a tiempo $s/2$.

**Prueba.** El acceso y las estimaciones de [33, Módulo-trayecto](../prueba/33_ramas.md) permiten imponer un compacto transversal común, un módulo de oscilación común y un piso $-L B_s$ del premio centrado de cada subtramo de ambos caminos, con costo en probabilidad arbitrariamente pequeño. Las constantes se fijan primero. Basta probar que los elegidos se encuentran en cada uno de los intervalos de fracciones $[1/4,3/8]$ y $[5/8,3/4]$. Entre dos encuentros, las porciones son las inferiores óptimas entre las dos posiciones comunes, pues en otro caso se podría sustituir una de ellas sin cambiar sus datos iniciales. Coinciden por tanto en todo ese tramo.

En uno de los dos intervalos, supongamos que no se encuentran. Los saltos son unitarios y sólo se avanza en la marca de la fila de llegada. Quedan en orden estricto en ambas caras de todos los saltos durante el intervalo. Si no se apartan más de $\rho R_s$, la trayectoria de $g$ es un rival de la elegida de $f$ en el sentido de [36, Rival](../prueba/36_estabilidad.md), con el piso indicado. Elegimos $\rho$ pequeño para que el costo sea arbitrariamente pequeño.

En caso de separación $>\rho R_s$ en un instante, por el módulo ya fijado existe una de una cantidad finita de franjas deterministas de duración $\zeta s$ y radio $\rho R_s/10$ donde el camino de $g$ atraviesa el tercio central y el de $f$ evita la franja. En efecto basta una malla temporal de paso $\zeta$ en fracciones, con margen hasta 0 y 1 y variación menor que $\rho R_s/100$ en cada celda para ambos caminos. Se centra la franja en la malla de paso transversal $\rho R_s/100$ más próxima a la posición de $g$ en el instante considerado. Tomamos $\zeta$ pequeño según el módulo y luego $s$ grande. Se incluyen las dos caras de los saltos.

Para **el mismo dato $f$** llamamos $M$ al máximo libre, $M_0$ al que exige evitar esa franja y $M_1$ al que exige permanecer dentro durante su losa. Si $\max|f-g|\le\eta B_s$, se tiene
$$
     M_0=M,\qquad M_1\le M_0,\qquad
     f(\text{origen del elegido de }g)+Z_r(\text{ese camino})
                         \ge M_0-2\eta B_s .
$$
Fijamos el exterior y los datos para la prueba de [35, Casi-empate](../prueba/35_franja.md). El umbral es $M_0$, conocido por el exterior y necesariamente finito en el evento considerado. No se condiciona en las igualdades anteriores. Con (Pasos) a $b=3\eta$ se elige $m$ que crece al bajar $\eta$, y la unidad $B_{\zeta s/m}$ supera $3\eta B_s$ a $s$ grande. El valor efectivo del camino en la franja es al menos $-L B_s\ge -mB_{\zeta s/m}$. Por (Moderado) se pueden imponer los pasos requeridos salvo costo ordinario $C(1+m^{2\Theta})e^{-d m}$ por franja. Por (Casi-empate) el costo condicional con esos pasos es $\le C m^{-(1/2-\Theta)}$. La población de franjas se fijó antes de $\eta$. Al sumar, dejar bajar $\eta$ y tomar $s$ suficientemente grande según los parámetros, los costos son arbitrariamente pequeños. Esta prueba compara dos decisiones a la misma salida. No se está deduciendo la coincidencia de los sitios de la mera proximidad de las curvas reescaladas.

## 5. La última losa borra la distinción en una ventana corta

Llamemos $\mathscr S_s$ a la evolución ordinaria por una losa nueva, seguida del paso a perfiles módulo constantes. Sea $a$ una fila final, $k$ el entero más próximo a $a-cs$ y $u>0$ cualquiera. Para una ventana entera $J$ que contiene $a$ y de diámetro $D=o(R_s)$ se cumple, uniformemente en $u$,
$$
         \left\|\mathscr S_s\Pi_u^k-\mu_r\right\|_{\mathrm{TV},J}
                    \longrightarrow0 .
 \tag{Empalme-capa}
$$

Tomamos en el corte inicial el acoplamiento de §3, a lo largo de una subextracción, y usamos los mismos relojes nuevos para ambas entradas. En los dos extremos de $J$ todos los orígenes ganadores están en radio $D_0 R_s$ de $k$ con costo arbitrariamente pequeño al fijar $D_0$ grande. En efecto, en la referencia iniciada en $k$, (Todos-tramos) de [24](../prueba/24_tramos.md) hacia esas puntas da para el premio centrado a escala $B_s$ el techo simultáneo $V'-d |i-k|/R_s$ desde cualquier fila $i$, con $V'$ ajustado. Se usa para la ponderación la punta que está en el compacto, o se absorbe el peso de potencia sublineal en la penalización. (Envolvente-capa) con $\kappa<d$ completa el descuento. La fila $k$ da un piso ajustado por (Puentes) y acceso de [23](../prueba/23_puentes.md). Esto da también la localización hacia $a$ si es un punto distinto de los extremos. Las constantes de este control no dependen de $u$.

Se restringen las dos listas a la ventana indicada **antes** de aplicar §4, tomando como precios $h_i-h_k+r(i-k)$. Por §3 la diferencia entre las listas es $o_{\mathbb P}(B_s)$ en esa ventana. Tras aplicar §4 a los dos extremos y reponer las entradas enteras, los elegidos coinciden entre los dos sistemas en el corte a mitad para cada extremo, salvo una probabilidad arbitrariamente pequeña. En el sistema ordinario la probabilidad de que los dos extremos tengan posiciones distintas a la mitad es $\le C D/R_{s/2}$ por (Orígenes) y la estacionariedad en ese corte. Es $o(1)$ por (Reloj).

Queda así **un mismo sitio** en el corte a mitad para las dos entradas y las dos salidas extremas. Por el orden de las elecciones inferiores, en cada sistema todos los destinos intermedios pasan asimismo por ese sitio. La diferencia entre dos alturas terminales en $J$ es la diferencia entre dos premios de la última mitad desde aquel sitio, idéntica en los dos sistemas. Es una igualdad exacta. La cota de acoplamiento de la variación total concluye (Empalme-capa), porque toda sucesión admitía la extracción utilizada.

## 6. Transportar el nivel y comparar las masas

Ponemos $s=\delta T$, $u=T-s$ con $0<\delta<1/2$ fijo provisional. La fila $k$ es la de §5. Consideramos el mismo ambiente, la misma marca virtual en $(i,-T)$ y la misma variable $w$ al medir la respuesta en $-s$ y en cero. Sean $C_i^v$ la respuesta en $(v,-s)$ y $A_i^x$ la respuesta en $(x,0)$. Escribimos $\Lambda$ para la ley ordinaria del ambiente con conteo en $i$ y Lebesgue en $w\ge0$. Consideremos los eventos
$$
            E=\{w<C_i^k\},\qquad F=\{w<A_i^a\}.
$$
Por (Masa) ambos tienen masa $j$ bajo $\Lambda$. El perfil intermedio $h(-s)+(C_i-w)^+$, bajo $\mathbf1_E\,d\Lambda/j$, tiene ley $\Pi_u^k$ módulo constantes y es independiente de los relojes de las últimas $s$ unidades. Al avanzarlo por esos relojes se obtiene **punto por punto**
$$
 \begin{aligned}
 \max_v\{h_v(-s)+(C_i^v-w)^+ +H_{-s,0}(v,x)\}
  &=\max\{h_x(0),h_x(0)+A_i^x-w\}\\
  &=h_x(0)+(A_i^x-w)^+ .
 \end{aligned}
 \tag{Avanzar-capa}
$$
Se usa la conmutación de la evolución con el máximo de dos perfiles y con la suma de constantes. La ley del miembro derecho bajo $\mathbf1_F\,d\Lambda/j$ es $\Pi_T^a$. Por tanto la diferencia de leyes de salida se acota en norma dual por $2\Lambda(E\setminus F)/j$.

Sea $m=\lceil D_0 R_s\rceil$. En la ley dada por $E$ todos los ganadores hacia $a$ en (Avanzar-capa) parten del intervalo $[k-m,k+m]$ salvo costo a lo sumo $\epsilon$ para $D_0$ suficientemente grande, por la localización de §5. Si además $C_i^{k-m},C_i^{k+m}>w$, lo mismo vale para toda fila del intervalo por la propiedad de intervalo de [08, Extinción](../prueba/08_umbral.md). Entonces el ganador usa el segundo término del máximo que dio (Avanzar-capa), por lo que $A_i^a\ge w$. La igualdad define un conjunto $\Lambda$-nulo por Lebesgue en $w$ con $i$ y ambiente fijos. La propiedad de intervalo es la razón por la que sólo se comprueban dos desigualdades. Aplicando (Distancia) en la losa de duración $u$ a las dos parejas se obtiene
$$
              \Lambda(E\setminus F)
               \le j\epsilon+2\mathcal B_m(u)
 \tag{Pérdida-capa}
$$
para $T$ grande. Las normalizaciones, la estimación y la entrada utilizada son de la ley dada por $E$. No se ha supuesto independencia de la última losa bajo $F$.

Para $\delta$ fijo, $D/R_s\to0$ por (Reloj) si $D/R_T\to0$. Aplicamos (Empalme-capa). Además
$$
 \limsup_{T\to\infty} \frac{m}{R_u}
       \le C D_0\left(\frac{\delta}{1-\delta}\right)^{2\theta}.
$$
Por §2 se tiene $\lim_{\delta\downarrow0}\limsup_{T\to\infty}\mathcal B_m(u)=0$, ya que cualquier fallo permitiría extraer $T\to\infty$ con ese cociente tendiendo a cero. Primero se fija $D_0$ en función de $\epsilon$, luego se elige $\delta$ y recién entonces $T$ grande, incluidos los umbrales de §5. Por la desigualdad triangular, (Pérdida-capa) prueba la suficiencia en (Diámetro). No se suman errores sobre las filas de $J$.

