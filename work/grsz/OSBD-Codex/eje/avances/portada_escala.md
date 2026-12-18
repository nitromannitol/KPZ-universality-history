# Paisaje de OSBD y curvatura local

**Semilla y perfiles en un régimen superpolinómico**

**Manuscrito de investigación · Tomo X · Revisión del 15 de diciembre de 2026**

## Resumen

Estudiamos el crecimiento desde semilla de la deposición balística unilateral cuando divergen la cantidad de columnas y el tiempo por columna. Obtenemos una ley de Tracy–Widom GUE y convergencia del campo al directed landscape, con escalas dadas por secantes de la velocidad a radio positivo. La razón de estas escalas para dos duraciones comparables a la misma pendiente se identifica en todas las sucesiones.

Las escalas usuales del tomo I se recuperan hasta una región que contiene a la vez todos los grados polinómicos fijos. La simultaneidad sobre perfiles vale para toda sucesión con las escalas de radio finito. El último capítulo aísla la estimación para recuperar las escalas usuales en toda sucesión. Los capítulos 325 y 326 del tomo XIII la resuelven.

## Modelo y parámetros

En cada marca del reloj de tasa uno de la fila $i$ se pone $h_i\gets1+\max(h_i,h_{i-1})$. Para un tiempo físico $T=K\ell$ y $K,\ell\to\infty$ ponemos $M=\sqrt\ell$. En el equilibrio ordinario usamos la pendiente media $r$ del gradiente $h_{i-1}-h_i$, el flujo $v(r)$ y el precio $p=r/M$. Las funciones reducidas son
$$
 V_M(p)=M(v(Mp)-1),\qquad C_M(p)=V_M'(p).
$$
Nos interesa $p_M$ con $C_M(p_M)=1$, de modo que $p_M\to-1$. Se busca una aproximación de la curvatura que sea aplicable también cuando las secantes se miden a distancias mucho menores que toda potencia de $1/M$.

## Escalas de altura y de espacio

Con $B=B_{p_M}(K)$ determinado por
$$
     K\{ C_M(p_M+1/B)-C_M(p_M-1/B)\}=4B^2 ,
$$
la altura se divide por $MB$ y el ancho en filas es $2B^2$. Para $K=k$ entero y un perfil $P$ de [59] en las $k$ columnas, desde semilla hasta plano,
$$
     \frac{h_P(T,k)-k g(T/k)}{M B}\Rightarrow {\rm TW}_{\rm GUE}.
$$
Para toda sucesión determinista los tres campos de [291] se acoplan en los mismos relojes de cada experimento, en probabilidad uniformemente en compactos de $s<t$, con un solo paisaje. Con piso cero antes de centrar vale también la convergencia en cada norma finita. Se usa la reflexión simultánea de las dos coordenadas espaciales al pasar de la carta del tomo I a la de tiempo físico.

## El reloj y su normalización

Los tránsitos en equilibrio de [282] y la duplicación de [283] permiten comparar la forma con su suavizado por una entrada ordinaria. Se usa una pendiente por comparación, con cotas uniformes en la caja de precios y una amplitud browniana común. La aproximación browniana del tomo IX da en [284] una parábola local cuya curvatura todavía depende del radio. Se deduce en [285] que $B_{p_M}(dK)/B_{p_M}(K)\to d^{1/3}$ para cada $d>0$ fijo.

Para alguna constante $\zeta>0$, si
$$
             \log K\le\exp(\zeta\log M/\log\log M)
$$
se tiene $B\sim K^{1/3}$. El acoplamiento de [291] permite reemplazar $B$ por $K^{1/3}$ tanto en la altura como en la geometría y el centro. Por ejemplo, se admiten todas las potencias fijas de $\log\ell$ como cotas de $\log K$. Con sólo este equivalente no se alcanza el caso $k=\lfloor T/\log T\rfloor$.

## Puentes y control simultáneo

En [286]–[288] se demuestra el ajuste de las interpolaciones. Los puentes a tiempos deterministas tienen un control bilateral uniforme al variar los extremos en ventanas de radio comparable al ancho. Para pasar al tiempo real se prolongan los intervalos acortados cobrando las marcas verticales. El uso del conteo centrado evita una pérdida proporcional a $M$. En [282]–[290] la duración macroscópica denotada por $T$ está en unidades de $M^2$, de manera que corresponde al parámetro $K$ de este resumen.

## Identificación del paisaje

En [289] se verifican las condiciones sobre la ley de cada campo límite. El costo de una salida del tubo se compara con el de la parábola en una ventana de entradas más angosta. En [290] se usa el teorema abstracto de comparación de la auditoría de densidad fija [DFK] hasta la igualdad de leyes de salida para una entrada. La identificación conjunta sigue los capítulos 376 y 377 del tomo XX, que resuelven la objeción O91. No se transfiere ninguna tasa de un compacto de direcciones interiores.

La uniformidad en perfiles, puntos y perturbaciones de [291] se refiere a elecciones simultáneas dentro de cajas deterministas en un mismo ambiente. No se exige independencia entre los ambientes acoplados de los diferentes elementos de la sucesión.

## La condición restante

Llamamos objetivo B a la condición 2 de [292, §1]. Para retirar la última restricción de las unidades usuales es necesario y suficiente por [292] controlar la diferencia segunda simétrica de $V_M$ en $p_M$, dividida por el cuadrado del radio, con límite 2 para $M\to\infty$ y cualquier radio tendiente a cero. La estimación de [285, (9)] se prueba en el tomo XIII, capítulo 325. El capítulo 326 de ese tomo incluye $k=\lfloor T/\log T\rfloor$. La aplicación interior se verifica en el tomo XVIII, capítulo 360, con la revisión del tomo XX. Las preguntas abiertas y las hipótesis de auditoría en [284] y [292] se refieren al corte histórico.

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

* **[DFF]** OSBD a densidad fija, tomo III. Forma y curvatura, versión 1c082de9ff1a19bb. La adaptación de su capítulo 102 se detalla en [284].

* **[DFK]** Auditoría de OSBD a densidad fija. Dictamen, pruebas y segundas lecturas. Las versiones de las implicaciones abstractas y de la referencia se indican en [290, §2]. Las versiones de las pruebas adaptadas figuran en cada capítulo.

* **[Var]** Lectura independiente en `revision_285_variante.md` de la variante de [285] sobre existencia de la varianza a precio fijo, con hipótesis explícita de aproximación por una ley browniana.
