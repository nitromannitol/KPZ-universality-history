# Revisión independiente de [280] · Cajas racionales

**15 de diciembre de 2026. Dictamen favorable a la versión corregida.** Revisé [280](280_calculo_racional_de_grupos_forma_y_pendientes.md), SHA-256 inicial f08bbaf8831ecded, [el cálculo](cajas_forma.py), e3703ec270a445c1, y [el verificador](verificar_cajas_forma.py), ad578213d26484ee. La objeción al constructor de intervalos está reparada y verificada. Se sostienen los encierros de medias y grupos, el cálculo de dos duraciones y los certificados de forma y apoyos. La convergencia con la malla completa se verifica matemáticamente. Ejecuté controles cortos, sin enumerar una malla completa con sus cortes de gran tamaño.

## 1. Incidencia corregida y aritmética

En la primera lectura del programa aa68a45f36123c2e y su control ff7de56a68246937 encontré que `Caja(3,3).inverso()` producía dos flotantes iguales a 0.3333333333333333, con extremo superior estrictamente menor que $1/3$. El constructor aceptaba los enteros sin convertirlos y la división entre dos enteros salía de la aritmética racional. Las rutas internas de las cajas de forma ya usaban fracciones. En la versión revisada, `__post_init__` racionaliza los dos extremos y rechaza el orden invertido. Repetí el contraejemplo, que ahora devuelve exactamente $[1/3,1/3]$, y verifiqué la regresión añadida y el rechazo de entradas flotantes. La clase inmutable conserva la iteración sobre ambos extremos necesaria para productos y raíces.

La reducción diádica de la exponencial usa $0<z=x/2^k\le1$. Desde el primer término omitido de índice $i\ge1$, los cocientes están acotados por $1/(i+1)\le1/2$. Los dos extremos son positivos y se pueden elevar a $2^k$ antes de invertir para el signo negativo. En el logaritmo, la diferencia de longitudes binarias corregida hacia abajo da $\lfloor\log_2 y\rfloor$. El intervalo reducido y redondeado permanece en $[1,2]$. Para $0\le w\le1/3$, el resto impar desde $i$ se domina por $2w^i/(i(1-w^2))$. Multiplicar el intervalo de $\log 2$ por un exponente negativo invierte correctamente los extremos. La raíz usa $\lfloor\sqrt{\lfloor 2^{2p}x\rfloor}\rfloor$ y compara el cuadrado con el argumento racional original para decidir el incremento superior. El piso, techo y formato con signo son exteriores también para intervalos negativos. Los productos toman las cuatro esquinas y la inversión exige excluir cero.

## 2. Palabras, grupos y semilla

Usé [259, §§1 y 4](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md), 91c48856a014aab1, y [260, §1](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md), b0b83da01f3dc4da, con sus revisiones [259](revision_259.md) y [260](revision_260.md). En `recuentos` el invariante de $u_i$ es la mejor longitud con última letra $i$ y todas las exigencias hasta $i$ incluidas. El predecesor debe satisfacer $i\le v$ y no dejar exigencias en $(i,v)$, equivalente a $i\ge a_v$. La opción $i=v$ explica por qué se sustituye el valor anterior al encontrar una transición viable. El estado inicial $u_0=0$ cubre el arranque y el máximo desde $a_{m+1}$ verifica las exigencias pendientes. Las multiplicidades se suman incluso si varias letras dejan el mismo vector intacto. El número de vectores a largo $k$ se acota por $(k+2)^m$ sin suponer equiprobabilidad de los estados.

Para $n$ avances, exigir las filas $2,\ldots,n+1$ equivale a la actualización física desde altura cero en la primera y sin acceso en las restantes. Se puede empezar por la segunda, y la estancia en la primera es opcional. Las permanencias disponibles sólo pueden mejorar la subsucesión. La palabra vacía a $n=0$ paga $b^0=1$ y la inviabilidad a $n>0$ paga cero. En las pérdidas se toma el piso de cada requisito por separado. Para $i<j$ el programa combina las cuatro longitudes con signos $-,+,+,-$ sobre $[i,j],[i,j-1],[i+1,j],(i,j)$, respectivamente. Esto equivale a $-\delta$ en [259, (1)], incluida la envolvente vecina de interior vacío. La igualdad con la pérdida total se verifica antes de redondear.

## 3. Colas y cotas infinitas

En una palabra particular de largo $k$ la probabilidad es $e^{-mT}T^k/k!$. Por ello Horner usa $T$ para las sumas de palabras y el resto usa $\mu=mT$ al mayorar sobre todas ellas. Para el corte inclusivo $k_*$,
$$
 \sum_{k>k_*} k\frac{\mu^k}{k!}
     =\mu\sum_{j\ge k_*}\frac{\mu^j}{j!}.
$$
El resto de longitudes y pérdidas no negativas se acota en un solo sentido. El de cada grupo con dos puntas tiene módulo a lo sumo el doble, pues las sumas positiva y negativa están entre cero y $2k$ en cada palabra. El agrupamiento no requiere un signo común. Ambas ramas de $R(z,h)$ cubren también un corte cero y la igualdad $h+1=z$ se trata en la rama exponencial.

Para la semilla el primer índice omitido es $k_*+1$ y $b^H\le b^k$. A número de avances $n$ fijo se toma $\mu=(n+1)T$. Por [261, §§1–2](261_certificados_bilaterales_para_la_forma_y_sus_apoyos.md), 8c9a6e0e4badaa0e, la cola desde $n=D+1$ queda bajo $e^{bT}R(xbT,D+1)$. Para $n>D\ge64T$ se tiene $e^{2T}(4\mathrm e T/n)^n\le(\mathrm e^{1/32}\mathrm e/16)^n<2^{-n}$. El tope $2^{-D}$ sirve en todo ese rango. En el corte por defecto de marcas, $h=\lceil12\mu+8D\rceil+1$ da $2^D p_0 R(b\mu,h)\le2^{D+1}(\mathrm e/6)^h\le2^{-7D}$. Se recupera así el presupuesto de [261, (2)] con la corrección de cada coeficiente incluida en su intervalo.

En [267, §2](267_martingala_inversa_y_certificado_de_la_forma.md), 751f46097f96af2e, cotejé el cambio de malla y el alcance de [su revisión](revision_267.md). Exactamente $\operatorname{isqrt}(\lceil T\rceil-1)+1=\lceil\sqrt T\rceil$ incluso en cuadrados. El barrido cubre $\lceil J/2\rceil,\dots,2J$. Horner conserva el mayorante por $x>0$. Dividir por $x^m$ usa los $m$ avances objetivo de [261], distintos de los $n$ avances variables. El denominador $m\log b$ es positivo y común, así que tomar el mínimo antes del logaritmo es válido. Este techo vale también a $m<64$, pues la condición de tamaño de [267] se usa para el ancho.

La cota inferior usa el extremo inferior de la media truncada de las $m$ visitas y resta el superior de $6\cdot2^m e^{-T/2}$ antes de dividir por $m$. Es [261, (1)] con el presupuesto en media de [56, §§1–2](56_forma_de_visitas.md), 86a13225ca7f4fb1. La intersección con el techo libre y el piso $\ell$ es válida. En `forma_apoyo`, con $h>0$ y $\ell-h\ge4$, la secante derecha con numerador minimizado da el extremo inferior y la izquierda con numerador maximizado da el superior. El recorte elemental de [267] vale para todo apoyo. La función `distancia` toma el máximo de las dos diferencias cruzadas en módulo, que acota el error para cualquier pareja de puntos de los intervalos. A tamaño fijo reducir el redondeo no elimina la diferencia entre las dos cotas infinitas.

## 4. Tamaños, pendientes y cierre

Si $q=p/d>0$ está reducido, la variable binaria en `tamano` calcula $\lceil\log_2(\ell^p)\rceil$ por comparación exacta. La potencia $8^k$ satisface $8^k\ge\ell^{3q/2}$ si y sólo si $2^{2dk}\ge\ell^p$. La división con techo de ese entero binario por $2d$ da el menor $k$, también en igualdad exacta. Es una elección diádica de orden equivalente a la de [260]. En `dos_duraciones` se recibe la raíz cúbica entera, con $m$ su cubo y $w=2\ell m^{2/3}$. Los resultados son
$$
 \ell+2\sqrt\ell-\frac{\mathcal D_m(m\ell)}m,\qquad
 1+\ell^{-1/2}
 -\frac{\mathcal D_m(m\ell+w)-\mathcal D_m(m\ell)}w .
$$
En particular se conserva el signo de la secante de pérdidas. [260, (3)] usa [67, (1)](67_defecto_medio.md), d6081b91cbc7703c, y [72, (1)](72_potencia_casi_media.md), a44be8501e3fb4b3, en un solo grado fijo para cada $q$. Dividir por $m,w$ da los dos órdenes anunciados aunque se aumente el tamaño por un factor menor que ocho.

El intervalo devuelto por las dos duraciones mide la incertidumbre de evaluación de esos aproximantes. Para certificar numéricamente a entrada fija la distancia a la forma y a los apoyos se necesita la comparación adicional de [261, §4]. En cada tamaño la precisión se puede elegir tan alta como se requiera. El corte por defecto de visitas y la malla completa con los cortes de semilla admiten el cierre de [267], que da la altura suficiente de orden $\ell^{2Q+2}$ bajo las condiciones de [261, §4]. No basta mantener arbitrariamente cortas las series ni el número de avances al aumentar la raíz. En particular, sin malla el programa retiene sólo el techo libre y la cota inferior calculada. En la interfaz de comandos `--orden` por sí solo no activa la malla. Para usar ese corte hay que indicar también `--fila-max`. Es una precisión de uso y no afecta a los encierros.

## 5. Controles ejecutados

En Python 3.9.6 con `-B`, en modo normal con aserciones activas, repetí sobre la versión corregida los dos comandos de §4. El contador da $9+511+1093+1365=2978$. El índice `mejor[-2]` del verificador corresponde a la máscara $2^m-2$ que exige todas las letras salvo la primera. Se cotejan por palabra la semilla y por largo las sumas de cada subconjunto. Coinciden todos los decimales publicados para $m=2,T=10$, incluido $g(5)\in[6.269777596447,9.472135955000]$.

Además realicé en memoria los siguientes controles en cajas pequeñas.

* Calculé el óptimo por máscara exacta de letras cobradas y luego por inclusión y exclusión sumé por puntas. Comparé 512 intervalos de `medias`, incluidos cortes $0,1,3$, los largos máximos del verificador y duraciones $1/100,1/2,1,9/2$. Coincidieron las sumas y los márgenes, también en las clases con signos.
* Contrasté 11200 elecciones racionales de tamaño por potencias enteras a ambos lados del umbral. Comprobé 1908 casos de exponencial, logaritmo, raíz y redondeo con signos, usando aritmética decimal a 120 cifras como contraste independiente de las funciones trascendentes.
* Verifiqué la semilla de cero avances frente a $e^{(b-1)T}$ y rearmé el mínimo de la malla con ambos truncamientos en cero para $\ell=4,9/2,5,9$ y $m=1$. Este caso fuerza el uso de la cola exterior grande y separa la definición del techo del eventual recorte por la forma libre.

Los contrastes finitos complementan las pruebas de encierro. El número de estados y el tamaño de los racionales pueden ser muy grandes incluso con las garantías de crecimiento polinómico de los parámetros.
