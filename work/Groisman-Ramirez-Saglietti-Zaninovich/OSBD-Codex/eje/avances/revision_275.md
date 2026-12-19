# Revisión independiente de [275] · Contacto a todas las edades

**Dictamen favorable sobre (1) y (2).** Revisé la [nota](275_contacto_exponencial_uniforme_a_todas_las_edades.md) de SHA-256 inicial 6c8a137b772a906a el 14 de diciembre de 2026. La constante es uniforme para cada par de destinos deterministas, en cualquier orden de épocas y filas, con la menor época trasladada a cero. La estimación integra cortes de la ley ordinaria y suma aristas. No incluye un supremo aleatorio sobre destinos escogidos con los relojes. En §6 conviene recordar explícitamente las excepciones que se acaban de retirar. No hallé una laguna que exija otra hipótesis.

Tomé como entradas [272](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), [273](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) y [274](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md), versiones d2013a5779e9764c, a82066016d1b5d79 y 3bbf6149e69bcee1. Cotejé en sólo lectura [el modelo](../../avances/auditoria_kpz/prueba/01_modelo.md), [los datos de arista](../../avances/auditoria_kpz/prueba/09_intercambio.md), [la prueba interior](../../avances/auditoria_kpz/prueba/15_aristas.md) y [su revisión de la versión previa](../../avances/auditoria_kpz/lecturas/arista_nueva.md), respectivamente 93ea5f5cd5d0db5a, e22f03afb8a2c047, 83f93389ec01586b y 860f8c6e090241d2. El argumento usa los mecanismos de comparación del capítulo 15. Las estimaciones relativas y su uniformidad al eje proceden de las tres entradas, sin invocar una constante interior de (Aristas).

## 1. Medida, plazos y errores

Escribo $j=i+1$. Sobre $J_i$ y con $Y=h_i(u)$ se tiene exactamente $d_i=\max(F-P_i,G-Q_j)-Y$ por composición con premio $-\infty$ sin acceso. El futuro posterior a $u$ determina $J_i,b_{i,k},e_i$, aun con precios cruzados inexistentes. En el destino más temprano debe haber acceso desde $i$ o desde $j$ según cuál sea ese destino. La masa de $J_i$ sumada e integrada es así $\le N+N^2/2$ por el cono hacia atrás. Esto da finitud previa de $A$ a $N$ fijo, sin insertar esa cota en ningún error. Los ensayos de relojes de [272, (2)] se evalúan dados el pasado hasta el inicio del intervalo consultado y el futuro posterior a $u$. Las restricciones de déficit y de precio se cobran en la medida, sin condicionar el ensayo a ellas.

Para $z>M^{1/20}$, poniendo $t=\log h$, se tiene $M\le h^{1/5}$ y
$$
 \log P,\log Z\asymp t^4,\qquad
 \log L\asymp t^{16},\qquad
 \log a,\log S\asymp t^{64}.
$$
Así $M\le L_s^{1/8}$ en las cuatro escalas de [274], $W=o(R_S)$ y $R_L=o(L_a)$. Los redondeos conservan $S/L$ entero. El logaritmo de una potencia fija de $w(Z)$ es $O(t^{400})$, el costo logarítmico de las consultas o antigüedades hasta $S$ es $O(t^{6400})$ y el de una unión polinómica en $S$ es $O(t^{64})$. Basta pedir primero un exponente mayor que $\max(B,6400)+2$, incluso si se toma raíz de la probabilidad. En [272, (4)] con $s=h^2\ge M^8$ y $n=1$, para el exponente ya fijado,
$$
 |\rho|+M^2(\log s)^{C_2}\le 2h^{1/5}+h^{2/5}(2\log h)^{C_2}=o(h).
$$
Esto controla ambos signos en los cortes prefijados por §2. Se aumenta el umbral de $M$ después de elegir los exponentes. El control es uniforme en todo el rango alto. En $E$ se dispone de $e_i,d_i\le Z$, lo que justifica pagar siempre como máximo con $A w(Z)$.

## 2. Acercamiento en (5)

A $i,u$ fijos se escoge el óptimo original de duración $P$ antes de agregar puntos. Si cumple la banda, los nuevos cobros en sus tramos verticales tienen ley Poisson de media $12h$, sin alterar sus avances. Para $V$ volumen de la banda y $m$ conteo final, la densidad de la ley aumentada es $D=\exp(-\lambda V)(1+\lambda)^m$. Bajo esa ley la media de $\log D$ es $V((1+\lambda)\log(1+\lambda)-\lambda)=O(h^2 L_P^{-8})$. La cola sobre $\log 2$ cuesta a lo sumo
$$
 C\exp[-d\min(L_P^8/h^2,P/h)]
$$
por la desviación de orden $1/\lambda$ del Poisson. El fallo se mide en los relojes originales con auxiliares por [272, (2)]. La ganancia de $6h$ tiene probabilidad condicional al menos $3/4$ dado el original bueno. No se requiere independencia de ganancia y densidad.

Sólo habría propagación fuera del radio $W$ a la derecha, con al menos $8P$ avances desde $i+2P$ en tiempo $P$, de costo exponencial por comparación a tasa dos. Hacia cada llegada interior la cuenta de palabras da $(4P)^m/m!$ para $m=40P$. Fuera del fallo, la fila de entrada de cada camino dista a lo sumo $50P$ de $i$. Los gradientes originales en radio $60P$ al inicio permiten comparar el premio aumentado con la vertical, con exceso $\le CP^2$. Los del final dan $|h_k-Y|\le CP^2$ en el interior y por déficit $b_{i,k}\le z+CP^2$. Quedan los tres techos interiores por $Z=(10P)^4$ y el exterior por $z-6h\le-3h$. Al quitar las condiciones originales y conservar $D\le2$, el cambio de ley da $(3/4)\mu_z(1)\le 2\mu(E)+\text{error}$. Los precios siguen intactos.

## 3. Elección, Mecke y el segundo cambio

Fijados la entrada a $u-S$ y el futuro desde $u$, un certificado conserva su valor al agregar puntos si se permite omitir permanencias. Una omisión cobrable en un óptimo lo mejoraría estrictamente. Por finitud del cono hay una elección única con prioridad fija, aun si un conjunto de marcas admite más de una palabra. El extremo y las decisiones determinan el origen. La fórmula de Mecke suma palabras y longitudes, incluida longitud cero, e integra los tiempos en el simplex estrictamente ordenado, sin factor factorial adicional. En cada ambiente reconstruido sólo contribuye el certificado elegido. Con $\pi$ plantada, $Y_\pi$ está fijo. Un certificado preferible persiste al agregar puntos y los techos de (4) se verifican sobre alturas crecientes. Por eso $E_\pi$ es decreciente en el fondo. En esta etapa no se condiciona a que la lista gane, ni a conteos típicos.

El control de [274, (2)] a duración $S$ pone al óptimo en radio $3S$ en cada corte de la partición. Cada prefijo realiza la altura ordinaria, por lo que se aplica en cada tramo la prueba a duración $L$ previamente pedida para todas las posibles filas terminales. La coordenada lateral local difiere de la global en una constante y el rango es $\le2R_L+2$. Aun contando ambos lados de paredes, saltos y cortes se retiran $O(1)$ cajas por tramo. Las cajas semiabiertas forman una partición y ninguna marca plantada cae en $\mathcal R_\pi$.

En $E_\pi\cap Q_\pi$ se elige el competidor antes del aumento de tasa. Puede usar marcas plantadas. Los nuevos cobros tienen media $\ge10Z$ y una ganancia $>3Z$ impide $E_\pi$ porque el competidor supera $Y_\pi+Z$. Si cambia el ganador, también falla $E_\pi$. Desde fuera de $E_\pi$ no se puede entrar. Esto da la cota superior de §4 sin ninguna monotonía de $Q_\pi$.

Para la cota inferior de $\Pr_+(E_\pi)$, el conteo del fondo en $\mathcal R_\pi$ coincide con el total tras plantar. Se restringe la integral de la densidad bajo la ley original a listas regulares y conteos buenos. Al reintegrar por Mecke, los fallos son de la configuración original completa, sobre $E$, en la unión determinista y todas sus cajas. No se suma un error por cada posible lista. La desviación en el resto se obtiene por sustracción de $\le CS/L$ cajas. Los términos $1$ en $1+\sqrt V$ se absorben por las cotas superiores de volumen usadas en la suma. Con $\lambda=40Z/S$ resulta
$$
 |\log D|\le C Z^2 L_S^{-8}
      + C Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4})=o(1),
$$
pues $\log L_L$ es de orden $(\log Z)^2$. Se obtiene al menos $\mu(E)/2$ salvo error. También $e^{-dZ}Aw(Z)$ es un error. El factor cuatro en (6) alcanza.

## 4. Asociación y competencia cercana

Al eliminar $\pi$, un camino que no la cobra conserva movimientos, premio y ocupación. Basta la inclusión de $Q'_\pi$ en el evento correspondiente del fondo solo. La implicación inversa podría fallar por permanencias forzadas al reinsertar. Este evento del fondo es creciente y [274, (3)] se aplica en cada mitad con $\epsilon=1/2$, ancho $\le CR_L\le L_a$ y $\le 6S+1=12a+1$ posibles llegadas. La región está fijada por la lista y la cota es uniforme en ella. La asociación con $E_\pi$ decreciente da la cota por el producto. La prueba por particiones finitas vale agotando filas y refinando tiempos, pues dados los conteos los puntos uniformes se acoplan por inclusión y las esperanzas condicionales convergen. La integración cuesta $\mu(E)$ por el primer factor, más la irregularidad ya pagada. Se obtiene (7).

## 5. Empalmes, épocas distintas y absorción

Los niveles permitidos forman el intervalo entero $[Q_i-P_i,Q_j-P_j)$ con posibles extremos infinitos. Es no vacío por $J_i$. Al proyectar $Q_j-P_i$ sobre él se pierde a lo sumo $Z+1$ por los techos de $b_{i,i},b_{i,j}$ y el extremo derecho estricto. Las diferencias $F-Y-P_i$ y $G-Y-Q_j$ pertenecen respectivamente a $[0,Z]$ y $[-h,Z]$ por los competidores $i,j$ y el control del gradiente. Resultan (8), el radio $W$ de los dos ganadores y sus alturas $\ge Y-2Z$.

Para un nivel fijo, al continuar óptimamente al propio destino se conserva la clase por empalme y no baja el máximo. Si ambos máximos fueran constantes en el intervalo, serían finitos ya al inicio y las continuaciones de los ganadores realizarían las alturas ordinarias en cada corte. Una mejora en un prefijo aumentaría el máximo del mismo lado. El empalme de la primera a la segunda trayectoria usando $\chi_0$ entre dos encuentros conserva los valores de los prefijos y da $M_l^G\le M_l^F+l$. El inverso da la desigualdad estricta opuesta. Si las dos tocaran a $\chi_0$ en ambas mitades se podrían realizar ambos órdenes. Un cobro común implicaría encuentro inmediatamente después de esa marca. Se pueden usar los cortes previos y posteriores, y los átomos en fronteras temporales prefijadas son nulos por Tonelli.

La trayectoria que evita a $\chi_0$ en una mitad está en $\mathcal B$ durante las dos y califica por altura en $u$. La ausencia de $Q_{\chi_0}$ deja menos de $S/4$ en el resto, por lo que pasa al menos $a/2$ en la parte retirada de la mitad disjunta. La lista previa en radio $3S$ y la optimalidad desde el perfil de cada corte dan el premio necesario para $Q'_{\chi_0}$. **Precisión editorial**. Al anunciar el crecimiento en §6 conviene escribir «En $E$, manteniendo los controles del primer párrafo y ausentes los dos eventos…». Esos controles ya se pidieron y se usan en la contradicción.

La unicidad de la arista por nivel de [273, §2] cubre épocas distintas. Si $F$ es anterior, las alternativas del otro destino a esa época dan segmentos iniciales o finales por cruce según estén a izquierda o derecha de la fila de $F$. La primera clase es un intervalo. Si $G$ es anterior, intercambiar y usar $-l-1$ da un intervalo para la segunda. En ambas situaciones hay a lo sumo un cambio de primera a segunda. Incluye épocas iguales y accesos únicos.

Anclando antes de $-N-S$, la misma diferencia terminal $G-F$ sirve en todos los cortes. Por realización quedan a lo sumo $10Z+1$ niveles. Para cada máximo hay a lo sumo $2Z+1$ aumentos con valor posterior en la ventana, incluido el acceso desde $-\infty$, y cada uno cubre longitud $\le S$. Así (5)–(8) cuestan $\le CSZ^2+C'A/h$. El exponente 64 de $\log(SZ^2)$ queda por debajo de 100 en $\log w(z)$. Se aumenta el umbral de $M$ para absorber $C'A/h$ y se aplica [273, (1)] con $\eta=1/2$ en el mismo supremo finito. Esto prueba (1) antes de dejar crecer $N$.

## 6. Del contacto estricto a (2)

Verifiqué directamente el uso de [254, (4)](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) incluso cuando $D$ de esa nota es cero. Sean $b'=h_i+f_i$, $p=1+\max(h_i,h_j)$ y $q=1+\max(b',h_j)$. Los dos órdenes dejan en $i,j$ los pares $(b',p)$ y $(b',q)$. Como $d_G>d_F\ge0$, se requiere $q=1+b'>p$, con $d_G\le q-p\le f_i$. De $X_F>0$ se obtiene $b'+P_i>\max(F,p+P_j)$ y $d_F=(1+P_j-P_i)^+$. Además $1+b'+Q_j>\max(G,b'+Q_i)$ y $d_G\le(1+Q_j-Q_i)^+$. Esto fuerza $J_i$, $e_i\le f_i$ y, por integralidad, $G-Q_j\le b'$ y $d_i\le f_i$. La comparación es por destino y no exige épocas iguales.

Para $l=f_i+f_j+k_i>8$ alguno de los dos gradientes positivos o el conteo supera $l/4$. La prueba de cadenas de [255, §3](255_rareza_relativa_uniforme_para_gradientes_positivos.md) da la cola exponencial en los relojes solos de la última unidad, admisible en [272, (2)]. Junto con [272, (3)] y (1) se paga $\le C w(l)e^{-dl}$. Los valores acotados se controlan por (1), y $\log w(l)=o(l)$ permite el peso de (2). El paso a todas las edades es por convergencia monótona del integrando no negativo en horizontes crecientes. No requiere intercambiar un límite con la absorción ni asumir el resultado global del objetivo B.
