# Revisión adversarial de [322] · Masa y fallo de la hija marcada

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [322](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md), SHA-256 3e976362cd99989fc820c6fbcba4726a0432303b60ca70247f503113dfcff3ad. Se sostienen (1)–(5) en los rangos declarados. La cota de (4) controla el error condicional integrado con la indicadora de masa materna suficiente. No encontré una brecha en el traslado, en los cortes laterales ni en las potencias. Se toma el radio grande de [318] con $W\ge3$, como permite esa convención y satisface la elección de [320, §4].

## 1. Insumos y alcance

Cotejé [254, §§1–2,4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [306, (1)–(3) y §4](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), 0694ac8c487c7e4c, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, [313, (1)–(2) y §3](313_conexiones_desde_cualquiera_de_las_puntas.md), 30c2058adeddd99b, [318, §1](318_las_celdas_y_sus_datos_exteriores.md), 32f6ab8406b10f66, [319, §2](319_sustitucion_en_una_celda_y_dos_inserciones.md), 651f97611050334e, y la elección de $W$ en [320](320_dos_exteriores_y_una_muestra_de_referencia.md), fbbac1273ed2462d. Los identificadores breves son prefijos SHA-256. En lectura consulté [01, geometría y acceso](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [49, líneas 14–94](../../avances/auditoria_kpz/prueba/49_masas.md), 4b9bcdcc6c613f54, y [su dictamen, §1](../../avances/auditoria_kpz/lecturas/parada.md), 031c7d588cc22c4f. Las constantes para el eje salen de [306], [307], [313] y la geometría de [318]. No intervienen el empalme de [321] ni una comparación previa de masas.

Fijados el precio y la distancia, $u=M^2t$ es la época física. La intensidad por fila es $du=M^2dt$. Los pesos $I,B_{0n}$ se calculan con las alturas enteras y sus integrales llevan ese factor. En las pruebas de caminos,
$$
 U=\frac{H/M+p\Delta i-Mj_p\Delta t}{B},\qquad
 x=\frac{i-t-x_C}{R},\qquad R=B^2.
$$
Por [306, (1)], $I Z_*=B_{0n}/2$ también donde $I=0$, y $1/2\le j_p/2\le\mathfrak m_n\le C$. En particular $j_p$ está acotado.

## 2. Desintegración y transición

Para una función medible no negativa $\varphi$ del dato,
$$
 \mathfrak m_n\mathbb E_{\nu_n}\varphi(G_j)
    =\sum_C\int \varphi(C,o)m_C(o)\,d\mathbb P_{\mathcal O_C}(o).
$$
En efecto se parte la integral de $I\varphi$ por celdas y después se integra Poisson ordinario en $U_C$. Los cortes de celda se asignan una sola vez por la convención semiabierta. Si el recinto llega después de cero, las épocas de prueba siguen restringidas a $t<0$. Los relojes bilaterales adicionales se integran normalmente. Con $\varphi=1$ se obtiene (1) y el dato marcado tiene masa positiva y finita casi seguramente.

Para cada madre de exterior $o$ se reparte el punto en las hijas $D$ de un índice inferior prefijado. Dentro de cada sumando se integra primero en $U_D$ y queda
$$
 m_C(o)=\sum_{D\subset C}
       \int m_D(o,\omega)\,d\mathbb P_{U_C\setminus U_D}(\omega)
$$
para casi todo $o$. El solapamiento entre recintos de hijas distintas no afecta esta cuenta, pues lo que se particiona es la ubicación del punto. Esto normaliza (2), sin factor por el número de hijas o por el jacobiano espacial. Divisibilidad y anidamiento dan $G_j$ como función de $G_{j-k}$. Las versiones por integración ordinaria a precio e índices fijos se pueden elegir simultáneamente en las celdas numerables. Los nulos de exterior no ganan masa al sesgar por $m_C$. En el cambio de tiempos se usan las mismas funciones del exterior antes y después.

## 3. Cola de la masa y tamaño del recinto

Escribo $z$ para el umbral de (3), $p_z=\nu_n(m_{C_j}>z)$. La unión ordinaria satisface
$$
 \mathbb P(\exists C:m_C>z)
    \le z^{-1}\sum_C\mathbb E[m_C\mathbf1_{\{m_C>z\}}]
    =z^{-1}\mathfrak m_n p_z .
$$
Se conserva $p_z$ en esta cota. El mayorante más débil $\mathfrak m_n/z$ no permitiría la absorción que sigue.

Para todo punto de la celda, aun en un borde, y cualquier fila a distancia $\le l+2$ durante $[u-1,u]$, las distancias normalizadas al centro de la madre están acotadas por
$$
          \frac12+\frac{1}{M^2S},\qquad
          \frac12+\frac{l+2+M^{-2}}R .
$$
El primer número es menor que dos y el segundo menor que $W$ para $n,M$ grandes, ya que $S\ge n^{1/4}$, $R\ge d n^{\theta/2}$ y $l$ se acota por una potencia fija de $N$. La inclusión vale para todo el cono contraído y las dos marcas añadidas. Con $l=\lfloor\alpha z^{1/3}\rfloor\ge2$ para $z$ grande, [306, (3)] se aplica al evento exterior marcado y la unión anterior. Resulta
$$
 (1-C\alpha^3)\mathfrak m_n p_z\le C e^{-d l}.
$$
Tomando $C\alpha^3\le1/2$ y luego $z$ suficientemente grande se obtiene (3). Para cualquier exponente fijo $A$ la geometría vale uniformemente hasta $z\le N^A$ tras aumentar el umbral de $n$ según $A$. Es una estimación por índice, sin una unión previa sobre los índices.

## 4. Pruebas reforzadas y costo ordinario

Para cada madre e hija prefijadas se mide todo en el marco de la madre. La losa corta está contenida temporalmente en $U_C$ por [318, (1)]. La prueba usa la banda $|x|\le3$ de la madre en esa losa, aunque la hija esté lejos de la separación. Con $W\ge3$ es una prueba interior a $U_C$. Su medibilidad para todo subintervalo, incluso el cuantificador de existencia de enlace para cada salida, se verifica en la banda finita. Se separan las épocas en caras de marcas, intervalos entre ellas y extremos deterministas. Para cada lista de avances, cobros y filas de las puntas, las restricciones sobre los dos cortes son combinaciones finitas de desigualdades afines, pues los extremos transversales se alcanzan en las puntas o en caras de saltos. Se puede negar la existencia de enlace tomando la intersección de los fallos en todas las listas finitas posibles en ese recinto y eliminar las épocas libres. Las marcas exteriores no alteran la viabilidad ni los cobros de un camino contenido en la banda.

En una losa de duración $S$ que contenga la corta, la duración relativa con redondeo es $\le4q+1/S\le5q$. En el evento $W_S\le q^{-\theta/4}$ de [313] se tiene error positivo $\le C q^{1/4-\theta/4}=Cq^{17/100}\le C q^{\theta/2}$ en radio tres. Sirve el mismo $k_2>0$ fijo de [319] tomado $\le k5^{-\theta}$. Para el enlace se aplica la cota de los dos signos en el camino de existencia con la misma salida prescrita. Resulta oscilación $\le C q^{3\theta/2}$, con lo cual se obtiene la contención en radio dos desde radio uno. Las tolerancias divididas por diez son válidas reduciendo $q$. El costo $C_mq^m$ se deduce tomando un momento $\ge4m/\theta$ con el umbral correspondiente en $M$.

La variable $W_S$ puede consultar otros relojes. Lo que se une en $A$ es el fallo de las pruebas locales. Por ello para cada $C,D$ deterministas su costo ordinario dado $\mathcal O_C$ es el mismo que sin condicionar. Sumando con el indicador de masa materna $\ge b_0$ y usando [318, (1)] se obtiene (5). No se cobra por la cantidad de centros posibles del punto fuera de la suma de masas, ni se presume independencia para una hija escogida bajo $\nu_n$.

## 5. Traslado de un fallo

En [306, (3)] se usa $l=\lceil C'_h k\rceil=O_h(N)$ en el corte $m_i+k_i\le l$. La geometría de §3 conserva $\mathcal O_C$ y $m_C$. La distancia en tiempo reducido del punto a los dos extremos de la losa corta es al menos $3qS/2$, pues la celda hija tiene semilongitud $qS/2$ y el recinto semilongitud $2qS$. Como $qS=2^{j-k}\ge n^{1/4}$, toda la unidad física $[u-1,u]$ está dentro con margen. La localización temporal basta para comparar las dos pruebas. No hace falta identificar una separación en la llegada.

**Techo.** Se conserva el orden de los cobros consecutivos de un camino porque sus filas son iguales o distan uno. En efecto todo avance cobra en la fila posterior. Para dos marcas a esa distancia, una anterior inmóvil en la unidad y otra posterior movida serían imposibles, pues la primera pertenecería al cono de la segunda. Si se mueven ambas, la aplicación afín es creciente. Si sólo se mueve la anterior se conserva el orden. No se exige orden entre todas las marcas de la configuración.

Para un camino de la prueba simple con intervalo físico $[a,b]$ se toma el comienzo $\max(a-1,a_{\min})$, con $a_{\min}$ el comienzo de la losa, y el mismo fin $b$. Toda marca trasladada de la lista cabe en el nuevo intervalo. Se parte en la fila original y se repiten los avances en las nuevas épocas. Por inducción en la lista se llega a cada cobro con la fila anterior correcta, pues se puede permanecer en todo evento adicional. Las inserciones no reducen el valor así obtenido. En los extremos se puede tomar la cara anterior al primer cobro y la posterior al último cuando coinciden con el corte. Un cobro adicional de permanencia en el borde es inocuo. Esta construcción admite también una lista vacía y un salto de duración nula entre dos caras. En el borde determinista de la losa no hay marcas casi seguramente.

La diferencia de posiciones transversales entre extremos correspondientes y entre caras correspondientes de los saltos es $\le e=1/(M^2R)$. Se comparan esas posiciones, sin exigir proximidad de las filas a una misma época entre el salto viejo y el nuevo. Como entre saltos la coordenada es afín, el camino trasladado está en radio $2+e\le3$ y su oscilación es al menos $D'-2e$. El avance neto es idéntico y el tiempo físico adicional es $\le1$, de modo que $U_{\rm llegada}\ge U_{\rm partida}-j_p/(MB)$. Aplicar el techo reforzado da el error
$$
          \frac{j_p}{MB}+2k_2q^{-\theta}e
          \le C(S^{-\theta}+q^{-\theta}S^{-2\theta})
          \le C' q^\theta .
$$
Cabe en los nueve décimos restantes de $q^{\theta/4}$ a $k$ grande. La desigualdad de oscilación se usa en el sentido adecuado para el término negativo.

**Enlace.** En la configuración de llegada se pide primero el enlace con la salida dada desde la cara posterior en $u$. Se transporta esta parte sin cambios al fondo inicial. En la unidad afectada se permanece en su fila inicial y se pide el enlace anterior hasta la cara previa en $u-1$ hacia esa fila. La segunda solicitud es admisible porque la posición tiene módulo $\le1/2+q^{\theta/2}/10+e<1$. Ambos trozos exteriores son íntegramente comunes. La marca agregada justamente en $u$ queda fuera del enlace posterior. El intervalo central se recorre en el fondo de partida y cualquier cobro vertical sólo ayuda. La pérdida queda acotada por $q^{\theta/4}/5+j_p/(MB)$ y la suma de oscilaciones por $q^{\theta/2}/5+e$. Esto da las dos tolerancias originales y la contención en radio dos.

Por contraposición, cada fallo marcado en el corte obliga al mismo evento ordinario $A$ de (5), que hace la unión sobre madres e hijas sin pedir reconstruir el punto. Las coincidencias temporales extra son nulas bajo los sorteos de [306]. En tiempo reducido la primera inserción tiene densidad $M^2/\tau$ en la ventana de longitud $\tau/M^2$, con $\tau=1/(l+1)$, y la segunda se integra con $M^2dt$. Las dos intensidades de Mecke dejan el factor $\tau^{-1}$ de [306], ya incluido en el costo cúbico. No sobrevive una potencia de $M$.

## 6. Exponente y alcance condicional

Por (5), [306, (3)] y $\mathfrak m_n\ge1/2$, basta acotar
$$
 C_{m,b_0} l^3 2^{-k(m-1-2\Theta)}+C e^{-dl}.
$$
Para $m>h+1+2\Theta=h+17/10$ el exceso estricto del exponente absorbe $k^3$. Con $d C'_h>h\log 2$ el segundo término es $O(q^h)$. El umbral de $M$ puede depender de $h$, sin restricción entre $M$ y $n$.

Si $r_{j,k}=\nu_n(F_j\mid G_{j-k})$, entonces por la inclusión de datos,
$$
 \mathbb E_{\nu_n}\!\left[\mathbf1_{\{m_{C_j}\ge b_0\}}r_{j,k}\right]
    =\nu_n(m_{C_j}\ge b_0,F_j)\le C_{b_0,h}q^h .
$$
El condicional aquí integra en la hija con la densidad marcada de §1. La cota es integrada. Una cota puntual en cada exterior de la hija o tras condicionar en una aceptación adaptativa no se sigue de (4). Para utilizar esa estimación con selecciones posteriores hay que conservar la indicadora de selección al cargar el error y justificar la ley marginal correspondiente.
