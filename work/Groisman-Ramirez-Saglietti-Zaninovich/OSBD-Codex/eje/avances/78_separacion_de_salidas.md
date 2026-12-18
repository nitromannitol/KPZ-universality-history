# Separación de los grupos de salidas

**13 de diciembre de 2026.** En [77] se acotó el número medio de celdas activas. Para calcular probabilidades de máximos usaremos copias independientes en grupos separados. Mostramos que cada grupo cabe en una ventana pequeña, con probabilidad de fallo de potencia arbitraria.

## 1. Datos y enunciado

Sean los de [77, §1], incluyendo la condición [77, (1)]. En el nivel $l$ llamamos consecutivos a dos índices de celdas activas si son consecutivos en la lista creciente de índices activos. Los unimos si su diferencia es a lo sumo
$$
                          L=\lceil\ell^{12\eta}\rceil .
$$
Los grupos son las componentes de esta relación de vecindad. Denotemos por $J_G$ la envolvente convexa de las celdas de un grupo $G$. Así $J_G$ es un intervalo cerrado y
$$
                   \operatorname{dist}(J_G,J_{G'})\ge L w_l
                           \qquad(G\ne G').
$$
Para cualquier $A>0$,
$$
      \Pr\{\text{algún }G\text{ cumple }|J_G|>\ell^{128\eta}w_l\}
                                           \le C_A\ell^{-A}.     \tag{1}
$$
Las constantes se toman uniformes en las alturas permitidas, datos de prueba y pendientes de [77]. El resultado aplica al prefijo real o al browniano.

## 2. Copias en franjas disjuntas de tiempo por fila

Detallamos un acoplamiento que también se usará con los grupos ya elegidos. Trabajamos en coordenadas de desplazamientos como en [77, §1]. Para $m_b/3\le j\le\ell^\nu$ y un intervalo cerrado $I$ de longitud $\le\ell^{300\eta} w_j$, en la banda de altura $j$ queremos realizar el núcleo en todo $I^2$. Sólo se usarán centros de $I$ en ventanas físicas de grado polinómico fijo. Salvo fallo de potencia arbitraria, todos los tramos horizontales de los óptimos están, en cada fila $i+h$, $1\le h\le j$, en la región
$$
         (i+h)\lambda+I+[-\ell^{2\eta}w_j,\ell^{2\eta}w_j] .     \tag{2}
$$
El nivel inicial es $i$. El evento se toma simultáneo en los intervalos y las bandas de cada tipo de [74]. Para visitas crudas hay viabilidad en el mismo evento.

En efecto, la pendiente efectiva es $\lambda+O(\lambda\ell^{300\eta}j^{-1/3})\asymp\ell$. Tomamos [74, (4)] con parámetro de altura mínima $\kappa/4$ y exponente $\eta$. Toda salida de una fila a distancia $\ge \ell^{\kappa/4}$ del nivel inicial está a distancia $\le C\ell^{\eta/2}w_j$ de la interpolación entre las puntas por la estimación para la parte inicial. La misma cota vale para las demás salidas por la versión para la parte final de la trayectoria, ya que $j\ge\ell^\kappa$. Cada desplazamiento interpolado está en $I$. En la fila entera sólo se agrega el costo de la diferencia nominal entre dos niveles contiguos, $\lambda=o(w_j)$. Esto da (2) para todo el intervalo entre los dos cortes de cada fila, incluso en las filas vacías del libre.

Si tenemos una familia de tales $I$ cuyas ampliaciones de (2) son disjuntas, damos a cada uno una copia completa del ambiente de esa banda, común con el original en su propia región (2) y completada por procesos independientes afuera. En la ley browniana se copian incrementos, extendiendo con incrementos de nuevos movimientos independientes y fijando el origen aditivamente. Por independencia de intervalos disjuntos de cada proceso y de las filas se obtienen copias independientes entre intervalos. Si los intervalos se escogen según datos independientes de la banda, la afirmación de independencia es condicional a esos datos. En el uso posterior los grupos de celdas tienen un conjunto finito de posibles intervalos y las regiones son deterministas una vez fijos los datos.

Con fallo de potencia arbitraria el núcleo original y cada copia correspondiente coinciden en todos los pares de su $I$. En efecto se aplica la localización tanto en el original como en las copias. Los óptimos restringidos a las regiones comunes se pueden transportar en los dos sentidos con el mismo peso, sin precisar unicidad. Para un número polinómico de copias basta unión con una potencia de fallo mayor, también tras condicionar en los datos independientes que fijaron los intervalos. Primero se usa la localización para comparar con las copias. En las pruebas que aplican la independencia se usan después las leyes completas de las copias sin imponerla como condición de muestreo.
## 3. Probabilidad de varios intervalos a la misma altura

Si $2R w_m\le\ell^{128\eta}w_l$, el evento en (1) es imposible. En otro caso $m/l\ge c_R\ell^{192\eta}$. Tomemos
$$
        b=\lceil l\ell^{90\eta}\rceil,\qquad n=m-l-b .
$$
Por tanto $n\ge m/2$ para $\ell$ suficientemente grande y $w_b\asymp\ell^{60\eta} w_l$. Se utilizarán las últimas $b$ filas del prefijo que determina la actividad en el nivel $l$.

Fijemos un entero $q\ge2$ independiente de $\ell$. Consideremos $q$ intervalos cerrados deterministas $U_i$ en $I_m$ de longitudes $\le\ell^{13\eta}w_l$ separados dos a dos al menos por $\ell^{70\eta} w_l/2$. Afirmamos que
$$
 \Pr\{\max_{U_i} A_l\ge a_l-Ts_l\text{ para todo }i\}
           \le \ell^{-12\eta(q-1)}+O_P(\ell^{-P})
                       \qquad(P>0\text{ arbitrario}).             \tag{3}
$$
Si en un intervalo $g_0$ es idénticamente $-\infty$ la afirmación es inmediata.

Para la prueba, en todas las salidas de $U_i$ se representa el valor del prefijo mediante composición en el corte tras las primeras $n$ filas. Se restringe el corte a
$$
                     I_i=U_i+[-\ell^{2\eta}w_b,\ell^{2\eta}w_b] .
$$
En efecto por [74, (4)] en la banda pura de $m-l$ filas la desviación en el corte de su interpolación es $\le C\ell^{\eta/2}w_b$, y la corrección lineal desde la salida es $\le 2R w_m b/(m-l)\le C_R w_b$. Esto vale para cada entrada del dominio de $f$. Se admite el piso cero en las dos piezas en caso de visitas por viabilidad simultánea de [74, (2)]. Las duraciones de la primera pieza son comparables con $n\lambda$, dado que $n\ge m/2$, y las de la segunda con $b\lambda$ por el diámetro de $I_i$.

Los $I_i$ tienen longitud $\le\ell^{3\eta}w_b$ y sus ampliaciones de (2) en altura $b$ son disjuntas. Por §2 se reemplazan los últimos núcleos por los de copias independientes. Así con fallo $O_P(\ell^{-P})$ cada máximo en (3) coincide con
$$
       Z_i=\max_{u\in I_i,\,y\in U_i}
      \{ F_n(u)+\widetilde C^{(i)}_{n,b}(u,y)+g_0(y)\}.
$$
Se define $F_n$ por la misma fórmula de [77, §1], para todo $u\in I_i$ y manteniendo $x\in I_m$. Los $Z_i$ son independientes dadas las primeras $n$ filas y son máximos contra dos perfiles semicontinuos superiores fijos tras ese condicionamiento.

Para un intervalo de alturas de longitud $2Ts_l$ la probabilidad condicional de que $Z_i$ esté en él es a lo sumo $\ell^{-12\eta}$. En efecto en unidades $s_b$ esa longitud es $\le 2\ell^{-20\eta}$. La referencia maximizada con las mismas pruebas tiene densidad $\le C\ell^{6\eta}$ por [63, (1)] en una ventana de longitud $\le\ell^{3\eta}$ en unidades $w_b$, válida pues $\ell^{3\eta} b^{-1/3}=o(1)$. Para el real se usa [77, (2)] y [29, (4)] en ambos sentidos con ancho $\ell^{-1/6}$. La diferencia uniforme en funciones de distribución es $\le C(1+\ell^{6\eta})\ell^{-1/6}$. Sumando los errores en ambos extremos del intervalo, por límites laterales si hace falta, se obtiene
$$
              C\ell^{-14\eta}+C(1+\ell^{6\eta})\ell^{-1/6}
                                      \le\ell^{-12\eta}
$$
para $\ell$ grande. Si se cumple el evento de (3) y las sustituciones acertaron, cada $Z_i$ pertenece a $[Z_1-Ts_l,Z_1+Ts_l]$. Fijando además $Z_1$ y usando las cotas de las leyes independientes restantes obtenemos (3). En particular se evitó condicionar en el valor global $a_l$.

## 4. Del conteo a la separación

Si se produce el evento de (1) y $j$ es el primer índice del grupo, el último índice es mayor que $j+\ell^{128\eta}-1$. Para cada $r=0,\ldots,q-1$ tomemos los $3L$ índices seguidos a partir de
$$
                      j+r\lceil\ell^{70\eta}\rceil .
$$
Para $q$ fijo y $\ell$ suficientemente grande estos bloques están entre el primer y el último índice. Como los saltos entre activos en el grupo son a lo sumo $L$, en cada uno hay un índice activo. Las uniones respectivas de celdas son intervalos cerrados que satisfacen las longitudes y separaciones exigidas en §3. Para cada $j$ posible son deterministas. Aplicamos (3) a cada lista y unimos en los $O_R(1+\ell^{2\nu/3})$ posibles $j$. Elegimos $12\eta(q-1)>A+2\nu/3+1$ y $P>A+2\nu/3+1$ antes de aumentar $\ell$. Esto da (1). Es una cota para una lista escogida por el ambiente, deducida de comparaciones en listas deterministas.
