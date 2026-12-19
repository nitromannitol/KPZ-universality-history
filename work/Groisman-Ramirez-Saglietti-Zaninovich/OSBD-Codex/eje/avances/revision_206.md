# Revisión independiente de [206] · Grafo de las trayectorias hacia un destino común

**14 de diciembre de 2026. Dictamen favorable a (1)–(3).** Revisé [206](206_grafo_de_todas_las_trayectorias.md), SHA-256 de prefijo 746fd675300f181f. No encontré una brecha matemática. El costo de tres curvas cercanas al inicio se obtiene de la prueba de [204, §§2–3], incluso con la segunda ventana ampliada. La comparación de grafos cubre cualquier desempate de los óptimos exactos. En §4 preciso la dirección de la inclusión de sucesos para selecciones sin hipótesis de medibilidad.

## 1. Parámetros y nodos

Se fijan $s,t,y,I$, los parámetros $a,d,r$ y la malla determinista, incluido un límite para la cantidad de nodos de la forma $C_B/d$. La constante puede absorber el factor prefijado en ese límite. Si $d>r^3$, el primer sumando de (1) supera uno. Si $d$ está separado de cero según $B$, ese sumando está separado de cero. Basta por tanto tomar $d\le r^3$ y $d$ pequeño según $B$.

Con $L=\log(2/d)$, [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) permite imponer $M\le C_B L^{2/3}$ salvo fallo $O_B(d^2)$. Por [186, (5)](186_inclinaciones_y_diametro_de_incrementos.md) en cada nodo con $a>0$, el fallo para diámetro menor que $r/2$ cuesta a lo sumo $C_B a r^{-2}\log^2(4/r)$. Tenemos $a\le\sqrt d\le1$ y $\log(4/r)\le C L$. Se suma sobre la malla, incluyendo ambos extremos. Para $a=0$ basta [183, §3] en esa lista finita. Esta unión sólo emplea pares deterministas.

Se escoge después $0<c_B\le1$ en $h=c_Br^{3/2}/L$ para tener $h<(t-s)/2$. En [183, (6)] el logaritmo a escala $h$ se acota por $C_B(L+|\log c_B|)$ usando $r\ge d^{1/3}$. El término con logaritmo crece con la duración hasta $h$, por el mínimo de dos impuesto al logaritmo en [183]. Los dos términos, divididos por $r$ y salvo constantes de $B$, se acotan por
$$
     \sqrt{c_B}(d/r)^{1/4}L^{-1/2},
       \qquad c_B^{2/3}(1+|\log c_B|/L)^{1/3}.
$$
Así el radio $r/4$ sirve a la vez para todas las curvas y entradas del ensayo. Además $d/r\le d^{2/3}$ permite pedir $d+r/2\le r$.

## 2. Un único borde para toda la curva

Supongamos un contacto en $u\in(s,s+h]$ con la geodésica de un nodo. Sean $P$ el nodo inicial espacio-temporal, $Q$ el punto de contacto y $Y=(y,t)$. En el prefijo de esa geodésica seguido del sufijo de la curva $\gamma$, el déficit es
$$
  \mathcal L(P;Y)-\mathcal L(P;Q)-W(\gamma|_{[u,t]})
       =\mathcal L(Q;Y)-W(\gamma|_{[u,t]})\le a .
$$
Se usaron la optimalidad por tramos y [188, §2](188_cubrimiento_por_coeficientes_de_las_curvas.md), válido para toda partición en la misma realización. Es esencial el destino común. Desde $u$ hasta $t$ el diámetro del nodo controla la distancia a esa geodésica. Antes de $u$ basta $d+r/2$. En $u=s$ la curva ya pertenece a la familia del nodo y se prescinde de la concatenación.

En ausencia de ambos contactos, el origen es estrictamente interior a la celda. Las dos diferencias de posición entre la curva central y los bordes conservan sus signos estrictos hasta $s+h$ inclusive. Un encuentro entre los exteriores también forzaría un contacto con la central. Hay separación positiva en el cerrado por continuidad, sin exigir una cota determinista sobre esa separación. Los dos prefijos exteriores tienen pérdida cero y el restante tiene pérdida $\le a$.

## 3. Prueba de tres curvas con radio creciente

La aplicación de [166, (1), §4](166_ley_conjunta_de_observaciones_cercanas_y_separadas.md) usa
$$
          (X,v)\longmapsto(x_i+h^{2/3}X,\ s+h v).
$$
Los dos centros son deterministas e iguales a $x_i$. No se necesita inclinación. El déficit de cada prefijo entre sus propias puntas se divide por $h^{1/3}$ pues se transforman todas las sumas de las particiones con ese mismo factor. Así, con $\alpha=\sqrt d/h^{1/3}$, se tienen
$$
 \frac{d}{h^{2/3}}=\alpha^2,\qquad
 \frac{d+r/4}{h^{2/3}}\le C_B L^{2/3},\qquad
 \frac a{h^{1/3}}\le\alpha .
$$
Como $\sqrt d\le\alpha=c_B^{-1/3}(d/r)^{1/2}L^{1/3}\le C_Bd^{1/3}L^{1/3}$, para $d$ suficientemente pequeño se cumple $\alpha<1/2$ y $L_\alpha=\log(2/\alpha)\asymp L$.

La ventana grande puede exceder el radio uno del enunciado de [204, (1)](204_ventanas_del_paisaje_y_ausencia_de_brazos.md), versión f115984f6044. Verifiqué por eso la aplicación de su §2 con la ampliación de §3.

* Fijos $d,r$, el compacto normalizado de las dos ventanas es fijo. Se toman $K=n$, $\ell=n^{80}$ en esa prueba auxiliar. [185, (2)](185_aproximacion_bilateral_de_las_curvas_por_accion.md) recupera tres cadenas de visitas con pérdida total $\le(\alpha+o(1))S$, $S=\sqrt\ell\,n^{1/3}$. A lo largo de una extracción con aciertos eventuales y paisaje común, las cadenas son disjuntas en marcas por la separación en el cerrado y [184, §4](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md). Los tiempos de interpolación $j/n$ son los mismos en las tres cadenas.
* El paso a déficits frente a los libres cuesta $O(n^2\log n)=o(S)$ en crudo, por [204, §2] y [194, §2](194_curvas_disjuntas_casi_optimas_en_dos_ventanas.md). En efecto la duración por fila de la partición igual es $\ell(1+O_{d,r,B}(n^{-1/3}))$ y la ventana física sigue teniendo tamaño polinómico a $d,r$ fijos. Este cambio compara máximos escalares y deja intactas las cadenas recuperadas.
* Escribiendo $W=S^2=w/2$, los centros físicos están separados por $n\ell$ y las longitudes son a lo sumo $4\alpha^2 W$ y $C_B L^{2/3}W$. En [203, (1)](203_cadenas_disjuntas_entre_ventanas_desiguales.md) sirven $k=3$, $f=1$, $\lambda=n^{80}$ y $A\ge80$ fijo suficientemente grande. Para $L_\alpha$ grande, $L_\alpha^A$ absorbe los factores de las dos ventanas y del déficit. Se toma $n$ suficientemente grande para $\log n\ge L_\alpha^{14}$ y se pasa al límite inferior de los eventos discretos. El acoplamiento auxiliar puede depender del compacto y su fallo desaparece antes de variar $d,r$. La constante que queda es la de [203].

El evento de tres curvas entre esas ventanas deterministas se estima sin condicionar a las cotas sobre $M$ o los nodos. Por celda cuesta $C_B L^{C_B}\alpha^3$, donde $\alpha^3=c_B^{-1}L d^{3/2}r^{-3/2}$. Tras la unión sale la primera parte de (1), que absorbe también $O_B(d^2)$. La prueba cubre toda curva elegida después de ver el paisaje, sin sumar sobre orígenes interiores.

## 4. Las dos distancias al grafo y la medibilidad

Por [205, (1)](205_geodesicas_hacia_un_destino_fijo.md), versión eb10130f80f4, el grafo contiene todas las geodésicas de esos orígenes. Es compacto por [183, (4), (6)] y cierre de las igualdades para cada partición al variar $x$ y la curva. Para cada $K$ los dos formatos discretos usan a lo sumo dos mallas temporales fijas en $[s,t]$. Los tiempos físicos de corte quedan entre extremos acotados para esa escala y la corrección es afín. Los interpolantes pertenecen a un conjunto acotado en el espacio de funciones lineales por tramos de la malla común refinada. Esto da compacidad al tomar el cierre.

Se usa [185, (1)], versión c3bf5236a92e, con $D=1$ y el único acierto simultáneo de coste $O_{B,\nu,B_0}(R^{-100})$. Para $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$, las visitas usan $(i,j]$ y OSBD usa $i,\ldots,j$ con la extensión hasta el corte $i-1$. Rigen el apoyo determinista $b_\ell\in\partial^+g(\ell)$, los centros $(j-i)g(\ell)+b_\ell w(y-x)$ y $K g(\ell)(t-s)+b_\ell\tau(y-x)$ respectivamente, y los márgenes físicos de [184, §1]. En OSBD la pérdida es $(H-G_0-\#\gamma)/s_K$ para el perfil elegido, con $s_K=\sqrt\ell K^{1/3}$. La corrección del interpolante da exactamente las puntas nominales. Se permiten las selecciones de perfiles, perturbaciones, inclusiones, cadenas y cortes allí previstas, en los relojes ordinarios de [59, §§1–2](59_transferencia_osbd.md).

Para cada par discreto, por monotonía de $E_R$ se paga $C E_R(q)$ hasta una curva de déficit $\le a=q+C R^{-3}$ del mismo origen. Por (2) se paga a lo sumo $r$ hasta una geodésica de borde y $\le d$ en origen. La distancia a $\mathcal G$ es continua, así que sirve el cierre. Recíprocamente, para cada geodésica de $\mathcal G$, (2) da un borde a distancia $\le r$. Cualquier cadena admitida y presente en ese nodo cuesta a lo sumo $C E_R(q)+r$ hasta su geodésica, por [185, (1)] y el control de nodos. La distancia de Hausdorff queda acotada por $\max(d,2r+C E_R(q))$, suficiente para (3). Se permite trasladar el origen hasta el nodo. Esto explica cómo se aproximan ambas ramas de un empate aunque la selección discreta siempre desempate del mismo modo. Los óptimos exactos existen en el acierto por finitud de los premios y de las listas de marcas en cada caja.

**Precisión de redacción.** Para evitar ambigüedad en «inclusión en el acierto medible», escribiría que existe un suceso medible $E$ con la probabilidad inferior indicada y que
$$
        E\ \subseteq\ \{\text{vale (3) para toda familia admisible}\}.
$$
La probabilidad exterior de fallo de cualquier selección queda así acotada por $\Pr(E^c)$. Se puede tomar la intersección de los aciertos de [185], de [205] y de las pruebas finitas anteriores en la completación. La existencia de curvas en los ensayos se expresa por proyección de condiciones borelianas usando particiones relativas racionales, continuidad y separación en el cerrado. Para los nodos se pueden usar las geodésicas medibles de [183, §3]. El acierto corresponde a los parámetros y la malla prefijados. La cuantificación adaptativa no se extiende aquí a cambiar el destino ni la malla.

## 5. Tasas y dependencias

Si $a^{1/5}\le r\le1$ y $d=a^{2/3}r^{-1/3}$, para $a$ pequeño se tiene $a^2\le d\le a^{3/5}$ y $d\le r^3$. Los dos sumandos de (1) valen $a^{1/3}r^{-5/3}$ y $\log(2/d)\asymp\log(2/a)$. En la frontera $r=a^{1/5}$ la cota puede ser trivial. Con $q=O(R^{-3})$ tenemos $a\asymp R^{-3}$ tomando $C>0$, y $E_R(q)=O(R^{-2/3}\log^{2/3}(2+R))$. Los pares de exponentes de $r,d$ iguales a $(1/2,11/6)$ y $(3/8,15/8)$ dan respectivamente $1/6$ y $3/8$ en los dos términos de probabilidad, antes de los logaritmos. Se conservan [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) y sus alturas en el mismo acoplamiento. La suma sobre nodos no multiplica el fallo de [185].

El uso de [185, (2)] para obtener [204] y después de [185, (1)] para (3) es acíclico. [185] parte del control de campos y cortes anterior, [203, §§1–4] trabaja en palabras y [205, §1] usa [195, §2](195_confluencia_hasta_un_tiempo_fijo.md) y [204, §4]. Se prescinde de la mejora opcional de [203, §5].

Cotejé en sólo lectura el [tomo II de densidad fija](../../avances/objetivo_2/manuscrito_paisaje.md), caps. 30–31, 32 §4 y 45 §1, SHA-256 de prefijo 08402d919997f285, y [su revisión](../../avances/objetivo_2/paisaje/revision.md), §§4, 9 y 14, fd6cfdfdbc8191df, consultados el 14 de diciembre de 2026. Los dictámenes son favorables bajo las entradas de esos capítulos. Allí se trabaja bajo (CU) en compactos interiores, $c=v'(\rho)$, con unidades de filas $\tau T^{2/3}$ y de premio $\sigma T^{1/3}$, $\tau^2=2\sigma v''(\rho)$. La parábola del paisaje es la misma. El cap. 32 §4 trata listas finitas de puntas deterministas y el cap. 45 §1 usa calibración de los exteriores, optimalidad del central y una conclusión cualitativa en relojes ordinarios. Ninguna de esas estimaciones interviene como premisa de (1)–(3). Tampoco se usa la dirección inversa de consulta sobre [204] indicada en el [registro de densidad fija](../../REGISTRO.md) para las notas de brechas y triple.

En el eje la posición de la curva se obtiene de tiempos físicos con unidad $w=2\ell K^{2/3}$. Las constantes provienen de las notas del eje con $\nu,B,B_0$ fijos. Al tender $K/T=1/\ell$ a cero no se extrapola ninguna constante de (CU). Para $K=T^{a_{\rm eje}+o(1)}$ basta $\nu\ge1$ y $\nu>a_{\rm eje}/(1-a_{\rm eje})$ porque $\log K/\log\ell$ tiende a ese cociente. No interviene ningún sesgo por masa o por evento.
