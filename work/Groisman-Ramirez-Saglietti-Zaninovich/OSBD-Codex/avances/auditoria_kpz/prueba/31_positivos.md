# Una ganancia con probabilidad uniforme

Para una pareja con inicio cero y llegada $m$ a tiempo $T>0$ abreviamos $\mathcal H_T(0,m)=H_{0,T}(0,m)+rm-jT$. Se mantiene el valor $-\infty$ sin acceso. En cualquier compacto de precios interiores existen $\zeta,p>0$, $A<\infty$ y $T_0$ tales que, para $T\ge T_0$, hay un entero **determinista** $m$ con
$$
      |m-cT|\le A R_T,\qquad
      \mathbb P\{\mathcal H_T(0,m)\ge\zeta B_T\}\ge p .
 \tag{Subir}
$$
A esta altura del argumento siguen sin identificarse la distribución límite del perfil y la del campo.

## Una losa con techo supuesto

Si falla la afirmación existe una sucesión $T\to\infty$ y de pendientes en el compacto para la cual falla con $A\to\infty$, $\zeta=p\downarrow0$. Extraemos una subsucesión de pendientes convergentes y escribimos $c_*,j_*$ para los límites de las velocidades y las tasas. Usamos en cada miembro de la sucesión $B=B_T$ y $R=R_T=B^2$ a la pendiente correspondiente. El perfil inicial de equilibrio ordinario, centrado y anclado en cero, se divide por $B$ en escala espacial $R$, con interpolación lineal. Por (Perfil) podemos extraer un límite $X$ en la topología uniforme local. En efecto pasar de la parte entera de $R$ a $R$ cambia los dos factores por cocientes tendientes a uno. Por (Interpolación-propia) extraemos conjuntamente un campo límite continuo $L(x,y)$ de (Campo-propio) entre las épocas cero y uno, independiente de $X$. Por traslación de filas y el fallo supuesto, en cada $(x,y)$ racional el crudo sólo puede tener límite no positivo. El acceso en compactos, la aproximación por interpolación y la continuidad dan
$$
                       L(x,y)\le0\qquad\text{para todos }x,y
 \tag{Techo-supuesto}
$$
casi seguramente. En efecto, cualquier premio positivo en un punto fijo con probabilidad positiva en el límite daría esa probabilidad, disminuida por un factor fijo, para superar un umbral fijo positivo en las unidades $B$.

La ley de $L$ es invariante por traslación común y por el cambio
$$
                        (x,y)\longmapsto(-y,-x) .
 \tag{Reflexión}
$$
Para la primera invariancia usamos la geometría posterior a (Interpolación-propia). Para la segunda aplicamos (Lista-reflejada) seguida de traslación por $\lfloor cT\rfloor$ en los mismos relojes reflejados para cualquier lista finita de parejas. El avance es asintótico a $cT$ en el sentido de cociente. Las dos posiciones transformadas son las pedidas salvo errores de fila acotados, y al tomar el máximo de vecinos la diferencia adicional de precio es $O(1/B)$. El error desaparece por (Cuatro). En particular la reflexión no exige simetría exacta de una sola pareja discreta.

La ley es también asociada. Para listas finitas de premios y funciones continuas acotadas crecientes se pasa al límite desde los crudos con piso, crecientes al añadir marcas. Se aplica la asociación de Poisson, primero en recintos finitos como en (Inserción) y luego por agotamiento de los conos. Esto da también asociación para eventos decrecientes que exigen $L\le u$ en conjuntos dados. Se aproxima primero la condición en listas finitas con funciones continuas decrecientes y se pasa a sucesiones densas por continuidad. Se admite en particular la intersección de una cantidad finita de tales eventos, cada uno en un conjunto no acotado.

Para $i,k$ enteros se tiene
$$
     \mathbb P\left\{\sup_{[i,i+1]\times[k,k+1]} L>-d_0|k-i|\right\}
                                    \le C e^{-d_1|k-i|}.
 \tag{Losa-lineal}
$$
En efecto a $i,k$ fijos en las unidades $R$ se tiene oscilación transversal al menos $|k-i|-3$ para todas esas parejas. Se aplica (Exceso-total) a las celdas que cubren los inicios tras redondear, tomando $d_0$ menor que la mitad del coeficiente de oscilación. Se pasa al límite en el abierto del supremo y se aumenta $C$ para distancias acotadas. Las constantes finales no dependen de los índices.

## Una entrada estacionaria en el límite

El perfil $X$ tiene incrementos estacionarios centrados con
$$
 \left\|\sup_{|x|\le D}|X(x)|\right\|_q\le C_q\sqrt D\quad(D>0),\qquad
 X(x)\ \ge_{\rm cx}\ \sqrt{j_*|x|/c_*}\,\mathcal N,\quad
 \mathcal N\sim N(0,1).
 \tag{Piso-límite}
$$
Para la estacionariedad se traslada y reancla en la malla, usando ajuste para la fracción de una fila. La cota se sigue de (Difusivo), aplicado también a sufijos. Para el orden convexo en tests convexos Lipschitz tomemos $l=\lfloor |x|R\rfloor$, $x\ne0$. La variable en la malla tiene la ley de $\pm(S_l-rl)/B$, con signo negativo para $x>0$. Se usa (Viaje) y (Poisson-cx) a tiempo $l/c$ con el signo correspondiente, y el límite central normal para la Poisson centrada, con integrabilidad uniforme. Así en particular $X(1)$ tiene soporte superior no acotado y $\mathbb E X(\pm l)^+\ge d\sqrt l$ para $l>0$.

Se tiene, como igualdad de leyes de procesos en la segunda afirmación,
$$
           Y(y)=\max_x\{X(x)+L(x,y)\},\qquad
           Y-Y(0)\ \stackrel{\rm ley}= X,\qquad
           \mathbb E Y(0)=0.
 \tag{Invariante-losa}
$$
Por (Losa-lineal), sumando en celdas, y (Piso-límite) con Markov a orden alto en anillos diádicos, la expresión dentro del máximo tiende a $-\infty$ cuando $|x|\to\infty$ uniformemente para $y$ en compactos, casi seguramente. Esto da existencia y continuidad. En el proceso de tamaño $T$ y hacia $k=\lfloor cT+Ry\rfloor$ el valor
$$
                \frac{h_k(T)-h_0(0)+rk-jT}{B}
$$
es exactamente el máximo correspondiente en las filas enteras con los premios crudos. Para una lista finita de llegadas se puede imponer $|x|\le D$ con probabilidad de error que se anula al crecer $D$, por la localización de (Tránsito-propio). A $D$ fijo el paso al límite de los máximos vale por acceso, continuidad, densidad de la malla y (Interpolación-propia).
En $y=0$ el valor tiene media cero y segunda norma acotada por (Tránsito-propio). Restándolo, las diferencias tienen la ley del perfil inicial a redondeos de una fila, por equilibrio y traslación. Esto da las afirmaciones por continuidad de los límites.

## Una pérdida simultánea

Con probabilidad positiva $\sup_y L(0,y)<0$. De lo contrario por (Techo-supuesto) y (Reflexión) se tendría $\max_x L(x,0)=0$ casi seguramente. Tomemos el menor maximizador $x_*$, medible por continuidad y localización, con momentos de todo orden por (Losa-lineal). Dado $L$, la media de $X(x_*)$ es cero, y la integrabilidad se sigue de (Piso-límite). Por (Invariante-losa), $Y(0)\ge X(x_*)$ con igualdad de medias obliga a igualdad casi segura. La opción $x_*+1$ da
$$
             X(x_*+1)-X(x_*)\le -L(x_*+1,0),
$$
imposible pues condicionalmente en $L$ el lado izquierdo tiene la ley de $X(1)$ y el derecho es una constante finita.

Por (Losa-lineal), $\sup_y L(x,y)$ es una función continua de $x$ casi seguramente, por el mismo argumento de restricción a compactos usado para $Y$. Por tanto existen $h,r_0>0$ tales que con probabilidad positiva el supremo es $\le-h$ para todo $x\in[-r_0,r_0]$. Cubrimos una celda unitaria por trasladados de este intervalo y usamos la asociación de eventos decrecientes y la invariancia por traslación. Existe $\varepsilon>0$ tal que
$$
           \mathbb P\{\sup_{x\in[i,i+1],\ y\in\mathbb R}
                               L(x,y)\le-h\}\ \ge\ \varepsilon
                  \qquad(i\in\mathbb Z).
 \tag{Perder}
$$
Aquí se permiten constantes dependientes de la ley límite.

Sea $M_D=\max_{[0,D]}X$ para $D\ge2$ entero. Por (Pocos) con $N=D-1$, con probabilidad al menos $1/12$ hay a lo sumo $k_h$ celdas enteras que tocan $\{X\ge M_D-h\}$ dentro de ese intervalo, con $k_h$ fijo. Dado $X$ en este suceso, por independencia de la losa y asociación, con probabilidad al menos $\varepsilon^{k_h}$ se pierde $h$ desde todas esas celdas. Denotemos por $E_D$ el suceso conjunto, de probabilidad al menos $\varepsilon^{k_h}/12$. Por (Techo-supuesto),
$$
      \max_{x,y\in[0,D]}\{X(x)+L(x,y)\}\le M_D-h\mathbf1_{E_D}.
 \tag{Pérdida-interior}
$$

## Los inicios exteriores

Bajo traslación entera con reanclaje la ley de $X$ es mezclante. Tomemos dos funciones cilíndricas Lipschitz acotadas del perfil anclado en un intervalo simétrico fijo, aplicadas en cero y en $m$ con reanclaje local. A escala $R$ entera la primera es función de $O(R)$ gradientes de Lipschitz $O(1/\sqrt R)$ en norma de suma. Para $m$ suficientemente grande la segunda depende de gradientes a distancia al menos $mR/2$ del origen, pues todos los incrementos son locales a su ventana. Pasando (Mezcla) al límite, la covarianza es $O(m^{-1/2})$. Se puede usar aquí la malla con la parte entera de $R$ y los dos anclajes exactos. Se pasa a todas las funciones de segunda norma por densidad, dado que las evaluaciones racionales generan la sigma álgebra. En particular todo suceso invariante tiene probabilidad cero o uno.

La finitud del supremo de $X$ en el semieje derecho es invariante y no puede tener probabilidad uno. En efecto por (Piso-límite) y Cauchy–Schwarz, $\mathbb P\{X(D)>d\sqrt D/2\}$ está acotada inferiormente por una constante positiva. Lo mismo vale en el semieje izquierdo. Por tanto $G_-=M_D-X(0)$ y $G_+=M_D-X(D)$ tienden a infinito en probabilidad, el segundo por estacionariedad de los incrementos.

Consideremos los supremos
$$
 \begin{aligned}
 U_-&=\sup_{x\le0,\ y\ge0}\{X(x)-X(0)+L(x,y)\},\\
 U_{+,D}&=\sup_{x\ge D,\ y\le D}\{X(x)-X(D)+L(x,y)\}.
 \end{aligned}
$$
Sus leyes no dependen de $D$ y sus partes positivas son integrables. Para cada uno hay $O(1+k)$ pares de celdas de distancia de índices $k$. En cada par la oscilación espacial desde el borde es de norma $q$ a lo sumo $C_q\sqrt{1+k}$. En el éxito de (Losa-lineal) se descuenta $d_0k$, de modo que el exceso positivo tiene media $O_q(k^{1-q/2})$ para $k\ge1$. En el fallo se usa (Techo-supuesto), Cauchy–Schwarz y la cota exponencial de la probabilidad. Se suma a $q>6$.

Ahora $(U_-+h-G_-)^+$ y $(U_{+,D}+h-G_+)^+$ tienden a cero en probabilidad y son uniformemente integrables por las leyes fijas que los mayoran. Su suma acota la corrección positiva a (Pérdida-interior) al liberar los inicios. Resulta
$$
       \mathbb E\max_{[0,D]}Y
          \le\mathbb E M_D-h\varepsilon^{k_h}/12+o(1).
$$
Esto contradice la igualdad de ambas medias de máximos dada por (Invariante-losa), y prueba (Subir).
