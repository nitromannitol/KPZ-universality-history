# Casi empates en franjas separadas

## 1. Varios precios en un corte

Usamos $M$ y el compacto de [valor](valor.md). En esta nota $B=T^{1/3}$, $R=B^2$, $X=i-x_0-ct$. Llamamos candidatos a los caminos que dan un valor real con precios $\ge M-h$. Fijado $0<\epsilon<1/2$, existe $A=A(\epsilon)\ge 20$ tal que si
$$
          u\ge 2,\qquad D\le u^{1/16},\qquad
                 q=(1+h)/B\le u^{-A},
$$
la probabilidad de que en un corte determinista de $[0,T]$ haya $k$ candidatos con posiciones separadas dos a dos por al menos $R/u$ es, para todo $k\ge2$ fijo y todo $p$ fijo, a lo sumo
$$
    C_{k,p}u^{-p}+C_k u^{2k}(u^2 q)^{(k-1)(1-\epsilon)} .
 \tag{Franjas}
$$
El mismo resultado vale con umbral $a R/u$ para $a>0$ constante, cambiando las constantes. Los precios se siguen suponiendo separados en los dos extremos. Se admite condicionar en precios independientes de los relojes de la losa.

En efecto, aplicamos (Cuerdas) de [cuerdas](cuerdas.md) con parámetro $u$, duración mínima $s=T/u^6$ y $\alpha=\gamma=1/16$, $\omega=1$. La pérdida frente a las propias puntas de un candidato es a lo sumo $h$. Salvo costo rápido en $u$, todos están en $|X|\le C u^{1/16} R$ y la variación transversal en distancia temporal $\le s$ es $\le C u^{1/16-4} R$. Tomamos un segmento de esa duración, con el corte como un extremo y hacia el lado más largo. Para $u$ grande, los candidatos separados quedan en ese segmento en los cuartos centrales de $k$ franjas disjuntas de radios $aR/(4u)$, de una malla determinista de centros de paso $a R/(100u)$ y cardinal $\le C_a u^2$. Trabajamos siempre en coordenadas $X$.

Fijemos tal lista y revelemos todos los relojes fuera del segmento **temporal**. En sus dos caras calculamos los precios por optimización sobre las partes ya reveladas, recortándolos a la mitad central de cada franja. En cada una formamos una copia completa de la losa de duración $s$ usando sus relojes en la franja y relojes nuevos independientes fuera de ella. Estas copias son condicionalmente independientes. En cada copia tomamos el máximo $M_j$ con los precios recortados correspondientes y **sin restricción interior**.

Salvo costo rápido, en cada copia todos los pares entre las dos mitades centrales tienen acceso y sus premios se logran sin dejar la franja. Para comprobarlo aplicamos (Cuerdas) a duración $s$ con parámetro $u$, escala mínima $s$, $\alpha=4,\gamma=1$ y $\omega=1$. Las ventanas son de radio $O_a(u^3 s^{2/3})$. Usamos aquí la cota respecto a la **cuerda individual** de [cuerdas §2](cuerdas.md) en el intervalo inicial, de orden $C u s^{2/3}$, y el acceso simultáneo de allí. Así en este éxito $M_j\le M$ y, si hay testigos en las franjas, $M_j\ge M-h$ para todos ellos. Si algún dato recortado es vacío no hay testigo.

En las copias completas, dado el exterior, se aplica (IntervaloFino) con intervalo de longitud $2h$ y parámetro $\le 2 u^2 q$. Para ello tomamos $A$ suficientemente grande para que $C_a u^3\le(2u^{2-A})^{-\alpha_*}$ para $u$ grande, con $\alpha_*$ de aquella cota. Fijando el primer valor real, cada uno de los demás tiene que estar a distancia $\le h$ de él. Multiplicamos las $k-1$ cotas y unimos sobre las listas. No se condicionó la estimación en éxitos de confinamiento ni de acceso. Se elige el orden de los errores rápidos antes de la unión según $p,k$. Esto prueba (Franjas).

## 2. Un rival disjunto

En las mismas condiciones elegimos el óptimo inferior, con el orden de filas en cada tiempo y ambas lecturas en marcas. Fijemos un segmento determinista de $[T/4,3T/4]$ de largo $\ell T$, $\ell\ge u^{-1/4}$. La probabilidad de que exista un candidato disjunto en posiciones del elegido en todo el segmento es a lo sumo
$$
                 C_p u^{-p} + C u^{12} q^{1-\epsilon}.
 \tag{Rival}
$$
Se requiere que exista un óptimo real. No hace falta que el candidato optimice en el segmento.

Por (PisoCaja) de [techos](../cuantitativo/techos.md), el premio sin precios de todo candidato es $\ge -C u^{1/8}B$ salvo costo rápido. Basta comparar en sus puntas. Los complementos del segmento tienen cada uno duración comparable a $T$ y puntas en el tubo de §1. Por (TechoRecta) de la misma nota en cada complemento el premio es $\le C u^{1/8}B$, también salvo costo rápido, usando parámetro $u^{1/16}$. Por tanto el premio sin precios del rival en el segmento es $\ge -C' u^{1/8}B$.

Adaptamos [estabilidad §3](../estabilidad.md). En Mecke fijamos el óptimo elegido, sus extremos y la lista de marcas cobradas con sus pasos. En el fondo la condición de elección de esa trayectoria es decreciente. El orden inferior existe por el intercambio de caminos, también con precios en ambas caras por aditividad. El quitar marcas de fondo preserva la elección porque la lista se conserva y todo competidor restante era admisible antes. El certificado de la trayectoria elegida es único pues se cobran todas las verticales disponibles. Un rival disjunto en el segmento no usa allí ninguna de las marcas de la lista, porque su posición posterior al cobro coincidiría con la del elegido. Por asociación el costo adicional de exigir una trayectoria de fondo con ese piso de premio y distancia $\le R/u$ del elegido es a lo sumo el costo fresco de esa exigencia para una lista determinista. Basta exigir la distancia en los cortes de una partición determinista y olvidar la disyunción en esta cota, obteniendo un evento creciente. Al reintegrar, la suma de los pesos de selección es a lo sumo uno porque sólo hay un elegido global. Se puede restringir el cálculo de Mecke a las filas entre los extremos posibles, por el movimiento a derecha.

Dividimos el segmento en $m=\lfloor d\ell u^{3/2}\rfloor$ partes iguales, con $d>0$ pequeño fijo. Para $u$ grande la duración $s'=\ell T/m$ es grande y $2 R/u+2\le\delta(s')^{2/3}$ con $\delta$ de (PasoNegativo) en [coalescencia](../coalescencia.md). El producto de los momentos de los máximos entre esos intervalos de corte da la cota
$$
             \exp\{C u^{1/8}(m/\ell)^{1/3}-\kappa m\},
$$
rápida porque $m\ge d' u^{5/4}$. Queda el caso en que la separación supera $R/u$ alguna vez. Por el módulo del §1 se conserva al menos $R/(2u)$ en algún punto de una malla determinista de a lo sumo $C u^6$ tiempos. Aplicamos (Franjas) con $k=2$ y aumentamos el orden del primer error. Se obtiene (Rival).

