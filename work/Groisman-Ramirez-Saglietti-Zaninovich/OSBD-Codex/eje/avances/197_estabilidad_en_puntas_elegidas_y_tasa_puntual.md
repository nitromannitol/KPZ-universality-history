# Estabilidad en puntas elegidas y tasa puntual

**13 de diciembre de 2026.** A partir de una pareja determinista controlamos simultáneamente todas las trayectorias casi óptimas para las puntas vecinas. Como consecuencia, en la altura puntual de OSBD obtenemos una tasa de localización respecto de la geodésica entre las puntas límite.

## 1. Extremos móviles en el paisaje

Usamos $B\ge2$ fijo, $z=(x,s;y,t)\in\mathcal D_B$ determinista y la parametrización de [190, §1] en $[0,1]$. Para $\delta,\eta\ge0$ tomamos todas las puntas $z'=(x',s';y',t')$ que cumplen
$$
      |x'-x|,|y'-y|\le\delta,\qquad |s'-s|,|t'-t|\le\eta
                       \quad(\delta\le1,\ \eta\le 1/(10B)).
$$
Sea $0\le a\le1$ y $0<r\le1$. Escribimos $l(u)=\log(2/u)$ para $0<u\le1$ y usamos cero para los productos de potencias positivas de $u$ con logaritmos en $u=0$. Entonces
$$
 \begin{split}
  &\Pr\left\{
       \sup_{z'}\sup_{\gamma\in\mathcal C_{z'}(a)}
                                  \|\gamma-\Gamma_z\|_\infty>r\right\}\\
  &\qquad\le C_B\min\left\{1,
     \frac{\delta+\eta^{2/3}l(\eta)^{2/3}}r+
                    \frac{a}{r^2}l(r)^2\right\}.                 \tag{1}
 \end{split}
$$
El evento se interpreta en la completación como en [183, §3]. Para $\eta=a=0$ la dependencia en $\delta/r$ es óptima hasta constantes para $0<r\le c_0(t-s)^{2/3}$ y $r\le1$ por [196, (1)], variando solamente la primera posición.

## 2. Orden y cambio de posiciones

Sean $\gamma,\pi$ dos curvas de acción finita en los mismos tiempos, con extremos ordenados en ambos lados, $\gamma$ a la izquierda de $\pi$ en las puntas. Con mínimo y máximo punto a punto se tiene
$$
            W(\gamma\wedge\pi)+W(\gamma\vee\pi)
                                          \ge W(\gamma)+W(\pi).
                                                                    \tag{2}
$$
Dada una partición, en cada tramo en que el orden en las dos puntas del tramo se invierte estrictamente, agregamos un tiempo interior donde las curvas se encuentran. En los nuevos tramos, las sumas de los dos valores del paisaje para las dos curvas originales y para mínimo y máximo son las mismas, por el orden igual en las puntas o por igualdad en alguna punta. La suma antes del refinamiento para mínimo y máximo es mayor o igual. Se toma el ínfimo sobre las particiones comunes, que da la suma de las acciones pues dos particiones cualesquiera admiten refinamiento común. Esto prueba (2) y la finitud de las dos acciones de la izquierda.

Supongamos $\eta=0$ y $\pi=\Gamma_+$ la geodésica entre los dos extremos con desplazamientos $+\delta$. Por (2), para toda $\gamma\in\mathcal C_{z'}(a)$, la curva $\gamma\vee\Gamma_+$ tiene déficit a lo sumo $a$ entre las puntas de $\Gamma_+$. En efecto el déficit entre las otras puntas para el mínimo es no negativo. Lo mismo vale con la curva $\gamma\wedge\Gamma_-$ para la geodésica con desplazamientos $-\delta$. De aquí
$$
      \|\gamma-\Gamma_z\|_\infty
        \le\max_{\pm}\left(
               D_{z_\pm}(a)+\|\Gamma_\pm-\Gamma_z\|_\infty\right),
$$
donde $z_\pm$ denota las puntas extremas y $D$ el diámetro de [183, §1]. Se aplica [186, (5)] a las dos parejas deterministas extremas, o unicidad a nivel cero. En cada una de las diferencias de geodésicas se intercala una pareja con sólo la primera posición cambiada para usar [196, (1)] en cada sentido. Resulta (1) a $\eta=0$. El mismo argumento vale para $\delta$ acotado por cualquier constante fija ajustando el compacto de las pruebas.

## 3. Cambio de tiempos

Si $\eta>0$, restringimos todas las curvas y $\Gamma_z$ al intervalo $[s+\eta,t-\eta]$. Por [188, §2] las restricciones tienen déficit $\le a$ entre sus propias puntas. En [183, (2)] pedimos $M\le C_* l(\eta)^{2/3}$ con fallo $\le C\eta^2$. Por [183, (6)] las curvas originales tienen oscilación en distancias temporales de hasta $2\eta$ a lo sumo
$$
             b=C_B\left(\sqrt{a\eta}+
                              \eta^{2/3} l(\eta)^{2/3}\right).
$$
En efecto usamos el compacto ampliado de todas las puntas originales, que sigue separado de la diagonal.

Las posiciones extremas de todas las restricciones distan de $x,y$ a lo sumo $\delta+b$. La representación en $[0,1]$ de una curva y la de su restricción difieren en norma uniforme en $\le b$, puesto que los dos cambios afines de tiempo difieren en $\le2\eta$. Aplicamos §2 en el intervalo común tomando como pareja determinista la de posiciones $x,y$ en sus tiempos extremos, y ventana de radio $\delta+b$. Se comparan tanto las restricciones de las curvas elegidas como la de $\Gamma_z$ con esa misma geodésica. Si $r\ge4b$, basta usar el umbral $r/4$ en §2. Si $r<4b$ se paga $4b/r$ como cota de uno. Así en ambos casos la probabilidad se acota por
$$
                  C_B\left(\eta^2+(\delta+b)/r
                                         +a r^{-2}l(r)^2\right).
$$
Como $\sqrt{a\eta}/r\le (a/r^2+\eta)/2$ se obtiene (1). La prueba usa el intervalo común sólo para el orden, y la comparación final es sobre las parametrizaciones completas, incluidas las partes retiradas.

## 4. Estimación en los relojes

Sea $0\le d_0\le1/2$ y mantengamos los parámetros y las observaciones de [184, §1], para todas las cajas $z'$ anteriores en un mismo acoplamiento. Sea $Y$ el supremo de $\|f-\Gamma_z\|_\infty$ en todas las cajas, datos, perfiles y cadenas de déficit $d\le d_0$, con la representación de [185] parametrizada en $[0,1]$ y el convenio de inviabilidad de [187]. Entonces
$$
 \begin{split}
  \Pr\{Y>C E_R(d_0)+r\}\le C R^{-100}
      + C\left(\frac{\delta+\eta^{2/3}l(\eta)^{2/3}}{r}
                       +(d_0+R^{-4})r^{-2}l(r)^2\right).         \tag{3}
 \end{split}
$$
Se permite probabilidad exterior. Las constantes dependen de $B,B_0,\nu$ y $E_R$ es la función de [185, §1].

La aplicación directa de [185, (1)] y (1) de esta nota daría $R^{-3}$ en lugar de $R^{-4}$ en el último paréntesis. Para mejorarla trabajamos con dos cortes por vez como en [187, §2], aplicando el orden a las curvas de cada pareja. Damos los detalles porque el control simultáneo de los cortes no se deduce de una cota para un par de puntas deterministas de referencia sin esta adaptación.

**Malla común.** Usamos el evento de [185] para $D=2$ en el compacto ampliado, el de §3 si $\eta>0$, y pongamos
$$
           a_*=d_0+C_0R^{-4},\qquad
           b_*=C_B\big(\sqrt{a_*\eta}+\eta^{2/3}l(\eta)^{2/3}\big)
$$
con $b_*=0$ para $\eta=0$. En el intervalo $[S,T]=[s+\eta,t-\eta]$ tomamos la partición diádica relativa más fina de paso $\ge5/R$, con paso por tanto $<10/R$. Para cada nodo interior $u$ asociamos el corte de la cadena con tiempo de interpolación $p_j$ de [185, §1] más cercano a $u$, con desempate fijo. 

Escribimos $X(u)$ para la posición $e_j$ de ese corte. Como $u-s',t'-u\ge5/R$, el corte pertenece al sufijo visitado y el nivel está estrictamente entre los del primer y el último corte, por [184, §1]. Tenemos $|p_j-u|+|j/K-u|\le C_B/K$.

**Una pareja de nodos.** Para cualesquiera dos nodos de esa malla, se retienen los que son interiores y se agregan las dos puntas originales de $z'$. Por la prueba de [187, §2] existe una curva $\gamma$ entre las puntas de $z'$ con déficit a lo sumo $a_*$ y que en los nodos retenidos vale $X(u)$. En efecto se separa la cadena en a lo sumo tres tramos entre los cortes elegidos y las puntas de su sufijo. Las separaciones de tiempos de las consultas de [87] son $\ge4/R$ y se admiten los ajustes en los nodos y los de los extremos originales por [184, §2]. Se toma $C_0$ suficientemente grande y $K$ grande para $a_*\le1$. Si no se retuvo ningún nodo basta una geodésica.

La restricción de esa curva al intervalo común tiene déficit $\le a_*$ y sus posiciones extremas distan de $x,y$ a lo sumo $\delta+b_*$, por §3. Sea $\Gamma_+$ la geodésica en $[S,T]$ con posiciones extremas $x+\delta+b_*$, $y+\delta+b_*$, y $\Gamma_-$ la correspondiente a la resta. Todas esas puntas de referencia son deterministas.

En los nodos interiores definimos
$$
       F_+(u)=(X(u)-\Gamma_+(u))_+,\qquad
       F_-(u)=(\Gamma_-(u)-X(u))_+ ,
$$
y en los extremos $S,T$ fijamos ambos en cero. Para la pareja de nodos tomada, $F_+$ coincide en esos dos nodos con la diferencia entre el máximo de la restricción y $\Gamma_+$, y la propia $\Gamma_+$. Esto vale aun en los extremos por el encierro de posiciones. Por (2) ese máximo tiene déficit $\le a_*$ entre las puntas de $\Gamma_+$. Lo mismo vale para el mínimo y $\Gamma_-$, con la diferencia en orden contrario.

Por tanto los incrementos de $F_\pm$ están acotados en módulo por los diámetros de incrementos de [186, §2] con déficit $a_*$ en las respectivas puntas de referencia. Telescopando y sumando por [186, §3] como en [187, §2], obtenemos simultáneamente sobre todas las cadenas
$$
                        \max_{u,\pm}F_\pm(u)\le r/8
$$
salvo fallo adicional $\le C_B a_* r^{-2} l(r)^2$.

**De los nodos a las curvas.** La restricción de $\Gamma_z$ al intervalo común tiene sus extremos en la misma ventana de radio $\delta+b_*$ y es geodésica. Por §2, aplicando (1) a tiempo fijo con $a=0$ desde el par central de extremos $(x,S;y,T)$ y usando la desigualdad triangular, las dos geodésicas $\Gamma_\pm$ distan de ella en norma uniforme a lo sumo $r/8$ salvo fallo $\le C_B(\delta+b_*)/r$. La ventana está acotada por una constante según $B$. Queda $|X(u)-\Gamma_z(u)|\le r/4$ en todos los nodos interiores.

Usamos ahora [185, (1)] para cada cadena completa sólo para controlar su módulo. En el intervalo original $[s',t']$, a distancias temporales $\le 12/R$, la oscilación de $f$ es $\le C E_R(d_0)$ por [183, (6)] con déficit $\le d_0+C R^{-3}$ y el evento de [184, §2]. El mismo módulo vale para $\Gamma_z$. Como $f(p_j)$ y $X(u)$ difieren a lo sumo en $R^{-40}$, y todo punto del intervalo común tiene un nodo interior a distancia $\le10/R$, se concluye allí
$$
                       |f(v)-\Gamma_z(v)|\le C E_R(d_0)+r/4 .
$$

A distancias de hasta $2\eta$ el mismo uso de [185, (1)] y el control de §3 dan para ambas representaciones oscilación $\le C E_R(d_0)+C b_*$. Se ha absorbido el término adicional $O(R^{-3/2}\sqrt\eta)$ en $C E_R(d_0)$. Al cambiar de los tiempos del intervalo común a los de la parametrización completa de cada curva se paga a lo sumo esta cota por curva. Si $C b_*>r/4$ para la constante de esa cota, se usa $4C b_*/r$ como cota de uno. Con las mismas absorciones de §3 y sumando los fallos se obtiene (3).

## 5. Caja de $k$ columnas a tiempo físico fijado

En la aplicación puntual de [187, §3], $K=k$ y con $\tau=w$ usamos $z_k=(0,0;1/(2k^{2/3}),1-1/k)$. En (3) podemos tomar $z=(0,0;0,1)$ y $\delta=k^{-2/3}$, $\eta=1/k$. Se tiene
$$
                \delta+\eta^{2/3}l(\eta)^{2/3}=o(R^{-40})
$$
por la elección de $R$. Con $d_0\le R^{-4}$ y $r=R^{-2/3}\log^{2/3}(2+R)$, bajo los mismos parámetros que en [187], simultáneamente en los perfiles, redondeos y trayectorias admitidas,
$$
         \|f-\Gamma_{(0,0;0,1)}\|_\infty
                          \le C R^{-2/3}\log^{2/3}(2+R)            \tag{4}
$$
salvo probabilidad $O(R^{-8/3}\log^{2/3}(2+R))$.

En el mismo acoplamiento, salvo fallo adicional $O(R^{-100})$, por [87, (1), (8)] y [57, (2)] se tiene
$$
          \left|\frac{h_G(T,k)-k g(\ell)}{s_K}
                           -\mathcal L(0,0;0,1)\right|\le C R^{-4}.
$$
Se elige $\sigma=s_K$ y se usa que $c_\ell/s_K=O(K^{-1/3})$ al corregir el centro. Así la tasa de (4) vale conjuntamente con una tasa para la altura, con las **puntas límite** en las dos observaciones. Ambas son de potencia para $k=T^{a+o(1)}$, $0<a<1$ fijo. Las geodésicas de referencia son aleatorias, determinadas por el paisaje común, y las puntas de referencia son deterministas.
