# Cuatro consultas en los mismos cortes

## 1. Unidades y datos

Trabajamos a densidad fija bajo (CU) en un compacto interior de pendientes, con las unidades y los parámetros $c,\sigma,\tau,L_T$ de [campo](../campo/campo.md) en la pendiente base. Por [aplicación](../forma/aplicacion.md) se puede usar todo compacto de pendientes interiores con $0<c<1$. Para el resto de esta nota $r=2^{-j}$ pequeño es un parámetro de resolución, distinto de la pendiente. Tomamos
$$
                A=r^{-\alpha},\qquad L_T\ge r^{-1000}.
 \tag{Resolucion}
$$
El exponente $\alpha>0$ es fijo y suficientemente pequeño. Los factores $K$ significan constantes $\le C A^C$ cuyos grados se eligen independientemente de $\alpha$ para $0<\alpha\le1$. En un número finito de restricciones $K r^\beta\le1$ con $\beta>0$ fijo se toma $\alpha$ pequeño al final y luego $r$ pequeño. En particular $A\ge 1+\log(1/r)$. El tiempo físico $T$ crece más rápidamente que cualquier potencia de $1/r$ en este rango.

En tiempo $u\in[0,1]$ la fila $i$ tiene coordenada $x=(i-cTu)/(\tau T^{2/3})$. En la losa fresca tomamos dos entradas deterministas $f,g$ en el mismo conjunto finito no vacío de la red a tiempo cero, con precios en unidades centradas, y dos destinos $a<b$ de la red a tiempo uno. Todos están en $[-A,A]$ y $b-a\ge 1/A$. Los precios son reales arbitrarios, restando en cada entrada su máximo. A la entrada se suma el premio centrado por $+\rho(i_{\rm fin}-i_{\rm ini})-v(\rho)T$ y dividido por $\sigma T^{1/3}$, con $-\infty$ sin acceso. Comparamos las cuatro consultas con las del paisaje con exactamente esas posiciones e iguales precios, conservando la entrada sólo en la lista dada.

Sea $\mathcal D$ la malla de $[0,1]$ de paso $r^{30}$. Para cada una de las cuatro consultas consideramos las trayectorias de pérdida a lo sumo $r^{100}$ en OSBD. En la referencia, en un corte $u$ interior, para la entrada $f$ y el destino $b$ por ejemplo, consideramos todas las posiciones de déficit $\le 10r^{100}$ en
$$
      z\longmapsto
           \max_x\{f(x)+\mathcal L(x,0;z,u)\}
                            +\mathcal L(z,u;b,1).
$$
El supremo sobre $z$ es el precio de la consulta. Para la entrada $g$ o el destino $a$ hacemos los reemplazos correspondientes.

Bajo (Resolucion) hay un acoplamiento con las siguientes propiedades salvo probabilidad $\le C r^\alpha$.

1. Las cuatro consultas tienen acceso y cada valor difiere de su análogo continuo en a lo sumo $r^{200}$. Las trayectorias discretas indicadas están en radio $K$, tienen premio centrado en todo subintervalo $\ge-K$ en las unidades del total y módulo transversal $\le K(|u-v|+1/T)^{1/3}$.
2. Para cada consulta y todo $u\in\mathcal D\cap[1/4,1-A^{-20}]$ las posiciones discretas de todas esas trayectorias y las de déficit indicado en la referencia, tomadas **juntas**, tienen diámetro $\le r^{12}$.
3. En la referencia, dadas geodésicas óptimas de las consultas, todas sus posiciones en $\mathcal D$ están en radio $K$. Sus desplazamientos entre puntos de $\mathcal D$ son $\le K|u-v|^{2/3}$. Para cualquier radio prefijado $K_0$ del mismo tipo, simultáneamente en $u<v$ de $\mathcal D$ y $|x|,|y|\le K_0$,
$$
      \left|\mathcal L(x,u;y,v)+\frac{(y-x)^2}{v-u}\right|
                          \le K (v-u)^{1/3}.
 \tag{ParabolaEnCortes}
$$
La geodésica se puede interpretar sólo por sus igualdades de composición en la malla. No se requiere ningún control cuantitativo de su unicidad entre cortes.

## 2. Tramos de OSBD

Aplicamos (PaisajeConTasa) y usamos $H^+$ solamente en acceso. La primera comparación es entre supremos en las mismas listas finitas. El precio en cada consulta es $\ge-C A^2$ por un origen de precio cero y (PisoCaja) de [techos](../cuantitativo/techos.md) con $D=C A$, salvo fallo $Ce^{-dA^3}$. Todas las entradas son no positivas. Pedimos $V\le A$ en (Trayecto) de [coronas](../coronas.md), con fallo $\le C/A$. Esto basta para la primera propiedad, como en [caminos §3](../cuantitativo/caminos.md). Precisamos el grado en el módulo. En el tramo entero, desde la punta final, la cota superior $C A(1+A)^{1/20}-k\,\operatorname{osc}x$ y el piso $-C A^2-1$ acotan todas las posiciones por $C' A^2$. En un subtramo, restar los techos de los dos complementos desde sus extremos exteriores da un piso $-C'' A^2$ en las unidades del total. Volviendo a aplicar (Trayecto) allí queda el módulo con constante $\le C''' A^2$. Todo esto vale también en los dos lados de cada actualización.

## 3. Tramos del paisaje

Por (TechoRecta) de [techos](../cuantitativo/techos.md) con $D=C A$ en las unidades propias de cada franja de duración $w=u,1-u$ para $u$ interior de la malla, un precio conectado con una de las puntas de radio $A$ y con $z$ queda acotado superiormente por
$$
      C' A^2 w^{1/3}
        +D w^{-1/3}\big(A-k(|z|-A)\big) .
$$
La unión de $O(r^{-30})$ fallos exponenciales en $A^3$ cuesta $O(r^2)$ para $\alpha$ fijo. Con el piso en la duración completa, todos los puntos de déficit $\le1$ quedan en radio $C A$, con $C$ suficientemente grande, también a los tiempos muy próximos a las puntas.

Para (ParabolaEnCortes) se escala cada duración a uno, y se divide la caja espacial en intervalos unitarios en esas unidades. En cada pareja de intervalos se usa la invariancia del núcleo corregido por la parábola bajo traslaciones separadas de las dos coordenadas, por estacionariedad y cizalla de [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309#page=54). En la caja unidad se aplican (TechoRecta) y (PisoCaja) con $D=C A$. La unión es de tamaño polinómico en $1/r$ aun sumando sobre los dos tiempos, por lo que basta el mismo costo. Se puede incluir al menos el radio de posiciones ya localizado.

Consideremos un intervalo diádico de largo $w$ en la malla con punto medio también allí. Por igualdad de composición, si las posiciones inicial, media y final son $x,z,y$, se tiene
$$
        4(z-(x+y)/2)^2/w\le K w^{1/3}
$$
al restar las tres parábolas. Así los desplazamientos en un hijo están acotados por la mitad del desplazamiento en el padre más $K w^{2/3}$. Tras dividir por la longitud a la potencia $2/3$ hay contracción $2^{-1/3}$ sobre el término del padre. Desde el desplazamiento inicial de módulo $\le2A$ se obtiene el control diádico. Se suman a lo sumo dos piezas por nivel para el desplazamiento entre dos puntos cualesquiera de la malla.

## 4. Comparar todos los candidatos

Para cada tiempo de la segunda propiedad, la duración final $w=1-u$ es $\ge A^{-20}$. En los radios localizados, (PaisajeConTasa) se aplica a las dos franjas. Cada trayectoria discreta admitida aporta a la referencia una posición de déficit $\le r^{100}+3r^{200}$, porque basta mayorar el premio de cada tramo por el óptimo con sus puntas y comparar los precios. Se conserva el mismo origen de la lista.

Para acotar el diámetro en la referencia usamos la sección final independiente del perfil hasta $u$. Tras trasladar el destino a cero y escalar $w$ a uno es una primera línea parabólica, posiblemente reflejada. El radio de los candidatos queda acotado por $K$ en esas unidades y el déficit permitido es $\le K r^{100}$. La separación $r^{12}$ se conserva como minorante al reescalar. Se divide la ventana por huecos de largo $r^{12}/3$ sobre una red del mismo paso. Si existen dos puntos de la referencia de separación $>r^{12}$ y déficit permitido, los máximos a ambos lados de algún hueco difieren en módulo a lo sumo en ese déficit. Por (DosZonas) de [maximizador §3](../cuantitativo/maximizador.md) condicional en el perfil anterior, el costo sobre todos los huecos es a lo sumo
$$
                   K r^{-12}(K+r^{-6}) r^{100}\le K' r^{82}.
$$
Usamos radios deterministas y no condicionamos en el evento de localización. La unión sobre cortes y consultas cuesta $\le K r^{52}$. Ajustando $\alpha$ como en §1 queda el error total anunciado.

