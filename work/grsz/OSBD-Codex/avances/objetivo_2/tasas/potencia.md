# Comparar masas y perfiles con error de potencia

Tomamos $n\le n'\le2n$, $N=\log_2 n$, las listas ordinarias y los niveles $j_0,j_2,j_1$ de [reinicio](reinicio.md). En cada lista se usa su propio par de destinos, con separación ordinaria y contacto marcado de [intervención](intervencion.md). Las estimaciones son uniformes en cada compacto interior de pendientes. El exponente positivo $\kappa$ puede reducirse de una fórmula a la siguiente. Demostraremos
$$
 \boxed{\begin{aligned}
          |M_n-M_{n'}|&\le C n^{-\kappa},\\
 \left|\int I_{0,n}F\,d\lambda-M_n\mathbb E F\right|
      &\le C n^{-\kappa}\left(\|F\|_\infty+\sqrt n\sum_s L_s\right).
 \end{aligned}}
 \tag{CompararPotencia}
$$
Aquí $F$ es función acotada de cualquier lista finita de alturas a tiempo cero en $[-n^2,n^2]$, invariante por suma de constantes y de costos Lipschitz individuales $L_s$ en las alturas sin escalar. A la derecha se evalúa en la ley ordinaria. La cota no depende del largo de la lista.

## 1. Dos densidades en el mismo espacio

Para una celda determinista $D$ de índice $j_1$ sean $p_D$ la masa condicional de la separación ordinaria y
$$
     m_D=\int\sum_{i:(i,u)\in D}
          \mathbb E[I_{0,n}(i,u)\mid\mathcal O_D]\,\mathbf1_{u<0}\,du .
$$
$D$ se lee en las coordenadas de [datos](../forma/datos.md), con el desplazamiento común permitido en [reinicio §1](reinicio.md). En la segunda lista se cambia $n$ por $n'$. El dato $G_{j_1}$ de celda y exterior tiene densidades $p_D,m_D/M_n$ bajo la separación ordinaria y bajo $\nu_n$, respecto de la ley ordinaria de $\mathcal O_D$ por conteo en $D$. El dato de índice $j_0$ y todos los intermedios son funciones del de $j_1$. Usamos el mismo recorte $A_n=n^\alpha$ en las dos listas, con $\alpha>0$ pequeño fijo. Ponemos
$$
     R_D=\min(A_n,m_D/p_D)\quad (p_D>0),\qquad R_D=0\quad(p_D=0).
$$
Elegiremos un mismo desplazamiento determinista para ambas listas tal que
$$
             \sum_D\mathbb E (m_D-p_D R_D)
                          \le C_\alpha n^{-\kappa_\alpha}.
 \tag{Recortar}
$$
En particular se incluye en la pérdida la masa de los exteriores de probabilidad condicional de separación cero.

Sea $l=\max(2,\lfloor\gamma\log n\rfloor)$ con $\gamma>0$ suficientemente pequeño según $\alpha$. Elijamos primero los desplazamientos enteros de tiempo en las unidades $1/c$ y de espacio transversal, independientes uniformes en los residuos módulo $2^{j_1}$ y $d_{j_1}$ respectivamente. Para cada punto marcado fijo la probabilidad de que quede a distancia $\le2l$ de alguna frontera de su celda final en cualquiera de las coordenadas físicas $u,i-cu$ es a lo sumo
$$
              C l(2^{-j_1}+1/d_{j_1})\le C l n^{-\theta/2}.
$$
Usamos $R_{2^{j_1}/c}\ge d n^{\theta/2}$ y $\theta<1/2$. Se puede fijar un desplazamiento con esa cota para la suma de las dos probabilidades marcadas, aumentando $C$. La elección no depende de las muestras individuales.

Fuera del borde, (SepararTres) produce una separación en la misma celda final. Toda la intervención está en su recinto a $n$ grande, de modo que $E_D=\{m_D>A_n p_D\}$ se conserva, incluido el caso $p_D=0$. En la ley de la separación ordinaria el costo de ese evento en la celda de la separación es
$$
              \sum_D\mathbb E p_D\mathbf1_{E_D}
                         \le A_n^{-1} \sum_D\mathbb E m_D=M_n/A_n .
$$
Por (TresFilas) el costo en la muestra marcada es $\le C(l n^{-\theta/2}+e^{-d l}+e^{C l}/A_n)$. Se toma $C\gamma<\alpha/2$. Al multiplicar por $M_n$ se obtiene (Recortar). El argumento usa el desplazamiento sólo para los bordes de las celdas finales.

## 2. Un costo de fallo en la última celda

A una celda $D$ de índice $j_1$ asociamos $E(D)$, fallo en los relojes originales de al menos uno de los tests de [reinicio §2](reinicio.md) en $J_D$, en las unidades de alguno de sus ancestros $C$ a nivel $j_2\le j\le j_0$. Se usa $m=j-j_1$ en cada test. Para los dos tipos de muestreo, con $D_{\rm sep},D_{\rm mar}$ las celdas finales respectivas,
$$
        \mathbb P(E(D_{\rm sep}))+\nu_n(E(D_{\rm mar}))
                               \le C n^{-\kappa_0}
 \tag{FinalRaro}
$$
con $\kappa_0>0$ independiente de $\alpha$ y del desplazamiento. En efecto, por (ZonaPotencia) y las cotas ordinarias de que parte, ambas ubicaciones tienen antigüedad entre $n$ y $n^{D_0}$ y coordenada transversal de módulo $\le 2n^{3/2}$ salvo un error de potencia, tomando $D_0>2+1/(2\theta)$. Esto usa $1/(2\Theta)>1$ y sirve también para el otro tamaño.

Hay una cantidad polinómica de celdas finales que tocan ese volumen. Por (Piezas), $m\ge N/12-O(1)$ y unión, la probabilidad ordinaria de algún fallo en esa lista es $\le C_p n^{-p}$ para cada $p>0$. Para la muestra marcada se puede pagar ahora el volumen completo. En la zona determinista de filas y tiempos indicada, adjuntando a la integral un evento ordinario $E$ se tiene
$$
        \int_{\rm zona} I_{0,n}\mathbf1_E\,d\lambda
                  \le C n^{D_0+2}\sqrt{\mathbb P(E)} .
 \tag{Volumen}
$$
Es Cauchy–Schwarz a punto fijo por $I_{0,n}\le m_i^2$ y (GradExp). Se toma $E$ la unión de fallos anterior y $p$ suficientemente grande. Así se obtiene (FinalRaro) sin condicionar en la elección de un testigo de empalme. La misma cuenta vale para cualquier unión de probabilidad ordinaria menor que toda potencia inversa de $n$.

## 3. Comparación bajo la ley ordinaria

Para el acoplamiento de (Reinicio), llamemos $R_1,R_2$ a los valores recortados en las dos celdas finales. Entonces, para algún $\alpha>0$ fijo,
$$
                  \mathbb E |R_1-R_2|\le C n^{-\kappa}.
 \tag{CocienteCelda}
$$
En efecto el fracaso de (Reinicio) cuesta a lo sumo $A_n$ por su probabilidad. En éxito, dado el par de historias, sean $H$ el test común final en las unidades de la madre del último intento y $\Pi$ la ley ordinaria **nueva** del interior común. El test utiliza los mismos relojes dentro y fuera de la última caja en la región pertinente. Por (Estables), en $H$ los indicadores de separación en la celda y todos los valores del integrando de contacto en ella son los mismos. Al trasladar los puntos de ensayo se preservan Lebesgue y el conteo. En la madre de éxito las celdas están antes del presente por la condición de los cortes. Por tanto las contribuciones de $H$ a $p_i=p_D^{(i)}$ y $m_i'=m_D^{(i)}$ son comunes, digamos $p^g,m^g$. Sean $p_i^b,m_i^b$ las respectivas contribuciones de $H^c$. Para $p_i>0$ y $R^g=\min(A_n,m^g/p^g)$, usando $R^g=A_n$ si $p^g=0$, se cumple
$$
               |R_i-R^g|\le \frac{m_i^b+A_n p_i^b}{p_i}.
$$
En efecto agregar al numerador cuesta a lo sumo $m_i^b/p_i$ y aumentar el denominador reduce el valor recortado en a lo sumo $A_n(1-p^g/p_i)$. La desigualdad sigue siendo cierta con $p^g=0$ por acotación.

Para integrar el mayorante se reemplaza el fallo de $H$ por $E(D)$ en la correspondiente lista. Ese nuevo mayorante depende sólo del dato final propio. Con su ley ordinaria el factor $p_i$ se cancela. La integral de la parte del numerador resulta a lo sumo $M_n\nu_n(E(D_{\rm mar}))$, y la del denominador a lo sumo $A_n\mathbb P(E(D_{\rm sep}))$. Los exteriores con $p_i=0$ sólo se incorporan al mayorar. Lo mismo vale en la segunda lista. Se elige $\alpha$ menor que la mitad de los exponentes positivos de (Reinicio) y (FinalRaro), que son independientes de ese recorte. Esto prueba (CocienteCelda).

Sea $g_i$ la esperanza ordinaria de $R_i$ condicionada por su propio dato inicial $G_{j_0}$. Por la conservación de las marginales dada la pareja inicial en [reinicio §4](reinicio.md) y Jensen se obtiene
$$
          \mathbb E|g_1-g_2|\le C n^{-\kappa}.
$$
Promediando se comparan las medias de $R_i$, que por (Recortar) distan de las masas verdaderas en una potencia inversa. Esto prueba la primera línea de (CompararPotencia). Como los datos iniciales son independientes, promediar sólo en el segundo muestra también que $\mathbb E|g_1-M_n|\le C n^{-\kappa}$, ajustando el exponente. En particular, para cualquier función $\Psi$ acotada por uno del dato de índice $j_0$,
$$
 \left|M_n\mathbb E_{\nu_n}\Psi(G_{j_0})-
                  M_n\mathbb E_{\rm sep}\Psi(G_{j_0})\right|
                                \le C n^{-\kappa}.
 \tag{ExteriorPotencia}
$$
En la primera esperanza se usa la celda del contacto, en la segunda la de la separación. Esto se sigue de (Recortar) para la primera y de la definición de $g_1$ para la segunda. La comparación se refiere al dato exterior con su celda, y deja fuera el interior de ésta.

## 4. Test de alturas finales

En la zona de §2 se usa la lista de celdas de índice $j_0$ que la tocan. Es de tamaño polinómico. Para cada una se calcula $\Psi$ por la misma fórmula que $F$, omitiendo todos los relojes en las cuatro unidades temporales de su recinto a lo ancho de la recta. El corte superior precede al presente. La entrada en el inferior está determinada por el pasado, con ancla arbitraria. El cálculo sólo usa el dato exterior y $\|\Psi\|_\infty\le\|F\|_\infty$. Para las demás celdas ponemos cero.

Los conos de todos los sitios en $[-n^2,n^2]$ al corte superior quedan en $[-n^{D_0+2},n^{D_0+2}]$ salvo probabilidad de todo orden inverso por los tiempos de primeros avances. Los aumentos en ese radio entre los dos cortes en la evolución sin alterar son $\le n^{9/20}$ con el mismo tipo de costo, por (CorrienteLibre) o (DifusivoLibre) de cada orden fijo y duración $O(n^{2/5})$. Se hace unión sobre todas las celdas y sitios. Por (Volumen) estos errores siguen siendo menores que cada potencia inversa de $n$ en la parte de la muestra marcada en la zona. En éxito, usando una misma ancla antes de los dos cálculos, la contracción de los máximos da $|F-\Psi|\le n^{9/20}\sum_s L_s$. Por tanto en ambas leyes la diferencia en primera norma es $\le n^{9/20}\sum_s L_s+C n^{-\kappa}\|F\|_\infty$, incluyendo la cola de la zona. Se aplica (ExteriorPotencia) por homogeneidad. Como en la ley de la separación el ambiente completo tiene la ley ordinaria, se obtiene la segunda línea de (CompararPotencia).
