# Revisión independiente de [327] · Recambio de cuatro filas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [327](327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md), SHA-256 5f2058952b8c71c404fd600889bb85a1fe3050f152f84d84c32d09c512c702d5. Verifiqué que frente a la primera versión 9d49f46e4f1fab58 sólo se corrigió el delimitador de la línea 33. Se sostienen (1)–(6). El costo del recambio es a lo sumo exponencial en $L$ y permite una potencia fija de $M^{-1}$. No encontré una brecha matemática pendiente.

## 1. Fuentes y cuantificadores

Las versiones breves son prefijos SHA-256. Contrasté [208, §§1–2](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, [223, (2)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, [254, §§1–3](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, [255, §2](255_rareza_relativa_uniforme_para_gradientes_positivos.md), f770f6d51e20defc, [268, (1)](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, y las convenciones de [269, §§1–2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d.

Para el cambio de medida usé [272, (1)–(3) y §3](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), d2013a5779e9764c, [273, §1](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md), a82066016d1b5d79, y [275, (1)–(2) y §7](275_contacto_exponencial_uniforme_a_todas_las_edades.md), 8cf7e13da53c7a22. La entrada de [274](274_dos_bandas_y_ahorro_uniforme_en_tiempos_largos.md), 3bbf6149e69bcee1, interviene en [275]. Para el cobro basta [276, (2) y §3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f. Cotejé los dictámenes de [272](revision_272.md), f5bd48f80cd24126, [275](revision_275.md), cb8ad104fb765d22, y [276](revision_276.md), 987df1bd99e6a038. El último recoge la precisión de [275, §6] posterior a su primera revisión. La masa de $B-E$ precede al control de $D$ en [276]. No se requiere identificación de varianza, curvatura puntual ni resultado posterior al tomo IX.

En la auditoría de densidad fija consulté en lectura [03, orden y realización por el pasado](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad, y (Inversas) de [06 archivada](../../avances/auditoria_kpz/revisadas/06_velocidad_v1.md), 854da77aad4e8c0d, y [actual](../../avances/auditoria_kpz/prueba/06_velocidad.md), 965f6e6cf985d751. En [07, líneas 3–42](../../avances/auditoria_kpz/prueba/07_encaje.md), 2bdf74abb1464766, y [su segunda lectura, §§1–2](../../avances/auditoria_kpz/lecturas/encaje.md), c8c9a1f144bbe9ea, se tienen (Desde-recta) y la comparación de dos horizontes a precios en un compacto interior fijo. El único precio de equilibrio auxiliar de [327] se fija una vez y se usa el orden con el equilibrio cercano al eje.

La ley es ordinaria en los relojes de tasa uno, con gradientes enteros de media $r(c)$ y tiempos físicos. La cota integra todas las aristas y edades antes del destino anterior. Es uniforme para cada pareja determinista distinta $a=(x,t),b=(y,0)$ con $t\ge0$, $x\le y$. Si $x=y$ queda $t>0$ y la coordenada tardía es la primera. En [276, (2)] se resta la respuesta de borde $R$ en la masa de $B$ y la probabilidad $p$ de coincidencia en la de $E$. Como $\mathbb E R\ge p$, vale
$$
 0\le B-E,\qquad
 \int(B-E)\,d\lambda=(v-1)-(\mathbb E R-p)\le v-1 .
$$
Esta desigualdad basta incluso si $t$ es arbitrariamente pequeño o grande.

## 2. Crecimiento reciente y ensayos admisibles

Fijemos $N,M,L$ y una arista y corte deterministas. El evento de más de $16L$ cobros hacia $k$ durante las últimas $L$ unidades es medible en esos relojes. Por las últimas $16L$ letras y la cuenta hacia atrás de [255] cuesta a lo sumo $(\mathrm e/8)^{16L}$ bajo la ley ordinaria, también dado el pasado anterior y el futuro desde $u$. En el complemento, el origen de cualquier ganador hacia $k$ es $k-m$ con $0\le m\le16L$. Si vale (3) para $m\ge1$, el crecimiento es a lo sumo $(C_1+16)L$. Para $m=0$ sólo se pagan las marcas. Esto se aplica por separado a $k=i$ y $k=i-1$.

El orden por precio da, a tiempo $u-L$ en los mismos relojes, una cota superior para cada diferencia de (3) por la equivalente del equilibrio a $r_0$. Se usa la suma de gradientes orientada izquierda menos derecha. El evento en ese equilibrio puede depender de todo el pasado. Para usar [272, (2)] hay que recubrirlo por eventos de relojes con horizonte determinista. El argumento de [327, §2] consigue ese recubrimiento como sigue.

Escojo $r_0$ fijo, negativo interior y $r(c)\le r_0$ para $M$ grande por [208, (4)]. Luego $\delta>0$ pequeño mantiene las velocidades en un compacto interior. Como
$$
 \inf_{j\ge0}\frac{2^j}{(j+1)(j+2)}=\frac13 ,
$$
basta $C_2\ge192/\delta$ para $m\le T_j\lambda_j/4$. Denoto $s=T_j$, $z_1=r(d_{j+1})<z_2=r(d_j)$, $\lambda=\lambda_j$ y $z'_1=r(d_{j+1}+\lambda/4)$, $z'_2=r(d_j-\lambda/4)$. Invertir el módulo de [268, (1)] da
$$
 \min(z'_1-z_1,z_2-z'_2)\ge \exp[-C\log^2(C/\lambda)] .
$$
Se fija $C_3$ de modo que $36\epsilon_j\le\lambda\min(z'_1-z_1,z_2-z'_2)$ en todo el rango. La constante depende sólo del compacto y de la elección anterior.

Para el óptimo largo hacia $k-m$ a precio $z_1$, el premio con precio en la losa común es el máximo afín completo de duración $2s$ menos el de la losa anterior de duración $s$ hacia la fila intermedia. En efecto el prefijo es óptimo hacia esa fila, sumándose los precios por avance. El cono de la última losa asegura avance $\le3s$ salvo costo $Ce^{-ds}$. Se ensayan los máximos de **todas** las filas intermedias posibles en ese radio. Los errores afines impuestos dan un piso $sv(z_1)-2s\epsilon_j$ en la losa común. Para el camino corto hacia $k$ a precio $z_2$ basta un solo error. Con $m_1,m_2$ los dos avances en esa losa, las secantes hacia $z'_1,z'_2$ dan
$$
 \begin{aligned}
 (z'_1-z_1)m_1 &\le s(z'_1-z_1)(d_{j+1}+\lambda/4)+3s\epsilon_j,\\
 (z_2-z'_2)m_2 &\ge s(z_2-z'_2)(d_j-\lambda/4)-3s\epsilon_j .
 \end{aligned}
$$
Así $m_2-m_1-m\ge s\lambda/3-m\ge s\lambda/12>0$. Las filas se invierten al inicio del intervalo común. Los saltos unitarios aseguran un encuentro y el intercambio de colas conserva la suma de premios con las alturas iniciales respectivas. Las alturas intercambiadas están acotadas por los máximos de las dos rectas en los otros destinos. Restando queda precisamente $Y_{j+1}\le Y_j$.

En [223, (2)] se toma $y=s\epsilon_j/(1+|z|)$ y duración $s$ o $2s$, con $z$ en un compacto fijo. El exponente es al menos $d s\epsilon_j^2$ en módulo. La unión sobre $O(1+s)$ filas y el prefactor afín dan el costo de la línea 45. Puesto que $2^{j/2}\epsilon_j^2\to\infty$ y es siempre positivo, su ínfimo es positivo. Entonces $s\epsilon_j^2\ge d'2^{j/2}L$, que absorbe uniformemente el logaritmo del prefactor y da (4). En $Y_0$ la aportación de la recta inicial es $m r(d_0)$ y el resto es una diferencia de dos máximos afines con igual centramiento. Con $C_1$ fijo suficientemente grande los dos errores a nivel proporcional a $L$ cuestan $C e^{-dL}$.

En ausencia de fallos, $Y_0$ domina todos los $Y_j$. A $m,L$ fijos, la diferencia en primera norma por sustituir el precio por $r_0$ es exactamente $m|r(d_j)-r_0|$, por orden y conservación de las medias de las rectas reales. La convergencia en los mismos relojes de 07 y una subsucesión casi segura dan la inclusión para el equilibrio auxiliar. Se eliminan los nulos por Tonelli en los cortes y unión numerable en las filas. Esta extracción no requiere una tasa en $m$ ni un solo nulo simultáneo en todos los precios.

Los ensayos usados en la inclusión sólo miran relojes entre $u-D$ y $u$, con $D=L$, $L+T_0$ o $L+T_{j+1}$. Dados $\mathcal G_u\vee\mathcal F_{u-D}$ conservan su ley. No se condiciona en el déficit de la arista. [272, (2)] y [275, (1)] dan los costos con la raíz de la probabilidad y el factor $Cw(L)\exp[C\log^{100}(2+D)]$. Para los niveles $j\ge0$,
$$
 \frac{\log w(L)+C\log^{100}(2+L+T_{j+1})}{2^{j/2}L}
 \le C'\frac{1+\log^{100}(2+L)}{L}
       +C'\frac{(1+j)^{100}2^{-j/2}}{L}.
$$
Tiende a cero uniformemente. La suma de $C\exp(-d2^{j/2}L)$ y el factor $16L$ aún dejan un costo $C'e^{-d'L}$. Esto prueba (2) con el peso de [272]. No se usa su (4) a distancias por debajo del umbral.

## 3. Del contacto original a los cuatro conteos

La condición $D>0$ implica $X_a>0$ y $d_b>d_a$. Con $H=h_i+f_i$, $J=1+\max(h_i,h_j)$, en $a$ se impone la opción de $i$ frente a la marca simple $j$, y en $b$ mejora estrictamente la opción de $j$ tras el orden $i,j$. Por eso $P_i,Q_j$ son finitos y
$$
 F\le H+P_i-1,\quad G\le H+1+Q_j-d_b,\quad
 d_a=(1+P_j-P_i)^+,\quad d_b\le \min(H+1-J,1+Q_j-Q_i).
$$
El último límite por $Q_i$ se omite si falta ese acceso. Si $f_i=1$ haría falta $J=H$, $d_b=1$, $d_a=0$ y $X_b=0$, lo que da $D=0$. Luego $f_i\ge2$, $H=1+h_{i-1}$ y $h_j\le H-1$. Para $t_0=1+d_a$ salen las dos desigualdades cruzadas de (5). En particular $P_i+Q_j\ge P_j+Q_i+1$ si ambos cruzados son finitos. También hay desigualdad estricta en ausencia de alguno. El déficit de [273] es $\max(F-P_i,G-Q_j)-h_i\le f_i$ y $e_i\le f_i$. Por ello $D>0,f_i\le L$ está incluido en los candidatos de umbral $L$ aun a tiempos distintos.

Se tiene $D\le f_i^2$. La contribución de $f_i>L$ cuesta $\le Ce^{-dL}$ por [275, (2)] al reservar parte de su exponente para $f_i^2$. En el resto, la cota $h_{i-2}>h_{i-1}+L$ equivale a $\eta_{i-1}>L$ y se paga con [272, (3)] en antigüedad cero. Los dos crecimientos se pagan con (2) de [327]. Multiplicando estas masas por $L^2$ se conserva la cola exponencial, pues $\log w(L)=o(L)$.

En un contacto bueno tomo la entrada en $u-L$ con el ancla común anterior. En la primera fase la fila $i-2$ es idéntica a la original. Su altura durante esa fase es a lo sumo la terminal $h_{i-2}(u)$. De aquí
$$
 H-1+3L\le h_{i-1}^0+m\le\widehat H-1
    \le H-1+L+m,\qquad m=\lceil(C_0+3)L\rceil.
$$
Las filas $i,j$ están quietas hasta la segunda fase y sus alturas iniciales son a lo sumo $H-1$. Como $h_i^0\ge H-(1+C_0)L$, el entero $l$ de la segunda fase cumple
$$
             3L\le l\le (2+C_0)L+m-1\le(2C_0+5)L .
$$
Incluso si $h_j^0$ fuera arbitrariamente bajo, la primera de esas marcas parte del máximo con $h_i^0$. Después de $l$ marcas la altura en $j$ es $\widehat H-1$ y la de $i$ es estrictamente menor. En el ensayo de una sola marca de $j$ en $u'$ resulta imposible la separación desde $i$. Esto da $E=0$ antes de decidir los máximos terminales.

## 4. Máximos en las dos puntas

Abrevio $A=\widehat H$. Tras las inserciones virtuales $j$, $j,i$ o $i,j$ en $u'$, la pareja de alturas es respectivamente
$$
             (h_i^0,A),\qquad(A,A),\qquad(A,A+1).
$$
La marca real de $j$ de la tercera fase añade uno en la segunda coordenada. La cuarta fase contiene $t_0\ge1$ marcas de $i$, con fila anterior congelada en $A-1$. Esto da las tres filas de la tabla de [327]. Para $k=i-1$ el cambio es exactamente $A-H$. A la izquierda de esa fila nada cambió y $A-H\ge0$. En $j+1$ no se procesan marcas durante todo el recambio, por lo que la altura queda por debajo o igual a la original en todo ese intervalo. La monotonía en la entrada izquierda transmite esa comparación a las filas siguientes, con los mismos relojes y cualquiera de las tres pruebas. Se obtiene (6).

Los premios desde $u$ permanecen intactos. En $a$ el techo ajeno a $i,j$ es $A+P_i-1$. Las tres opciones de $i$ dan $A+t_0+P_i$ menos uno en la primera y sin resta en las otras dos. Dominan las de $j$ porque $P_i+t_0\ge P_j+2$. En $b$ el techo exterior es $A+1+Q_j-d_b$. Las tres opciones de $j$ son $A+1+Q_j$ en las primeras dos y $A+2+Q_j$ en la tercera. Dominan las de $i$ porque $Q_i+t_0\le Q_j+1$. Estos son valores máximos incluso en los empates. Resulta $(X_a,X_b,d_a,d_b)=(1,0,0,1)$ y $B-E=1$. Sólo se usa que el recambio acaba antes de las dos observaciones.

Como control independiente en memoria enumeré 78 400 entradas algebraicas. Fijé $h_i=P_i=Q_j=0$, varié $h_{i-1},h_j$ entre $-2$ y $4$, $P_j,Q_i$ en $\{-\infty,-4,\ldots,4\}$ y los dos máximos exteriores originales en $\{-\infty,0,3,6\}$. Evalué directamente las actualizaciones de los dos órdenes y la marca simple. Hubo 4437 casos con $D>0$, de los cuales 1411 carecían de algún acceso cruzado y 268 tenían igualdad en las dos comparaciones cruzadas. Para cada uno ensayé $A-H=0,1,8$, $h_i^0=0,-12$ y techos exteriores $F+A-H,G+A-H$, sin fallos en los 26 622 cálculos. Son pruebas finitas de signos y empates. La validez general procede de las desigualdades precedentes.

## 5. Costo en la ley ordinaria e integración

A $i,u$ fijos se reemplazan los relojes de una región determinista por una muestra independiente. La entrada del equilibrio anclada antes de $-N-L$ y el exterior conservan su ley junto a esa muestra. Dada la realización original entera, el número de marcas requerido en cada una de las 16 combinaciones de fila y fase está entre cero y $C_6L$, una vez fijadas las fases previas. Para $1\le n\le C_6L$,
$$
 \Pr\{\operatorname{Pois}(L/4)=n\}
 \ge \exp[-L/4-n\log(4n/L)]
 \ge \exp[-(1/4+C_6\log(4C_6))L]
$$
con $C_6\ge1$. Para cero basta $e^{-L/4}$. Se integra la posición de las marcas de la primera fase con el límite uniforme para $l$ de la segunda. La torre da una probabilidad condicional de éxito al menos $e^{-C_5L}$ sobre el contacto bueno. Al retirar las condiciones sobre el recambio, el nuevo ambiente vuelve a tener la ley ordinaria. Así la esperanza de $B-E$ en el nuevo punto domina $e^{-C_5L}$ por la probabilidad original del contacto bueno, gracias a su no negatividad fuera del éxito. No hay inyectividad que probar ni factor por la palabra original.

En la integral el cambio $u'=u-L/2$ es una traslación común de jacobiano uno. Lleva $(-N,0)$ a un subintervalo de $(-\infty,0)$. La suma de filas queda sin cambio y se puede ampliar el intervalo por positividad. Con (2) de [276], $D\le L^2$ en el contacto bueno y $v(r(c))-1=O(M^{-1})$ por [208, (4)], el total es
$$
             \le C e^{-dL}+C M^{-1}e^{C_8 L}.
$$
Los umbrales de $M,L$ se fijan independientemente de $N$ y de las puntas. Se envía $N$ a infinito por monotonía. Con $L=\lfloor(\log M)/(2C_8)\rfloor$ el piso cuesta a lo sumo un factor $e^d$ en la primera cota y sólo mejora la segunda. Resulta $\alpha=\min(1/2,d/(2C_8))>0$. La conclusión es de exceso integrado. No se infiere un costo análogo para operaciones que deban preservar la identidad de los ganadores o para puntas elegidas mirando los relojes.
