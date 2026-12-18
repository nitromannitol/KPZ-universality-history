# Un criterio con una sola prueba lineal de la actividad por escala

**Teorema condicional y equivalencia bajo (CU).** En [objetivo.md](objetivo.md) §39 se propone una estimación de norma negativa en los bordes. Para la actividad $f(\eta)=1+\eta^+$ bastaría, para llegar directamente al exponente dos de [I] (Objetivo), la estimación con **cualquier** $\alpha<1$ fijo y sólo en una familia de funciones lineales de pesos deterministas. Más aún, es equivalente a (Objetivo) una cota superior de las sumas parciales, con signo, de las covarianzas de esta familia. La estimación sigue abierta.

## 1. Pruebas y ley

Se trabaja en la recta, en tiempo ordinario con los gradientes $\eta_j=h_{j-1}-h_j$ de equilibrio de pendiente $r$ y las marcas futuras independientes. Las constantes son localmente uniformes en $r$ en el intervalo de (CU). Usamos $c=v'(r)$ y $v=v(r)$, y escribimos
$$
       \bar\eta_j=\eta_j-r,\qquad \bar f_j=f(\eta_j)-v .
$$
Fijamos una vez
$$
 w(x)=(1-|2x-1|)^+,\qquad
 \Gamma(x)=\int_{\mathbb R}w(y) w(y+x)\,dy,\qquad
 \psi(x)=\Gamma(x)-\Gamma(2x)\quad(x\ge0).
$$
Entonces $\psi$ es Lipschitz, se anula en cero y en $[1,\infty)$. También es no negativa, pues por capas de $w$, $\Gamma(x)$ es una integral de longitudes de intersección de dos intervalos cuyos centros distan $x$, decrecientes para $x\ge0$ en sentido amplio.

Para $m=2^\ell$ y $\ell\ge1$ ponemos
$$
   g_m=\sum_{j=1}^m\psi(j/m)\bar\eta_j,\qquad
   B_m=\operatorname{Cov}_r(f(\eta_0),g_m).
$$
La prueba usa el bloque desde cero hasta $m$ inclusive y el borde izquierdo. Se probará que
$$
 \boxed{\displaystyle
     \text{[I] (Objetivo)}
       \quad\Longleftrightarrow\quad
       \sup_{L\ge1}\sum_{\ell=1}^L B_{2^\ell}\le C_K .}
 \tag{SumaActividad}
$$
La notación $C_K$ indica la exigencia en cada compacto interior $K$. El supremo no lleva valor absoluto.

En particular, (BordeNegativo) a exponente $0\le\alpha<1$ para esta sola familia implica (Objetivo). En efecto con $a_j=\psi(j/m)$ sobre $1\le j\le m$ y cero fuera,
$$
   \mathcal E_{r,m+1}(g_m)
       =\mathbb E_r[f(\eta_0)^2]\sum_{j\in\mathbb Z}
                              (a_{j+1}-a_j)^2\le C_K/m.
$$
El signo de la variación es $f(\eta_i)(a_{i+1}-a_i)$ al sonar $i$. Es válida la aplicación si se dispone de (BordeNegativo) sólo para funciones acotadas, pidiéndola para los recortes de $g_m$ y pasando al límite por segunda norma y dominación de las variaciones por las de $g_m$. Resultaría $|B_m|\le C_K m^{-(1-\alpha)/2}$, sumable en las escalas.

## 2. Covarianza cruzada y simetría a distancias positivas

Sea $C(j)=\mathbb E_r[\bar f_0\bar\eta_j]$. Para $j\ge2$ tenemos
$$
             C(j)=C(1-j).
 \tag{SimetriaActividad}
$$
En efecto el generador aplicado a $\bar\eta_0\bar\eta_j$ da por estacionariedad
$$
       C(j+1)-C(j)+C(1-j)-C(-j)=0 .
$$
No hay variación conjunta en una marca para esas dos filas. Se justifica compensar por los segundos momentos locales. Así $C(j)-C(1-j)$ es constante y esa constante vale cero por mezcla espacial de [A] §3 y truncación en segunda norma. Para la mezcla basta que el equilibrio sea función de los relojes pasados, pues dos funciones locales de los relojes se vuelven independientes al separar sus soportes espaciales y ellas son densas en segunda norma. No se impone la identidad en $j=1$, donde sí hay variación conjunta.

Para $n\ge1$ usamos los campos a tiempo $t$
$$
       F(t)=\sum_i w_i\bar f_i(t),\qquad
       G(t)=\sum_i w_i\bar\eta_i(t),\qquad w_i=w(i/n).
$$
A tiempo cero omitimos el argumento. Si $n=2^L$,
$$
          \frac1n\mathbb E_r[FG]
                       =2\sum_{\ell=1}^L B_{2^\ell}+O_K(1) .
 \tag{CoronasActividad}
$$
En la suma doble reemplazamos $n^{-1}\sum_i w_i w_{i+j}$ por $\Gamma(j/n)$, con error $O(1/n)$ uniformemente por Lipschitz y soporte. El costo agregado es acotado por los momentos locales. El término de $j=0$ también lo es. Por (SimetriaActividad) y la paridad de $\Gamma$ la suma en los índices negativos se escribe como $\sum_{j\ge2}\Gamma((j-1)/n)C(j)$. Otra vez por Lipschitz se cambia el argumento a $j/n$ a costo agregado acotado y se incluye el sumando $j=1$. Finalmente $\Gamma(j/n)=\sum_{\ell=1}^L \psi(j/2^\ell)$ para $j\ge1$ por telescopado, pues $\Gamma(j)=0$. Esto prueba (CoronasActividad).

## 3. Comparación con el gradiente en segunda media

Supongamos disponible localmente una potencia de presión $2<p<3$. Sea $\nu=2/(p+1)$, de modo que $1/2<\nu<2/3$. En estos parámetros,
$$
 \boxed{\displaystyle
          |\mathbb E_r[FG]-c\,\mathbb E_r[G^2]|
                         \le C_K n^{\nu+1/p}.}
 \tag{FlujoActividad}
$$
La comparación es tras probar contra $G$ y no es una estimación puntual de la diferencia de los campos.

### 3.1. Dos insumos

Primero, a tiempo fijo,
$$
       \|G\|_2+\|F\|_2\le C_K n^\nu,\qquad
       \|\mathcal L G\|_2\le C_K n^{\nu-1}.
 \tag{DerivaActividad}
$$
Aquí $\mathcal L G=\sum_i(w_{i+1}-w_i)\bar f_i$. Por [pasado_simetrico.md](pasado_simetrico.md) §5 (DosPuntos), las autocovarianzas de los dos campos se acotan en módulo por $C_K(1+|j|)^{-2(1-\nu)}$. Para las distancias negativas basta trasladar. Como $2(1-\nu)<1$, la suma doble sobre el soporte ampliado de los pesos es $O(n^{2\nu})$ y en el caso de la deriva los dos pesos cuestan $O(n^{-2})$.

Segundo, escribiendo $a(t)=\lfloor ct\rfloor$ y $J_i(t)=h_i(t)-h_i(0)$,
$$
 \left\|J_i(t)-tv-\sum_{j=i-a(t)+1}^i\bar\eta_j(0)\right\|_2
                             \le C_K(1+t)^{1/p}.
 \tag{ViajeActividad}
$$
La suma es vacía para $a(t)=0$. El interior es exactamente
$h_i(t)-h_{i-a(t)}(0)-tv+ra(t)$. Es el control característico de [objetivo.md](objetivo.md) §25.3, donde la prueba con el puente inferior y el mayorante desde las dos rectas funciona para $|a(t)-ct|\le1$. También basta tomar en aquella cota $t'=a(t)/c$, con $0\le t-t'\le 1/c$ acotado en el compacto. La segunda norma de lo ganado por $h_i$ en esa duración adicional es acotada por compensación y los segundos momentos de $f$, sin suponer independencia entre amplitudes.

### 3.2. Una primitiva temporal

En el intervalo $0\le t\le n$ definimos la función continua de variación finita
$$
        R(t)=\int_0^t (F(u)-c G(u))\,du .
$$
Se cumple
$$
        \sup_{0\le t\le n}\|R(t)\|_2\le C_K n^{1+1/p}.
 \tag{PrimitivaActividad}
$$
En efecto $\sum_i w_i(J_i(t)-tv)-\int_0^t F(u)\,du$ es una martingala de segunda norma $\le C_K\sqrt{nt}$, al compensar los relojes con amplitudes predecibles. Se reemplaza entonces la integral de $F$ por
$$
            \sum_i w_i\sum_{d=0}^{a(t)-1}\bar\eta_{i-d}(0)
$$
con costo $\le C_K n^{1+1/p}$ en segunda norma por (ViajeActividad) y Minkowski.

Por otro lado con $Z_i(u)=h_i(u)-h_{i-a(u)}(0)-uv+ra(u)$ se tiene
$$
      G(u)-\sum_i w_i\bar\eta_{i-a(u)}(0)
                       =\sum_i(w_{i+1}-w_i)Z_i(u) .
$$
El miembro derecho tiene segunda norma $\le C_K(1+u)^{1/p}$ por (ViajeActividad) y la variación total acotada de los pesos. Al integrar y multiplicar por $c$, salvo ese costo integrado se obtiene la misma suma doble de arriba, más la fracción del último paso
$$
             (ct-a(t))\sum_i w_i\bar\eta_{i-a(t)}(0),
$$
de norma $O_K(n^\nu)$. Esto demuestra (PrimitivaActividad).

### 3.3. Integración por partes

Por estacionariedad y el producto de $G$ con la primitiva,
$$
 \begin{aligned}
 n\,\mathbb E_r[(F-cG)G]
   &=\mathbb E_r[G(n)R(n)]
     -\int_0^n\mathbb E_r[R(u)\mathcal L G(u)]\,du .
 \end{aligned}
$$
La parte martingala tiene media cero. A $n$ fijo esto se justifica por los cuartos momentos locales, finitos por [F] (EspP), y la integrabilidad del cuadrado del integrando contra el corchete predecible, por Hölder y la suma finita de pesos. No hay término en los saltos conjuntos porque $R$ es continua. Usando (DerivaActividad) y (PrimitivaActividad) en los dos términos queda $O_K(n^{1+\nu+1/p})$ antes de dividir por $n$. Resulta (FlujoActividad).

## 4. Dos pasos para el exponente dos

Supongamos la cota de la derecha de (SumaActividad). Por (CoronasActividad), (FlujoActividad) y la cota inferior positiva de $c$ en cada compacto, para $n$ diádico
$$
                  \mathbb E_r G^2\le C_K (n+n^{\nu+1/p}).
 \tag{MejoraActividad}
$$
Primero tomamos la potencia previa de [G] (Pol), disminuida si hace falta para ser menor que tres. Como $p>2$, se tiene $\nu+1/p<7/6$, así que en particular $\mathbb E_r G^2\le C_K n^{7/6}$.

Recordemos por qué basta una estimación en los pesos suaves. Si se tiene $\mathbb E_r G^2\le C_K n^{2b}$ con $1/2\le b<2/3$ para los diádicos, entonces
$$
         \mathbb P\{J_\delta(r)>n\}
                   \le \frac{C_K}{\delta^2 n^{2-2b}}
                         \qquad (n\ge2).
 \tag{VacioActividad}
$$
Para $n$ diádico, en el suceso de coincidencia de los gradientes en $1,\ldots,n$ las sumas ponderadas **sin centrar** coinciden y sus medias están separadas por $\delta\sum_i w_i=\delta n/2$. Se usa Chebyshev para cada marginal en un compacto ampliado. Si el intervalo no tiene longitud diádica se toma el mayor diádico menor o igual y se usa la inclusión de los sucesos.

Con $b=7/12$ sale ajuste para $\gamma=1/(1-b)=12/5$, y por [I] (Vacio) se obtiene la potencia $p=2/b-1=17/7$ localmente. Repetimos el cálculo con este exponente. Ahora
$$
         \nu+1/p=7/12+7/17=203/204<1 .
$$
Por (MejoraActividad) ya vale $b=1/2$ y (VacioActividad) da (Objetivo). El número de ampliaciones interiores de compactos es finito y todos los criterios se exigen localmente.

Para la necesidad, (Objetivo) implica la potencia cúbica por [I] (Vacio). Por [F] (EspP) las sumas centradas de $j$ gradientes consecutivos tienen segunda norma $O_K(\sqrt j)$. Sumando por partes con los pesos $w_i$ se sigue $\mathbb E_r G^2\le C_K n$. También se dispone de $p=17/7$ para (FlujoActividad), por lo que (CoronasActividad) da la cota requerida. Esto demuestra (SumaActividad).


## 5. Una unidad nacida en una marca ordinaria del borde

Partimos de la genealogía [G] §11.2 (GenQ). En §§5.1–2 verificamos su cola y su transporte de niveles con una prueba sobre el perfil en la recepción. El reemplazo a costo sumable de §5.3 agrega el control de la covarianza con la observación ordinaria en el nacimiento.

La actividad del borde se puede reemplazar en (SumaActividad) por ensayos **acotados** de una marca. Precisamos el alcance de este reemplazo. Se usan $O(\log m)$ ensayos de valor en $[0,1]$ por escala $m$, con constantes uniformes en la pendiente. La familia se construye a partir de un solo perfil ordinario de gradientes. No se conoce la estimación de covarianza resultante.

### 5.1. Regla para seguir una unidad

Anclamos $h_0(0-)=0$ en el perfil ordinario a tiempo cero e insertamos una marca en la fila cero. La nueva altura en esa fila es $k=f(\eta_0)$. En las filas siguientes ponemos
$$
       \tau_0=0,\qquad
       \tau_j=\inf\{u>\tau_{j-1}:u\in N_j\}\quad(j\ge1).
$$
Los incrementos son exponenciales independientes de tasa uno, independientes también del perfil de entrada. Sea $E_0$ el suceso seguro y definamos, en la evolución con la inserción,
$$
      E_\ell=\{h_j(\tau_j-)<k,\ 1\le j\le\ell\},\qquad
      q_\ell(\eta)=\mathbb P(E_\ell\mid\eta(0-)=\eta).
 \tag{EnsayoFila}
$$
El mismo suceso se lee con $h_j(\tau_{j-1})$ en vez de $h_j(\tau_j-)$, por la elección de cada espera. En $E_\ell$ el nivel $k$ se alcanza por primera vez en cada $\tau_j$, pues el predecesor ya tiene altura al menos $k$. El nivel es una unidad estrictamente anterior a la última del salto de la nueva fila, ya que el salto llega por lo menos a $k+1$.

El ensayo $q_\ell$ está en $[0,1]$, depende sólo de las coordenadas $\eta_0,\ldots,\eta_\ell$ y es creciente en cada una. En efecto en $j$ estrictamente antes de $\tau_j$ no pudo influir ninguna actualización en cero a tiempo no negativo. La cadena que avanza a la primera ocasión es la más rápida posible. Por tanto las alturas en el criterio para $j$ se calculan sólo con los datos de las filas de $1$ a $j$ antes de la inserción y sus relojes posteriores. Más explícitamente en la fila uno se usa la altura inicial hasta $\tau_1-$, en la dos todas las actualizaciones anteriores a $\tau_2$ ocurren antes de $\tau_1$, y se itera el argumento. Subir $\eta_i$, $i\ge1$, sólo baja algunas de estas alturas iniciales y subir $\eta_0$ sólo puede aumentar el umbral. Por ejemplo $q_1=\mathbf1_{\{\eta_1+f(\eta_0)>0\}}$.

Existe $a>0$ localmente uniforme tal que
$$
             \mathbb P(E_\ell)=\mathbb E_r q_\ell\le C_K e^{-a\ell}.
 \tag{VidaUnidad}
$$
En efecto fijamos $\epsilon\in(0,1/2)$ suficientemente pequeño y $u=(1-\epsilon)\ell$. Por Chernoff el suceso $\tau_\ell\le u$ tiene probabilidad exponencialmente pequeña. Para la evolución **sin** la inserción,
$$
       h_\ell(u)-h_0(0-)
             =-\sum_{i=1}^\ell \eta_i(0-)+J_\ell(u).
$$
La media de esta expresión dividida por $\ell$ es $v(1-\epsilon)-r\ge1/2$ eligiendo $\epsilon$ mediante $v\ge1+r$ y su cota superior local. Por [G] (LinQ) y [F] (EspP), salvo error exponencial el valor es al menos $\ell/4$. En la evolución con inserción es mayor o igual. Además $k<\ell/4$ salvo error exponencial por la cola local de $\eta_0$. Estas condiciones impiden $E_\ell$ cuando $\tau_\ell>u$, por monotonía temporal.

### 5.2. Transporte exacto desde el nacimiento

En la evolución ordinaria, cada marca recibe tantas unidades como niveles de altura cruza, incluyendo el nivel terminal. Declaramos que la unidad terminal **nace** en esa fila. Por (Punta) de [objetivo.md](objetivo.md) §5.1, la unidad de nivel $k$ nace en $i$ exactamente cuando $T_i(k)<T_{i-1}(k)$. En caso contrario se remonta al mismo nivel en la fila anterior y la transmisión se realiza en la primera marca propia después de $T_{i-1}(k)$. Estas afirmaciones también salen de la regla de actualización, pues si la fila anterior ya llegó a $k$, una marca llega al menos a $k+1$. Las comparaciones entre filas vecinas son estrictas casi seguramente.

No hay unidades con historia infinita hacia la izquierda. Para comprobarlo, las unidades que al entrar en un intervalo de tiempo de longitud uno en la fila cero se pueden remontar al menos $\ell$ filas tienen intensidad media igual a la de las unidades de la fila $-\ell$ que se transmiten $\ell$ veces. Es el transporte de [objetivo.md](objetivo.md) §5.1 por igualdad de nivel, restringido a las comparaciones pedidas. En detalle se reparte la masa de cada origen según el intervalo $(b,b+1]$, $b\in\mathbb Z$, en que termina y se traslada por $-b$ para sumar en los intervalos de origen. Un cambio de ancla entera común preserva el transporte. Por Mecke en la marca de origen y traslación de filas esta intensidad está acotada por
$$
      \mathbb E_r[f(\eta_0)\mathbf1_{E_\ell}]
                           \le C_K e^{-a\ell/2}.
$$
En efecto cualquier unidad transmitida todas esas veces recorre las mismas primeras marcas $\tau_j$ que la terminal de su marca de origen, y el requisito para ella implica $E_\ell$ porque su nivel es a lo sumo el terminal. Ahora usamos (VidaUnidad) y Cauchy–Schwarz. Se deja crecer $\ell$ y se toma la unión numerable sobre intervalos y filas.

Para un observable de gradientes $g$ sea $g^{[j]}(u-)$ su valor trasladado $j$ filas a la derecha y evaluado justo antes de $u$. En el lado derecho siguiente se trabaja en el ensayo de §5.1, con la marca añadida en cero. Para $g\ge0$, o con $\mathbb E_r[f(\eta_0)|g|]<\infty$, se cumple
$$
  \boxed{\displaystyle
  \mathbb E_r[f(\eta_0)g(\eta)]
        =\sum_{\ell\ge0}\mathbb E_r[
                    \mathbf1_{E_\ell}\,g^{[\ell]}(\tau_\ell-)] .}
 \tag{NacerUnidad}
$$
En efecto el lado izquierdo es la recepción media en una unidad de tiempo, ensayando $g$ antes de la marca receptora, por compensación. Cada unidad tiene un único nacimiento y toda marca da lugar a un nacimiento. Repartiendo según la distancia desde el nacimiento e invirtiendo el transporte como antes, se aplica Mecke en la marca donde nace, lo que da el lado derecho. La identidad se aplica primero a observables no negativos, y en el caso integrable a sus dos partes.

En particular $\sum_{\ell\ge0}\mathbb E_r q_\ell=v$. La variable $Q^{\rm vida}(\eta)=\sum_{\ell\ge0}q_\ell(\eta)$ es el número medio, dado el perfil, de filas en las que aparece la unidad nacida, incluyendo la primera. Tiene momento exponencial a parámetro localmente pequeño por Jensen y (VidaUnidad). No se afirma acotación uniforme en todos los perfiles.

### 5.3. Costo de volver a la observación ordinaria

A la potencia previa disponible $2<p<3$ de §3, para $m\ge2$ diádico,
$$
 \boxed{\displaystyle
   B_m=\operatorname{Cov}_r(Q^{\rm vida},g_m)+O_K(m^{\nu-1})
       =\sum_{0\le\ell\le C_*\log m}
                 \operatorname{Cov}_r(q_\ell,g_m)+O_K(m^{\nu-1}) }
 \tag{ActividadUnidad}
$$
para una constante $C_*$ suficientemente grande del compacto. Los dos errores son sumables en las escalas. En particular en (SumaActividad) se puede usar cualquiera de esas dos covarianzas, entendiendo en la segunda la suma de los ensayos acotados. La afirmación no usa ninguna independencia entre el tiempo de transmisión y las observaciones del bloque.

Para la prueba comparemos primero en los relojes ordinarios sin adición, denotando por $g_{m,0}^{[j]}(u)$ la evaluación correspondiente. El argumento de (DerivaActividad) para los pesos $\psi$ da
$$
   \|g_{m,0}^{[1]}(0)-g_m(\eta)\|_2+
              \|\mathcal L g_m\|_2\le C_K m^{\nu-1}
$$
porque cada diferencia de pesos es $O(1/m)$ y se aplica (DosPuntos) en la primera norma a gradientes y en la segunda a actividades. Por la descomposición en martingala y deriva, Doob en segunda norma, la energía $O(1/m)$ de §1 y traslación,
$$
 \left\|\sup_{0\le u\le T}
       |g_{m,0}^{[\ell]}(u)-g_m(\eta)|\right\|_2
       \le C_K\left((\ell+T)m^{\nu-1}+\sqrt{T/m}\right).
$$
Para pasar a la versión con la marca añadida, la discrepancia de alturas nunca supera $f(\eta_0)$ por contracción. Permanece en $[0,D_T]$ durante el intervalo, donde $D_T$ es el número de primeros avances sucesivos desde cero hasta $T$, de ley Poisson de media $T$, independiente del perfil. Al pasar de discrepancias de gradientes a discrepancias de alturas mediante suma por partes la diferencia de los dos observables a cada tiempo está acotada por $C(1+D_T) f(\eta_0)/m$. Por tanto con la adición la cota de la última presentación sigue siendo $\le C_K(1+\ell+T)m^{\nu-1}$, incluyendo los límites a izquierda.

Aplicamos esta última cota a los sucesos $E_\ell\cap\{b\le\tau_\ell<b+1\}$ con $T=b+1$, $b=0,1,\ldots$. Por (VidaUnidad) y la suma de exponenciales, la probabilidad es a lo sumo
$$
         \min(C_K e^{-a\ell},2^\ell e^{-b/2})
                      \le C_K e^{-a'(\ell+b)}
$$
para $a'>0$ suficientemente pequeño, tomando una media geométrica ponderada. Cauchy–Schwarz permite sumar sobre $(\ell,b)$ y reemplazar en (NacerUnidad) la observación trasladada por $g_m(\eta)$ a costo $O_K(m^{\nu-1})$. Como $g_m$ está centrado se obtiene la primera igualdad en (ActividadUnidad). Para la segunda, por $0\le q_\ell\le1$ y (VidaUnidad),
$$
       |\mathbb E_r[q_\ell g_m]|
               \le C_K e^{-a\ell/2}m^\nu .
$$
Basta tomar $C_*>2/a$.


## 6. Una cantidad fija de filas en el ensayo

Se puede quitar el crecimiento logarítmico del número de ensayos de (ActividadUnidad) si admitimos un desplazamiento a lo largo de la característica. La siguiente es una condición suficiente, con una conclusión cuantitativa en caso de fallo. No se presume el cierre de (SumaActividad).

Para $n\ge2$ entero, $U>0$ y un observable $q$ del perfil ponemos
$$
 \begin{aligned}
   G_n&=\sum_i w(i/n)(\eta_i(0)-r),\\
   \mathcal B_{n,U}(q)&=
      \frac1{nU}\int_U^{2U}\sum_i w((i-cu)/n)
            \mathbb E_r[G_n\,q(\tau_i\eta(u))]\,du ,
 \end{aligned}
$$
donde $(\tau_i\eta)_j=\eta_{i+j}$ en el argumento de $q$. En el experimento de §5 seguimos escribiendo $\tau_\ell$ para la duración hasta la transmisión $\ell$, que se distingue de una traslación por no tener argumento.

**Proposición bajo (CU).** Si se pierde la potencia $2<p\le3$ en un compacto interior hay una sucesión de parámetros y un entero $\ell\ge1$ **fijo** tal que, con $q_\ell$ de (EnsayoFila),
$$
 \boxed{\displaystyle
      n\to\infty,\qquad n^{4/3}\le U\le n^{2p/(p+1)},\qquad
      \mathcal B_{n,U}(q_\ell)\, n^{-(3-p)/(p+1)}
                           \longrightarrow+\infty .}
 \tag{FilaFija}
$$
Las pendientes quedan en un compacto interior ampliado. En consecuencia para (Objetivo) bastaría la cota superior $C_{K,\ell}$ para $\mathcal B_{n,U}(q_\ell)$ en **cada entero fijo** $\ell\ge1$ y $n^{4/3}\le U\le n^{3/2}$. En particular basta esa cota para las covarianzas antes de promediar, en $U\le u\le 2U$ y $|i-cu|\le n$. No hace falta controlar las constantes cuando crece $\ell$.

### 6.1. Sensibilidad de la vida larga

Para $r_0,r_1$ en el compacto, con separación $\delta=r_1-r_0>0$ suficientemente pequeña, se tiene
$$
      0\le\mathbb E_{r_1} q_\ell-\mathbb E_{r_0} q_\ell
                \le C_K e^{-a_1\ell}\delta
                        \qquad(\ell\ge1).
 \tag{PendienteUnidad}
$$
Usamos los dos perfiles ordinarios ordenados con los mismos relojes, y $L_i=\eta_i^1-\eta_i^0$. Por monotonía y soporte, la diferencia de los ensayos es no negativa y a lo sumo $q_\ell(\eta^1)\sum_{i=0}^\ell L_i$. Para cada $i$ usamos la ley de densidad $L_i/\delta$ sobre el acoplamiento inicial. Los relojes posteriores siguen independientes y ordinarios.

En esta ley se repite la prueba de (VidaUnidad). En detalle, la altura en $\ell$ a $u=(1-\epsilon)\ell$ en la evolución sin inserción desde el perfil superior es al menos, en acceso desde $x=\ell-\lfloor c_1 u\rfloor$ con $c_1=v'(r_1)$,
$$
        h_x^1(0-)+H_{0,u}(x,\ell).
$$
Se sigue anclando en cero la altura de la fila cero previa. La falta de acceso y el déficit del puente debajo de $uv(r_1)-r_1\lfloor c_1 u\rfloor$ en más de $\ell/16$ tienen probabilidad exponencialmente pequeña, por [C] (Pto) en la dirección interior, como en [G] (LinQ), y la cola del cono para el acceso. Por [palm_unidades.md](palm_unidades.md) §2 (Local), con $Y=L_i/\delta$, se tiene también $|h_x^1(0-)+r_1x|\le\ell/16$ y $f(\eta_0^1)\le\ell/4$ salvo costo exponencial. En efecto $x$ es de orden $\ell$ con las velocidades separadas de uno. Esto prueba el mismo mayorante exponencial uniforme en $i$, sin trasladar una probabilidad ordinaria a una ley sesgada. Se suma sobre $0\le i\le\ell$ y se reduce el exponente para obtener (PendienteUnidad).

### 6.2. Predicción del ensayo en las escalas del fallo

Fijamos el récord bilateral de [I] §7 (RecBi) bajo el fallo de $p$, con parámetros
$$
 H\to\infty,\qquad c_*H^{p_0}\le t=o(H^p),\quad
 2<p_0<p,\qquad R=\sqrt{tH},\qquad d=R/t=H/R .
$$
Las pendientes $r$ de esta sección satisfacen $|r-\rho|\le C_* d$ para la pendiente $\rho$ seleccionada. Sean
$$
          Q_{>L}=\sum_{\ell>L}q_\ell,\qquad
          \mathcal C_0=\text{historia del equilibrio hasta cero}.
$$
Para $\epsilon\in(0,1/2)$ fija, $U=\epsilon t$, $U\le u\le2U$, $L\ge0$ entero fijo y todo $i$,
$$
 \left\|\mathbb E_r[Q_{>L}(\tau_i\eta(u))\mid\mathcal C_0]
                             -\mathbb E_r Q_{>L}\right\|_2
             \le C_{K,\epsilon}e^{-a_2 L}d +O_{K,\epsilon}(t^{-2}).
 \tag{ColaUnidad}
$$
Las constantes se toman independientes de $L$. Por (VidaUnidad) y $0\le q_\ell\le1$, la norma de orden cuatro de $Q^{\rm vida}$ es acotada y la de la suma posterior al índice $b=\lceil(\log t)^2\rceil$ es $O(t^{-D})$ para cualquier $D$ fijo. Trabajamos con $Q_{L,b}=\sum_{L<\ell\le b} q_\ell$.

Usamos la prueba de (CorteTemporal) de [pasado_simetrico.md](pasado_simetrico.md) §1 con las escalas bilaterales. Por traslación tomamos $i=0$. Iniciamos una segunda versión del perfil de pendiente $r$ independiente de $\mathcal C_0$ y de los relojes, y compartimos todos los relojes posteriores. Condicionar en $\mathcal C_0$ la diferencia de las dos observaciones da el predictor centrado. Para la comparación escribimos $B_s,R_s,a_s=R_s/s$ según (EscBi), y tomamos
$$
   u_j=u D_0^{-j},\qquad k_j=D_0^{j/12},\qquad
   W_j=k_j R_{u_j},\qquad d_j=D_1 k_j a_{u_j},
$$
hasta el último $J$ con $u_J\ge\sqrt t$. Aquí $D_1$ será una constante grande según (CU) y luego $D_0$ una razón grande según $D_1$. Por (EscBi)
$$
 \frac{W_{j+1}}{W_j}\le D_0^{-7/12},\qquad
 D_0^{1/3}\le d_{j+1}/d_j\le D_0^{5/12}.
$$
Como $k_J\le t^{1/24}$ y $a_{u_J}\le u_J^{-1/4}\le t^{-1/8}$, las perturbaciones de pendiente son $O(t^{-1/12})$. En particular caben en el margen $d_0^{\rm rec}/10^{10}$ de (TubBi), donde $d_0^{\rm rec}\gtrsim H^{-1/10^8}$ es la distancia al borde en (RecBi).

En los tiempos $s_j=u-u_j$ iniciamos nuevas parejas de equilibrios ordenados en pendientes $r\pm d_j$, independientes de las historias previas y de los relojes. Todas las versiones usan los mismos relojes a partir de sus inicios. Definimos los intervalos de sitios $I_j$ centrados en $-c u_j$ de radio $W_j$, redondeados hacia afuera, y $I_{J+1}=[-1,b]$, $s_{J+1}=u$. En la losa $[s_j,s_{j+1}]$ pedimos las dos condiciones siguientes.

1. En las aristas de $I_{j+1}$ los gradientes de las dos versiones de pendiente $r$ quedan encerrados entre los de la pareja nueva.
2. En las dos versiones de pendiente $r$ y en todas las parejas anteriores a la nueva los orígenes de todos los óptimos hacia $I_{j+1}$ están en $I_j$ al comienzo de la losa.

La probabilidad de fallo $F_j$ es $\le C_D(1+j)k_j^{-D}$ para todo $D$ fijo. Para comprobarlo basta exigir en los extremos de $I_{j+1}$ desplazamientos óptimos a distancia $\le W_j/8$ de los respectivos centros, por (TubBi). Los extremos controlan los sitios intermedios por el orden de los orígenes extremos. La duración de la losa está entre $u_j/2$ y $u_j$. En las parejas anteriores el desplazamiento adicional de los centros es a lo sumo $C u_j d_{j-1}\le C D_1 D_0^{-1/3} W_j$, lo que da el segundo requisito con $D_0$ grande. En la nueva pareja el desplazamiento de centros en cada sentido es al menos $\kappa u_jd_j/2=\kappa D_1W_j/2$. Tomamos $D_1$ grande para garantizar cruce entre las versiones de pendiente $r$ y cada comparadora en el orden requerido, aun usando extremos opuestos de $I_{j+1}$. El intercambio de colas da la primera condición. En el último nivel $b+1=o(W_J)$, de modo que se conserva el margen. Sólo se usó (TubBi) en cada marginal, sin condicionar en las losas anteriores.

Si no falla ninguna losa desde $j$ hasta el final, en todas las coordenadas de $0$ a $b$ ambas versiones de pendiente $r$ quedan encerradas al final por la pareja $j$. La primera condición inicia el orden y la segunda lo conserva. En efecto para dos destinos vecinos se comparan los óptimos de las dos versiones en extremos opuestos. Si se encuentran se intercambian las colas y si no se encuentran se compara el orden de las diferencias de alturas en sus dos orígenes, ambos en el intervalo de orden, como en (CorteTemporal).

Sea $X$ el módulo de la diferencia de las dos evaluaciones de $Q_{L,b}$ y $Y_j$ la diferencia ordenada en la pareja $j$ al tiempo final. Por monotonía y según el último fallo,
$$
           X\le Y_0+\sum_{j=1}^J\mathbf1_{F_{j-1}}Y_j
                                +\mathbf1_{F_J}X .
$$
La variable $Y_j$ es independiente de $\mathcal C_0$ y $F_{j-1}$ en conjunto, pues este último está decidido antes de iniciar la pareja. Su media es $\le C e^{-a_2 L} d_j$ por (PendienteUnidad). Tras condicionar en $\mathcal C_0$, el costo en segunda norma de la suma intermedia está acotado por
$$
    C_D e^{-a_2 L} d_0
      \sum_{j\ge1} D_0^{5j/12}\sqrt j\,D_0^{-(j-1)D/24}
         \le C_{K,\epsilon} e^{-a_2 L} d ,
$$
con $D$ grande, ya que $d_0=D_1a_u\le C_\epsilon d$. Para el último término basta Hölder con la cuarta norma de $X$, pues $k_J$ crece como una potencia de $t$. Se elige $D$ para obtener $O(t^{-2})$. Esto demuestra (ColaUnidad).

### 6.3. Un flujo en la característica

Por el resultado de [auditoria_vacio.md](auditoria_vacio.md) §§1–5 en ese mismo récord, hay constantes $\lambda,h,\pi>0$ con
$$
           \mathbb P\{J_{\lambda d}(\rho)>\lfloor h R\rfloor\}
                     \ge\pi .
$$
La compatibilidad de la selección está detallada en [transporte_etiqueta.md](transporte_etiqueta.md) §5. Tomamos $n=\lfloor\min(1,h)R/4\rfloor$. Las dos sumas ponderadas a pendientes $\rho,\rho+\lambda d$ tienen medias separadas en al menos $c_*H$ y coinciden sin centrar en un evento de probabilidad al menos $\pi$. Por tanto en una pendiente $r$ de ese par, con $G_n$ centrado en la suya,
$$
             c_* H^2\le\mathbb E_r G_n^2\le C_K H^2 .
 \tag{BloqueUnidad}
$$
La cota superior es por (EspBi) y suma por partes. Fijamos esa pendiente para el resto y usamos su velocidad $c=v'(r)$.

Para $\epsilon>0$ suficientemente pequeño fijo se cumple
$$
                  n\mathcal B_{n,U}(f(\eta_0))\ge c_* H^2,
                          \qquad U=\epsilon t.
 \tag{FlujoUnidad}
$$
Es una versión temporal de (FlujoActividad) que admite observar al principio sólo el bloque $G_n$. En efecto definimos $w_i(u)=w((i-cu)/n)$ y $Z_i(u)=h_i(u)+ri-uv$ con el anclaje $h_0(0)=0$. Por integración por partes y compensación,
$$
 \begin{aligned}
 nU\mathcal B_{n,U}(f(\eta_0))
     &=\left[\mathbb E_r G_n\sum_i w_i(u)Z_i(u)\right]_{u=U}^{2U}\\
     &\quad-\int_U^{2U}\mathbb E_r G_n\sum_i w'_i(u) Z_i(u)\,du .
 \end{aligned}
$$
La compensación vale porque $G_n$ está dado antes de las marcas. Las sumas son finitas en el intervalo y los segundos momentos locales justifican la integración.

En todo sitio con peso o derivada no nula, $j=i-\lfloor cu\rfloor$ satisface $|j|\le n+1$. Por (CarBi) y (EspBi)
$$
       \|Z_i(u)-Z_j(0)\|_2\le C_K(2\epsilon)^{1/p} H,
                    \qquad \|Z_j(0)\|_2\le C_K H .
$$
El corchete cuesta $O(nH^2)$ y la sustitución en el término integral cuesta $O(\epsilon^{1/p} U H^2)$ por $\sum_i |w'_i(u)|\le C$. Ahora para casi todo $u$
$$
      -\sum_i w'_i(u) Z_{i-\lfloor cu\rfloor}(0)
                    = c G_n + O_{L^2}(H/n).
$$
En efecto el peso en $Z_j(0)$ es $(c/n)w'((j-\{cu\})/n)$, donde $\{cu\}$ es la parte fraccionaria. Coincide con $c(w((j+1)/n)-w(j/n))$ salvo un número acotado de índices cercanos a los quiebres del triángulo, cada uno de costo $O(1/n)$. La suma con los pesos de diferencias es $cG_n$ exactamente. Dividiendo la identidad por $U$, fijando primero $\epsilon$ pequeño y usando después $n/U\to0$ se obtiene (FlujoUnidad) por (BloqueUnidad).

### 6.4. Transporte de la observación pasada y truncamiento fijo

Primero,
$$
       n|\mathcal B_{n,U}(f(\eta_0))-\mathcal B_{n,U}(Q^{\rm vida})|
                      \le C_K H(1+n/U)+o(1).
 \tag{TransportarUnidad}
$$
Aplicamos (NacerUnidad) en la forma de transporte antes de integrar el tiempo de la marca receptora. Escribimos $W_i(u)=\mathbf1_{\{u\in[U,2U]\}}w_i(u)$. En la variable $nU\mathcal B_{n,U}(f(\eta_0))$ se ensaya $G_n$ en tiempo cero y se cuenta cada unidad con el peso $W$ de su recepción. Es la esperanza de esa cuenta ponderada por compensación, ya que $U>0$. Al remontar la unidad de la fila $i+\ell$ a su nacimiento en $(i,s)$ se usa Mecke allí. El peso es $W_{i+\ell}(s+\tau_\ell)$ con $\mathbf1_{E_\ell}$ en el ensayo trasladado a $(i,s)$, y se integra en $s\in\mathbb R$ y suma en $i,\ell$. Para $s<0$ el factor $G_n$ es el que resulta **con** la marca insertada en $(i,s)$, mientras para $s>0$ queda fijo. El cambio de orden se justifica primero para las dos partes de $G_n$ separadas, pues la cuenta absoluta de recepción es integrable por los momentos locales y la compensación. El transporte es una biyección después de conservar la distancia $\ell$ y el nacimiento, según §5.2.

El aporte de $s<0$ es despreciable. La segunda norma de $G_n$ con la inserción es a lo sumo $C_K(1+H)$ uniformemente, porque en las alturas la modificación tiene norma supremo a lo sumo la amplitud de la marca y la variación de los pesos de $G_n$ es acotada. Como $s+\tau_\ell\ge U$ se exige $\tau_\ell\ge U-s$. Por §5.3
$$
       \mathbb P(E_\ell,\ \tau_\ell\ge U-s)
                                   \le C e^{-a'(\ell+U-s)}
$$
reduciendo $a'$ si hace falta. Para cada $\ell$ basta sumar sobre $O(n+U+1)$ filas posibles de recepción. Por Cauchy–Schwarz el costo es menor que toda potencia inversa de $t$.

Para $s>0$ cambiamos el peso de recepción por $W_i(s)$. En el evento $b\le\tau_\ell<b+1$, $b=0,1,\ldots$, si ambos tiempos están en el intervalo la suma en $i$ de cotas deterministas de las diferencias cuesta $\le C(\ell+b+1)$. En efecto cada diferencia está acotada por $C\min(1,(\ell+b+1)/n)$ por Lipschitz, y al variar el retardo en esa celda la unión de los dos soportes tiene tamaño $O(n+1)$. Si cruza un extremo temporal, $s$ está a distancia $\le b+1$ del extremo y el costo de la suma es $O(n+1)$. Por Cauchy–Schwarz y la probabilidad $C e^{-a'(\ell+b)}$ de la condición junto con $E_\ell$, el costo después de dividir por $U$ es
$$
  \le C_K H\sum_{\ell,b\ge0} e^{-a'(\ell+b)/2}
                  \big(\ell+b+1+(b+1)n/U\big) .
$$
Con el peso cambiado se integra en $s\in[U,2U]$, con $G_n$ conocido. Condicionar en todo lo anterior al nacimiento reemplaza la indicadora por $q_\ell(\tau_i\eta(s-))$ y produce exactamente $nU\mathcal B_{n,U}(Q^{\rm vida})$. Esto demuestra (TransportarUnidad).

Por otro lado (ColaUnidad) y (BloqueUnidad) dan
$$
        n|\mathcal B_{n,U}(Q_{>L})|
             \le C_{K,\epsilon}n H(e^{-a_2 L}d+t^{-2})
             \le C'_{K,\epsilon}e^{-a_2 L}H^2+o(1).
$$
Se usó que $G_n$ está en $\mathcal C_0$ y es centrada. Elegimos $L$ grande fijo después de $\epsilon$. Ya que $q_0=1$, por (FlujoUnidad) y (TransportarUnidad) queda
$$
              \sum_{\ell=1}^L \mathcal B_{n,U}(q_\ell)
                                  \ge c_* H^2/n .
$$
Extraemos una subsucesión con un mismo índice $\ell$ de covarianza al menos $c_* H^2/(Ln)$. Finalmente $n\asymp\sqrt{tH}$ y $c_* H^{p_0}\le t=o(H^p)$ implican
$$
        U/n^{4/3}\to\infty,\qquad
        U/n^{2p/(p+1)}\to0,\qquad
        \frac{H^2/n}{n^{(3-p)/(p+1)}}\to\infty .
$$
Esto prueba (FilaFija).

**Qué queda sin estimar.** El ensayo de cada $\ell$ usa un número fijo de filas y su toma de valores en $[0,1]$ evita amplitudes grandes. Las marcas empleadas al simularlo son frescas. Pero la distribución de los gradientes en los que se realiza contiene la señal de la entrada antigua, precisamente la covarianza pendiente. La estimación de §6.2 permite desechar los $\ell$ grandes después de tomar $L$ fijo. Para los pequeños sólo daría el orden $H^2/n$ del minorante.


## 7. Un solo umbral, o un único bit de la corriente de salida

**Equivalencias bajo (CU).** Se admite un ensayo fijo elegido **de antemano** si se observa la predicción desde la entrada en vez de la covarianza lineal de §6. El nuevo punto es conservar el factor $d$ al estimar el efecto de salir por los bordes de un vacío. Se obtiene que para detectar una pérdida de potencia basta preguntar si la corriente en la fila de salida acumuló al menos dos unidades durante un intervalo de longitud uno.

Sean $2<p\le3$, $\zeta=(p-1)/(2p)$ y $1\le q<\infty$ fijos. En el equilibrio ordinario de pendiente $r$ denotemos por $P_u$ el semigrupo de los gradientes. Para la corriente bilateral de altura $A$ de una fila anclada en cero usamos la ley $\pi_r$ y el operador $K$ de [prediccion_fila.md](prediccion_fila.md) §2. Se tiene
$$
 U_N A(s)=\sup_{z\in N,\ z\le s}\{A(z)+1+N(z,s]\},\qquad
 K Y(A)=\mathbb E_N Y(U_N A-U_N A(0))
$$
con $N$ un reloj fresco. Para $a\in\mathbb Z$ fijo definimos
$$
  \chi_a(\eta)=\mathbf1_{\{\eta_0\ge a\}},\qquad
  b_a(A)=\mathbb P_N\{A(0)-U_N A(0)\ge a\},\qquad
  Y(A)=\mathbf1_{\{A(1)-A(0)\ge2\}}.
$$
La barra denota centrado en la ley de la pendiente usada. Son equivalentes, con constantes localmente uniformes en la pendiente, las condiciones
$$
\boxed{\begin{aligned}
 &\Delta_b(r)=O(b^p)\\
 &\ \iff\ \|P_u\bar\chi_a\|_q\le C_{K,a,q} u^{-\zeta}
                          &&(u\ge1)\\
 &\ \iff\ \|K^m\bar b_a\|_q\le C_{K,a,q} m^{-\zeta}
                          &&(m\ge1)\\
 &\ \iff\ \|K^m\bar Y\|_q\le C_{K,q}m^{-\zeta}
                          &&(m\ge1).
\end{aligned}}
\tag{BitSalida}
$$
En cada renglón de predicción también basta exigir el **ajuste** al multiplicar el predictor centrado por la potencia positiva correspondiente, sin cota de momentos. En el primer predictor se puede sustituir $\chi_a$ por $q_1$ de (EnsayoFila). En el segundo se permite usar en lugar de $b_a$ la predicción de $q_1$ desde la entrada, integrando dos relojes frescos. La predicción en $K^m$ es dada toda la trayectoria de entrada. Los criterios no suponen un sesgo en las marcas ni una condición de Palm.

### 7.1. Separación de las medias

Para $r_0,r_1=r_0+\delta$ del compacto ampliado, con $\delta>0$ suficientemente pequeño, hay $c_{K,a}>0$ tal que
$$
  c_{K,a}\delta\le
      \mathbb P_{r_1}(\eta_1\ge a)-\mathbb P_{r_0}(\eta_1\ge a)
        \le\delta .
\tag{CadaNivel}
$$
Usamos el acoplamiento ordenado y $L_i=\eta_i^1-\eta_i^0$ como en §6.1. El mayorante se sigue de $\mathbb E L_1=\delta$. La probabilidad de que $D_0=f(\eta_0^1)-f(\eta_0^0)>0$ y $|\eta_0^0|+|\eta_1^0|\le M$ es $\ge c_K\delta$ con $M$ fijo grande. En efecto esto se sigue de (Int) y (Local) de [palm_unidades.md](palm_unidades.md), usando $\mathbf1_{\{D_0>0\}}\le L_0$.

Dado uno de esos estados, en la próxima unidad de tiempo usamos sólo una palabra en las filas $-1,0,1$. Primero imponemos $k$ marcas sucesivas en $1$ con $k$ grande fijo. El valor de $\eta_1^0$ queda a lo sumo $M-k$ y a lo menos $-M-k-1$. Sigue una marca en $0$ que añade $f(\eta_0^0)\le M+1$ en la fila $1$ baja y al menos una unidad más en la alta. Elegimos $k$ para que el nuevo valor bajo sea $\le a-1$. Cada marca suplementaria en $0$ añade uno a ambos valores, porque las dos coordenadas en $0$ ya son negativas. Imponemos justo las necesarias para dejar el valor bajo en $a-1$, y ninguna otra marca de esas tres filas. Sólo se escoge entre una cantidad finita de palabras según el estado inicial, cada una con probabilidad estrictamente positiva uniforme por independencia. La coordenada alta queda $\ge a$. La estacionariedad prueba (CadaNivel).

Para $q_1$ la separación es inmediata, pues $\mathbb E_r q_1=2\mathbb P_r(\eta_1>0)$. El generador de $\mathbf1_{\{\eta_1>0\}}$ es exactamente $q_1-2\mathbf1_{\{\eta_1>0\}}$, considerando las marcas en $0,1$. Para $Y$ la diferencia de medias está entre $c_K\delta$ y $C_K\delta$. En el reloj común hay orden de los incrementos. Una diferencia del bit exige al menos una marca que transmita una discrepancia, de frecuencia $\le\mathbb E D_0\le\delta$. En sentido contrario, basta la separación de (CadaNivel) en $a=1$ a tiempo cero, seguida por una única marca en $1$ y ninguna en $0$ durante la unidad de tiempo. El valor bajo de la corriente es uno y el alto al menos dos.

### 7.2. Predicción superior

Recordemos una consecuencia de (CorteTemporal) en [pasado_simetrico.md](pasado_simetrico.md) §1 y de su prueba en §6.2. Bajo la potencia $p$, en la ley a pendiente fija,
$$
  \|\mathbb E[\eta_i(u)\mid\mathcal C_0]-r\|_q
            \le C_q u^{-\zeta}\qquad(u\ge1).
$$
La misma cota vale para las pruebas acotadas en una cantidad fija de gradientes, con constante según la norma suprema y el número de coordenadas. En efecto se usan dos versiones con entradas independientes por la prueba citada y se acota la diferencia del ensayo por $2\|\chi\|_\infty$ veces la suma de diferencias absolutas de los gradientes en su soporte. La demostración de (CorteTemporal) estima precisamente la norma de la esperanza condicional de cada diferencia absoluta.

Para $Y$ leída en la fila $i$ en $[u,u+1]$ se procede de la misma manera. La diferencia de dos bits en los relojes comunes está acotada por el número de marcas que transmiten distinto incremento. Dado $\mathcal C_0$ se compensa en esa fila y se mayoriza por la integral, en ese intervalo, de las esperanzas condicionales de las diferencias absolutas de los gradientes. Esto prueba la misma cota, y sirve para cualquier ensayo acotado de la trayectoria de incrementos en ese intervalo.

Para pasar al operador $K$, se calcula la observación en la fila $m+1$ para $b_a$ o en la fila $m$ para $Y$, en tiempo cero o en $[0,1]$ respectivamente. Se condiciona en todos los relojes de las filas $\le0$, lo que da precisamente el predictor indicado por unilateralidad y (Cola). Para $q_1$ se usan los gradientes en $m+1,m+2$. Como en (DosPredicciones) de la misma referencia se arranca a tiempo $-u=-m/4$ y se sustituyen en $[-u,1]$ los relojes de las filas $\le0$ por unos independientes. El cambio puede afectar la observación sólo si hay una cadena de al menos $m-1$ avances en filas sucesivas en el intervalo de longitud $m/4+1$, de probabilidad exponencialmente pequeña para $m$ grande por el cono. En la versión modificada se condiciona en la historia hasta $-u$ y todos los relojes originales de las filas $\le0$. Los relojes futuros usados en ella son independientes de esos datos. Por tanto se aplica la estimación desde el perfil a duración $u$ y luego se proyecta en el condicionamiento de filas. Quedan probadas las cotas superiores de (BitSalida).

### 7.3. Pérdida del vacío hacia el interior

Usamos el récord bilateral de §§6.2–3 con $\delta=\lambda d$, $\rho$ y $\rho+\delta$ en los mismos relojes, $c=v'(\rho)$. Escribimos
$$
   n_0=\lfloor h R\rfloor,\quad
   \mathcal V=\{L_i(0)=0,\ 1\le i\le n_0\},\quad
   \mathbb P(\mathcal V)\ge\pi>0 .
$$
Para $0<\epsilon<1/4$ pequeño fijo y $u\in[\epsilon t,2\epsilon t]$ consideramos sitios enteros $x$ con
$$
         |x-cu-n_0/2|\le n_0/8 .
$$
Se cumple para todo $D$ fijo
$$
  \boxed{\displaystyle
     \mathbb E[\mathbf1_{\mathcal V} L_x(u)]
                 \le C_D\epsilon^D d .}
\tag{InteriorVacio}
$$
Las constantes son independientes de $\epsilon$ y el índice a partir del cual vale la cota puede depender de $\epsilon,D$. Pedir sólo que los orígenes finales salgan del vacío y usar sus colas no daría el factor $d$ en la estimación.

Primero, a duración $t^{1/2}\le s\le t$ y en cualquier sitio $y$, tenemos
$$
 \left\|\mathbb E[L_y(z+s)\mid\mathcal C_z]\right\|_2
                    \le C a_s\le C d(t/s)^{1/3}.
\tag{AnchoCondicionado}
$$
Aquí $\mathcal C_z$ contiene ambos perfiles y todos los relojes hasta $z$. Para cada gradiente por separado aplicamos §6.2 con observable $\eta_y$, en cuyo caso el ancho medio de los comparadores es exactamente $2d_j$. En esa prueba se empieza con $u_0=s$ y se termina en el último $u_J\ge\sqrt{s}$. Las duraciones usadas son $\gtrsim t^{1/4}$, por encima del umbral de (TubBi). Las perturbaciones nuevas son $O(s^{-1/12})$, dentro del margen, y el último error es $O(s^{-2})$ aumentando el orden de momentos. Se obtiene por lo tanto $C a_s$ en cada pendiente para el gradiente centrado, con constantes uniformes en el rango de $s$. Condicionar en los dos perfiles no cambia esas predicciones porque los relojes futuros son frescos. Para la diferencia de medias se usa $\delta=\lambda d\le\lambda a_s$. La cota final se sigue de (EscBi).

Sea $s_j=2^{-j}u$ hasta el último $J$ con $s_J\ge\sqrt t$ y sean $z_j=u-s_j$. En $z_j$ tomamos para $I_j$ los enteros a distancia a lo sumo $r_j$ de $x-cs_j$, donde
$$
       r_0=n_0/4,\qquad r_j=r_{j-1}-\alpha n_0\,2^{-j/4}
                    \quad(j\ge1)
$$
con $\alpha>0$ suficientemente pequeño para que $r_j\ge n_0/8$. Al inicio hay igualdad de gradientes en las aristas internas de $I_0$ sobre $\mathcal V$. Para cada $1\le j\le J$, sea $F_j$ el suceso de $\mathcal V$ y primer desacuerdo en esos intervalos en el paso de $I_{j-1}$ a $I_j$. Se tiene
$$
       \mathbb P(F_j)
         \le C_k \epsilon^{2k/3}2^{-5jk/12}
                           \quad(k\ge1).
$$
En efecto, si en ambas versiones los óptimos hacia los dos extremos de $I_j$ a duración $s_j$ tienen orígenes en $I_{j-1}$, se conserva el acuerdo en las aristas. Los orígenes extremos son monótonos y al restringir los máximos a $I_{j-1}$ se cambia de versión sumando una constante. El error de centro por usar $c$ para ambas versiones es $\le C\delta s_j\le C\epsilon R 2^{-j}$, absorbido por la mitad de $r_{j-1}-r_j$ tomando $\epsilon$ pequeño. Las tolerancias restantes cubren los redondeos. Como $R_{s_j}\le (s_j/t)^{2/3}R$, la cota sigue de (TubBi) en los cuatro destinos con la razón de tolerancias $\gtrsim\epsilon^{-2/3}2^{5j/12}$. No se condiciona este uso de (TubBi) en el acuerdo previo.

Cada $F_j$ pertenece a $\mathcal C_{z_j}$. Por (AnchoCondicionado) y Cauchy–Schwarz,
$$
  \mathbb E[\mathbf1_{F_j}L_x(u)]
     \le C_k d \,\epsilon^{k/3-1/3}2^{j(1/3-5k/24)} .
$$
Se suma tomando $k$ suficientemente grande. Si aún hay acuerdo en $I_J$, la diferencia en el gradiente final exige la salida de un origen de los destinos $x-1,x$ en la duración $s_J$. Por el mismo argumento la razón de tolerancias es ahora $\gtrsim R/R_{s_J}\gtrsim t^{1/3}$. Con los momentos locales el costo en primera norma es $O(t^{-2})$ elevando el orden, absorbido por $\epsilon^D d$ para $\epsilon$ fijo. Esto prueba (InteriorVacio).

### 7.4. Dos predictores que casi coinciden

Tomamos $u=3\epsilon t/2$, $x=\lfloor cu+n_0/2\rfloor$. Usamos una cualquiera de las observaciones de §7.1 en $x$ a tiempo $u$, y para $Y$ en el intervalo $[u,u+1]$. Escribimos $V^0,V^1$ para ambas versiones, $m_0,m_1$ para sus medias y $\mathcal G$ para una de las dos informaciones siguientes.

- La historia de ambos perfiles y relojes hasta cero.
- Todos los relojes de las filas $\le n_0$ en todos los tiempos.

En ambos casos $\mathcal V\in\mathcal G$. Para el segundo se usa el argumento de unilateralidad en [prediccion_fila.md](prediccion_fila.md) §2. Como los perfiles son enteros y ordenados, por (InteriorVacio),
$$
  0\le\mathbb E[\mathbf1_{\mathcal V}(V^1-V^0)]
                              \le C_D\epsilon^D d .
$$
En efecto para $\chi_a$ basta el desacuerdo en $x$ y para $q_1$ se agregan los términos de $x+1$. Para $Y$ se compensa la cantidad de discrepancias transmitidas en el intervalo, que domina la diferencia del bit. La amplitud transmitida en cada marca es a lo sumo el $L_x$ anterior. El indicador de $\mathcal V$ se conoce antes y (InteriorVacio) cubre todo el intervalo con el mismo $x$. Esta compensación se hace en la historia temporal ordinaria.

Pongamos $p_i=\mathbb E[V^i\mid\mathcal G]$. La separación de medias es $m_1-m_0\ge c_*d$ por §7.1. Tomando $\epsilon$ fijo pequeño, Markov da
$$
       \mathbb P(\mathcal V,\ 0\le p_1-p_0\le c_*d/2)\ge\pi/2.
$$
Luego para al menos una de las marginales
$$
         \mathbb P\{|p_i-m_i|\ge c_*d/4\}\ge\pi/4.
\tag{BitGrande}
$$
Para la primera información y las pruebas de gradientes el predictor centrado tiene la ley de $P_u$ aplicado a la prueba centrada. Para la segunda información es el de $K^m$ con $m=x-n_0-1$ en $b_a$ o el predictor de dos relojes para $q_1$, y $m=x-n_0$ para $Y$. En efecto se integran sólo filas estrictamente posteriores a $n_0$, independientes de $\mathcal G$, a partir de la entrada de cada pendiente en esa fila. El desplazamiento del ancla al tiempo $u$ conserva la ley ordinaria. Se tiene $m\asymp_\epsilon t$ pues $n_0=o(t)$ y $c$ está separado de cero. Como $d t^\zeta=(H^p/t)^{1/(2p)}\to\infty$, (BitGrande) contradice incluso el ajuste. Esto termina (BitSalida).

**Alcance.** En esta última prueba tampoco hace falta la monotonía de la observación local si se controla el módulo de su diferencia por una constante por la cantidad de desacuerdos y se tiene una separación de medias $\gtrsim\delta$. Se aplica Markov al módulo de la diferencia de predictores. Por ejemplo para el bit de $Y$ se puede preguntar por la igualdad $A(1)-A(0)=1$, pues el evento $A(1)-A(0)=0$ es simplemente ausencia de marcas, de probabilidad condicional constante $e^{-1}$ para toda salida de al menos una fila. El nuevo criterio aún requiere probar la cota de predicción a la potencia deseada.


## 8. Entropía con la entrada completa y una salida que cambia la masa

Usamos la corriente bilateral $A$ de la fila cero y el bloque $W=(\eta_1,\ldots,\eta_n)$ en el equilibrio ordinario al instante cero. La letra $\mu_n$ denota la ley de $W$. Esta sección extiende la información de [objetivo.md](objetivo.md) §44 en otra dirección. Se predice la **trayectoria completa de la entrada** y se cobra también la marca de salida en el sitio $n$, que sí cambia la suma de los gradientes del bloque.

Para $0\le i\le n$, escribimos $W_i'=(\Phi_i\eta)_{1:n}$. Para $i\ge1$ es función de $W$ que denotamos también $\Phi_i W$. Sea $\kappa_n(w,\cdot)$ la ley de $A$ dado $W=w$. Para $1\le i\le n$ ponemos
$$
    b_{i,n}^{A}=\mathbb E\operatorname{KL}
       \big(\kappa_n(W,\cdot)\Vert\kappa_n(W_i',\cdot)\big).
$$
Los valores en $W_i'$ se evalúan en el núcleo ordinario. Se cumple
$$
 \boxed{\displaystyle
    \sum_{i=1}^n b_{i,n}^{A}
       =\mathbb E\log\frac{\mu_n(W)}{\mu_n(W_0')}
       \le C_K.}
\tag{EntradaCompleta}
$$
La identidad incluye $n=1$. La prueba no necesita ninguna potencia mejorada. Además de la unilateralidad y la regla de marcas se usan la entropía finita de un sitio y (PalabraTerminal) de [borde_condicional.md](borde_condicional.md) §5 para una marca. Como en §44 de [objetivo.md](objetivo.md) las constantes son locales. La prueba vale también en mezclas sobre el compacto con la construcción por reloj independiente dado el valor de la pendiente.

### 8.1. La evolución condicionada

Escribimos $W(s)$ para el bloque en tiempo $s$, y $\nu_s=\mathcal L(W(s)\mid A)$ como medida aleatoria sobre $\mathbb Z^n$. Dada la entrada bilateral, el bloque evoluciona por los relojes de $1,\ldots,n$, independientes de la entrada, más las traslaciones de la primera coordenada por las llegadas de $A$. En detalle, por [prediccion_fila.md](prediccion_fila.md) §2, la trayectoria de entrada usa sólo los relojes de las filas hasta cero y la pendiente. Los gradientes del bloque en $s$ usan estos datos y los relojes de $1,\ldots,n$ hasta $s$ por (Cola). Los relojes posteriores de estas $n$ filas son por tanto independientes de $(A,W(s))$. Cada salto de la fila cero aumenta la primera coordenada del bloque exactamente en la amplitud conocida.

En un intervalo determinista $[0,T]$ se puede elegir una versión empezando en $\nu_0$ y resolviendo entre llegadas la ecuación sobre $\ell^1(\mathbb Z^n)$
$$
      \frac{d}{ds}\nu_s
         =\sum_{i=1}^n\big((\Phi_i)_*\nu_s-\nu_s\big).
$$
El operador es acotado a $n$ fijo y la solución se obtiene promediando la secuencia de marcas independientes. En cada época de entrada se traslada la distribución por la biyección correspondiente de $\mathbb Z^n$. El argumento anterior identifica esta versión en cada tiempo determinista, suficiente también para la integración en $s$. Por estacionariedad y reanclaje de la **entrada completa**, la ley de $\nu_s$ no depende de $s$. No se está afirmando que un bloque con la entrada fija sea estacionario.

### 8.2. Un logaritmo regularizado

Para $0<e<1$ y una probabilidad $p$ en $\mathbb Z^n$ usamos
$$
       \mathfrak h_e(p)=-\sum_w\int_0^{p(w)}\log(e+x)\,dx.
$$
Es acotada a $e$ fijo e invariante por las traslaciones del bloque, así que las épocas de entrada no cambian su valor. Entre ellas la regla de la cadena es válida por la acotación de la derivada y el resto $\le(2e)^{-1}\|p-p'\|_1^2$ al pasar de una probabilidad a otra. Integramos la derivada y tomamos esperanza. La variación media se anula por estacionariedad. Usando la ecuación de §8.1 y que la ley conjunta de $\nu_s,W(s)$ tampoco depende de $s$, se obtiene
$$
          \sum_{i=1}^n
            \mathbb E\log\frac{e+\nu_0(W_i')}{e+\nu_0(W)}=0 .
$$
Al disminuir $e$ a cero crecen por separado las partes positivas y negativas de cada integrando. Las positivas están acotadas por $\log2-\log \nu_0(W)$, de esperanza a lo sumo $\log2+\operatorname{Ent}(W)$, pues condicionar en $A$ no aumenta la entropía media. Esto último se obtiene directamente por concavidad de $-x\log x$ y suma sobre los átomos. Por convergencia monótona las negativas son entonces integrables en el límite y
$$
   \nu_0(W_i')>0\ \text{casi seguramente},\qquad
          \sum_{i=1}^n\mathbb E\log\frac{\nu_0(W_i')}{\nu_0(W)}=0 .
\tag{BalanceEntrada}
$$
Por Bayes, $\kappa_n(w,dA)$ tiene densidad $\nu_0(w)/\mu_n(w)$ respecto de la ley de $A$ para todo $w$ de masa positiva. Como para $i\ge1$ el cambio es función de $W$, resulta
$$
      b_{i,n}^{A}
       =\mathbb E\log\frac{\mu_n(W_i')}{\mu_n(W)}
                   -\mathbb E\log\frac{\nu_0(W_i')}{\nu_0(W)}.
$$
Ambos términos son finitos, el primero por (LogPalabra) de §44.2 y el segundo por el argumento precedente. Los primeros suman, para $i=1,\ldots,n$, el opuesto del término de $i=0$ por estacionariedad del bloque ordinario. Los segundos suman cero. Esto prueba (EntradaCompleta). En particular la prueba no requiere desde el comienzo la continuidad absoluta de la ley condicional posterior a una marca en el bloque dado $A$.

### 8.3. Sumar las diferencias de dos predicciones

Para cualquier $\chi:\mathbb Z\to[-1,1]$, escribimos
$$
      \beta_{i,n}^{\chi}(w)
        =\frac{\mathbb E[\chi(\eta_i)\mathbf1_{\{W_i'=w\}}]}
                    {\mu_n(w)}\qquad(1\le i\le n),
$$
con cero para el cociente indeterminado. Es la densidad inversa de una marca ponderada por la prueba **previa**. Tiene norma de todo orden acotada uniformemente por (PalabraTerminal). Para $\chi=\mathbf1_{[0,\infty)}$ vale
$$
       \beta_{i,n}^{\chi}(W)
            =\mathbf1_{\{\eta_i=-1\}}\,r_{i,[1,n]}(W),\qquad
       r_{i,[1,n]}(w)=\mathbb P(W_i'=w)/\mu_n(w).
$$
En efecto la altura relativa posterior es $-1$ exactamente cuando el gradiente previo era no negativo.

Para cada $n$, simultáneamente para todas las pruebas,
$$
 \boxed{\displaystyle
   \sum_{i=1}^n
      \sup_{|\chi|\le1}
       \left\|\mathbb E[\chi(\eta_i)-\beta_{i,n}^{\chi}(W)
                          \mid A]\right\|_1^2\le 2C_K.}
\tag{CambiarEnsayo}
$$
El supremo se toma sobre las funciones de una coordenada, y vale también si se permite una función cualquiera de $W$ y se cambia el numerador en $\beta$ de la misma manera. En efecto, contra $F(A)$ de módulo a lo sumo uno la integral de la diferencia es
$$
         \mathbb E\left[\chi(\eta_i)
                  (\kappa_n(W,F)-\kappa_n(W_i',F))\right].
$$
Se mayoriza el módulo por $\sqrt{2b_{i,n}^A}$ según la reducción a Bernoulli en (PredecirExterior). Tomamos el supremo sobre $F$ y usamos (EntradaCompleta). En particular, la estima compara la predicción de un bit en tiempo ordinario con la de la tasa ponderada inversa en el mismo tiempo. Las dos predicciones tienen la misma media sin condicionar.

### 8.4. El perfil completo y los relojes antiguos

Sea $\mathcal F_j$ la información de **todos** los relojes en las filas $\le j$, tanto pasados como futuros. En este apartado se fija una pendiente. Usamos $H_j$ para el dato de esos relojes, como elemento de un espacio medible estándar. Para $k\ge1$ sea $\Pi_k(\eta,\cdot)$ la ley de $H_{-k}$ dado todo el perfil $\eta$ en tiempo cero. Entonces
$$
 \boxed{\displaystyle
     c_k:=\mathbb E\operatorname{KL}
         \big(\Pi_k(\eta,\cdot)\Vert\Pi_k(\Phi_0\eta,\cdot)\big),
       \qquad \sum_{k\ge1}c_k\le C_K,\qquad
       c_{k+1}\le c_k\le C_K/k .}
\tag{RelojesEntrada}
$$
A diferencia de un exterior de gradientes, las observaciones incluyen la historia que produjo el perfil. Los incrementos de los relojes posteriores a cero son independientes del perfil y no aportan costo. En particular $kc_k\to0$ en cada pendiente fija, sin afirmar uniformidad del pequeño orden en el compacto.

En efecto en (EntradaCompleta) la ley condicional de $A$ puede sustituirse por la de $H_0$ con el mismo costo. La corriente es función de $H_0$ y dado $A$ el bloque se genera con relojes nuevos independientes de $H_0$. Se extiende por tanto la ley de $A$ mediante un mismo núcleo condicional que conserva $A$, lo que preserva la entropía relativa. Tomamos $n\to\infty$ a $i$ fijo. La predicción de cada evento de $H_0$ converge casi seguramente a su predicción dado el semieje $\eta_{[1,\infty)}$, por martingalas. La convergencia también vale con la palabra de argumento $\Phi_i\eta$, por (PalabraTerminal). Basta hacerlo simultáneamente para una sucesión creciente de particiones finitas que genera la información de $H_0$. Por semicontinuidad inferior de la entropía relativa en cada partición, Fatou y aumento de las particiones, el costo $b_{i,\infty}^{H}$ de predecir $H_0$ desde ese semieje es a lo sumo $\liminf_{n\to\infty}b_{i,n}^A$. Se usa la caracterización por particiones de §44.3. Otra aplicación de Fatou da $\sum_{i\ge1} b_{i,\infty}^{H}\le C_K$.

Los gradientes de las filas $\le0$ son función de $H_0$. Desintegramos en esos gradientes la comparación de las dos leyes del párrafo anterior. Se obtiene
$$
                 b_{i,\infty}^{H}=b(i-1,\infty)+c_i .
$$
En efecto el primer costo es el de predecir el semieje opuesto como en §44.4. Condicionando además en ese semieje comparamos las dos leyes de los relojes de las filas $\le0$ dados los perfiles completos $\eta,\Phi_i\eta$. El segundo argumento coincide con el primero en todas las filas $\le0$. El costo medio es por traslación $c_i$. Para la desintegración se usa la ley del primer dato al promediar los costos en la fibra, como se ve factorizando la densidad del primer núcleo respecto del segundo en la densidad de la marginal y la densidad condicional. El costo finito garantiza continuidad absoluta, y (PalabraTerminal) permite las mismas versiones en los dos perfiles completos. Finalmente $c_k$ es no creciente porque sólo se olvida la información de una fila entre $k$ y $k+1$. Esto prueba (RelojesEntrada).

### 8.5. Sustitución puntual a costo de orden $k^{-1/2}$

Sea $T_0^*g$ la densidad de la imagen de $g\,d\mu$ por $\Phi_0$ respecto de la ley ordinaria $\mu$ del perfil completo, para $g$ acotada y medible en **todos** los gradientes. Entonces
$$
 \boxed{\displaystyle
   \sup_{|g|\le1}
      \left\|\mathbb E[g-T_0^*g\mid\mathcal F_{-k}]\right\|_1^2
                         \le2c_k\le C_K/k.}
\tag{CambioInverso}
$$
Como en §8.3, contra $|F(H_{-k})|\le1$ la integral correspondiente se escribe
$$
      \mathbb E\left[g(\eta)
          \left(\Pi_k(\eta,F)-\Pi_k(\Phi_0\eta,F)\right)\right].
$$
La reducción a Bernoulli en (PredecirExterior) y Cauchy–Schwarz dan la cota. No se exige que $g$ sea local. El supremo del miembro izquierdo, antes de elevar al cuadrado, es también el supremo sobre tales $F$ de la primera norma de la diferencia entre las dos predicciones.

La misma cuenta permite incluso el supremo sobre $\|g\|_2\le1$ en (CambioInverso), pues la diferencia de predicciones de $F$ tiene segunda norma a lo sumo $\sqrt{2c_k}$. En ese caso $T_0^*g$ se entiende como densidad integrable de una medida de signo variable.

### 8.6. Un criterio para la única marca inversa con gradiente final $-1$

Sea $r_0=d(\Phi_0)_*\mu/d\mu$, la tasa inversa de [objetivo.md](objetivo.md) §43, y pongamos
$$
       Z=\mathbf1_{\{\eta_0=-1\}}r_0,\qquad
       z=\mathbb E Z=\mathbb P(\eta_0\ge0).
$$
Se tiene $Z=T_0^*\chi_0$. Como la proyección de $\chi_0$ en $\mathcal F_{-k}$ es $K^{k-1}b_0$ evaluada en la corriente de la fila $-k$,
$$
  \left\|
    \mathbb E[Z\mid\mathcal F_{-k}]
     -(K^{k-1}b_0)(A_{-k})\right\|_1
                        \le \sqrt{2c_k}.
\tag{UmbralInverso}
$$
Aquí $A_{-k}$ es esa trayectoria anclada en cero y $b_0$ es el funcional de §7 para el umbral cero. Al volver a proyectar en $A_{-k}$ se conserva la cota. La tasa inversa y el bit tienen la misma media, pero en general no se identifican ni se están evaluando en una ley posterior a una marca.

Así, por (BitSalida), para $2<p\le3$ y $\zeta=(p-1)/(2p)$ la potencia $p$ es equivalente a
$$
      \left\|\mathbb E[Z-z\mid\mathcal F_{-k}]\right\|_1
                             \le C_K k^{-\zeta}\qquad(k\ge1).
\tag{MarcaMenosUno}
$$
También basta el ajuste del predictor centrado multiplicado por $k^\zeta$. En ambas versiones se puede condicionar sólo en $A_{-k}$. En efecto, el error reescalado de (UmbralInverso) tiende a cero en primera norma uniformemente, ya que $\zeta<1/2$.

Se puede usar igualmente un predictor de una función **local** de los gradientes cuyo soporte crece sublinealmente. Basta reemplazar $r_0$ en $Z$ por
$$
 r_{0,[-l,1+l]}=\mathbb E[r_0\mid\eta_{[-l,1+l]}],
                      \qquad l=\lceil k^{2\zeta}\rceil.
$$
El costo en primera norma es $O(k^{-\zeta})$ por (TasaLocal) y $b(l,l)\le C/(1+l)$ en §44. Se preserva la media y por Markov también el criterio de ajuste. Para este último paso no se requiere sumabilidad de $b(l,l)$.

**Qué queda abierto.** Por (CambioInverso) con $g=1$ la tasa inversa total satisface
$\|\mathbb E[r_0-1\mid\mathcal F_{-k}]\|_1\le C_K k^{-1/2}$. En (MarcaMenosUno) la incógnita es la predicción de la parte de la tasa en que el gradiente posterior vale $-1$. El resto se apoya en los valores $\le-2$ y podría cancelar la fluctuación de esa parte. Las estimaciones de entropía dadas aquí no separan esas dos contribuciones.


## 9. Información de un bloque sin pérdida logarítmica

En este apartado fijamos la pendiente $r$ y usamos entropía de variables discretas e información mutua en nats. La información mutua de un dato cualquiera $U$ con la palabra discreta $Y$ de entropía finita se escribe $I(U;Y)=\operatorname{Ent}(Y)-\operatorname{Ent}(Y\mid U)$. La entropía condicional incluye la media en el dato revelado.

### 9.1. Las dos elecciones de escala

Admitimos las siguientes dos situaciones.

- Con potencia $2<p\le3$ de presión, $u\ge1$, usamos
$B_u=u^{1/p}$, $R_u=u^{(p+1)/(2p)}$, $a_u=B_u/R_u=u^{-\zeta}$ y $r$ en el compacto ampliable.
- En el fallo de la potencia $p$, para el récord de §6, usamos (EscBi) con $t^{1/2}\le u\le C_*t$ y $|r-\rho|\le C_*d$ para $C_*$ fijo.

En ambos casos $u^{1/3}\le B_u\le\sqrt u$, $R_u=\sqrt{uB_u}$, $a_u=R_u/u\le u^{-1/4}$. Para cualquier intervalo $I$ de a lo sumo $\lfloor R_u\rfloor$ gradientes a tiempo cero se cumple
$$
 \boxed{\displaystyle
       I(\eta(-u);\eta_I(0))\le C B_u.}
\tag{InfoBloque}
$$
El dato de entrada es el perfil **completo** en tiempo $-u$. Si $\min I\ge 3u$ también se cumple
$$
              I(H_0;\eta_I(0))\le C B_u,
\tag{InfoFilas}
$$
donde $H_0$ comprende todos los relojes de las filas hasta cero, como en §8. Los controles son locales en la pendiente. En la segunda situación se exige un índice suficientemente grande de la selección.

### 9.2. Codificar con comparadores conocidos

Trabajamos primero con $u$ grande. Para $k=1,2,4,\ldots,k_*$ hasta la última potencia de dos $\le u^{1/10}$ iniciamos en $-u$ parejas independientes de los datos del equilibrio y de los relojes de evolución, cada una ordenada con pendientes
$$
                   r-D k a_u,\qquad r+D k a_u
$$
para $D$ grande fijo. Usamos los mismos relojes de evolución en $[-u,0]$. Las pendientes caben en el margen interior por $k a_u\le u^{-3/20}$, también en la situación de récord pues $u\ge\sqrt t$ y el margen de (TubBi) es $\gtrsim H^{-1/10^8}$. Para (InfoBloque) damos como información auxiliar $Z_*$ los datos iniciales de los comparadores y los relojes de evolución, independientes de $\eta(-u)$. Para (InfoFilas) damos los mismos datos iniciales y sólo los relojes en las filas positivas de la evolución, sustituyendo en las restantes por relojes auxiliares independientes. Damos también esos relojes auxiliares. El conjunto $Z_*$ así obtenido es independiente de $H_0$. En esta segunda versión los comparadores usan los relojes con la sustitución y el perfil verdadero evoluciona sin ella.

Sea $L_{i,k}$ el ancho entre los gradientes de los comparadores en el sitio $i$ a tiempo cero. Las dos palabras de comparación se conocen dado $Z_*$. Para cada $k$,
$$
 \mathbb P\{\eta_I(0)\text{ no queda entre ambas palabras}\}
       \le C_q k^{-q},\qquad
        \left\|\sum_{i\in I} L_{i,k}\right\|_2
                       \le C(1+k)B_u.
\tag{AnchoInfo}
$$
En el primer control se admite cualquier $q<\infty$. Damos la verificación para dejar claras las dependencias. Antes de sustituir relojes se usa la comparación de [G] (DisM) y de [poisson_fila.md](poisson_fila.md) §3. En los tres perfiles, en los dos extremos del intervalo de alturas correspondiente a $I$, exigimos que todos los orígenes disten a lo sumo $k R_u$ de los centros de sus características. Se aplican [G] (OriM) en el régimen de potencia o [I] (TubBi) en el récord. La curvatura inferior desplaza los centros de las pendientes nuevas en sentidos opuestos al menos $\kappa D k R_u$, por lo que con $D$ grande se obtiene el cruce incluso usando extremos opuestos. El orden de los orígenes y el intercambio de tramos dan la comparación simultánea. En (InfoFilas) la sustitución no afecta esos gradientes salvo una cadena de al menos $\min I-1$ avances en duración $u$, de costo exponencial por el cono de Poisson. Para el segundo control basta [F] (EspP) o (EspBi) en las dos marginales y la diferencia de medias $2 D k a_u |I|$. Los comparadores tras la sustitución tienen la misma ley entre ellos que antes.

Sea $J$ el primer $k$ que da el encaje, con $J=\infty$ si ninguno sirve. Para $U=\eta(-u)$ o $U=H_0$, según la versión, y $Y=\eta_I(0)$, se tiene
$$
 I(U;Y)\le I(U;Y,Z_*)=I(U;Y\mid Z_*)
       \le\operatorname{Ent}(Y\mid Z_*)
       \le\operatorname{Ent}(J)+\operatorname{Ent}(Y\mid J,Z_*).
$$
En la igualdad se usó independencia de $U,Z_*$. Para $J$ se paga a lo sumo $O(\log(2+u))=O(B_u)$ contando sus valores posibles. Condicionalmente en $J=k$ finito y en $Z_*$ la entropía de la palabra está acotada por el logaritmo del número de opciones, a lo sumo $\sum_{i\in I}\log(1+L_{i,k})\le\sum_{i\in I}L_{i,k}$. La contribución media de estos casos es por (AnchoInfo) a lo sumo
$$
        C B_u\sum_{k\le k_*,\ k\text{ diádico}}
                      (1+k)\mathbb P(J=k)^{1/2}\le C' B_u.
$$
Para $k>1$ se pagó el fallo en $k/2$ con $q$ grande. No se estima el ancho en una ley condicionada al fallo.

En el caso $J=\infty$ comparamos con la distribución producto de masas proporcionales a $e^{-|x|}$ en cada sitio. Por no negatividad de la entropía relativa, el aporte a la entropía condicional es a lo sumo
$$
      C\sum_{i\in I}\mathbb E[(1+|\eta_i|)\mathbf1_{\{J=\infty\}}]
                   \le C' R_u\mathbb P(J=\infty)^{1/2}=O(1)
$$
por los momentos locales y el último fallo. Esto prueba los dos enunciados, usando entropías de un sitio a $u$ acotado.

### 9.3. El costo de extender una palabra

Bajo la potencia $p$ en §9.1, para $1\le k\le n/2$ se tiene
$$
 \boxed{\begin{aligned}
       I(H_0;\eta_{1:n}) &\le C n^{1-\zeta},\\
       I(\eta_{\le0};\eta_{n-k+1:n}\mid\eta_{1:n-k})
                              &\le C k n^{-\zeta},\\
       I(\eta_{\ge n+1};\eta_{1:k}\mid\eta_{k+1:n})
                              &\le C k n^{-\zeta}.
 \end{aligned}}
\tag{SufijoSinLog}
$$
Se retira así el logaritmo de (InformacionSufijo) de [borde_condicional.md](borde_condicional.md) §11.1. Para el primer control se separa la palabra por intervalos $[j,2j)$ con $j$ diádico, truncando el último. Para $j$ grande subdividimos en bloques de a lo sumo $\lfloor R_{j/4}\rfloor$ sitios. No se suman directamente informaciones mutuas. Usamos como $Z_*$ común la colección de todos los datos auxiliares de (InfoFilas) para los distintos bloques, que en conjunto siguen independientes de $H_0$ al usar sólo los relojes verdaderos positivos y el azar auxiliar. Como en §9.2 se acota la información por la entropía dada esa colección. Por subaditividad condicional y la cota de la entropía de cada bloque dada su parte de la colección, el intervalo diádico cuesta
$$
             C(1+j/R_{j/4})B_{j/4}\le C'j^{1-\zeta}.
$$
Sumando y absorbiendo los primeros sitios resulta el primer control.

Para las dos cotas siguientes, $H_0$ determina los gradientes hasta cero y los incrementos sucesivos al aumentar la palabra en $I(\eta_{\le0};\eta_{1:n})$ son
$$
             h_j-h_\infty,\qquad
 h_j=\operatorname{Ent}(\eta_{1:j})-\operatorname{Ent}(\eta_{1:j-1}),
 \quad h_\infty=\lim_{j\to\infty} h_j .
$$
En efecto $h_j=\operatorname{Ent}(\eta_0\mid\eta_{1-j:-1})$ y el límite es la entropía dada la unión creciente, por convergencia de martingalas y truncación con la entropía de un sitio. La sucesión es no creciente. En el otro sentido los $h_j$ son idénticos por la misma diferencia de entropías de palabras trasladadas. Para los últimos $k$ incrementos se usa entonces la cota para su suma total hasta $n$ y $k\le n/2$. Esto no usa reversibilidad. Para estos dos enunciados sirve también una mezcla finita en el compacto, con el adicional de la entropía de la etiqueta en la cota de información de toda la palabra antes de tomar los incrementos.

En las escalas de récord, para $n$ comparable con $t$ y desde un índice suficiente, las mismas pruebas dan las tres cotas con $R$ en vez de $n^{1-\zeta}$ y $d$ en vez de $n^{-\zeta}$. En efecto para los intervalos con $j<4\sqrt t$ basta el costo $O(\sqrt t)$ y para los siguientes cada uno cuesta $O(R_{j/4})$, sumable con costo $O(R)$ por (EscBi).



## 10. La marca inversa al predecir desde un perfil anterior

Mantenemos el equilibrio ordinario a una pendiente fija. Sea $\mathcal P_u(\eta,\cdot)$ la ley de $\eta(-u)$ dado el perfil entero $\eta=\eta(0)$. Para $u>0$ ponemos
$$
         c(u)=\mathbb E\operatorname{KL}
           \big(\mathcal P_u(\eta,\cdot)
                   \Vert\mathcal P_u(\Phi_0\eta,\cdot)\big).
$$
Es una función no creciente de $u$ por la propiedad de Markov al ir hacia el pasado, contracción de la entropía relativa y (PalabraTerminal) para las versiones de los núcleos. En detalle, dado el perfil a $-u$ el tramo anterior es condicionalmente independiente del perfil a cero. Para $u'>u$ se añade por lo tanto un mismo núcleo para obtener la predicción de $\eta(-u')$. El mismo argumento permite reemplazar la observación $\eta(-u)$ por toda su historia anterior incluyendo los relojes hasta $-u$ y ese perfil. No cambia el costo porque en la observación ampliada se conserva el perfil del corte. Se pueden elegir versiones medibles en $u$ condicionando la trayectoria completa en el perfil a cero.

**Resultado.** Para $u$ en cualquiera de los dos regímenes de §9.1,
$$
 \boxed{\displaystyle
      \int_u^\infty c(s)\,ds
       \le\liminf_{n\to\infty}
            \frac1n I(\eta(-u);\eta_{1:n}(0))
       \le C a_u .}
\tag{EntropiaPasado}
$$
En particular, con potencia $p$ para $u\ge2$,
$$
       c(u)\le C u^{-1-\zeta},\qquad
       \sup_{\|g\|_2\le1}
            \|P_u(g-T_0^*g)\|_1
                       \le C u^{-(1+\zeta)/2}.
\tag{DerivaPasado}
$$
En la escala de fallo de $p\le3$, para $u$ comparable con $t$, el último mayorante se mejora a $C\sqrt{d/t}=o(d^2)$. Las constantes son locales y pueden depender del intervalo fijo de razones $u/t$. No se toma una suma de las estimaciones de predictor ordinario de §7.

### 10.1. Costo de la entrada aleatoria

Partimos del perfil completo $X=\eta(0)$ y escribimos $W=W(s)=\eta_{1:n}(s)$ y $W_i'=W_i'(s)$ para el bloque a tiempo $s$ y su actualización en $i=0,\ldots,n$. La distribución condicional del bloque dado $X$ es $p_s$, y $p_{s,i}$ la de $W_i'$ dado el mismo dato. Por compensación
$$
                \dot p_s=\sum_{i=0}^n(p_{s,i}-p_s).
$$
La ecuación se entiende en forma integrada en $\ell^1$ y por tanto casi en todo tiempo para la derivada. Se comprueba en las coordenadas indicadoras dada la entrada inicial. Al sumar los valores absolutos de las derivadas la cota es $2(n+1)$, suficiente para integrar y elegir las versiones simultáneamente. Esta vez $W_0'$ no es función del bloque ni se conoce la trayectoria que llega por la izquierda.

Aplicamos $\mathfrak h_e$ de §8.2 y la regla de la cadena entre $u$ y $T>u$. Al pasar $e$ a cero se obtiene
$$
 \begin{aligned}
   \operatorname{Ent}(W(T)\mid X)-\operatorname{Ent}(W(u)\mid X)
     &=-\int_u^T\sum_{i=0}^n
          \mathbb E\log\frac{p_s(W_i')}{p_s(W)}\,ds .
 \end{aligned}
\tag{DerivarEntropia}
$$
En efecto $\mathfrak h_e$ crece hasta la entropía más uno, con cota inferior constante para $e\le1$, y en ambos extremos hay entropía condicional media finita. En el integrando funcionan las mismas cotas para las partes positivas de los logaritmos que en §8.2 por $\operatorname{Ent}(W(s))\le n\operatorname{Ent}(\eta_0)$, suficiente a $n,T$ fijos. La convergencia monótona da integrabilidad de las partes negativas en el producto de tiempo y probabilidad.

Para la marca en $0$ necesitamos una cota superior independiente de $n$. Se tiene en casi todo $s$
$$
              \mathbb E\log\frac{p_s(W_0')}{p_s(W)}
                       \le\operatorname{Ent}(f(\eta_0)).
\tag{EntradaAleatoria}
$$
En efecto la expresión es a lo sumo $\operatorname{Ent}(W\mid X)-\operatorname{Ent}(W_0'\mid X)$ por no negatividad de la entropía relativa de $p_{s,0}$ respecto de $p_s$, promediada en $X$. Esta diferencia es a lo sumo $\operatorname{Ent}(W\mid X,W_0')$, acotada por la entropía incondicional de la amplitud que permite reconstruir $W$.

### 10.2. La pérdida de información por sitio

Para $i\ge1$ denotemos por $d_{i,n}(s)$ el costo de predecir $X$ desde $W$ y desde $W_i'$ en el sentido de §8, es decir la entropía relativa entre las dos predicciones, promediada en el bloque original. Ahora $W_i'$ sí es función de $W$. Como en (BalanceEntrada),
$$
 d_{i,n}(s)=
        \mathbb E\log\frac{\mu_n(W_i')}{\mu_n(W)}
            -\mathbb E\log\frac{p_s(W_i')}{p_s(W)}.
$$
Por (DerivarEntropia), (EntradaAleatoria) y la suma de los logaritmos en la ley ordinaria de (EntradaCompleta), queda
$$
 \begin{aligned}
   \int_u^T\sum_{i=1}^n d_{i,n}(s)\,ds
   &\le I(X;W(u))-I(X;W(T))+C_K(T-u)\\
   &\le I(X;W(u))+C_K(T-u) .
 \end{aligned}
\tag{PerdidaSitios}
$$

Para cada $s>0$, por traslación espacial y temporal, el costo de $i<n$ se calcula prediciendo $\eta(-s)$ desde los sitios $1-i,\ldots,n-i$ a tiempo cero y la misma palabra tras una marca en cero. Así
$$
  \liminf_{\min(i,n-i)\to\infty} d_{i,n}(s)\ \ge\ c(s).
$$
Para verificarlo se toma una sucesión que realiza el límite inferior y se prueba primero en particiones finitas crecientes del dato anterior. Las predicciones de cada átomo dado el bloque convergen en segunda norma a las predicciones dado el perfil completo, pues el bloque contiene intervalos centrales crecientes y el error de proyección decrece por inclusión. La convergencia en probabilidad vale también al evaluar en $\Phi_0\eta$ por (PalabraTerminal). Se puede extraer una subsucesión con convergencia casi segura para los átomos de todas las particiones. Por semicontinuidad inferior y Fatou se obtiene la desigualdad para cada partición y se pasa al límite como en §8.4.

Como los términos son no negativos, la media en $1\le i\le n$ también tiene límite inferior al menos $c(s)$. Dividimos (PerdidaSitios) por $n$, aplicamos Fatou y dejamos crecer $T$ después del límite en $n$. Resulta la primera desigualdad de (EntropiaPasado). Para la segunda usamos (InfoBloque) sobre $\lceil n/\lfloor R_u\rfloor\rceil$ bloques, con los datos auxiliares conjuntos de §9.2 independientes de la entrada completa. Como en §9.3 se aplica subaditividad tras dar esos datos. Se divide por $n$ y queda $C B_u/R_u$.

### 10.3. Consecuencias para la transición temporal

La monotonía de $c$ permite usar (EntropiaPasado) en $u/2$ y da $c(u)\le C a_{u/2}/u$. Condicionar $g(\eta(0))$ en $\eta(-u)$ da la transición $P_u g$ allí evaluada. La prueba de (CambioInverso) con $\Pi_k$ reemplazado por $\mathcal P_u$ acota entonces el supremo de (DerivaPasado) por $\sqrt{2c(u)}$. En el récord, si $u\asymp t$, tenemos $a_{u/2}\asymp d$ y
$$
       \frac{\sqrt{d/t}}{d^2}
           =\left(\frac{t}{H^3}\right)^{1/4}\longrightarrow0 .
$$
Este último paso usa $t=o(H^p)$ y $p\le3$.

En particular se puede reemplazar $\chi_0$ por $Z$ de §8.6 también en el criterio de (BitSalida) con $P_u$ en primera norma o en ajuste. El error en el fallo es pequeño incluso comparado con el **cuadrado** de la separación de medias. La misma precisión vale para $g-T_0^*g$ con $g$ de segunda norma acotada, admitiendo dependencia de la pendiente y de los parámetros de la selección. Se trata de un costo de cambio de observación. Por sí mismo no estima la parte de la señal común a ambas observaciones. No hemos transferido la tasa de (DerivaPasado) a (CambioInverso) condicionando en los relojes de filas.


## 11. Ahorro de potencia al revelar los orígenes elegidos

Se pueden mejorar simultáneamente los dos controles de §9.1 y por lo tanto (EntropiaPasado). En ambas situaciones y con los mismos datos de esos enunciados,
$$
 \boxed{\begin{aligned}
       I(\eta(-u);\eta_I(0))
          &\le C B_u\sqrt{a_u}\,(\log(2+u))^{13/4},\\
       I(H_0;\eta_I(0))
          &\le C B_u\sqrt{a_u}\,(\log(2+u))^{13/4}
                                      &&(\min I\ge 3u).
 \end{aligned}}
\tag{InfoOrigenes}
$$
Para $H_0$ se usa la definición espacial de §8.4. Los nuevos exponentes de información por sitio y de predicción se indican en §11.4. El insumo es [descendientes.md](descendientes.md) §7, en particular el argumento de BK para un máximo con un mismo suplemento terminal en la primera mitad. Primero verificamos su extensión a las escalas bilaterales de §9.1.

### 11.1. Desviaciones en la mitad inicial del recorrido

Para $u$ grande escribimos $B=B_u$, $R=R_u$, $a=a_u$, $W=1/\sqrt a$ y $D=A_*\sqrt{\log u}$ con $A_*$ fijo suficientemente grande. Sea $K_L(u)$ el número de orígenes distintos a tiempo cero de los $L\le 1+R$ destinos consecutivos $1,\ldots,L$ a tiempo $u$. Se sigue [objetivo.md](objetivo.md) §§20–22, escogiendo en cada actualización la fila izquierda en caso de empate. La regla da el menor antepasado entre los óptimos, con selección compatible al componer las losas. Se tiene
$$
      \mathbb E K_L(u)\le C (B/W)(\log u)^{9/4} .
\tag{CuantilBilateral}
$$
En la situación de potencia es (CuantilBK). En la segunda situación debemos controlar las posiciones durante la primera mitad por
$$
      |i+c(u-v)|\le 3DR,\qquad 0\le v\le u/2,
      \qquad c=v'(r),
\tag{TuboBilateral}
$$
salvo probabilidad $O(u^{-4})$. Por orden de antepasados bastan los dos destinos extremos, y por monotonía temporal de cada trayectoria basta una malla de paso a lo sumo uno, con $O(u)$ puntos, dejando un margen de una unidad.

En un tiempo de esa malla la duración restante $s=u-v$ es al menos $u/2$. El perfil en ese corte tiene ley ordinaria y el futuro es independiente. El puente con desplazamiento $m=\lfloor cs\rfloor$ da un candidato de premio inclinado al menos $s v(r)-\epsilon D^2 B$ salvo error $C e^{-c_1D^2}$, para cada $\epsilon>0$ fijo. Para evitar ambigüedad, en esta expresión $v(r)$ es la velocidad de altura. Se usa (PuenteExp) de [descendientes.md](descendientes.md) §5.1, con la falta de acceso tratada por separado por el cono. En efecto su escala
$$
       \widetilde B_x=B_x+H^{3/4000}x^{1/4}
$$
es $\le2 B_x$ para todo $x\ge u/2$ porque $u\ge\sqrt t\gtrsim H$ y $B_x\ge x^{1/3}$. Su demostración usa la primera norma de (PuBi) desde $H^{1/1000}$ y la concatenación en mitades, incluida la recta, sin exigir $x\ge t$ para ese paso.

Por las dos pendientes $r\pm b$, $b=\kappa_1 D a$, y (PuBi), todos los premios de la losa hacia el mismo destino, inclinados a $r$ desde los desplazamientos $n$ con acceso, son a lo sumo
$$
         s v(r)+C\kappa_1^2D^2 B+\epsilon D^2 B-b|n-m|+b
$$
salvo error $C e^{-c_2D^2}$. Se usó la parábola superior de (CU). Elegimos $\kappa_1$ pequeña y después $\epsilon$ bastante menor, de modo que para $k=|n-m|\ge D R$ el déficit respecto del candidato sea al menos $bk/2$.

Damos el control exponencial necesario de la entrada. Para $DR\le k\le4u$, con $X_k=h_k(0)-h_0(0)+rk$,
$$
                    \mathbb P(|X_k|>bk/2)
                              \le C e^{-c_3D^2}.
\tag{EntradaCuantil}
$$
Se usa [I] §7.2 (OrdBi) para un horizonte inicial $x=C_*' k/b$ y una perturbación $a_*=\theta_* b$, con $0<\theta_*<1/8$ fija y $C_*'$ grande fijo tal que $x\ge u$ y $k\le \kappa a_* x/4$ con la constante inferior de la parábola. Al comparar con horizonte $T\ge L_0 x$ tomamos $x_j=L_0^j x_0$ con $x\le x_0<L_0 x$, $T=x_m$ para algún $m\ge1$, y las perturbaciones $a_j'=\vartheta^j a_*$ hasta $m-1$, con $a_m'=0$. Elegimos $\vartheta$ pequeño y $L_0$ grande como allí, con $L_0^{1/4}\vartheta\ge2$. Así
$$
           a_j'/a_{x_j}\ge 2^j\theta_* \kappa_1D
                          \quad(0\le j<m).
$$
Las pendientes permanecen en el margen de (PuBi) y (PuenteExp), dado que $D a\le D u^{-1/4}$.

Para explicitar el cambio respecto de (OrdBi), en los enlaces se usan premios de rectas en duraciones $x_j,L_0x_j,(L_0-1)x_j$. Las excedencias a tolerancias de orden $x_j(a_j')^2$ tienen costo $C\exp(-c_4(a_j'/a_{x_j})^2)$ por (PuBi), y los déficits tienen ese mismo costo por (PuenteExp) para las rectas. Ambos resultados valen a cualquier horizonte grande del récord. En la comparación para el desplazamiento del ganador largo se cubre cada corona con $C(1+a_j'/a_{x_j})$ ventanas del largo admitido en (PuBi), con tolerancia para el exceso en la corona $l$ de orden $l x_j(a_j')^2$. Así su suma se absorbe reduciendo $c_4$, como en (OrdBi). Se conserva el argumento de cruce del óptimo corto y el largo. El error total de la cadena es $C\sum_{j\ge0}e^{-c_5 4^jD^2}$.

En los dos extremos de cada recta de horizonte $x_0$ usamos la tolerancia $bk/8$. Como $x_0\asymp k/b$, su cociente con $B_{x_0}$ es al menos una constante por $(b/a_{x_0})^2\gtrsim D^2$. La desviación determinista cuesta $\theta_*bk$ y redondear con fase uniforme cuesta a lo sumo dos. Sumando, promediando en $T$ y pasando al equilibrio como en [I] §7.3 se obtiene (EntradaCuantil). Por traslación sirve también para $X_{-k}$. Esto justifica el costo requerido sin deducir una cola exponencial de una estimación con momentos de todo orden.

Unimos las excepciones para los $n\le3u$ y los tiempos de la malla, excluyendo desplazamientos mayores por el cono. Los costos son polinomios en $u$ por $C e^{-c_6 D^2}$ y se admite $A_*$ suficientemente grande. Obtenemos (TuboBilateral), pues el desplazamiento a cada tiempo de la malla difiere de $m$ en menos de $DR$ y $L\le1+R$.

### 11.2. La comparación con las trayectorias disjuntas

Sea $Z_*$ ahora el intervalo determinista del tubo en tiempo $u/2$ y $G(z,y)=H_{u/2,u}(z,y)$ para $z\in Z_*$, $1\le y\le L$. Hay acceso en todas las parejas salvo probabilidad exponencialmente pequeña por el cono y una unión polinómica. En el acceso completo, de evento $\mathcal C$, la diferencia rectangular
$$
       \mathcal R(i,j)=G(z_-,i)+G(z_+,j)-G(z_-,j)-G(z_+,i)
$$
con $z_\pm$ los extremos de $Z_*$ tiene media, tras multiplicar por $\mathbf1_\mathcal C$, acotada por $C D B$ para $i=1,j=L$. En efecto cada una de las cuatro velocidades está a $O(DR/u)$ de $c$. Se ajusta la pendiente por (CU) dentro del margen del récord. En la dirección ajustada se usa (PuBi) para el déficit en acceso y el exceso por la recta, ambos de primera norma $O(B)$ pues $B_{u/2}\asymp B$. Para la parte de forma se añade $r$ por el desplazamiento sin cambiar la diferencia de cuatro esquinas. La derivada en el desplazamiento del valor de forma inclinado es $O(DR/u)$ en ese rango. Se paga $O(D R^2/u)=O(D B)$ por la variación entre destinos para cada uno de los dos extremos iniciales, como en (EsquinasCuantil).

Tomamos $w=\lfloor W/\sqrt{D\log u}\rfloor$ y agrupamos los destinos por el valor de $\lfloor\mathcal R(1,y)/w\rfloor$. Hay a lo sumo $1+\mathcal R(1,L)/w$ intervalos no vacíos en $\mathcal C$. Esta partición se conoce con los relojes de la segunda mitad. En el éxito del tubo los destinos de una pieza con primer elemento $y_*$ usan a lo sumo $1+w$ orígenes distintos en $u/2$ por [objetivo.md](objetivo.md) §22.1. En efecto cada cambio de origen paga una unidad por integralidad y el desempate por menor origen. La suma de esos costos está acotada por la diferencia rectangular entre extremos de la pieza por Monge y aditividad. Cada origen intermedio tiene un único antepasado elegido al principio.

Para un destino $y$ de la pieza el tramo en la primera mitad maximiza en el tubo con la entrada verdadera y el suplemento $G(z,y)$. Al pasar a $G(z,y_*)$ se pierde a lo sumo $w$ por la oscilación del cambio de suplemento en $Z_*$. Los tramos de descendientes de distintos orígenes no comparten marcas. Por eso el número de orígenes de la pieza multiplicado por el indicador del éxito del tubo se acota por el número de listas disjuntas a costo $w$ del máximo común, truncado en $1+w$. Condicionamos sólo en la entrada y la segunda mitad, no en el éxito del tubo. Ahora se aplica (CasiDisjuntos) de [descendientes.md](descendientes.md) §7.1. La esperanza de ese número truncado es $O(\log u)$ uniformemente en los datos fijados. En particular el cálculo con el aumento de intensidad $8w/u$ sólo requiere que $DR w^2\log u\le u$, $w\gg\log u$ y el volumen del tubo sea $O(uDR)$, lo que vale con la nueva escala. El resto de esa estimación usa BK y asociación en una configuración de Poisson con alturas y suplemento deterministas. Su uso no requiere una potencia de presión.

En consecuencia, sumando y usando $K_L(u)\le L$ en las excepciones,
$$
       \mathbb E K_L(u)
            \le C\log u\,\big(1+D B/w\big)+O(Lu^{-4})
            \le C'(B/W)(\log u)^{9/4}.
$$
Como $B/W=B^{5/4}u^{-1/4}\ge u^{1/6}$, el término uno no influye. Esto prueba (CuantilBilateral).

### 11.3. Información necesaria para reconstruir el bloque

Tomamos $I=[l,r']$ de largo a lo sumo $\lfloor R\rfloor$ y el intervalo de alturas $I^+=[l-1,r']$. Para predecir desde $\eta(-u)$ damos como información auxiliar todos los relojes en $[-u,0]$. Para predecir desde $H_0$ damos sólo los de las filas positivas en esa losa. En ambos casos denotamos esa información por $\mathcal Z$ y es independiente del dato de predicción $U$ correspondiente.

Salvo evento de probabilidad $O(u^{-4})$ para $u$ grande, todos los antepasados elegidos de $I^+$ en $-u$ están en
$$
        J=[l-1-\lceil2u\rceil,r']
$$
y las alturas allí, ancladas en $l-1$ a ese mismo tiempo, están entre $-u^3$ y $u^3$. Para los orígenes basta el cono de Poisson. Para las alturas se mayoriza el máximo absoluto por la suma de $O(u)$ gradientes absolutos, con momentos locales de todo orden. En el caso de la información de filas $J$ sólo usa sitios positivos.

Pagamos un bit para indicar el éxito. Si hay éxito, damos el número $K_{|I^+|}(u)$ de orígenes distintos, con la notación trasladada de §11.1, y para cada uno su posición y altura en el anclaje indicado. Esto determina todos los gradientes a tiempo cero en $I$. En efecto, para cada destino de $I^+$ se maximiza únicamente entre esos orígenes con sus premios a tiempo $u$, determinados por $\mathcal Z$ porque las trayectorias no retroceden espacialmente. Cada destino cuenta con al menos un óptimo de la lista. No es preciso pagar la asignación de orígenes a destinos.

El costo en entropía del número y la lista en el éxito es a lo sumo
$$
         C\big(1+\mathbb E K_{|I^+|}(u)\big)\log(2+u),
$$
pues el número y cada par de la lista tienen una cantidad polinómica de opciones. En el fallo se da la palabra verdadera, con contribución acotada a la entropía condicional como en §9.2. Por (CuantilBilateral) y $I(U;\eta_I(0))\le\operatorname{Ent}(\eta_I(0)\mid\mathcal Z)$ se obtiene (InfoOrigenes). No se pide la independencia entre la entrada del máximo y su lista de ganadores.

### 11.4. Consecuencias cuantitativas

Con $B_u,R_u,a_u$ de §9.1 tenemos
$$
 \boxed{\begin{aligned}
    \liminf_{n\to\infty}\frac1n I(\eta(-u);\eta_{1:n}(0))
              &\le C a_u^{3/2}(\log(2+u))^{13/4},\\
    \sup_{\|g\|_2\le1}\|P_u(g-T_0^*g)\|_1
              &\le C u^{-1/2} a_u^{3/4}(\log(2+u))^{13/8}.
 \end{aligned}}
\tag{DerivaOrigenes}
$$
En el segundo control tomamos $u\ge2$ en el régimen de potencia y $u\ge2\sqrt t$ en el récord. En efecto la nueva prueba de §11.3 estima la entropía condicional con los mismos relojes revelados en cualquier número de bloques. Repetimos así el final de §10.2 y aplicamos (EntropiaPasado) a $u/2$ como en §10.3. El operador $T_0^*$ para $g$ de segunda norma finita sólo requiere la densidad integrable de signo variable de la imagen de $g\,d\mu$.

En el régimen de potencia el exponente del segundo control, sin los logaritmos, es $1/2+3\zeta/4$. En el fallo, para $u\asymp t$, se tiene
$$
         \sup_{\|g\|_2\le1}\|P_u(g-T_0^*g)\|_1
            \le C d^2\,t^{-1/12}(\log t)^{13/8},
$$
pues $d\ge t^{-1/3}$. Hay así una ganancia de potencia respecto de $d^2$ incluso cuando $H^3/t$ crece lentamente.

En (SufijoSinLog) también se mejoran los tres exponentes. Se reemplaza $n^{-\zeta}$ por $n^{-3\zeta/2}(\log(2+n))^{13/4}$, incluido en el primer miembro escrito como cota por $C n\,n^{-\zeta}$. En la versión de récord se reemplaza $d$ por $d^{3/2}(\log(2+t))^{13/4}$, y $R$ por $t$ multiplicado por esta última expresión. En efecto en la prueba por intervalos diádicos se observa sólo el reloj positivo común de §11.3 y se paga $C j a_{j/4}^{3/2}(\log(2+j))^{13/4}$ por intervalo de tamaño $j$. La suma en el récord cuesta el orden del último por (EscBi), y $t d^{3/2}\ge\sqrt t$ absorbe los primeros $O(\sqrt t)$ sitios. Los incrementos en las dos direcciones se estiman como antes.

Este ahorro mide el tamaño de la imagen de la información inicial y el costo de una intervención en el perfil final. Para el exponente buscado en (BitSalida) sigue faltando una estimación directa del predictor de la prueba sin restar su densidad inversa.



## 12. La intervención al comienzo de la evolución

A diferencia de §10, aquí se modifica el perfil **inicial** y se observa el perfil futuro. La intervención en una marca se mide en el orden de la ley modificada respecto de la ordinaria. Si $P_s(x,\cdot)$ denota el núcleo de transición de los gradientes en la recta, ponemos
$$
       d_+(s)=\mathbb E_\mu\operatorname{KL}\big(
          P_s(\Phi_0\eta,\cdot)\Vert P_s(\eta,\cdot)\big),
          \qquad s>0 .
$$
La ley $\mu$ es la de un instante ordinario de equilibrio a pendiente fija. Para las versiones de los núcleos sirve (PalabraTerminal) de [borde_condicional.md](borde_condicional.md) §5. La misma función $d_+$ se obtiene observando, junto al perfil de tiempo $s$, toda su evolución y los relojes desde entonces. En efecto, dados los dos posibles perfiles en ese tiempo se usa el mismo núcleo para el futuro, y el dato ampliado conserva el perfil a tiempo $s$. En particular $d_+$ es no creciente por la regla del procesamiento de datos.

**Resultado.** Bajo las hipótesis de §9.1,
$$
 \boxed{\begin{aligned}
   \int_u^\infty d_+(s)\,ds
       &\le \liminf_{n\to\infty}
                \frac1n I(\eta(0);\eta_{1:n}(u))\\
       &\le C a_u^{3/2}(\log(2+u))^{13/4}.
 \end{aligned}}
\tag{EntropiaFuturo}
$$
Para $u$ en el rango del segundo control de (DerivaOrigenes) resulta
$$
 \boxed{\displaystyle
 \left\|\sup_{|g|\le1}
       |P_u g(\Phi_0\eta)-P_u g(\eta)|\right\|_2
      \le C u^{-1/2}a_u^{3/4}(\log(2+u))^{13/8}.}
\tag{MarcaFuturo}
$$
El supremo interior da la norma de variación de la diferencia de medidas, sin factor $1/2$. Puede tomarse sobre una familia numerable de funciones simples. La prueba terminal puede depender del perfil anterior, manteniéndose la misma cuando se evalúa en las dos evoluciones. Las estimaciones son locales en la pendiente.

### 12.1. Un incremento de información visto desde el origen

Sea $W$ cualquier observación finita del bloque de gradientes $1,\ldots,n$. Escribimos $p_s(x)$ para el vector de probabilidades de $W$ después de $s$ desde el perfil $x$, $I_W(s)=I(\eta(0);W(\eta(s)))$. Por Markov y estacionariedad, para $h>0$,
$$
       I_W(s)-I_W(s+h)=
          \mathbb E\operatorname{KL}
             \big(p_s(\eta(h))\Vert p_{s+h}(\eta(0))\big).
\tag{IncrementoFuturo}
$$
En efecto el segundo vector es la esperanza condicional del primero en el estado a tiempo cero, y la diferencia de las entropías condicionales tiene ese signo.

Restringimos el segundo miembro a los sucesos disjuntos en que hubo una sola marca en los sitios $1,\ldots,n$ en $(0,h]$ y fue en $i$. Cada uno tiene probabilidad $h e^{-nh}$ y es independiente de $\eta(0)$. Bajo cada uno se tiene, para $s$ fijo, convergencia en probabilidad
$$
   p_s(\eta(h))-p_s(\Phi_i\eta(0))\longrightarrow0,\qquad
   p_{s+h}(\eta(0))-p_s(\eta(0))\longrightarrow0 .
$$
En la primera basta observar que, en cualquier ventana fija que contenga los sitios de interés, $\eta(h)$ coincide con $\Phi_i\eta(0)$ salvo probabilidad que tiende a cero, al excluir otras marcas en la ventana ampliada en uno a la izquierda. Para $s$ fijo, $p_s$ se aproxima **uniformemente** por funciones de una ventana finita, pues para leer la entrada más a la izquierda en el tiempo $s$ se necesita una cadena ordenada de avances hasta el bloque. Este control proviene del cono de Poisson y se aplica a las configuraciones permitidas con independencia de sus alturas. Para la segunda convergencia basta excluir las marcas en $0,\ldots,n$ en el último tramo de duración $h$ en el cálculo del núcleo.

Por semicontinuidad inferior de la entropía relativa en el simplex finito, dividiendo (IncrementoFuturo) por $h$ tenemos
$$
     \liminf_{h\downarrow0}\frac{I_W(s)-I_W(s+h)}h
             \ \ge\sum_{i=1}^n
               \mathbb E\operatorname{KL}
                   (p_s(\Phi_i\eta)\Vert p_s(\eta)).
$$
En efecto en cada uno de los sucesos anteriores, el par de vectores converge en distribución al par indicado con entrada de ley $\mu$. Aplicamos Fatou en $s\in[u,T]$ y usamos que la integral del cociente es a lo sumo $I_W(u)$ por monotonía y no negatividad. Al aumentar $T$ y tomar observaciones finitas crecientes hasta todo el bloque obtenemos
$$
   \int_u^\infty\sum_{i=1}^n
      \mathbb E\operatorname{KL}
      \big(P_s(\Phi_i\eta,\cdot)_{1:n}
                    \Vert P_s(\eta,\cdot)_{1:n}\big)\,ds
             \ \le I(\eta(0);\eta_{1:n}(u)).
$$
Aquí y en el paso siguiente usamos la convergencia creciente de la entropía relativa sobre campos crecientes que generan la observación.

Para $1+m\le i\le n-m$ cada sumando se acota inferiormente observando sólo $[i-m,i+m]$. Por traslación el costo así obtenido es independiente de $i$. Dividimos por $n$, tomamos límite inferior y después $m\to\infty$ por convergencia monótona. Esto prueba la primera desigualdad de (EntropiaFuturo) sin usar una derivada de una función no local en el dominio del generador. La segunda es (DerivaOrigenes) por estacionariedad. Finalmente $d_+(u)\le(2/u)\int_{u/2}^u d_+(s)\,ds$ y Pinsker dan (MarcaFuturo).

### 12.2. La información por sitio es el costo de la última revelación

Sea $\mathcal H_i$ la información de los gradientes hasta $i$ inclusive a tiempo cero. Para cada $u$ fijo,
$$
 \boxed{\begin{aligned}
   J(u)&:=\lim_{n\to\infty}\frac1n I(\eta(0);\eta_{1:n}(u))\\
       &=I(\eta_1(0);\eta(-u)\mid\mathcal H_0)
         =I(\eta_1(0);\eta(u)\mid\mathcal H_0).
 \end{aligned}}
\tag{UltimoDato}
$$
Valen las mismas igualdades con el semieje de la derecha de $1$ en lugar de $\mathcal H_0$. Es un costo de información mutua condicional con la ley ordinaria, sin intervención ni cambio de orden de la entropía relativa de (EntropiaFuturo).

En efecto para dos campos discretos conjuntamente estacionarios en el espacio $X,Y$ de entropías por sitio finitas, los incrementos de $\operatorname{Ent}(Y_{1:n}\mid X)$ al aumentar $n$ son
$\operatorname{Ent}(Y_0\mid Y_{1-n:-1},X)$. Tienen límite $h(Y\mid X)=\operatorname{Ent}(Y_0\mid Y_{<0},X)$, por convergencia de martingalas y truncación como en §9.3. Este límite verifica
$$
                    h(Y\mid X)=h(X,Y)-h(X),
$$
donde $h$ sin condicionar es la tasa de entropía ordinaria de los bloques consecutivos. Para verlo se divide por $n$ en $\operatorname{Ent}(Y_{1:n}\mid X_{1:n})$. Por diferencias el límite de este cociente es el segundo miembro y condicionando en $X$ entero se obtiene el primer miembro como minorante. En sentido contrario, salvo $2m$ términos de borde cada costo en la expansión por coordenadas se acota por $\operatorname{Ent}(Y_0\mid Y_{-m:-1},X_{-m:m})$. Se toma $n\to\infty$ y luego $m\to\infty$. Por tanto la tasa de información mutua resulta $h(Y)+h(X)-h(X,Y)$ y es idéntica al intercambiar los campos y al invertir el orden de lectura espacial. Tomando $X=\eta(0),Y=\eta(u)$ y trasladando los tiempos queda (UltimoDato).

Una consecuencia es el siguiente control simultáneo para la evolución y su adjunta en la ley $\mu$. Para toda $m\in L^2(\mathcal H_1)$ con $\mathbb E[m\mid\mathcal H_0]=0$,
$$
 \boxed{\displaystyle
    \max\{\|P_u m\|_1,\|P_u^*m\|_1\}
          \le \sqrt{2J(u)}\|m\|_2
          \le C a_u^{3/4}(\log(2+u))^{13/8}\|m\|_2 .}
\tag{InnovacionPasado}
$$
También se puede leer desde la derecha. En efecto tomamos cualquier $F$ de módulo a lo sumo uno del perfil a $-u$ o $u$ y multiplicamos $m$ por la diferencia de las proyecciones de $F$ en $\mathcal H_1$ y $\mathcal H_0$. La esperanza es la de $mF$. Por Pinsker y (UltimoDato) la segunda norma de la diferencia de proyecciones es a lo sumo $\sqrt{2J(u)}$, y usamos dualidad. Para la segunda cota basta (DerivaOrigenes). Si se revelan $l$ sitios en lugar de uno se reemplaza $J(u)$ por $lJ(u)$ por la regla de la cadena y traslación.


Para la innovación $m_z$ de [objetivo.md](objetivo.md) §45, esta cota muestra una pérdida de potencia en ambas proyecciones al tomar tiempos del orden del récord. Aún no estima el tamaño sin proyectar de $m_z$. Por otra parte (MarcaFuturo) compara las **leyes** de los dos perfiles tras la intervención. No implica por sí sola una cota para la probabilidad de desacuerdo de sus realizaciones bajo los mismos relojes.
