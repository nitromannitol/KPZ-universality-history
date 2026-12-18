# La diferencia de perfiles cerca de un máximo

## 1. Enunciado en la hoja límite

Usamos los supremos $A,F,C$ y las convenciones de [horizonte](horizonte.md) en las dos hojas independientes. Sea $I=[z,z+l]\subset[-1/2,1/2]$ un intervalo determinista con $l\le K_1 r^2$. Entonces
$$
 \begin{split}
   \mathbb P\{& F-A\text{ no es constante en }I,\\
              &\sup_I(F+C)\ge\sup_{[-2,2]}(F+C)-K_2 r\}
                                               \le K r^4 .
 \end{split}
 \tag{ContactoCelda}
$$
Se permiten ventanas y soportes polilogarítmicos para los datos de entrada, con uniformidad en los perfiles. Como en [31, (6) de la línea del eje](../../../eje/avances/31_pisos_en_el_maximo.md), la ganancia respecto de un máximo solo procede de observar una segunda línea. Usaremos una parada al llegar a un incremento prefijado para evitar estimar por separado la densidad de la brecha a tiempo fijo.

## 2. Eventos de dos lados

Por (Emparedar) tanto para $F$ como para $C$ las oscilaciones en $I$ son $\le K_3 r$ salvo costo arbitrario. En efecto en el éxito se acotan por las de las entradas estacionarias de comparación y se usa la estimación browniana en el intervalo de longitud $\le K_1 r^2$. Con el mismo tipo de costo se aplica (DosLados) de la segunda hoja y se controla también en $[0,l]$ la oscilación de $B^+$. Los movimientos $B^-,B^+$ se conservan ahora independientes entre sí y de la primera hoja, sin condicionar en el éxito.

El evento del enunciado requiere por tanto, salvo ese costo, que $D=F-A$ aumente en $I$ y que
$$
 \begin{aligned}
     \sup_{0\le u\le1}[F(z-u)-F(z)+B^-(u)]&<K_4 r,\\
     \sup_{0\le u\le1}[F(z+u)-F(z)+B^+(u)]&<K_4 r,\\
            \operatorname{osc}_I F+\operatorname{osc}_{[0,l]}B^+&<K_4 r .
 \end{aligned}
 \tag{TresEnsayos}
$$
Se eligió $K_4$ con margen para las desigualdades estrictas. Si $l>1/4$ la cota del teorema se obtiene con un $K$ mayor por $l\le K_1 r^2$. En lo que sigue $0<l\le1/4$.

## 3. Detectar un contacto en una parada

Fijemos $\varepsilon>0$ y pidamos $D(z+l)-D(z)>\varepsilon$. La probabilidad de esta condición junto con (TresEnsayos) se acota por el límite inferior de las probabilidades correspondientes con la primera hoja reemplazada por $P_m$ de [traslaciones §1](../transiciones/trasladar.md). Se traslada el origen del ordenamiento a $x_0$. Usamos [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309#page=3), continuidad de los supremos como funciones del núcleo en norma uniforme y apertura de los ensayos. Los parámetros $n,r,l,\varepsilon,f$ están fijos durante ese límite. Conservamos los brownianos independientes.

En la primera hoja finita sean $F_m,A_{1,m}$ los análogos de $F,A$, y $A_{i,m}$ las líneas ordenadas en la normalización de ese capítulo, con la coordenada de salida trasladada. Sea $X_{2,m}$ el supremo de los caminos en las líneas ordenadas con el mismo dato que $F_m$ y la misma corrección afín, pero terminando en la segunda línea. Todas las entradas son anteriores a las salidas de interés para $m$ suficientemente grande. Por [DOV, proposición 4.1](https://arxiv.org/pdf/1812.00309#page=23), $F_m$ es el máximo en las líneas ordenadas con destino en la primera, y la entrada en $x_0$ de altura cero da $A_{1,m}$. Sea $D_m=F_m-A_{1,m}$. Para $z\le v\le z+1$,
$$
    D_m(v)=\max\left\{D_m(z),
               \sup_{z\le u\le v}(X_{2,m}(u)-A_{1,m}(u))\right\}.
 \tag{UltimaLinea}
$$
Es la partición por el último salto a la primera línea, admitiendo tiempos coincidentes. Los perfiles son continuos por compacidad de los simplex de tiempos de salto y continuidad de las líneas, que da continuidad uniforme del núcleo en ambas puntas. Para $X_{2,m}$ no se pide que otro núcleo se preserve bajo la transformación.

Sea $\tau$ el primer $v\in I$ en que $D_m(v)-D_m(z)=\varepsilon$, infinito si no se alcanza. Es una parada para el pasado de las líneas ordenadas. Cuando es finita se tiene
$$
                           F_m(\tau)=X_{2,m}(\tau)
$$
por (UltimaLinea), pues ningún tiempo anterior alcanzaba ese incremento. Si se cumplen los ensayos de §2 para $F_m$, para $0\le u\le 1/2$ se tiene
$$
    F_m(\tau+u)-F_m(\tau)+B^+(\tau-z+u)-B^+(\tau-z)
                                                     < 2K_4 r .
$$
La opción de continuar desde la segunda línea hasta $\tau+v$, saltar a la primera y seguir hasta $\tau+u$, $0\le v\le u$, implica $E_+$ de [puentes §4](puentes.md) con $a=1/2$ y $h=2K_4 r$. El centrado afín de las líneas se conserva al sumar incrementos.

Sea $D_*$ el evento de parada finita y éxito de la primera prueba de (TresEnsayos) con $F_m$. Es medible en el pasado de la parada con $B^-$ conocido desde el inicio. Aplicamos (CostoPosterior) con $h=3K_4 r$, $W(v)=B^+(v-z)$ para $v\ge z$. Para usar sólo paradas en listas finitas se redondea $\tau$ hacia arriba en particiones diádicas de $I$, conservando el valor infinito. El evento $D_*$ sigue en el pasado de esas paradas. Por continuidad de las tres líneas involucradas, el éxito necesario con el umbral anterior implica éxito para todas las particiones suficientemente finas con el umbral nuevo. La ventana hasta un medio después está disponible. Por Fatou y uniformidad de (CostoPosterior) en el tamaño de las listas, la probabilidad de los ensayos con aumento $>\varepsilon$ en la hoja finita se acota por
$$
                       K r^2\,\mathbb P_m(D_*)+C_p n^{-p}.
$$

## 4. Volver a la hoja

Para la probabilidad de $D_*$ se usa el cerrado dado por la primera prueba con $\le K_4 r$ y $D_m(z+l)-D_m(z)\ge\varepsilon$. El límite superior de $\mathbb P_m(D_*)$ está acotado por la probabilidad del cerrado límite, a su vez $\le K r^2$ por (CostoAnterior). Es importante mantener $\varepsilon>0$ para este paso. Tomando $p>4B$ quedan $K r^4$ con constantes uniformes en $\varepsilon$. La diferencia $D$ es no decreciente y por ello la no constancia en $I$ equivale al aumento positivo entre sus puntas. Se hace $\varepsilon\downarrow0$ para obtener (ContactoCelda). No se ha pasado directamente al límite el evento de igualdad de dos incrementos en una ventana.

