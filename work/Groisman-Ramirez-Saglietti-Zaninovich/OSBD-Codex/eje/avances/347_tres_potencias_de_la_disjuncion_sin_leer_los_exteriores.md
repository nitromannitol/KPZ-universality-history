# Tres potencias de la disjunción sin leer los exteriores

**15 de diciembre de 2026. Objetivo A.** Para [249] interesa conservar el soporte de un test exterior al cobrar el fallo de un radio. De las cuatro potencias de [130, (1)] se pueden recuperar tres con una sola banda interior y sus extremos variables. El empalme de [341] se necesita sólo en uno de los lados.

## 1. Ensayo en dos franjas

Usamos la ventana polinómica de [08] con $2r$ filas de Poisson independientes de tasa uno, $r\ge\ell^c$, $\lambda\asymp\ell$, $s_r=\sqrt\ell r^{1/3}$, $w_r=s_r^2$. Los parámetros de potencia son positivos fijos. Las celdas deterministas $I,J$ tienen ancho $\le C w_r$ y diferencia de centros $2r\lambda+O_{\log}(w_r)$. Como en [341] se admiten ambos lados de las marcas, y $K$ denota polilogaritmos. Dado $\ell^\eta\le d\le s_r\ell^{-\eta}$, consideramos el siguiente suceso $\mathcal B$.

* Existen entradas $a,a'\in I$ y una salida $z\in J$ con dos cadenas a déficit $\le K_0d$ cada una respecto del libre entre **su propia entrada** y $z$. Las dos cadenas son disjuntas en marcas en las primeras $r$ filas y tienen un mismo corte $y$ tras ellas.

Para todo $K_0$ polilogarítmico fijo,
$$
                   \boxed{\Pr(\mathcal B)\le K(d/s_r)^3.}          \tag{1}
$$
Se permite que los dos sufijos desde $y$ sean el mismo. También sirve la orientación reflejada.

Escribimos $V(t,y), V_2(t,y)$ para las dos primeras longitudes RSK de las primeras $r$ filas. En las $r$ últimas ponemos $F_z(y)=L_{r,2r}(y,z)$. Sea $L(t,z)$ el premio libre total. Trabajamos primero en la regularidad simultánea de [08, (2)] y [07, (MC3)] en los corredores deterministas necesarios, con fallo de potencia arbitraria.

Tomando $a\le a'$ y por la identidad de [130, §2] con la misma salida, hay un corte $t\in[a,a']$ con
$$
                  V(t,y)-V_2(t,y)\le 2K_0 d .                     \tag{2}
$$
En efecto las dos restricciones tienen en conjunto déficit $\le2K_0d$ respecto de la suma de sus propios libres. Además
$$
                     L(t,z)\le V(t,y)+F_z(y)+K_0 d.               \tag{3}
$$
Para cada $u\in[t,z]$ con $u\ge y$ se acota $V(t,u)-V(t,y)$ por $V(a',u)-V(a',y)$. Para $u\le y$ se usa la cota con $a$. Ambas se siguen por la desigualdad cuadrangular de [130, §2]. En cada caso los cortes de la comparación están en orden admisible y, al sumar el resto desde $u$ hasta $z$, rige el déficit del camino correspondiente. Se toma el máximo en $u$. La misma prueba funciona si alguna de las puntas coincide con un corte de marca.

Por [08, (2)], $y$ está en una ventana determinista de radio $K w_r$ en torno al centro de $I$ más $r\lambda$. Redondeamos $t,y$ a $t_0,y_0$ en mallas de paso $d^2$ en sus respectivas ventanas. Se requieren entonces
$$
 \begin{split}
 V(t_0,y_0)-V_2(t_0,y_0)&\le K_1d,\\
 L(t_0,z)&\le V(t_0,y_0)+F_z(y_0)+K_1 d                          \tag{4}
 \end{split}
$$
con $K_1$ polilogarítmico fijo. En efecto [07, (MC3)] con pendiente $1+\lambda^{-1/2}$ da error $\le Kd$ al mover una punta por vez. Las dos longitudes en (2) usan la misma pendiente y en (3) se cancelan en cada cambio los términos lineales, incluidos los del libre de $2r$ filas cuando cambia $t$. La otra punta se admite móvil por la malla entera de anclajes en ambos sentidos de lectura y la monotonía de las longitudes de [130, §2]. Se conserva el mismo $z$ en (4). Hay $\le K(s_r/d)^4$ pares deterministas en las mallas.

## 2. La salida móvil

Para cada par fijo $t_0,y_0$ de los anteriores, la probabilidad de (4) con **algún** $z\in J$ es a lo sumo
$$
                             K(d/s_r)^7 .                          \tag{5}
$$

A salida determinista, incluso si en las filas posteriores a $y_0$ se han recortado hasta $r/8$ filas por el extremo final y se usan celdas con las cotas de [341, §3], se aplica el cálculo del techo interior de [130, §5]. En efecto (4) implica el techo
$$
       V(t_0,u)+F_z(u)\le V(t_0,y_0)+F_z(y_0)+K_1 d
                       \quad(|u-y_0|\le w_r/4).
$$
Usamos la notación actualizada de $L,F$ en los recortes. Todas las duraciones de referencia siguen dentro de $K w_r$ de la correspondiente altura por $\lambda$. Las dos ventanas están en el interior del dominio puesto que $r\lambda\gg w_r$. En las ventanas desde $y_0$ hasta las dos puntas $y_0\pm w_r/4$ se fijan las alturas en los extremos, la información exterior y los pisos del par $V,V_2$ y de $F_z$. Se usa la ley de puentes de [08, §4] y los incrementos entre puntas de módulo centrado $\le K s_r$ por [07], descartando sólo una excepción de potencia arbitraria. El orden con el techo es decreciente en los tres perfiles físicos intermedios. Se quitan los pisos manteniendo el orden de las dos primeras líneas en $V$. En cada ventana el ensayo con tres puentes del cálculo de [130, §5] tiene diámetro $\le Kd$ en el centro y $\le K s_r$ en la otra punta. El cociente por el orden ya exigido en las dos primeras líneas da a lo sumo $K(d/s_r)^2$ por ventana, con ambas orientaciones y los desplazamientos de escalera de esa prueba. Las dos ventanas son condicionalmente independientes. La brecha entre las dos primeras líneas en el centro cuesta $K(d/s_r)^3$ en la ley sin condicionar por [113, (2)]. Se obtiene (5) a extremos deterministas. No se usó el techo de diámetro macroscópico de [130, (7)].

Para pasar a salida variable $z$ la segunda línea de (4) se representa por una cadena de déficit $\le K_1d$ en $[t_0,z]$ con cruce en $y_0$, elegida óptima en cada una de las dos franjas. En particular es óptima libre en el borde final. Se aplica la recursión de [341, §3] a $J$, manteniendo la entrada $t_0$ fija y haciendo hasta $\lceil\Lambda\rceil$ recortes de $\lfloor r/(16\lceil\Lambda\rceil)\rfloor$ filas del extremo final. Si la cadena encuentra en ese borde al flanco hacia una punta de la pieza elegida en $J$, sustituimos en la canónica del flanco el tramo **desde $t_0$** hasta el encuentro por el de la cadena. Su déficit en ese tramo es $\le K_1d$ por sustitución. Se conserva el corte $y_0$ y la primera línea de (4) no lee el borde. De este modo se conserva (4) a salida de vértice.

En ausencia de los dos encuentros la cadena queda entre los dos flancos sin tocarlos en las filas del borde. Las tres restricciones son óptimas y disjuntas en marcas. Sus cortes anteriores al borde se localizan con las dos canónicas de flanco. El evento ampliado de [07, (B3)] en ese borde sólo lee las filas retiradas. La cadena restante conserva el cruce $y_0$ y el presupuesto a sus nuevos extremos, por lo que (4) se mantiene en la parte que queda. En recortes posteriores basta tomar de nuevo una testigo óptima a cada lado de $y_0$. Al retirar la regularidad, la brecha y el ensayo residual leen sólo las filas restantes. Con las mismas piezas de ancho $\delta w_{\rm borde}$, $\delta=\Lambda^{-B_0}$, el coeficiente de recursión es $\le K\delta^{1/8}$ como en [341]. Se conservan las cotas polilogarítmicas de los desplazamientos de centro en cada recorte. Tomamos $B_0$ suficientemente grande para contraer por $\Lambda^{-2}$, con la misma cota de vértices anterior uniforme en las alturas restantes. Esto prueba (5). Sumando los pares de malla se obtiene (1).

## 3. Intersección con un suceso exterior en la raíz

En una raíz determinista como en [119] con márgenes macroscópicos a ambos lados de una banda de $2r$ filas, $r/M\le\ell^{-c'}$ y los demás márgenes de §1, consideremos el suceso $\mathcal P$ de [130, (1)] en la frontera media. Es decir, hay dos cadenas de déficit $\le K_0d$ en la raíz, disjuntas en las primeras $r$ filas de la banda, con el mismo corte al término de esas filas. Sea $Y$ un suceso medible en el exterior de las $2r$ filas, con datos independientes si se desea. Para todo $\epsilon,A>0$,
$$
             \Pr(\mathcal P\cap Y)
                \le C_\epsilon\ell^\epsilon (d/s_r)^3\Pr(Y)
                                    +O_A(\ell^{-A}).              \tag{6}
$$

Reemplazamos desde el corte común los dos sufijos por un mismo óptimo de esa cola. No se pierde peso. Las restricciones a las $2r$ filas tienen salidas iguales y conservan su déficit respecto de sus propios libres. En la regularidad de [08, (2)] los tiempos de entrada difieren en a lo sumo $K w_r$ entre sí, pues desde ellos hay el mismo corte tras $r$ filas y las dos duraciones difieren de $r\lambda$ en $\le K w_r$. Ambas duraciones totales están a distancia $\le K w_r$ de $2r\lambda$.

Remuestreamos las $2r$ filas como en [136, §2] conservando la entrada y salida de una de las cadenas. Los libres a los mismos cortes cambian a lo sumo $K s_r$ en la ley conjunta salvo fallo arbitrario, por las colas uniformes y duración en la cadena antigua y el nuevo óptimo. En la copia queda una cadena con esos extremos a déficit $\le K' s_r$. A ancho $w_r\ell^\delta$ para $\delta>0$ arbitrariamente pequeño respecto de $c'$, [119, (3)] da $\le\ell^\delta$ celdas de entrada salvo fallo arbitrario. Se subdividen y se cubren las dos entradas por una misma celda de longitud $K w_r$ y la salida por otra de ancho $K w_r$. Para usar §1 con celdas de ancho de constante por $w_r$, se puede aplicar su prueba directamente a estos anchos polilogarítmicos. En efecto la entrada sólo altera el número de $t_0$ y el corredor de $y_0$ por un factor polilogarítmico en §1. En la salida basta la unión en $K$ celdas de ancho $w_r$ porque el corte de salida es único. El número total de ensayos es $\le K\ell^{2\delta}$ después de truncar.

La lista se lee en la copia y también se puede leer allí $Y$. Tras quitar las regularidades, las filas antiguas de la banda son independientes de ésta. El ensayo (1) en ellas, sumado en la lista, da (6) al elegir $\delta$ suficientemente pequeño. Esto no requiere conservar la disjunción en la copia. Al invertir la lectura también se obtiene (6) cuando la disjunción está en las últimas $r$ filas con el mismo corte de ingreso en ellas. $\square$
