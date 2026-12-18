# Dictámenes y pruebas descartadas para los saltos en el horizonte

## 1. La oscilación de varias escalas

Dictamen independiente favorable para [varias escalas](varias.md). Las variables $Y_j$ se leen en los precios de la franja, incluso si la prueba de su cota de probabilidad usa comparadores auxiliares. Se comprobaron el cambio de pendiente entre celdas, la suma de los logaritmos y la penalidad $-k_* D_k |z_k-z_{k-1}|/s_k$. Los coeficientes de la contracción se eligen antes de $b$ usando Young con un error aditivo que puede depender de $b$. Se verificaron los rangos de (TuboLosa) para niveles proporcionales a $m^4$ y $(a m)^{2/3}$, la propiedad de prefijos y la cancelación de la entrada al controlar las oscilaciones.

**Intento descartado.** Aproximar todas las oscilaciones conjuntamente por (IBFuerte) con primer tamaño $w$ daría una excepción $O(w^{-a})$. La estimación nueva admite $m\le A\log w$ y una excepción $O(e^{-p m})$ con $p$ arbitrario, ajustando las constantes interiores. La distinción importa al sumar sucesos sobre todas las subdivisiones de un intervalo de pendientes.

## 2. Un salto dominante

Dictamen favorable para [masa](masa.md). Se precisó la pertenencia de los orígenes a $W$. Se verificó que $D/\sqrt R=O(z^{3/20})$ permite localizar y aplicar (RamasD) dividiendo en cajas de radio fijo. Se mantiene la partición fina al contar los adelantamientos. Para el costo de las escalas sirve el parámetro $6p\log b$ en (OscilacionesJuntas). Las tres potencias de costo para la cuenta son $137/120$, $11/8$ y $7/3$. La estabilización de las cuentas permite pasar por Fatou al límite diádico.

## 3. Convergencia del proceso de todas las pendientes

Dictamen independiente favorable para [malla](malla.md) y [proceso](proceso.md). La localización aplica (Corte) antes de restringir los ensayos diádicos de [equilibrio local](../equilibrio_local.md). El radio obtenido es de orden $Q^3 T^{2/3}$. Para el fallo sirve el orden $6000$ en los momentos de (BaseComun). Las potencias en los errores de amplitud y probabilidad tienen holgura sobre las anunciadas. Se precisó el sentido de las intersecciones de sucesos en la referencia. Se verificaron los extremos del intervalo de índice, la interpolación y la conjugación de los cambios por el factor de escala para tiempos reales.

## 4. Cuatro puentes y dos diferencias

Dictámenes independientes favorables para [cuatro puentes](cuatro.md) y [dos paradas](paradas.md) por una parte y para [contacto doble](contacto.md) por otra. Se añadió la justificación del uso de (LibresArriba) con constante de oscilación polinómica en $A$ y se explicitó la condición de soporte completo. Se verificaron la cancelación de las dos brechas internas en el determinante de cuatro puentes, la entrada común y la dominación hasta un tiempo breve uniforme en las brechas terminales. El fallo de regularidad se carga una sola vez, tras integrar sobre las partes disjuntas del pasado. Para trasponer la segunda hoja antes de aproximar se requiere la simetría adicional de Dauvergne y Virág. Se verificaron el sentido de comparación de los incrementos hacia atrás, la independencia de los tres ensayos necesarios con horizontes, el redondeo de las dos paradas por separado y el orden de los dos usos de Portmanteau. La cota por celda es de la referencia continua.


## 5. Intercambio de cuatro consultas

Dictamen independiente favorable para [cortes](cortes.md) e [intercambio](intercambio.md). En la normalización del corte final la separación se amplía y el déficit se multiplica a lo sumo por $A^{20/3}$. Se verificó que el término positivo de la prueba fresca de cercanía es $O(A^2r^{-7/2})$ frente a $\kappa m$ de orden $r^{-15/2}$. El margen de tiempo $c_0 A^{-9}$ permite los dos intervalos de contradicción. Los dos máximos aproximados hacia $b$ se obtienen con la misma celda y para las dos entradas, aun si sólo una da la diferencia no constante. La elección de $\alpha$ es posterior a todos los grados. Se controlan los trayectos discretos en los dos lados de las marcas.


## 6. Límite de una sola comparación y alternativa

La condición $L_T\ge r^{-1000}$ de (Intercambio) sólo cubre resoluciones hasta una exponencial en una potencia de $\log T$. Aplicada a [saltos §2 del tomo II](../paisaje/saltos.md) permite una mejora de (Pequena) en ese rango, pero una unidad en un bloque de longitud $n$ cuesta $1/\sqrt n$ en el perfil. Un único acoplamiento de todos los precios en norma uniforme en una caja fija no permite usar la cota a esa escala.

Un intento multiescala en cada anillo temporal es fijar dos semillas extremas que encierren a todos los orígenes posibles. Eso fuerza una diferencia no constante en caso de disjunción, pero no da la prueba del máximo de su suma. Desde el centro, para comparar por abajo a la izquierda sirve la semilla derecha, mientras que para comparar por abajo a la derecha sirve la izquierda. El ensayo de cuatro líneas posterior al contacto requiere la misma entrada cuya diferencia aumentó.

La alternativa es revelar las dos regiones exteriores **antes** de examinar cada anillo. En cada cara se conserva el precio real prolongado hasta la frontera exterior para el camino derecho. Se lo recorta a un radio controlado y se añade una semilla estrictamente exterior sólo a la izquierda. La comparación en el borde interior del anillo usa los dos extremos prefijados de una celda, extremando los caminos para encerrar los dos originales. Si en el límite se pierde la variación entre la semilla y el perfil recortado, el cruce de los dos óptimos de consultas intercambiadas fuerza contacto en un intervalo. La exclusión cualitativa en el prelímite basta al fijar primero la razón de escalas. El precio del centro se controlará por separado, sin incluir esa región entre los relojes leídos en el ensayo de anillo.


## 7. Razón fija en cada anillo

Dictamen independiente favorable para [anillo](anillo.md). Se explicitaron el tratamiento de la semilla fuera de los hipógrafos, la disjunción lateral y el uso de las dos simetrías (14.1) y (14.2) de Dauvergne y Virág. Se revisó que la unicidad hace falta sólo para cuatro consultas prefijadas por franja. La exclusión de solapamiento con disjunción discreta usa (SinParCercano) para la trayectoria auxiliar, primero en un intervalo racional interior, bajando la tolerancia después del límite de la duración y retirando a continuación el piso de premio. La elección de $S_0$ se hace con $\lambda$ fijo.


## 8. Escalas alrededor de un centro

Dictamen independiente favorable para [radios](radios.md) y [centro](centro.md). En el módulo basta una unión de orden $r^{-7-2a}$, con corrección de dirección $O(r^{-3-a}T^{-1/3})$. En (SustraerForma) se comprobó la validez de las celdas para $S_N\ge r^{-97}$. Los $U_l$ se definen en los relojes de franjas disjuntas sin condicionar en el acceso. La suma de coeficientes de la cuerda es $(2^{2/3}+2^{1/3})/3<1$. Para (EscalasCentro) sirve $b>4p\log 2/\beta$ y un orden de momento de $U_i^2$ mayor que $b C_\mu$ y que $2(b+1)/(\zeta\log 2)$, fijado antes de $J$.


## 9. Separación entre dos óptimos

Dictamen independiente favorable para [separación](repulsion.md), con precisión de finitud de los precios de la consulta. Se verificó la conservación del óptimo derecho y de sus valores al recortar en los anillos buenos, el encaje en ambas orientaciones, el uso de la aditividad de los precios para concatenar por las diagonales y la medibilidad al iterar. Para los fallos de acceso basta una fila retenida prefijada por cara. El costo de los centros es $O(r^{-5-a})$ y el redondeo admite $a/2$ para $r\le\lambda^2$.


## 10. Intercambio con pérdida y masas pequeñas

Dictamen independiente favorable para [pérdidas](perdidas.md) y [pequeña masa](pequena.md). Se explicitó que la resolución en el nuevo intercambio puede ser real. Revisados el campo completado y el máximo exterior, el costo de la unión sobre $O(r^{-22})$ opciones, el margen de tiempo $c_0 r^{9a_1}$ y los signos de los precios cruzados. Al aplicar la estimación al equilibrio se conserva el suceso del pasado y se descarta la condición de localización en los ensayos de losa. Los tres términos divididos por $C z$ son de órdenes $r^{13\gamma/2}, r^{3\gamma/2}, r^{3/2-7\gamma/2}$. Los momentos se deducen con los rangos estrictos del enunciado.


## 11. Visibilidad y marcas de salto

Dictamen independiente favorable para [visibles](visibles.md), incluidos el máximo con brecha exponencial, los exponentes de la unión sobre listas, los momentos de la cuenta y la normalización de (Marca). Se precisó que la comparación sin mover un conjunto de extremos se aplica a pares de la lista determinista. No se mezclan los dos sistemas de extremos cuando el movimiento puede alterar su orden. Para la comparación exacta se trabaja a tamaño fijo y con listas deterministas. No se infiere simultaneidad en dilataciones aleatorias por una mera unión.


## 12. Soportes simultáneos

Dictamen independiente favorable para [soportes](soportes.md). En (BandaCorta) se consideran $O(Q^{11/2})$ recintos y basta la cota a orden 64 en (Corte). La extensión a $n$ real usa los redondeos dentro del margen. Se comprobó el paso por listas finitas al paisaje, la orientación de las dos aplicaciones de la banda para transferir un incremento positivo y el radio $4h$. La simultaneidad en los tamaños se obtiene para cada pendiente central fija con uniformidad local de las constantes.


## 13. Brechas y esperas

Dictamen independiente favorable para [dos lados](doble.md) y [espera](espera.md). Se comprobaron el signo de la comparación hacia atrás, el ínfimo al pasar la marca anterior, la conjugación de los cambios de índice y la diferencia de una fila en la longitud espacial. Se incorporó la intersección explícita con el evento de (HorizonteFuerte) a tamaño fijo para retirar el cambio de índice de la medida espacial. Para la lectura temporal se usa nuevamente el control de desfase. Se verificaron la independencia del cono de Poisson, el sesgo de longitud y el costo $O_a(r^{a-1/2})$ de reponer las potencias negativas.

## 14. Revisión integral de los capítulos 169–187

Dictamen independiente favorable para las pruebas con observación al proemio. Se distinguió el emparejamiento exacto en listas de ventanas a tamaño fijo de la aproximación con tolerancia de los soportes para todos los tamaños. La primera propiedad no puede extenderse así sin tolerancia. En efecto, al dilatar $T$ diádico por $1\le a<2$, la ventana $(0,1]$ de tiempo cero para índices $-a^{1/3},0$ equivale a $(0,a^{2/3}]$ a índices $-1,0$ en el tamaño original, con la misma correspondencia entre imágenes. Con probabilidad positiva uniforme el primer punto positivo de referencia cae en $(1,2^{2/3})$, por (DosLados). Su ley no tiene átomos y la primera posición discreta pertenece a una red fija, de modo que alguna dilatación separa las visibilidades.

En la prueba de una sola unidad se confirmaron el uso de 175 y los anillos de 178–181 en 182–183, la independencia de la prueba de 170 y los márgenes $T\ge r^{-900}$ frente al requisito $T\ge r^{-600}$. No se hereda la restricción del uso de cuatro consultas a resolución fija de 176–177. En 186–187 se verificaron el signo, el redondeo de longitud y los dos muestreos.
