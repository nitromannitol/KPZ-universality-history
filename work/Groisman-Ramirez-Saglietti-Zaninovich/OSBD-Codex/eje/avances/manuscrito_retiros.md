# La frontera de dos grupos de visitas

**Un resto de orden 79 sobre 34 para la forma física de OSBD**

**Manuscrito de investigación · Tomo XXIII · 15 de diciembre de 2026**

## Resumen

En la forma por columna $g$ de [56], con los coeficientes de [161, §1] y el grupo de interacciones $T$ de [265], se obtiene para todo $\epsilon>0$
$$
   |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                  \le C_\epsilon\ell^{-79/34+\epsilon}.
$$
La cota vale en la raíz ordinaria para todo intervalo determinista $U$ admisible. Para la altura y los tres campos se puede usar el centro de tres correcciones con $0<a<72/89$ fijo en la relación de potencias entre columnas y tiempo. La igualdad y el coeficiente total de orden cinco medios siguen abiertos.

## Modelo y convenciones

En filas independientes de Poisson de tasa uno se aplica en cada marca $h_i\gets1+\max(h_i,h_{i-1})$. La forma se toma a duración media por columna $\ell$. En las cuentas de costos se resta la interacción de la suma de pérdidas de las dos mitades. A su vez la pérdida se resta de la forma del libre, lo que lleva a
$$
   g_3(\ell)=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                     -c_{\rm fis}/\ell^2 ,
          \qquad c_{\rm fis}=c_{\rm ind}-J_*>0.
$$

## Alcances

Se usa el centro de pendiente separado de [115]. El tiempo físico registra la diferencia de filas efectiva en ambos centros y el límite se refleja en las dos variables espaciales. El panorama con centro exacto para todo crecimiento determinista de ambas escalas hacia infinito se deduce del tomo XIII con la identificación del tomo XX. El tomo XXII da la tasa de la semilla con las unidades de la dirección.

## Pareja

[400] conserva la interacción de las dos filas consecutivas, una a cada lado del corte, aunque se hayan impuesto visitas en los extremos exteriores. Así se cuenta cada pareja de filas consecutivas dentro de un bloque exactamente una vez. El error de los cortes ya no exige limitar el exponente por el número de fronteras de las hojas.

## Duración

[401] centra cada lectura de la duración mediante un perfil construido con los datos exteriores al nodo. La diferencia al retirar filas mantiene el factor de amplitud del grupo retirado. [402] justifica la estimación con dos mallas para bandas altas al cobrar las visitas al entrar en la última zona libre.

## Balance

En la esquina próxima a la división, [403] varía la altura de las bandas de prueba con la distancia entre omisiones. [404] conserva una omisión en la cara opuesta en la inversión de la duración. En [405] se eligen las escalas para cada altura y se calcula el máximo de las potencias de los errores por separado. El cuadro de su §4 se puede comprobar con el programa `balance_405.py`.

## Dependencias

Se emplean los costos e inversiones del tomo II y las estimaciones de los tomos XV, XVI, XIX y XXI. En [405, §2] se toma de [374, (2)] la identidad de retirada. Los márgenes usados se justifican en [405, §3]. El signo en [405, §5] incluye el uso de [161, §1] y [149]. La tasa de la altura se aplica desde [75] y la convergencia en las cartas del campo desde [87] bajo las condiciones de grado especificadas. La numeración de capítulos sigue las notas de investigación.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

* **[Pareja]** *El logaritmo de dos visitas vecinas. Cálculo de la forma de OSBD cerca del eje*. Tomo XI de la investigación cerca del eje, diciembre de 2026.

* **[Ramas]** *Ramas y contactos cerca del eje. Caminos y transporte en el equilibrio de OSBD*. Tomo XII de la investigación cerca del eje, diciembre de 2026.

* **[Empalme]** *OSBD hasta el eje. Tracy–Widom GUE y directed landscape con centro exacto*. Tomo XIII de la investigación cerca del eje, diciembre de 2026.

* **[Calculo]** *Escalas y cálculo de los centros. Potencias, intervalos de confianza y estimación por tres semillas*. Tomo XIV de la investigación cerca del eje, diciembre de 2026.

* **[Cancelacion]** *Cancelación y anticoncentración en la forma física. Inversión de perfiles, dos premios exteriores y el resto de tres correcciones*. Tomo XV de la investigación cerca del eje, diciembre de 2026.

* **[Orden]** *El soporte de las omisiones en la forma de OSBD. Listas ordenadas, duración y precisión del centro de tres correcciones*. Tomo XVI de la investigación cerca del eje, diciembre de 2026.

* **[Potencia]** *Tasas del equilibrio cerca del eje. Contactos, transporte de alturas y aproximación browniana del perfil*. Tomo XVII de la investigación cerca del eje, diciembre de 2026.

* **[Frontera]** *Semilla y frontera temporal de OSBD. Límite desde el interior hasta el eje y precisión de las escalas físicas*. Tomo XVIII de la investigación cerca del eje, diciembre de 2026.

* **[Grupos]** *Grupos de visitas y forma física. El resto del centro de tres correcciones en OSBD cerca del eje*. Tomo XIX de la investigación cerca del eje, diciembre de 2026.

* **[Barreras]** *Barreras y cortes en el paisaje de OSBD. Identificación conjunta y tasa uniforme desde el interior hasta el eje*. Tomo XX de la investigación cerca del eje, diciembre de 2026.

* **[Pivotes]** *Ventanas con cambios en la forma de OSBD. Tres correcciones explícitas y un error de orden veintitrés décimos*. Tomo XXI de la investigación cerca del eje, diciembre de 2026.

* **[Matrices]** *Matrices y paisaje de OSBD hasta el eje. Una tasa de potencia uniforme en la dirección para la semilla*. Tomo XXII de la investigación cerca del eje, diciembre de 2026.

## Índice de la demostración

### I. La pareja de la frontera

- [400 · Pareja del corte con las exigencias exteriores](#capitulo-400)

### II. Dos estimaciones de duración

- [401 · Centrar la duración en un perfil exterior al nodo](#capitulo-401)
- [402 · Inversión de la duración con pago en la entrada](#capitulo-402)

### III. Las bandas y el balance de la forma

- [403 · Bandas a la distancia de las dos omisiones](#capitulo-403)
- [404 · Una omisión en la cara opuesta a la malla de duración](#capitulo-404)
- [405 · Tres correcciones hasta orden 79 sobre 34](#capitulo-405)

---

<a id="capitulo-400"></a>

## [400] Pareja del corte con las exigencias exteriores

En [370, §3] se conserva la pareja vecina en cada corte hasta llegar a grupos de la altura de las hojas. En [392] se paga a partir de ahí el costo de completar parejas, que iguala el de las hojas. Aislamos el borde también en el último término de [129, (3)] aun cuando los grupos exteriores ya están exigidos. Esto permite bajar la altura de las hojas sin cargar el costo de la pareja vecina a esa altura.

### 1. Tercera diferencia

Usamos la raíz ordinaria determinista, los márgenes, la anulación conjunta y las cotas de [370, §1]. En particular el intervalo determinista $Q$ tiene $H\le\ell^{3/2-\zeta}$ filas, $\zeta>0$ fijo. Sean $r,r+1\in Q$, $Z_r=\delta(r,r+1\mid\varnothing)$ y $S\subseteq Q\setminus\{r,r+1\}$ determinista. Para $k\in S$ ponemos $h_k=\max(|k-r|,|k-r-1|)\ge2$. Entonces para todo $\epsilon>0$,
$$
   \mathbb E|\delta(r,r+1\mid S)-Z_r|
       \le C_\epsilon\ell^{-5/2+\epsilon}
                    \sum_{k\in S} h_k^{-1/3}
       \le C'_\epsilon\ell^{-5/2+\epsilon}|S|^{2/3}.                 \tag{1}
$$
Más generalmente en el primer miembro se puede tomar la diferencia entre las dos exigencias previas deterministas $S,S'\subseteq Q\setminus\{r,r+1\}$ y a derecha usar $S\mathbin{\triangle}S'$.

Pasamos de una condición previa a la otra quitando y agregando filas en orden determinista. Para un cambio de $F$ a $F\cup\{k\}$ sean $i$ el extremo de la pareja más próximo a $k$ y $j$ el más lejano. La tercera diferencia de [117, (1)] es simétrica en las tres filas, por tanto
$$
  \delta(i,j\mid F\cup\{k\})-\delta(i,j\mid F)
           =\delta(k,j\mid F\cup\{i\})-\delta(k,j\mid F).            \tag{2}
$$
En ambas interacciones de la derecha la distancia es $h_k$. Esto incluye $k=r-1$ y $k=r+2$. Se aplica [370, (1)] en cada término, se suma, y se usa que en cada distancia hay a lo sumo dos filas. Para una supresión se invierte el signo de (2). No se ha maximizado sobre subconjuntos aleatorios.

### 2. Esquina de los grupos

Dividimos $Q$ en dos intervalos consecutivos $A,J$ con $\max A=r$ y elegimos $1\le l\le\min(|A|,|J|)$. Quitamos las últimas $l$ filas de $A$ y las primeras $l$ de $J$ para obtener $A',J'$. Ponemos
$$
      C_l=\delta(A\setminus A',J\setminus J'\mid A'\cup J') .
$$
Se tiene
$$
          \boxed{\displaystyle
      \mathbb E|C_l-Z_r|\le C_\epsilon\ell^{-5/2+\epsilon}
                                       (l^{5/3}+H^{2/3}).}          \tag{3}
$$
En efecto enumeramos en [117, (2)] las filas de las dos puntas desde la frontera hacia afuera. La única pareja vecina da $\delta(r,r+1\mid A'\cup J')$, a la que aplicamos (1). El resto está formado por parejas con distancias $2\le h\le 2l-1$ con conjuntos deterministas de exigencias previas, que pueden incluir filas entre las dos elegidas. Por [370, (1)] el costo sumado se acota usando $\sum_{h\le 2l} h\cdot h^{-1/3}\le C l^{5/3}$. La prueba también permite reemplazar $A'\cup J'$ en $C_l$ por cualquier subconjunto determinista suyo, cambiando $H^{2/3}$ por la potencia del cardinal del subconjunto. En la aplicación a [129, (3)] se conserva el conjunto completo.

### 3. Potencias para el árbol

Tomemos el marco de [392, §1] con cualquier $7/15\le\Gamma<2/3$ fijo, $q=11/6+\Gamma$,
$$
      H_0=2^{\lfloor(1-3\Gamma/2)\log_2\ell\rfloor},\qquad
      R_{\rm alto}=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor},\qquad
      P_H=H\ell^{-q}.
$$
El precio por fila de las hojas es $\ell^{-5/2}H_0^{2/3}\le\ell^{-q}$ antes de pérdidas por [370, (4)]. En cada padre de tamaño $2H_0\le H\le R_{\rm alto}$ se necesita ahora
$$
                     |\mathbb E(\delta(A,J)-Z_r)|
                           \le C_\epsilon\ell^\epsilon P_H .         \tag{4}
$$
En efecto en la identidad para el costo de cada padre se resta $\delta(A,J)$. Contando en las hojas las parejas interiores y restando además $Z_r$ en cada padre se incluye una sola vez cada pareja dentro de cada bloque de altura $R_{\rm alto}$. Sólo faltan las fronteras entre bloques y el eventual ajuste de una pareja por la longitud total. En medias por fila esto cuesta $\le C\ell^{-2}/R_{\rm alto}$ por [265, §2], sin término $\ell^{-2}/H_0$. Las convenciones de anulación conjunta se usan en todas las identidades.

Para $H\le\ell$ la parte de (4) correspondiente a $C_l-Z_r$ queda cubierta por (3) con
$$
     x=\log_\ell H-1\in(-3\Gamma/2,0],\qquad
     y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor .
$$
En efecto $-1<-3\Gamma/2\le y\le x$ y las dos potencias relativas a $P_H$ son
$$
               5y/3-x+\Gamma=0,\qquad
               \Gamma-1-x/3\le 3\Gamma/2-1<0 .
$$
Para $H>\ell$ se puede pagar $|\mathbb E Z_r|$ por separado pues $\ell^{-2}/P_H\le\ell^{\Gamma-7/6}$. Esto elimina la restricción $\Gamma\le7/15$ debida al borde de las hojas. Siguen pendientes los tres términos de grupos separados de [129, (3)] en el rango ampliado y la estimación de la esquina alta. La afirmación (4) completa, uniforme en los padres deterministas, es una condición suficiente para esta parte del árbol. $\square$

---

<a id="capitulo-401"></a>

## [401] Centrar la duración en un perfil exterior al nodo

En [373, (1)] hay un único término que no lleva la razón de amplitudes de las dos puntas. Es el que contiene la duración, porque la lectura de la duración canónica tiene saltos. Al centrar esa lectura fuera de la fibra de un nodo se puede usar el precio puntual de la diferencia de pesos. La disjunción se exige con un presupuesto mayor que en [156, §5]. El aumento de ese precio se compensa con el denominador del peso puntual.

### 1. Afirmación

Tomamos exactamente [373, §1], sus determinaciones de cargos, pagos de entrada y malla de §§2–3. En particular se consideran una raíz determinista de $M$ filas independientes de Poisson de tasa uno y tiempo $M\lambda$ con $\lambda\asymp\ell$, la frontera $f$, intervalos $A^+,A^-,J$ de tamaños comparables a $H$ y $R\ge\ell$ filas retiradas de $A^+$ para obtener $A^-$. Hay al menos $m$ filas libres a cada lado de la frontera. Todos esos datos son deterministas. Usamos
$$
 \begin{gathered}
  s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\quad
  q_h=h/\ell,\\ b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\quad
  b_0=\lceil\ell^\xi(1+\sqrt{q_R})\rceil,\quad
  \theta=b_0/b,\quad T_d=b s_H/d^2\le1 .
 \end{gathered}
$$
En particular $2b\le d\ell^{-\eta}$ y $d\le s_m\ell^{-\eta}$ para $\eta>0$ fijo. Para las sumas sin vecinos $S_j^\pm$ de [373, §4] y la lectura de duración $\Theta(C)$ de [156, §5] tenemos, para $1\le j\le n$ con $n$ fijo y para todo $\epsilon>0$,
$$
    \boxed{\displaystyle
     |\mathbb E[(S_j^+-S_j^-)\Theta(C)]|
        \le C_{\epsilon,n}\ell^\epsilon T_d^{j-1}
                                    w_H b_0/s_H .}                  \tag{1}
$$
Como consecuencia, con las convenciones de [373], se cumple
$$
 \begin{aligned}
   |\mathbb E(\delta(A^+,J)-\delta(A^-,J))|
     \le C_{\epsilon,n}\ell^\epsilon\theta\bigg[
       &T_d q_H(H^{-2/3}+1/s_H)\\
       &+\frac{b^2}{s_m}\{(d/s_m)^4+b/d+T_d^n\}
                              +q_H H^{-1/3} b/s_H\bigg] .           
 \end{aligned} \tag{2}
$$
Los topes y los polilogaritmos se toman como en las notas citadas, con el orden de excepción prefijado suficientemente grande según $n$ y las cotas de grado de la raíz. Escribimos $K$ para factores polilogarítmicos variables.

### 2. Una resta antes de acotar el cambio de lectura

Con $C=C_f$ y $F=F_f$ libre a la derecha, $\Theta(Y)$ se obtiene eligiendo el último corte de máximo de $Y+F$ y la canónica de últimos cruces del sufijo desde él. La duración en $J$ se centra por $\lambda|J|$ y se recorta a módulo $K_0 w_H$. Sea $I_i=[x_{i-1},x_{i+1}]$ el intervalo de un nodo de [125]. Definimos $C^{[i]}$ como $C$ fuera de $I_i$ y conservamos las alturas en ambos extremos. Dentro de $I_i$, si hay $n_i>0$ aumentos se ponen en las posiciones
$$
        x_{i-1}+\frac{r}{n_i+1}(x_{i+1}-x_{i-1}),
                                     \qquad r=1,\ldots,n_i .
$$
Se toma el perfil constante si $n_i=0$. La desviación de la cuerda es a lo sumo uno. Así se tienen ambos lados de los cortes sin empates con tiempos de la cara independiente casi seguramente. Este perfil es función de los datos exteriores de [125, §3] para el nodo. En la regularidad de [125, (1)] satisface
$$
              \|C-C^{[i]}\|_\infty\le Qd+1
                              \qquad\text{para todos los nodos}.
$$
Se usará sólo para definir la lectura. No se afirma que el perfil construido sea la salida de una fibra admisible.

Aplicamos [156, (4)] a cada signo para introducir los filtros y selectores de una misma partición, con la misma combinación finita de inclusión y exclusión de [156, §2]. En uno de los sumandos sea $e_i$ el producto del filtro determinista y del indicador de selección del nodo. Para el menor índice $i$ de un producto sea
$$
       L_i^\pm=\widetilde S_{j-1}^\pm([i+2,N])
$$
la suma seleccionada con esos filtros, e igual a uno si $j=1$. La contribución de esa partición y filtros es, salvo error de potencia arbitraria,
$$
     \mathbb E\sum_i e_i(W_i^+L_i^+-W_i^-L_i^-)
                           \{\Theta(C)-\Theta(C^{[i]})\}.            \tag{3}
$$
Para justificar la resta basta que cada sumando que contiene $\Theta(C^{[i]})$ tenga esperanza arbitrariamente pequeña en potencias. Desintegramos en el exterior de $I_i$ de [125, §3], con los relojes de la derecha fijados. Los factores $e_i$ y los selectores de los otros índices son invariantes en el tubo bueno, por admisibilidad en la misma partición. Los pesos de los otros índices están a distancia al menos dos. Las dos reglas de desplazamiento son invariantes en la fibra común por [373, §3]. Por tanto la cancelación de la media condicional de $W_i^\pm$ de [125, §3] se aplica a los multiplicadores indicados. Fuera del tubo bueno el peso es cero y las cantidades involucradas tienen topes polinómicos. Si se descompone primero $L_i^\pm$ en productos, se recorre una cantidad polinómica de índices a $j$ fijo. Queda probada (3). No se modifica el perfil en los pesos ni en la selección.

Por [373, (5)–(6)], simultáneamente en los índices y listas de filtros usadas, salvo fallo de potencia arbitraria y para todo $\alpha>0$,
$$
 \begin{aligned}
 |W_i^+L_i^+-W_i^-L_i^-|
 &\le |W_i^+-W_i^-|\,|L_i^+|+|W_i^-|\,|L_i^+-L_i^-|\\
 &\le C_{\alpha,n}K\ell^\alpha\,(b_0/d)\,T_d^{j-1}.                
 \end{aligned} \tag{4}
$$
Aquí se usa el precio puntual $b_0/d$ en vez de aplicar la identidad de cambio de [156, (3)] separadamente para cada duración.

### 3. Presupuesto de orden del paso

Sea $B_d=4(Qd+1)$, con el polilogaritmo de [125, (1)]. En la regularidad de [125, (1)], si la lectura cambia, el corte original y el corte del perfil auxiliar son ambos de déficit $\le B_d$ en la raíz original, completando los sufijos elegidos por prefijos libres a los cortes correspondientes. Para el corte auxiliar basta sumar dos veces la distancia uniforme de los perfiles al comparar los máximos. Al menos uno de los dos cortes está en $I_i$, pues fuera del intervalo los perfiles son iguales y el último máximo sobre la parte inalterada no puede cambiar si ambos están allí. La regla de lectura se aplica con los mismos relojes del sufijo.

Para cada $\alpha>0$ hay a lo sumo $C_\alpha\ell^\alpha$ índices con un corte de ese déficit en $I_i$, salvo fallo arbitrario. Para verlo tomamos una partición en celdas de ancho $l_d=d^2\ell^\tau$, con $0<\tau<\min(\alpha/2,\eta)$. Se cumple $l_d\le w_M$ y $B_d/\sqrt{l_d}\le\ell^{-\tau/4}$ para $\ell$ grande. Así [119, (3)] y Markov a orden alto dan $\le\ell^{\alpha/2}$ celdas relevantes salvo el fallo permitido. Cada una toca a lo sumo $C\ell^\tau$ intervalos $I_i$. Este agrandamiento es necesario para aplicar la cota de momentos con margen de potencia, ya que $B_d/d$ no es pequeño.

Como en [156, §5], si hay una marca común de los dos sufijos libres en las filas anteriores a $J$, la lectura coincide. En otro caso, sea $p=\max J-f\asymp H$. Si la primera marca común en las $p$ filas posteriores a $f$ corresponde a la fila $f+t$ de $J$, tomamos $h<t\le2h$ con $h=m,2m,4m,\ldots$ y $h<p$. Los dos sufijos son disjuntos en las primeras $h$ filas y tienen la misma cola después de la marca. Las fronteras al final de su fila y al final de $J$ son comunes. En las dos cadenas reales completadas consideramos las duraciones desde $f$ hasta la salida de la fila de la marca y hasta la entrada de $J$. Se desvían de $t\lambda$ y $(\min J-f-1)\lambda$ respectivamente en $\le K w_h$ por [08, (2)], pues las dos longitudes en filas están entre $m$ y $2h$ y $B_d/s_m\le\ell^{-\eta/2}$. Por sustracción la variación de la lectura es $\le K w_h$. Sin marca común hasta el final de $J$ se cobra $2K_0 w_H$ y hay disjunción en $p$ filas.

Las detecciones son en la misma raíz original para todo $i$. Para cada longitud $h$ de la lista, incluida $p$, por [119, (2)] la probabilidad de disjunción a ese presupuesto cuesta $\le K B_d/s_h$ más error de potencia arbitraria. Con la cuenta de intervalos anterior resulta
$$
     \mathbb E\sum_i |\Theta(C)-\Theta(C^{[i]})|
          \le C_\alpha K\ell^\alpha d
             \left(\sum_{h=m,2m,\ldots<p} w_h/s_h + w_H/s_p\right)
          \le C'_\alpha K'\ell^\alpha d\,w_H/s_H .                 \tag{5}
$$
En la suma diádica se usó $w_h/s_h=s_h$. Se absorben los fallos con los topes polinómicos. Multiplicando (5) por el precio de (4) en el acierto y acotando del mismo modo las excepciones, desaparece $d$. Sumamos la combinación finita de (3) y tomamos $2\alpha<\epsilon$ para obtener (1).

### 4. Sustitución en la interacción

En la combinación alternada del final de [373, §5] se usa (1) con $|\kappa_{\sqrt\lambda} p'(\lambda)|w_H\le C q_H H^{-1/3}$. Como $T_d\le1$, el precio de todos los términos de duración es $\le C_{\epsilon,n}\ell^\epsilon q_H H^{-1/3}b_0/s_H$. Los restantes términos de [373, (1)] ya tienen el factor $\theta$. Esto da (2). La mejora concierne a la diferencia de las dos interacciones y mantiene la comparación directa de [340] para la interacción que queda una vez hecha la retirada. $\square$

---

<a id="capitulo-402"></a>

## [402] Inversión de la duración con pago en la entrada

Extendemos la cota de [391] para grupos grandes al marco de [340, §4]. El tamaño del cargo real puede superar el parámetro de altura $d$ de la malla y la altura de la banda libre puede superar $\ell^{6/5}$. Esto permite usarla después de retirar una punta y aumentar el ancho de la banda.

### 1. Resultado

Usamos la raíz de [340, §4] de $M$ filas de Poisson ordinarias independientes, duración $M\lambda$ con $\lambda\asymp\ell$, la convención de [117] y los márgenes de [152, §1] y [336, §1] en ambas orientaciones, con las siguientes condiciones de tamaños y topes en lugar de las de esas notas. Los dos grupos $A,J$ son intervalos. Ellos y la frontera $f$ entre ellos son deterministas, con $|A|,|J|\in[H/4,H]$, $\max J-f,f+1-\min A\le C_0 H$ y al menos $m$ filas libres a cada lado de $f$. Pedimos, con exponentes positivos fijos y $M$ de grado fijo,
$$
 \begin{gathered}
     \ell<H\le\min(\ell^3,M\ell^{-c_2}),\qquad
           \ell^{c_1}\le m\le H/4,\qquad q_h=h/\ell,\qquad
                   s_h=\sqrt\ell h^{1/3},\quad w_h=s_h^2,\\
    b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\quad
    B=b+\lceil C(1+q_H)\rceil=o(s_M),\\
    \ell^\eta\max(\sqrt\ell,2b)\le\min(d,e)
                         \le\max(d,e)\le s_m\ell^{-\eta},\\
    T_d=b s_H/d^2\le1,\quad T'_e=s_H/e^2,\quad
                U_d=T_d(d/s_m+T_d),\quad U'_e=T'_e(e/s_m+T'_e).
 \end{gathered}
$$
Las alturas $H,m$, los pasos $d,e$ y las mallas son deterministas. Los cargos de $A,J$ se redondean con la pérdida exacta por fila $v(\lambda)$ como en [340], con $C$ suficientemente grande. Con el valor $a$ para $A$ usamos el pago de entrada de [248, §2] y su desplazamiento $g^*$ en la malla izquierda de paso $d^2$. Para la suma simple $S_1$ de [156] con ese desplazamiento y la duración centrada y truncada $\Theta(C_f)$ en $J$ de [156, §5], vale
$$
 \boxed{\begin{aligned}
 \frac{|\mathbb E[S_1\Theta(C_f)]|}{w_H}
 \le C_\epsilon\ell^\epsilon\bigg[
    &\frac{b}{s_m}\big\{(d/s_m)^4+(e/s_m)^4+U_d+U'_e\big\}\\
    &+T_e' q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
Los polilogaritmos se fijan con las mismas convenciones de [391]. En particular la ley de (1) es la de la raíz sin condicionar.

### 2. Lecturas en la raíz

Escribimos $C_f=C_*$ y $F=F_f$ para las caras libres, $L=\max(C_*+F)$, $D_i$ para el costo sin centrar de imponer $A$ hasta la frontera $i$ con el extremo indicado, $k=f-m$. Por [340, §4] valen [248, (2)–(3)]. Así en una regularidad de fallo arbitrario,
$$
 \begin{aligned}
   C_i(z)+F_i(z)\ge L-50B &\implies |D_i(z)-a|\le b
                                                   &&(i=k,f),\\
   C_*(z)+F(z)\ge L-20b &\implies g^*(z)=D_f(z)-a .
 \end{aligned}                                                       \tag{2}
$$
El uso de $v(\lambda)$ absorbe el cambio de pendiente por [340, (1)]. La inversión sólo ve en $k$ un pago entero entre cero y $2b$. La función $g^*$ en todo el corredor es invariante en cada fibra buena y constante en cada intervalo de brecha $>2b$ por [248, §3], incluido el uso con diferentes mallas. Esto verifica [338, §1] para el desplazamiento izquierdo.

Para el desplazamiento derecho usamos exactamente $h$ de [336, §2] a parámetro $u\in[0,1]$ fijo, que indica si la duración en $J$ del sufijo canónico desde el corte, centrada y truncada y transformada a $[0,1]$, alcanza $u$. La invariancia al variar el nodo de la cara derecha y la constancia en un intervalo de brecha $>1$ sólo usan [124, §5] con tope uno, en las preguntas por las entradas óptimas a la banda reflejada. No se limita allí $m$ aparte de disponer de los márgenes de la frontera y de la ventana determinista. Se conserva la regla de últimos cruces en el sentido original.

Tomamos $g=g^*$ en $D(\cdot),\Delta,\Phi_h,\Phi_g$ de [336, §3]. La identidad (2) de esa nota es algebraica. Además $D(g)=D_A-a$ por (2) y [248, §3], con $D_A$ el costo en la raíz completa. Los máximos de $\Phi_g$ con perturbación de $F$ de módulo $\le b$ se toman en cortes de déficit libre $\le4b$, de modo que se puede usar la segunda igualdad de (2). Una diferencia estricta de las lecturas fuerza disjunción en las $m$ filas anteriores a $f$ por el intercambio de [126, §2] reflejado. En detalle se eligen dos máximos del lado mayor tras pasar los términos negativos al otro lado. Uno lleva prefijo libre y el otro prefijo con $A$. Si compartieran una marca en la banda, el intercambio de prefijos produciría candidatos para el otro lado con los mismos cortes en $f$, válidos allí por (2). Los déficits de las cadenas originales completadas con las colas libres son $\le 5b$ más el cargo correspondiente. Al pasar por $k$ se puede liberar el tramo del grupo impuesto recuperando al menos $a-b$ por la primera línea de (2), dejando intacta la banda. Así la detección de dos cadenas libres de déficit $\le20b$ disjuntas en la banda se mantiene. Para la variación de $\Phi_h$ y el paso de $D(h)$ al valor de $h$ en el último óptimo se mantiene [336, §3] con la disjunción en las $m$ filas posteriores a $f$.

### 3. Las dos mallas

Verificamos los usos de los márgenes en [336, §§4–5], [349] y [391].

* Para los nodos malos el presupuesto de relevancia es $20b$, separado de $d$ y de $e$. La detección en la cara de la malla usa la brecha duplicada del libre con el mismo $C_k$ o su análogo reflejado. Se conserva el precio $K(d_0/s_m)^4$ por [130, §§1 y 6] con $d_0=d$ o $e$. Allí sólo se pide margen de potencia bajo $s_m$, margen de la banda en la raíz y crecimientos de potencia de paso y altura. Para cruzar esa prueba con la disjunción opuesta de §2 se usa [119, (2)], con la testigo libre en un intervalo de nodo malo, como en [336, §4]. Sale $K(b/s_m)(d_0/s_m)^4$. La cuenta de intervalos relevantes es $\le C_\alpha\ell^\alpha$ para cada $\alpha>0$ salvo fallo arbitrario por [119, (3)]. La condición de nodo bueno cubre el uso de la brecha $>2b$ para la regla de pago y de la brecha $>1$ para el indicador.
* Los selectores de [152, §2] se calculan retirando $\max J-f$ o $f+1-\min A$ filas en las respectivas orientaciones, en ambos casos de orden $H$. La verificación con $b=o(s_m)$ y $H/M\le\ell^{-c_2}$ está en [340, §4]. El selector derecho deja el test medible en los dos exteriores de $A$. Su definición usa los relojes posteriores a $f$ y anteriores a $\min A$, aunque su propiedad de cubrir los nodos necesarios se verifique en el ambiente completo. En cada signo se mantienen las invariancias de §2 al aplicar [125, (4)] con selector. En particular el paso de fijar el exterior de una fibra no exige (2).
* Se aplica [346, (6)] con [338, §1] y la regla de cada cara de §2. Para la derecha basta amplitud uno. Los intervalos de los selectores, al intersectar una suma parcial, dejan segmentos de a lo sumo $2+w_H/d_0^2$ nodos. La cota se aplica a todos antes de seleccionar y se paga la misma cuenta de celdas de [391, §2]. El control de prefijos de cada suma seleccionada es así $C_\alpha\ell^\alpha U_d$ y $C_\alpha\ell^\alpha U'_e$ respectivamente. Para estas aplicaciones [337, §1] usa la frontera interior $f-m$ o la reflejada, $d_0\ge\sqrt\ell\,\ell^\eta$, $d_0\le s_m\ell^{-\eta}$ y la ventana de grado fijo.

Por el telescopado de [336, §4], con el módulo de [349, §3], resultan las dos comparaciones
$$
 \begin{aligned}
   |\mathbb E\Delta-\mathbb E[\widehat S_g D(h)]|
       &\le C_\epsilon\ell^\epsilon (b/s_m)\{(d/s_m)^4+U_d\},\\
   |\mathbb E\Delta-\mathbb E[\widehat S_h D(g)]|
       &\le C_\epsilon\ell^\epsilon (b/s_m)\{(e/s_m)^4+U'_e\}.
 \end{aligned}                                                       \tag{3}
$$
En efecto la variación total de la lectura se acota pagando una constante por intervalo relevante y se exige la disjunción de §2. La constante en la primera orientación sale del rango $[0,1]$, en la segunda de que toda modificación de $F$ tiene módulo $\le1$ y en $\Phi_g$ hay dos máximos. Con las sumas parciales ya controladas se usan [119, (2)] para la disjunción y el precio conjunto para nodo malo. Estos pasos se hacen a parámetro $u$ fijo con constantes y órdenes de fallo uniformes.

### 4. Quitar el producto recíproco

La prueba de [349, (2)] con el indicador derecho sólo usa el movimiento de un nodo en una unidad, la lectura del prefijo original hasta el último corte y su primer encuentro hacia atrás. El número de nodos de déficit dos usa $e$ de potencia positiva y la probabilidad de disjunción se cobra en bandas de longitudes entre $m$ y $f+1-\min A$ con [119, (2)]. La duración hasta la primera marca común se acota por [08, (2)] con presupuesto dos. De este modo se mantiene el precio $C_\epsilon\ell^\epsilon w_H/s_H$ en el producto con la duración centrada de $A$. Para aplicar [155, (1)] a $A$ con la suma derecha seleccionada y truncada se usa la extensión de [340, §3], con test medible hasta $\min A-1$ y desde $f+1$. Sirve el tope anterior $C_\alpha\ell^\alpha T'_e$ por [125, (5)] como en [336, (4)]. Sigue valiendo la media despreciable con selector por la identidad del nodo con lectura constante. Por tanto, con $D(g)=D_A-a$ salvo fallo arbitrario, queda [349, (3)] en la forma
$$
    |\mathbb E[\widehat S_h D(g)]|
          \le C_\epsilon\ell^\epsilon\{T'_e q_H(H^{-2/3}+1/s_H)
                                           +q_H H^{-1/3}/s_H\}.
$$
Se usa la orientación original en [155], sin identificar canónicas de lecturas invertidas.

En la otra comparación de (3) sustituimos $D(h)$ por $h(z_*)$ en el último corte óptimo libre, a costo $C_\epsilon\ell^\epsilon U_d b/s_m$ por §2 y el control de la suma seleccionada. La integración uniforme en $u$ da $1/2+\Theta(C_f)/(2K_0 w_H)$. Como en [391, §4], el término constante tiene media despreciable y en el producto con la duración se retira el selector por [156, (3)–(4)] en la versión con pago de entrada de [248, §3] y [340, §4]. Todos los topes son polinómicos y los fallos prefijados pueden absorberse tras reducir los exponentes de pérdida. Esto demuestra (1). $\square$

---

<a id="capitulo-403"></a>

## [403] Bandas a la distancia de las dos omisiones

En la rama de distancias cortas de [344] la altura $r$ se elige para dominar el error de liberar las exigencias exteriores. En esa nota se subdividían directamente las ventanas temporales de ancho $w_r$ hasta la escala de una fila. Usando los extremos móviles de [341] dentro de dos bandas privadas, el costo total de esa rama en una esquina baja de $r^{10/3}$ a $r^2$.

### 1. Resultado

Tomamos las condiciones de [344, §1]. Las $M=\lceil\ell^{120}\rceil$ filas son ordinarias de Poisson de tasa uno, la duración es $M\lambda$ con $\lambda\asymp\ell$. En el intervalo determinista de $H$ filas con márgenes $\ge M/5$, para $i<j$, $h=j-i$, la condición previa $S$ consta de dos intervalos deterministas, posiblemente vacíos, estrictamente a izquierda de $i$ y a derecha de $j$. Se usa la anulación conjunta de [117]. Sean
$$
  0<\rho<1,\quad r=\lceil\ell^\rho\rceil,\quad
     H\le\ell^{2+2\rho/3-\eta},\quad \eta>0,\qquad
               s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2 .
$$
Para todo $\gamma>0,\epsilon>0$ fijos se tiene
$$
   \mathbb E|\delta(i,j\mid S)|
          \le C_\epsilon\ell^{-2+\epsilon}
       \begin{cases}
         (r/\min(h,r))^{4/3}, &h< r\ell^\gamma,\\
         1/s_h, &h\ge r\ell^\gamma .
       \end{cases}                                                   \tag{1}
$$
Las constantes admiten dependencia de los márgenes y exponentes fijos. La esquina $C_l$ de [129, (3)] satisface por tanto
$$
    \boxed{\displaystyle
     \mathbb E|C_l|\le C_\epsilon\ell^\epsilon
               \{\ell^{-2+2\gamma}r^2+\ell^{-5/2}l^{5/3}\}.}         \tag{2}
$$

El segundo caso de (1) es [344, (1)]. Para el primero, a distancias $h<\ell^\kappa$ con $\kappa>0$ arbitrariamente pequeño y $\kappa<\rho$, se usa la primera cota de [344, (1)] con pérdida $\epsilon/2$ y se paga $h^{4/3}\le\ell^{4\kappa/3}$. Elijamos $4\kappa/3<\epsilon/2$. En el resto tomamos
$$
          n=\lfloor \min(h,r)/4\rfloor,\qquad
                 n\ge\ell^{\kappa/2}
$$
para $\ell$ grande. Fijamos sendas bandas disjuntas de $n$ filas, una centrada en $i$ y la otra en $j$, con el redondeo inferior de las semilongitudes. Las dos filas centrales tienen una proporción fija de filas a ambos lados en sus bandas.

### 2. Presupuestos para las bandas menores

Tomamos $\xi>0$ suficientemente pequeño según $\epsilon,\eta$, como en [344, §2]. Usamos $K$ para factores polilogarítmicos y la regularidad conjunta con fallos arbitrariamente pequeños en potencias. Si la diferencia mixta no se anula, en los dos óptimos de [344, §2] se tienen las dos omisiones, admitiendo que puedan darse en un solo óptimo. Se conservan en las cadenas liberadas a ambos lados del tramo de $i-3r$ a $j+3r$. En éstas el déficit en el libre de toda la raíz es $\le b_*$, con $b_*/s_r\le\ell^{-\xi'}$ para cierto $\xi'>0$ por [344, (4)]. La diferencia mixta está acotada por $K$ en valor absoluto.

Cada banda de $n$ filas está contenida en una banda determinista de $r$ filas de ese tramo. Por [344, §2] la duración en esta última es $r\lambda_r$ con $|\lambda_r-\lambda|\le K w_r/r$ y el déficit local respecto del libre entre los extremos verdaderos es $\le\ell^{2\xi}$. Las mismas conclusiones valen para las dos cadenas y en ambas bandas mayores, aunque se solapen. Por sustitución libre en la subbanda el déficit entre sus propios extremos es $\le\ell^{2\xi}$. Además, por [08, (2)] en la banda mayor la duración de las $n$ filas es
$$
                     n\lambda_r+O(Kw_n)=n\lambda+O(K' w_n).         \tag{3}
$$
En efecto $\ell^{2\xi}\ll s_n$ con margen de potencia y $n w_r/r\le w_n$. Aquí interviene el presupuesto local de los óptimos con exigencias. El presupuesto $b_*$ por sí solo podría superar $s_n$.

### 3. Separación de la lista y las pruebas

Sustituimos las dos bandas menores completas por copias independientes, conservando todo el exterior. En la caja nueva se pueden conservar a la vez los cuatro cortes de cada cadena liberada, con déficit libre $\le b_*+K_1 s_n$ respecto del libre nuevo, para un polilogaritmo determinista prefijado $K_1$, salvo fallo arbitrario en la ley conjunta. En efecto se trasladan los cortes de las dos cadenas reoptimizando libremente el interior de las bandas nuevas. También se traslada de regreso la canónica de la caja nueva, usando sus propios cortes y los libres en las bandas antiguas. Para las primeras cadenas vale (3) y para la nueva canónica la misma estimación de duración sale directamente de [08, (2)]. Los libres correspondientes a un mismo par de cortes difieren en $\le K s_n$ por las cotas simultáneas de [08, §§1–2] centradas a la duración efectiva, con ambos lados de los cortes. Los tramos exteriores mantienen sus premios. Es el argumento de [344, §4] aplicado a dos bandas de altura $n$. Sólo los cortes se necesitan en la copia.

En la caja nueva se listan las celdas que contienen cortes de entrada a cada banda a déficit libre $\le b_*+K_1 s_n$. Usamos longitud $w_r\ell^\delta$ con $\delta>0$ arbitrariamente pequeño, fija antes de elegir las potencias de fallo. La razón del presupuesto a la raíz de esa longitud es $\le C K_1\ell^{-\delta/2}$ con $K_1\ge1$, y el ancho es menor que $w_M$. Por [119, (3)] bastan $\ell^\delta$ celdas por entrada salvo fallo arbitrario. Las subdividimos en intervalos de longitud a lo sumo $w_n$ y por (3) añadimos por cada uno a lo sumo $K$ intervalos de salida del mismo ancho. Se pueden usar las celdas de una rejilla de paso $w_n$ tocadas por las subdivisiones o por su traslado en $n\lambda$ ampliado en $K w_n$. En los extremos del horizonte se intersectan con él y se admiten los dos lados de los cortes. Las diferencias de centros en los pares resultantes son $n\lambda+O(K w_n)$. Truncamos cada lista de pares a
$$
                       C K\ell^{2\delta} (r/n)^{2/3}.             \tag{4}
$$
En los controles se conserva en cada banda el par correspondiente al testigo que omitió su fila central. No se necesita que los dos testigos coincidan.

Condicionamos sólo en la caja nueva. En las dos bandas antiguas exigimos, para algún par de cada lista, la existencia de una cadena que omite la fila central y tiene déficit $\le\ell^{2\xi}$ respecto del libre entre sus dos extremos en ese par. La necesidad de estos eventos en la regularidad se dedujo en §2. Las bandas antiguas mantienen sus leyes independientes sin condicionar en esa regularidad. Para cada elección de un par en cada lista el producto de los dos precios de [341, (2)] es
$$
                \le C_\alpha\ell^{-2+2\alpha+16\xi}
$$
para todo $\alpha>0$, pues $\ell^{2\xi}\le\ell^{1/4}$. Por (4) el costo total lleva como factores adicionales a lo sumo $C K^2\ell^{4\delta}(r/n)^{4/3}$. Integrando, usando el tope de la diferencia mixta y pagando las excepciones por momentos del total de marcas queda (1) al tomar $2\alpha+16\xi+4\delta<\epsilon$ y absorber los polilogaritmos.

Para (2) aplicamos [117, (2)] en el orden de [129, §2] que deja las exigencias a los dos lados exteriores. Hay a lo sumo $h$ parejas por distancia. Hasta $r$ la suma del factor de (1) con esa multiplicidad es
$$
                   r^{4/3}\sum_{h\le r} h^{-1/3}\le C r^2 .
$$
Desde ahí a $r\ell^\gamma$ basta $\le C r^2\ell^{2\gamma}$ y para las distancias restantes se suma $h/s_h$ hasta $2l$. Esto da (2). $\square$

---

<a id="capitulo-404"></a>

## [404] Una omisión en la cara opuesta a la malla de duración

Para $H\le\ell$ el error del nodo malo de la malla derecha en [391] todavía se cobra sin la condición de que se active el costo de visitar el intervalo izquierdo. La activación y la disjunción se pueden cobrar simultáneamente aun al exigir el nodo malo. Esto permite un paso auxiliar más grande en las alturas donde se empieza a usar la duración recíproca.

### 1. Enunciado

Usamos todas las hipótesis de [391, §1] y $H\le\ell$. En particular los grupos $A,J$, la frontera $f$, las mallas y sus escalas son deterministas en la raíz ordinaria de Poisson. Los cargos son cero y $b=B=\lceil\ell^\xi\rceil$ con $0<\xi<1/4$. Sean $C,F$ los libres en las dos caras y $L=\max(C+F)$. Tomamos $q_H=H/\ell$, $s_j=\sqrt\ell j^{1/3}$, $w_j=s_j^2$, $T_d=b s_H/d^2$, $T'_e=s_H/e^2$, $U_d=T_d(d/s_m+T_d)$ y $U'_e=T'_e(e/s_m+T'_e)$. Entonces
$$
 \boxed{\begin{aligned}
  \frac{|\mathbb E[S_1\Theta(C)]|}{w_H}
   \le C_\epsilon\ell^\epsilon\bigg[
   &\frac{b}{s_m}
      \{q_H(d/s_m)^4+q_H(e/s_m)^4+U_d+q_H U'_e\}\\
   &+T_e' q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg] .
 \end{aligned}}                                                     \tag{1}
$$
Aquí $S_1$ es la suma simple izquierda y $\Theta(C)$ la duración centrada y truncada en $J$ de [391]. Sólo mejoramos dos sumandos de la primera línea.

### 2. Separar una omisión con un test de nodo malo

En esta sección reflejamos filas y tiempo. Llamamos cara de entrada a la derecha original, donde está la malla de paso temporal $e^2$, y de salida a la izquierda original, con el grupo $A$. Escribimos $f'$ para la frontera en ese orden. Sea $\mathcal E$ la existencia de dos cadenas libres de déficit $\le20b$ disjuntas en marcas en las primeras $m$ filas posteriores a $f'$. Con $g(z)=[C(z)-C_A(z)]_b$ en las coordenadas originales sea $Z_A$ la existencia de un corte $z$ con $C(z)+F(z)\ge L-20b$ y $g(z)>0$. Sea $Z_1'(a)$ la existencia de una cadena de déficit $\le a$ cuyo corte en $f'$ esté en el intervalo $I_i$ de un nodo malo de la malla de entrada, con la definición de [125]. No se exige ninguna omisión en la cara de entrada. Sea $Z_0'(a)$ el evento seguro. Para $\iota=0,1$ se tiene
$$
           \Pr\{Z_\iota'(20b),\mathcal E,Z_A\}
               \le C_\epsilon\ell^\epsilon
                      \frac{b}{s_m} q_H(e/s_m)^{4\iota}.           \tag{2}
$$

Aplicamos el argumento de [136, §5] con un test anterior más sencillo. Explicitamos las condiciones que debe conservar y el precio de la ley restaurada. Para $20b\le a\le e$,
$$
                  \Pr\{Z_\iota'(a)\}\le K(e/s_m)^{4\iota} ,         \tag{3}
$$
con $K$ polilogarítmico variable. Para $\iota=1$, el segundo argumento de [136, §4] sobre el nodo malo da un par de cadenas a déficit $\le K e$ con corte común al final de la banda de entrada y disjuntas en ella. Se usa sólo que la brecha se hace pequeña en el intervalo del nodo y que el libre total en él difiere del de un corte testigo en $\le K e$ por cancelación de pendientes. Se trabaja en la regularidad de [125, (1)] y del corredor. Los otros fallos y los de las puntas exteriores son arbitrarios en potencias. Por [130, (1)] sale (3). El test sobre el nodo malo con su corte sólo lee la cara de entrada salvo el presupuesto de la testigo.

En $Z_A$, al corte indicado ningún óptimo libre de su cara de salida realiza todas las visitas de $A$. Elegimos la canónica de esa cara en el **orden reflejado**. En alguna fila $i$ de $A$ hay una omisión. Por herencia se cumple $O_{i,r_0}(20b)$ de [136, §2] en la banda de $9r_0$ filas centrada en $i$, con $r_0=\lceil\ell^\delta\rceil$, $\delta>0$ pequeño fijo frente a los márgenes. Se completa por un libre de la cara de entrada hasta el corte. Aquí sólo se usa la existencia de la omisión en una canónica, y la banda queda después de las primeras $\lceil3m/4\rceil$ filas posteriores a $f'$.

En $\mathcal E$ el tercio central de la banda de $m$ filas suministra en una lista determinista de $K$ fronteras una separación $T_k(20b)$ en alguna de ellas como en [136, §5], de ancho $U=c w_m/\Lambda^3$ con la convención logarítmica de esa nota. Para $k,i$ fijos ponemos
$$
           R(a)=\{Z_\iota'(a),T_k(a),O_{i,r_0}(a)\}.
$$
Vale [136, (6)] en la forma
$$
       \Pr(R(20b))\le C_\alpha\ell^\alpha(b/D)\Pr(R(2D))
                                    +O_P(\ell^{-P}),\qquad D=\sqrt\lambda .
                                                                    \tag{4}
$$
En efecto se amplifica antes del remuestreo de la banda privada. El rectángulo en las $n_0$ filas siguientes a $k$ de [136, §5] no intersecta ni la banda privada ni la cara de entrada. Con la lista de puntos uniformes se conserva en cada incremento de hasta $\lfloor D\rfloor$ puntos la testigo de $Z_1'$ con su misma propiedad de nodo malo y se aumenta su déficit en a lo sumo $D$. Para $\iota=0$ no hay testigo que retener en esa cara. Las dos entradas separadas y la canónica privada a cortes dados se mantienen del mismo modo. La cuenta de preimágenes y de celdas posibles en la imagen de [136, §5] sólo usa la separación, el corredor y el número de entradas a déficit $2D$ por [119, (3)]. Esto justifica (4) con el nuevo test, pues $20b\le D$ para $\ell$ grande.

Para $R(2D)$ se usa [136, (3)] en la banda privada, con las otras testigos de $Z_\iota'$ y $T_k$ y el presupuesto ampliado $u_0=K's_{r_0}$. Las condiciones aparte del déficit son exteriores a esa banda. En la ley nueva [119, (1)] conserva $Z_\iota'(u_0)$ al cobrar $T_k(u_0)$, porque la testigo del primero sólo requiere datos y cortes anteriores a $k$. Se cumple $u_0\le e$ y $u_0/\sqrt U$ pierde una potencia por los márgenes y la elección de $\delta$. Usando (3) y (4), el costo por fila y frontera queda
$$
       C_\alpha K\ell^{2\alpha}
          \frac bD\,\frac1\ell\,\frac{u_0}{\sqrt U}\,(e/s_m)^{4\iota}
                 +O_P(\ell^{-P}).
$$
La suma en $i,k$ da (2) tomando $\alpha,\delta$ suficientemente pequeños. La condición de casi empate se amplificó conservando las demás pruebas antes de usar (3). No se multiplicaron probabilidades marginales.

### 3. Activación en la inversión derecha

Usamos ahora la orientación y los últimos cruces originales. En la segunda lectura de [336, (2)] se mueve el perfil $F$ por la regla $h$ del indicador de duración a nivel $u$ fijo. Para toda perturbación $Y$ de $F$ de módulo $\le1$, los dos máximos de
$$
            \Phi_g(Y)=\max(C+Y)-\max(C+Y-g)
$$
ocurren en cortes relevantes. Si $Z_A$ no sucede, $\Phi_g(Y)=0$ en todas esas lecturas. Además cualquier cambio de $\Phi_g$ exige $\mathcal E$ por [336, §3]. Se obtienen las mismas condiciones necesarias para una variación entre medias auxiliares, usando el acoplamiento de las modificaciones de [125, §2]. En particular para los errores por nodo malo de [336, §4] se requiere la intersección de (2) con $\iota=1$. Esto cubre tanto el cambio descartado en un nodo como el cotejo final con $F-h$, donde se necesita una punta mala de un intervalo con corte relevante. Para la variación total multiplicada por el máximo de las sumas parciales de pesos de la derecha basta (2) con $\iota=0$. El argumento de [391, §§2–3], con sus cotas de una constante por cambio y la misma cuenta de intervalos con corte relevante, da entonces
$$
       |\mathbb E\Delta-\mathbb E[\widehat S_h D(g)]|
        \le C_\epsilon\ell^\epsilon
                     \frac{b}{s_m}q_H\{(e/s_m)^4+U'_e\}.
$$
Los nombres $D(g)$ y $\Delta$ son los de [336, §3]. Los eventos de (2) sólo se aplicaron en los errores. Se mantienen la inversión izquierda de [391, §3], la duración del prefijo de [349, (3)] y todo el paso final de [391, §4]. Integrando en el nivel auxiliar se obtiene (1). $\square$

---

<a id="capitulo-405"></a>

## [405] Tres correcciones hasta orden 79 sobre 34

Las nuevas estimaciones [400]–[404] permiten rehacer el balance de [392]. El costo crítico de la pareja que cruza una división se cobra ahora sólo al completar los bloques más altos. En la última parte de las alturas basta usar la disjunción necesaria para la resta de dos interacciones. El nuevo límite del cálculo proviene de la malla y del residuo cuando $H$ es comparable a $\ell$.

### 1. Resultado y árbol

Para la forma física por columna de [56] con el centro explícito de [161, §1] y el grupo de [265, (1)], uniformemente en los intervalos deterministas $U$ de esa nota, para todo $\epsilon>0$,
$$
 \boxed{\begin{aligned}
     g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                         -c_{\rm fis}/\ell^2 ,\\
     |g(\ell)-g_3(\ell)|+|T(\ell,U)|
                          &\le C_\epsilon\ell^{-79/34+\epsilon}.
 \end{aligned}}                                                     \tag{1}
$$
Se admite $0<a<72/89$ fijo con esas tres correcciones en la altura y en las cartas del campo de [375, §5].

Usamos $M=\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno con duración $M\ell$, la convención de anulación conjunta de [117] y el bloque de $R_*=2^{\lfloor5\log_2\ell\rfloor}$ filas de [392, §1], centrado en un intervalo de [265]. En el árbol diádico de [400, §3] tomamos
$$
 \begin{gathered}
     \Gamma=25/51,\quad q=11/6+\Gamma=79/34,\qquad
           P_H=H\ell^{-q},\qquad q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},\\
       H_0=2^{\lfloor(1-3\Gamma/2)\log_2\ell\rfloor},
       \qquad R_{\rm alto}=2^{\lfloor(1+3\Gamma)\log_2\ell\rfloor}.
 \end{gathered}
$$
El precio por fila al aproximar la pérdida $v(\ell)$ con la suma de medias de costos a altura $R_{\rm alto}$ dividida por $R_*$ es $1/(\ell s_{R_{\rm alto}})\asymp\ell^{-q}$ a pérdidas arbitrarias por [340, (3)]. El precio de hojas y parejas en [400, §3] también queda cubierto. Probaremos para cada padre de tamaño $2H_0\le H\le R_{\rm alto}$ con hijos $A_1,A_2$, $r_*=\max A_1$, para todo $\alpha>0$,
$$
            |\mathbb E(\delta(A_1,A_2)-Z_{r_*})|
                                  \le C_\alpha\ell^\alpha P_H .     \tag{2}
$$
Fijamos
$$
 \begin{gathered}
       x=\log_\ell H-1\in(-25/34,25/17],\qquad
       y=3(x-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,\\
       u=\min(x,0),\qquad p=\max(x,0)/2,\qquad Q_H=\ell^u .
 \end{gathered}
$$
Por [129, (3)] hay tres interacciones de grupos separados con signos $+,+,-$, y una esquina con signo positivo. Para $x\le0$ la esquina menos la pareja se trata por [400, (3)] y su §3. Para $x>0$ se puede pagar la pareja por separado. Hasta $x=99/100$ inclusive se aplica a la esquina [252, (2)] como en [392, §1] con $\zeta=1/100$, $\iota=1/1000$. De ahí hasta $x=25/17$ aplicamos [403, (2)] con $\rho=3/4$, $\eta=\gamma=1/1000$, posible porque $1+25/17<2+2\rho/3-\eta$. El término $\ell^{-5/2} l^{5/3}$ tiene potencia relativa $5y/3-x+\Gamma=0$. Las otras potencias relativas en los dos tramos positivos son a lo sumo
$$
       -2+2\iota+5/6+\Gamma<0,\qquad
       -2+2\gamma+2\rho+5/6+\Gamma-99/100<0 ,
$$
respectivamente. Falta la cota para los tres pares separados.

### 2. Geometría determinista y pasos

En cada uno de los tres pares $A,J$ las longitudes están en $[7H/16,H/2]$ y el hueco inicial mide $l$ o $2l$. Elegimos $f$ en el centro del hueco utilizado, con redondeo inferior, y $m\asymp\ell^{1+Y}$ filas libres a cada lado. Los extremos lejanos quedan a distancia $\le2H$. En cada resta $f$ y $m$ son comunes a ambos términos. Usamos los siguientes casos, ensayando ambas reglas en los extremos de transición.

* **Baja, $x\le-4/11$.** Directamente usamos el hueco inicial, $m=\lfloor l/4\rfloor$, $Y=y$.
* **Etapas y alejada, $-4/11\le x\le3/10$.** Tomamos $Y_*=u-1/200$. Se tiene $-13/25<y<Y_*<u$ con márgenes fijos. Aplicamos [374, (2)] con las retiradas de [392, §2] desde $R_0=l$ hasta el último $R_j=2^j l\le\ell^{1+Y_*}/16$. Cada vez se quitan las $R_j$ filas finales del grupo izquierdo restante. Para la resta se usa el hueco anterior a esa retirada, de ancho $R_j$ o $R_j+l$, con $m=\lfloor R_j/4\rfloor$ y $Y=y+j\log_\ell 2$. Para el par alejado final se usa el hueco final con $m$ la cuarta parte entera de la última longitud retirada y $Y=Y_*$.
* **Resta y alejada altas, $x\ge3/10$.** Se retiran de una vez las $R=\lfloor\ell^{1+y+\lambda_*}/16\rfloor$ filas finales del grupo izquierdo, donde
$$
   \lambda_*=
      \begin{cases}
         3/25,&3/10\le x\le2/5,\\
         1/5,&2/5\le x\le25/17 .
      \end{cases}
$$
Se tiene $0<y+\lambda_*<x$ con márgenes fijos. Para la resta se usa el hueco inicial con $m=\lfloor l/4\rfloor$, $Y=y$. Para la alejada se usa el hueco final con $m=\lfloor R/4\rfloor$, $Y=y+\lambda_*$.

En las dos reglas de retirada se han quitado en total $o(H)$ filas y los grupos finales aún tienen longitudes en $[H/4,H]$. La condición de distancia a la frontera de [389] en las etapas vale con $f-\max A\le2R_j$ para el grupo que se va a acortar.

Denotamos por $g_*$ la potencia ahorrada en la malla,
$$
  g_*=
     \begin{cases}
          p,&\text{restas de las etapas},\\
          (x-y-\lambda_*)/2,&\text{resta alta},\\
          0,&\text{demás términos}.
     \end{cases}
$$
Usamos $b=\lceil\ell^\xi\rceil=B$ y cargos nulos para $x\le0$. Para $x>0$ tomamos $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$ y $B=b+\lceil C(1+q_H)\rceil$ con $C$ suficientemente grande. En las etapas positivas y su par alejado se usan los cargos de [126, §4] con [138, §1], iguales en ambos términos de cada resta. En los dos problemas de la zona alta usamos [340, §4] y [373, §§2–3].

Salvo en la **resta alta para $x\ge23/17$**, que estimaremos sin malla, tomamos orden $n=64$ y las potencias
$$
 \begin{gathered}
   \sigma=5/6+Y/3,\qquad \Delta=\Gamma+u-Y/3,\qquad
        a_d=(\Delta-g_*)/4,\quad a_e=1/10,\\
       D=\sigma-a_d,\qquad z=p+5/6+x/3-2D,\qquad
                d=s_m\ell^{-a_d-\theta},\quad e=s_m\ell^{-a_e}.
 \end{gathered}
$$
La malla de $e$ sólo se necesita para las interacciones **que no son restas altas** en
$$
                  -8/17=1-3\Gamma\le x\le6\Gamma-2=16/17.          \tag{3}
$$
Para $\theta,\xi>0$ suficientemente pequeños las hipótesis de los pasos de §3 se cumplen con márgenes de potencia. En efecto se verifican las siguientes desigualdades antes de esas pérdidas, por los cálculos afines de §4,
$$
 \begin{gathered}
    1+Y>1/4,\quad Y\le x,\qquad 3(1+Y)\ge 1+x+1/2\quad (x\le0),\\
    a_d\ge0,\qquad z\le-1/51,\qquad D>\max(1/2,p).
 \end{gathered}
$$
En los usos de $e$ se cumple $\sigma-a_e>\max(1/2,p)$. Para la baja en (3), las etapas y su par alejado se tiene además $\min(D,\sigma-a_e)>\max(1/2,2p)$ y $Y<1/5$. Así se admiten topes $B$ en esa parte. En la zona alta se trabaja con el pago en la entrada, $B=o(s_M)$ y margen de los pasos sobre $2b$. Para la resta sin malla se tiene $\sigma>p$.

### 3. Costos

En todo lo que sigue se acota el módulo de una media y los precios admiten pérdidas arbitrarias de potencia. Sea
$$
   L_H=b^2 Q_H^2/s_m,\qquad T_d=b s_H/d^2,\qquad
   T'_e=s_H/e^2,\qquad W_H=q_H Q_H H^{-1/3}b/s_H .
$$
Para las interacciones con malla distintas de la resta alta partimos de [392, (4)],
$$
 \begin{aligned}
  &T_d(d/s_m+T_d) q_H(Q_H H^{-2/3}+1/s_H)\\
  &\qquad+\ell^{-g_*} L_H\{(d/s_m)^4+b/d+T_d^n\}+W_H .            
 \end{aligned} \tag{4}
$$
Para la baja y los pares alejados con $x\le0$ es [348, (7)], para el alejado de las etapas con $x>0$ es [156, (1)] con [346, (6)] en el primer orden. Para el alejado alto se usa [340, (4)] con la misma mejora de las sumas simples por [346, (6)]. La regla de pago anterior a la banda verifica [338, §1] como en [340, §4]. Los cambios en (4) son los siguientes.

**Etapas.** En las restas de las etapas se usa [389, (1)], con la sustitución únicamente en el producto $T_d(d/s_m) q_H Q_H H^{-2/3}$,
$$
                        Q_H\ \longmapsto\
                \ell^{-p+\min(0,(x+2Y)/3)} .                       \tag{5}
$$
Se conserva $\ell^{-p}$ en el costo de malla y se puede soltar en el producto con $1/s_H$. La razón de amplitudes es de orden $\ell^{-p}$ pues $R_j\le\ell$. El soporte que se usa en (5) es $\min(1,q_H(R_j/H)^{2/3})$.

Para $0<x\le3/10$ se tiene $y>-2/5$ con margen y rigen las hipótesis de [389]. Para $-4/11\le x\le0$ basta la extensión del punto 3 de [392, §3] con $H\ge\ell^{63/100}$ y $R_j\ge m\ge\ell^{12/25}$. La justificamos. El presupuesto de todo el prefijo de [389, §2] sigue cubierto por $\ell^{9/20}$ y la duración en las subbandas desde $\ell^{1/30}$ por [08, (2)]. La prueba para filas a distancia $>\ell^{1/20}$ de la última exigencia admite las mismas bandas de radio $\ge\ell^{1/30}$ pues $m\ge\ell^{12/25}$. Cerca de ella se usa el déficit local $\ell^{1/10}$ en la banda de radio $\lfloor R_j/40\rfloor$ por [138, (1)], pues $R_j\le\ell$. El precio adicional de esta parte en [389, §2] es $\le C\ell^{1/20+4/10}/R_j\le C\ell^{-3/100}$. Para las listas con déficit $K s_H$ de esa sección, $K$ polilogarítmico, [119, (3)] sólo requiere una potencia de margen de $H$ en la raíz. En [389, §3] se mantiene $m\le R_j\le H$ y en ambas escalas valen [338] y [346] con los pasos de §2. Para los demás precios se usan [368, §4], [136], [348, §5] y [391], con $m^3/H\ge\ell^{1/2}$ a constante fija y los márgenes de §2. Los argumentos de selección en [152] y [339] usan los mismos desplazamientos nulos en las puntas de la malla. No se requiere aquí un cambio positivo de cargo. Quedan verificados (5) y el precio de malla para estas etapas.

**Soporte.** Para $x\le0$, sólo en el término $T_d(d/s_m)q_H/s_H$, mantenemos el precio de soporte para la suma simple. Para $x\le-1/2$ multiplicamos por el segundo argumento del mínimo de [390, (3)] con $P=q_H$ y para $-1/2\le x\le0$ por $Z_H(q_H)$ de [372, (3)]. En una resta de etapas esto se justifica exactamente como en [392, §3]. El soporte de la suma simple recortada está cubierto por la existencia de una ventana con cambio y su probabilidad es $\le C_\alpha\ell^\alpha q_H$ por [389, (2)] con la extensión precedente. Se aplica [372, (3)] a los indicadores con signo de sus niveles con la selección que retira $p_0=\max J-f+m$, como en [389, §4]. Cada indicador tiene ese mismo precio de soporte y en el sumando $H^{-2/3}$ se mantiene la integración del soporte que da (5). La razón de amplitudes para $x\le0$ es uno. Estas aplicaciones usan [348, §5] y los dos márgenes de al menos $m$ filas en el test, sin insertar en él el evento de buena geometría.

**Duración.** En el rango (3), en lugar de $W_H$ en (4), se usa
$$
 \begin{aligned}
   &W_H T_d+q_H H^{-1/3}\bigg[
      \frac b{s_m}\{Q_H(d/s_m)^4+Q_H(e/s_m)^4+U_d+Q_H U'_e\}\\
   &\hspace{40mm} +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\bigg],\\
   &\qquad U_d=T_d(d/s_m+T_d),\qquad U'_e=T'_e(e/s_m+T'_e).
 \end{aligned}                                                       \tag{6}
$$
En el primer orden se toma la suma simple sin seleccionar en el producto con la duración antes de introducir la selección para el residuo. Para $x\le0$ se aplica [404, (1)], para las etapas y su alejado con $x>0$ se usa [391, (1)], y para el alejado alto [402, (1)]. En las restas de etapas estos costos se cobran para cada término por separado. En órdenes desde dos se usa [156, (7)] con las extensiones de [348, §5] o [340, §4]. Así se obtiene (6) al aplicar $|\kappa_{\sqrt\ell}p'(\ell)| w_H\le C q_H H^{-1/3}$ como en [392, §3].

**Resta alta.** Como $R\ge\ell$ para $\ell$ grande, en $3/10\le x\le23/17$ usamos [401, (2)] con los dos pagos de entrada de [373]. Esto cambia (4) a
$$
        \ell^{-g_*}\big[T_d q_H(H^{-2/3}+1/s_H)
                + L_H\{(d/s_m)^4+b/d+T_d^n\}+ W_H\big].           \tag{7}
$$
No usamos (6) aquí. Para $x\ge23/17$ basta el precio
$$
                              \ell^{-g_*} L_H .                     \tag{8}
$$
En efecto aplicamos [373, §§2–3] hasta construir $g^\pm$ con $|g^\pm|\le b$, $|g^+-g^-|\le b_0$, donde $b_0=\lceil\ell^\xi(1+\sqrt{q_R})\rceil$. Esa construcción no requiere los pasos de malla ni $T_d\le1$. Sólo usa los márgenes de alturas de [373, §2], $B=o(s_M)$ y la regularidad de los centros de [340, (1)]. En el acierto la diferencia de interacciones es
$$
               2\{\Phi(C_f-g^-)-\Phi(C_f-g^+)\}
$$
por [373, §5]. El módulo es $\le2b_0$ por la norma uniforme y la definición de $\Phi$ en [126, §2]. Se requiere asimismo la disjunción a derecha de [373, (4)] en la banda de $m$ filas, de precio $K b/s_m$ por [119, (2)], pues $b/s_m$ pierde una potencia. Con $b_0/b\asymp\ell^{-g_*}$ se deduce (8). En todo el cálculo se integran las excepciones usando el número polinómico de términos, los topes y los momentos del total de marcas.

### 4. Verificación de las potencias

Dividimos por $P_H$ y omitimos momentáneamente $\xi,\theta$ y las pérdidas arbitrarias. Usamos los exponentes de [392, §4],
$$
 \begin{gathered}
  J=z+5/6+\Gamma-a_d,\qquad I=J+u-2(1+x)/3,\qquad
  J_2=J-5/6-x/3,\qquad K_2=2z+5/6+\Gamma,\\
  w=\Gamma-1/3+(u-p)/3,\qquad
  E=\Gamma-1/3+p-(x+Y)/3,\qquad z_e=5/6+x/3-2\sigma+2a_e .
 \end{gathered}
$$
Así $L_H/P_H$ tiene exponente $\Delta$, $T_d$ tiene $z$ y $T'_e$ tiene $z_e$. Escribimos $Z$ para cada potencia de [390, §2] si $x\le-1/2$, es decir $1/4+3x/4,-1/6+x/3,x$, y para $3x/4,-1/2-2x/3,-1/6+x/3,x$ en $[-1/2,0]$. Los máximos en las clausuras se dan en la tabla. El término de suma simple directa con $I$ se desglosa por regla de geometría.

| Uso | Potencia relativa | Máximo |
|---|---|---|
| Paso de malla | $z$ | $-1/51$ |
| Nodo malo | $\Delta-4a_d-g_*$ | $0$ |
| Vecino | $\Delta+p-D-g_*$ | $0$ |
| Resto | $\Delta+64z-g_*$ | $-262/255$ |
| Simple baja | $I$ | $-1/330$ |
| Etapas | $I-p-u+\min(0,(x+2Y)/3)$ | $-1/34$ |
| Alejada por etapas | $I$ | $-7/40800$ |
| Alejada alta | $I$ | $-1/120$ |
| Simple con soporte | $J_2+Z$ | $0$ |
| Simple restante | $J_2$ | $0$ |
| Desde orden dos | $K_2-2(1+x)/3+u$ | $-1/34$ |
| Desde orden dos | $K_2-5/6-x/3$ | $-2/51$ |
| Resta alta | $J+a_d-2(1+x)/3-g_*$ | $-7/1020$ |
| Resta alta | $J_2+a_d-g_*$ | $-37/850$ |
| Resta alta, duración | $w-g_*$ | $-47/1275$ |
| Resta final | $\Delta-g_*$ | $0$ |
| Duración directa | $w$ | $0$ |
| Duración desde orden dos | $w+z$ | $-19/102$ |
| Duración simple | $E-4a_d+u$ | $-2/15$ |
| Duración simple | $E-4a_e+u$ | $-37/255$ |
| Duración simple | $E+z-a_d$ | $-4/85$ |
| Duración simple | $E+2z$ | $-4/17$ |
| Duración simple | $E+z_e-a_e+u$ | $-24/85$ |
| Duración simple | $E+2z_e+u$ | $-158/255$ |
| Duración simple | $\Gamma-1/6+z_e$ | $-7/85$ |
| Duración simple | $\Gamma-1/3+x/3+z_e$ | $-83/510$ |
| Duración simple | $\Gamma-2/3$ | $-3/17$ |

Para las restas de etapas, a $x$ fijo las pendientes respecto de $Y$ de $D,z,J,E,z_e$ son $5/12$, $-5/6$, $-3/4$, $-1/3$ y $-2/3$, respectivamente. En el término con (5) la pendiente adicional es a lo sumo $2/3$, y en los que contienen $-4a_d$ la suma es constante. Por tanto los costos se acotan en $Y=y$. Para los márgenes se prueban ambos extremos $y,Y_*$. Los redondeos y la posición de la última retirada contribuyen $O(1/\log\ell)$ en las potencias, es decir factores constantes. Con los dos casos en las fronteras y cada argumento del máximo de potencias $Z$ por separado las funciones son afines por tramos. Basta sustituir
$$
    -25/34,\ -1/2,\ -8/17,\ -4/11,\ 0,\ 6\Gamma/11,\ 3/10,\
                2/5,\ 16/17,\ 23/17,\ 25/17 .
$$
El punto $6\Gamma/11$ es el cero de $x+2y$ y $23/17$ es el cero de $\Delta-g_*$ en la resta alta con $\lambda_*=1/5$. El programa `balance_405.py` verifica en racionales estos máximos, los márgenes de §2 y las cuentas de la esquina. En particular el extremo de la resta por malla se prueba con $a_d=0$ antes de agregar $\theta$.

Fijado $\alpha>0$ suficientemente pequeño se eligen $\theta,\xi$ positivos y después las pérdidas de las entradas de modo que se mantengan todos los márgenes estrictos, $z+\xi+2\theta<0$ y el aumento de las potencias de costo sea menor que $\alpha/2$. Se usan exponentes fijos y grados acotados. Cada padre sólo requiere $O(\log\ell)$ términos, lo que da (2) al absorber las pérdidas.

### 5. Forma y campos

La identidad de [117, (1)] resta la interacción de la suma de costos de los hijos. Por (2), sumando en los $R_*/H$ padres de cada altura y dividiendo por $R_*$ se tiene el costo por fila $O_\epsilon(\ell^{-q+\epsilon})$ si se eligió $\alpha<\epsilon/2$. Las parejas se cuentan como en [400, §3], de modo que [265, §2] da
$$
      v(\ell)=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
Por [143, (1)] y [160, (1)] queda $c_{\rm fis}=c_{\rm ind}-J_*>0$ en el término de orden dos de la pérdida, restado en la forma. La identidad [265, (2)] con $j(\ell)-J_*=O_\epsilon(\ell^{-1/2+\epsilon})$ implica la cota de $T$ en (1). Sigue sin identificarse el coeficiente total de orden cinco medios.

En el régimen $k,\ell=t/k\to\infty$ con $k\le\ell^\nu$, $\nu\ge1$ fijo, la altura entre semilla y plano con centro $kg_3(\ell)$ y divisor $\sqrt\ell k^{1/3}$ tiene, por [75, (1)] y [63, (1)], distancia de Kolmogórov a Tracy–Widom GUE a lo sumo
$$
          C_{\epsilon,\nu,\gamma'}
             (\ell^{-\gamma'}+k^{-2/3}
                           +k^{2/3}\ell^{-48/17+\epsilon}),
                           \qquad 0<\gamma'<1/2 .
$$
Por separado se usa [115, (2)] para $\widehat b_\ell=1+\ell^{-1/2}+\kappa\ell^{-2}$. Como en [375, §5], los cambios de centro en los campos de [326, (2)–(4)] con $T=K\ell$ cuestan en sus unidades, en cada compacto de $s<t$,
$$
           C_{\epsilon,\mathcal C}
                 (K^{2/3}\ell^{-48/17+\epsilon}
                                   +K^{1/3}\ell^{-2+\epsilon}) .
$$
Se conservan las opciones de perfiles y extremos de [375, §5] y los índices efectivos en ambos centros de los tiempos físicos. Para $K,\ell\to\infty$ y $K\le\ell^\nu$ con $\nu<72/17$ fijo se obtiene por [87] la convergencia uniforme en probabilidad en compactos al directed landscape en perfiles y visitas y a su reflexión espacial en los tiempos físicos. En particular $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ con $0<a<72/89$ fijo basta en la respectiva formulación. Sigue abierta la igualdad para las tres correcciones. $\square$
