# El problema y la demostración

## De un reloj a un campo

En una fila de altura $h_i$ cada llegada de un reloj de Poisson de tasa uno reemplaza la altura por $1+\max(h_i,h_{i-1})$. Los relojes de las filas enteras son independientes. La regla describe la deposición balística unilateral, que abreviaremos OSBD. Una marca hace posible un avance a la derecha y también remunera al camino que permanece en la fila. Esta coincidencia entre oportunidad de movimiento y premio determina la estructura de las dependencias.

El modelo de Groisman, Ramírez, Saglietti y Zaninovich se escribe $\mathrm{BD}^{\sharp}$ en (2) de su trabajo citado en la bibliografía. Con una semilla de altura cero en la columna 1 y todas las demás alturas iniciales iguales a $-\infty$, extender las filas a la izquierda conserva la dinámica de todas las columnas positivas. Su teorema 1.1 da en particular el límite de Tracy y Widom para la semilla cuando $k\to\infty$ y $k=o(T^{3/7}(\log T)^{-6/7})$. La pregunta que abordamos es qué sucede cuando $k$ crece proporcionalmente a $T$.

Hay dos preguntas diferentes sobre una semilla. La primera pide la altura a una distancia prescrita. La segunda pide todas las alturas que producirían semillas en distintos lugares y tiempos, usando los mismos relojes. En la segunda importan las correlaciones entre los premios, la composición en tiempos intermedios y la conducta de los caminos lejos de los puntos de observación. La ley de una sola altura se obtiene al final por evaluación del campo.

Trabajamos en la zona de alcance macroscópico estricto. Una semilla en la primera columna se lee en la columna $k$ a tiempo $T$ con desplazamiento $k-1$. La dirección $c=(k-1)/T$ se mantiene en un compacto de $(0,1)$. No se toman aquí límites hacia los bordes. La uniformidad en un parámetro significa que las cotas son comunes en cada compacto interior y que se admiten sucesiones deterministas de parámetros. El acoplamiento simultáneo de todo un continuo de direcciones no forma parte de la conclusión.

## Teorema principal

Denotemos por $H_{s,t}(i,j)$ el premio máximo desde la fila $i$ en $s$ a la fila $j$ en $t$, con valor $-\infty$ si el destino es inaccesible. Usamos $H^+=\max(H,0)$ para leer valores reales. Sea $v$ la velocidad de crecimiento desde la recta de alturas $-ri$ y $G$ la forma de la semilla por unidad de tiempo.

**Forma y equilibrio.** En el intervalo de precios interiores $I=(-\infty,r_*)$, la función $v$ es dos veces continuamente diferenciable y $v''>0$. La aplicación $v'$ lleva $I$ biyectivamente sobre $(0,1)$. Para $c=v'(r)$ se cumplen
$$
             G(c)=v(r)-cr,\qquad -G'(c)=r,\qquad
             G''(c)=-1/v''(r).
 \tag{Forma-interior}
$$
Las secantes de $v'$ en compactos interiores están acotadas por arriba y separadas de cero. En la ley de equilibrio $\mu_r$ de los gradientes enteros $h_{i-1}-h_i$ de media espacial $r$, a un tiempo ordinario, existe
$$
        \chi(r)=\lim_{n\to\infty}
          n^{-1}\operatorname{Var}_{\mu_r}(h_0-h_n)\in(0,\infty).
 \tag{Coeficiente-espacial}
$$
Es continua y localmente acotada con su inversa. El perfil de $h_i-h_0+ri$, con espacio dividido por $n$, altura por $\sqrt n$ e interpolación lineal, converge a un browniano bilateral de varianza $\chi(r)$ por unidad de espacio, anclado en cero. A precios móviles convergentes se toma el coeficiente del precio límite.

**Campo.** Definimos las unidades positivas por
$$
              \sigma^3=\tfrac12 v''(r)\chi(r)^2,\qquad
              \tau=2\sigma^2/\chi(r).
 \tag{Unidades-KPZ}
$$
En $s<t$, para
$$
  i=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
  j=\lfloor cTt+\tau T^{2/3}y\rfloor,
$$
el campo
$$
   \frac{H_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{\sigma T^{1/3}}
$$
tiende al paisaje dirigido, el *directed landscape*, en el sentido siguiente. Se interpola multilinealmente con $H^+$ en una malla de las cuatro variables de paso diádico entre $T^{-1/10}$ incluido y $2T^{-1/10}$ excluido, asignando cero al campo en los vértices con $s\ge t$. La ley de la interpolación converge en la topología uniforme sobre compactos de $s<t$. En cada uno de esos compactos, la probabilidad de algún fallo de acceso en los valores crudos es exponencialmente pequeña en $T$. La distancia uniforme entre los crudos y la interpolación tiende a cero en probabilidad, asignando distancia infinita a un fallo para el premio sin piso. La fórmula precisa en leyes es (Paisaje). En particular se trabaja con campos continuos bien definidos en la aproximación.

**Semilla.** Con la dirección exacta $c=(k-1)/T$, la distribución de
$$
             \frac{H^+_{0,T}(0,k-1)-TG(c)}{\sigma(r)T^{1/3}}
$$
converge a Tracy–Widom GUE, uniformemente en el umbral de la distribución y en compactos interiores de direcciones. También hay convergencia de momentos de cada orden fijo y se puede usar el premio crudo condicionado al acceso. La curva en la variable terminal es Airy dos menos la parábola en las coordenadas de (Campo-OSBD).


## Orden de las dependencias

**Geometría y equilibrio.** La representación (Caminos) conduce al par dual de velocidades. Para deducir (Inversas) hay que excluir tanto una pluralidad de precios de apoyo como una pluralidad de direcciones a un mismo precio. Entre ambas exclusiones se construyen los equilibrios y se analiza la respuesta a agregar una marca. El aporte de todas las respuestas tiene media conocida aun con los relojes posteriores fijados.

**Cotas difusivas.** Las dos maneras de actualizar filas vecinas llevan a un área $I_{ab}$. Su masa integrada mide cuánto puede afectar el orden de esos cobros a dos valores terminales. Un primer conteo de niveles no basta para pagar amplitudes grandes. Se lo complementa con dos aumentos de la intensidad de Poisson, una comparación de caminos y (Contacto). Las cotas de momentos de (Difusivo) y la cota inferior de (Piso) preceden a la existencia de un límite de la varianza por sitio.

**Escala sin curvatura supuesta.** Para medir la separación de velocidades usamos $w_h(r)=v'(r+h)-v'(r-h)$. La prueba de (Duplicación) permite definir una unidad $B_T$ por $T w_{1/B_T}(r)=B_T^2$ para $T$ grande y un radio $R_T=B_T^2$. Antes de identificar la segunda derivada sólo se usan las comparaciones de (Reloj). En estas unidades se construyen los puentes, la compacidad y las estimaciones de caminos disjuntos.

**Regreso desde el contacto.** En (Sesgo) se integra un punto con peso $I_{0n}$. La ley del entorno de ese punto cambia con $n$. Un empalme dentro de dos celdas permite comparar la etiqueta que mide la parte discreta del área. Cada intento preserva las dos transiciones marginales al promediar su indicador. La identidad (Unidad) devuelve el perfil a la ley ordinaria. En (Transporte) se desplazan a la vez el intervalo de actividad y las filas de observación. Al combinar (Flujo) y (Lista-perfil) con ese transporte se obtiene (Identidad-normal) para alturas puntuales. Un test lineal identifica la varianza, y la comparación gaussiana sobre mallas crecientes da (IB) con control del error.

**Recuperación de la curvatura.** Al variar la pendiente a tiempo y sitio fijos aparece una convolución gaussiana. El signo de la medida que se convoluciona en (Mezcla-positiva) permite comparar errores relativos aunque se desconozca el tamaño de la segunda diferencia de $v$. La suma de los errores en (Comparación-relativa) conduce a (Curvatura) y luego a (CU). Si se conceden desde el comienzo las dos cotas de secantes de (CU), la sección dedicada a esa hipótesis da otra recuperación de la segunda derivada por errores absolutos.

**Identificación.** La composición y el ajuste dejan por determinar la ley de cada límite. Comparamos su acción en perfiles brownianos con la del paisaje de referencia, conservando el nivel común de altura. Se lee el par de entrada y salida en dos orientaciones. Los recortes y el control de contactos simultáneos entre barreras dan un error por losa de duración $d$ que se puede sumar en orden $d^{-1}$ losas. La comparación incluye la inversión (Adj) del par con el nivel global. Se pasa a listas deterministas de espigas. Para identificar las correlaciones entre distintas entradas se hacen evolucionar juntas varias componentes del horizonte estacionario. Un segundo intercambio de intervalos cancela el término lineal en los casos de incompatibilidad. Inclinando los datos se recupera la ley conjunta de cada hoja. Así se obtiene (Paisaje). Para la ley (GUE) ya es suficiente la transición de una sola espiga.

Este recorrido evita invocar el desarrollo cúbico de las presiones. Su identificación numérica no es una premisa para la curvatura, el perfil browniano o el paisaje. Los refinamientos de tasas y las aplicaciones a otras condiciones iniciales se separan de la demostración de la semilla.

## Convenciones de lectura

En toda composición se conserva la prohibición de acceso del premio crudo. Una cota en norma con piso requiere controlar por separado ese fallo si se la usa en una construcción de caminos. Las observaciones del equilibrio son ordinarias, salvo los muestreos explícitos por inserción, por respuesta o por área. Las traslaciones físicas son enteras en la fila y reales en tiempo. Las constantes $C,d$ en cotas pueden cambiar entre fórmulas y dependen del compacto y de los parámetros declarados fijos. Los símbolos locales, en particular $j$ para una fila o para la velocidad $v(r)$, se especifican al introducirlos. Los rótulos entre paréntesis remiten a las fórmulas y a los argumentos que las contienen.

