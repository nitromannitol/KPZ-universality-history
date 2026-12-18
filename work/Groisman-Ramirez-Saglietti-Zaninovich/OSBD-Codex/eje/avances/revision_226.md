# Revisión adversarial de [226] · Puentes y primera localización lograda

**14 de diciembre de 2026. Dictamen favorable.** Revisé [226](226_puentes_y_localizacion_condicionada.md), SHA-256 de prefijo 31a8734cf948851f. Se sostienen (1)–(5), con $C=14$ en (1), sin pérdida por el número de pares de extremos ni por el número de cortes. No encontré una brecha en el cambio de dirección o en el uso de la ley condicional. Preciso abajo las lecturas de los cuantificadores y del pasado que hacen válidas las estimaciones.

## 1. Barreras para todas las semillas

En (1) se fijan los parámetros de las ventanas, el corte $u$ y $D$. La comparación es simultánea para todos los pares de sitios en esas ventanas con acceso y para **todos** sus óptimos, incluso en empate. La probabilidad de fallo es uniforme en los parámetros deterministas. Una única prueba no cubre de por sí todos los $u$ ni los centros elegidos después de observar los relojes.

Para ambos signos, $K'\in[K/2,3K/2]$ y $\ell'=T/K'\in[2\ell/3,2\ell]$. En [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md), 6fa2a83e64696512, con [dictamen favorable](revision_217.md), se usan $H=K'$ y $H=(1-u)K'$, ambos reales, $1\le H\le3K/2$. Para $\ell$ grande sirve el grado $P+1$ respecto de $\ell'$. Cada entrada auxiliar puede tener la ley ordinaria de la dirección correspondiente por separado y ser independiente de la losa. A tiempo $uT$ la entrada evolucionada tiene esa misma ley de gradientes, independiente de la losa restante. Los sufijos de los óptimos completos son ganadores desde esa entrada por composición.

En ambos horizontes se traslada la cota de [217] por el entero $j'-\lfloor H\rfloor$. El cambio de centro a $j'-H$ cuesta menos de uno. La escala $2H^{2/3}$ es $\le(3/2)^{2/3}W$ y $DW\ge8$. Markov a orden $\max(1,p)$ da los dos radios $2DW$ del texto con el fallo indicado. Las cuatro pruebas, dos por barrera, admiten unión sin hipótesis de independencia mutua.

Con $B_u=(1-u)b_0+u b_1$ y $\sigma=\pm1$, los centros de las dos barreras son
$$
 \begin{aligned}
   j'-K'&=i_0+\sigma(b_0+10DW+\theta),\\
   j'-(1-u)K'&=i_0+uK+\sigma(B_u+10DW+\theta),
 \end{aligned}
$$
donde $0\le\theta<1$ es el error de redondeo orientado de cada destino. Todos los orígenes auxiliares están fuera de la primera ventana por un margen de al menos $8DW$ en el lado correspondiente. También hay separación estricta de los destinos. En el corte, el costo respecto del borde interpolado es a lo sumo $12DW+1<14DW$.

Una infracción estricta obliga a dos contactos, uno antes y otro después del corte. La diferencia de las filas cambia a lo sumo en una unidad en cada marca. Se pueden tomar los estados inmediatamente posteriores a cada contacto, imputando al prefijo el cobro de su última marca. Cada subcamino entre esos mismos estados es óptimo, pues mejorarlo aumentaría el premio entero de la trayectoria original conservando su origen. Intercambiarlos produce por tanto otro óptimo auxiliar que viola la localización del sufijo. El argumento vale para cualquier infractor sin seleccionar primero los extremos. El evento de que exista alguno se mide sólo con los relojes de la losa. La unión de cotas en la extensión con entradas auxiliares lo acota en la ley original.

Si se lee (1) también para $\ell$ acotada, basta aumentar la constante de probabilidad. Por monotonía de la fila el exceso sobre la ventana interpolada es a lo sumo $3K/2$. El fallo requiere $14DW<3K/2$, que deja $D$ acotado cuando $K\le\ell^P$ y $\ell$ está acotada. La prueba por equilibrios auxiliares sólo se necesita para $\ell$ grande.

## 2. Las dos velocidades y la masa en un corte

Se usa la ley ordinaria bilateral de [219, §1](219_soportes_y_cuatro_esperas.md), 60afbb69e4a05e5a, y [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51. En [218, (3)](218_transporte_en_la_escala_de_euler.md), 615beeae259766aa, se toma $n=\lfloor N\rfloor$ y $\xi=-\sqrt{n/N}$. Se obtiene $r_\xi=r+\delta$ exactamente y $|c'/c-1|\le C_\nu N^{-1/2}$, incluso si $\delta$ no tiende a cero. En (2) los tiempos físicos $s,t$, los sitios $x,y$ y los demás parámetros son deterministas. Las cotas son de intersecciones en la ley ordinaria. No se divide por $\Pr(V)$ ni se necesita una cota inferior de ésta.

Para el óptimo de $r+\delta$ a $(x,s)$ se evalúa en el mismo camino el perfil de $r$. Sale $Z_i(-T_j)\le Z_x(s)$. Para el de $r$ a $(y,t)$ se hace lo inverso y se obtiene $Z_y(t)\le Z_k(-T_j)$. Los niveles se propagan con las mismas anclas, sin volver a ponerlos a cero al cambiar el destino. Esto prueba (3) para ambos órdenes de los tiempos, incluidos los coincidentes. En $V$ la monotonía espacial fuerza $i<k$ y una masa positiva en $(i,k]$.

Sean $\alpha_j=x-c'(T_j+s)$ y $\beta_j=y-c(T_j+t)$. Un intervalo determinista para $U_j$ es
$$
 \big(\lfloor\min(\alpha_j,\beta_j)-a_j\rfloor,\,
       \lceil\max(\alpha_j,\beta_j)+a_j\rceil\big].
$$
El extremo abierto conserva todo $(i,k]$. La longitud entera $m_j$ está entre $2a_j\ge m_0$ y
$$
 |y-x-c(t-s)|+|c'-c|(T_j+s)+2a_j+2\le C_\nu 2^j L .
$$
Por traslación se tiene $\Pr(U_j)=p_{m_j}$ y resulta (4). Aquí $A_0$ pertenece a la pareja fija y su definición admite cualquier longitud entera mayor o igual que $m_0$, aun si $|y-x|$ excede todo grado polinómico. La constante de la comparación no depende de $m_0$.

## 3. Paso entre radios con una prueba de los relojes

Para un destino con velocidad $d=c'$ o $c$ y tiempo $v=s$ o $t$, escribamos $H_j=d(T_j+v)$ y $W_j=2H_j^{2/3}$. Para $1\le j\le J$ y $N$ grande,
$$
 \tfrac34\,2^j K\le H_j\le\tfrac32\,2^j K,\qquad
 \frac{a_j}{H_j}\le \tfrac16\,2^{-j/4}.
$$
Luego $H_j\ge8$ y los radios $a_j,0$ están en el rango de (1). Como $2^J\le2N$, $H_j\le3KN$ y $1/d\asymp\ell$, sirve por ejemplo el grado $P+\nu+2$ para estos puentes y un grado adicional para los auxiliares. El control usa $K,N$ por separado y no requiere que $\ell$ sea polinómica en $N$.

Ante un infractor en $-T_{j-1}$ se prolonga la trayectoria por un óptimo hasta su origen desde el corte $-T_j$. Existe por el cono finito. La composición da un ganador completo y, fijado el origen prolongado, un óptimo de semilla. En $G_j$ éste arranca dentro del radio $a_j$. En (1) la fracción transcurrida y el centro interpolado para destino $z$ son
$$
 u=\frac{T_j/2}{T_j+v}\in[10/21,1/2],\qquad
 z-d(T_j+v)+uH_j=z-d(T_{j-1}+v).
$$
Por eso la contribución de la ventana de partida es $\le (11/21)2^{3/4}a_{j-1}<0.89a_{j-1}$. Sirve en (1) el parámetro $D_j=a_{j-1}/(200W_j)$, que añade $0.07a_{j-1}$. Se tiene $D_j\asymp D2^{j/12}$. Si $D_j<1$ se usa el evento total, pues entonces $D2^{j/12}$ está acotado por una constante absoluta. Sumando las dos pruebas se obtiene un evento $F_j$ de los relojes posteriores a $-T_j$ que satisface
$$
 G_j\cap G_{j-1}^{c}\subset F_j,\qquad
 \Pr(F_j)\le f_j=C_{p,P,\nu}D^{-p}2^{-pj/12}.
$$
En el corte final $J$, [217, (1)] da directamente $\Pr(G_J^c)\le C_{p,P,\nu}D^{-p}2^{-pJ/12}$ por $a_J/W_J\asymp D2^{J/12}$, absorbiendo el piso del centro como en §1.

## 4. Primer éxito y condicionamientos

La filtración $\mathcal F_a$ del pasado estacionario hasta $a$ puede tomarse generada por los relojes y gradientes hasta ese corte. Las alturas absolutas ancladas en el futuro en $(0,0)$ no son necesarias en esta filtración. El suceso $U_j$ sólo usa gradientes en $-T_j$. Las pruebas $F_j$ son independientes de ese pasado por la construcción bilateral en [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, y [212, §2]. La hipótesis sobre $E$ y la torre dan $\Pr(E\mid\mathcal F_{-T_j})\le b$ para todo $j$.

En $V$, si el primer éxito es $0$ basta $U_0$. Si es $j\ge1$ basta retener $U_j\cap F_j$. La ausencia de éxitos está contenida en $G_J^c$. Para cada $j\ge1$ se tiene
$$
 \Pr(U_j\cap F_j\cap E)\le\Pr(U_j)\min(f_j,b)
                   \le\Pr(U_j)\sqrt{b f_j}.
$$
Se aplican por separado las dos cotas de intersección con $U_j$. No se exige independencia de $E$ y $F_j$, ni se condiciona en el índice del primer éxito. El término inicial ponderado cuesta $\le b\Pr(U_0)$ y desaparece para $V\cap G^c$.

Con $R=A_0\sqrt{L/N}$ las sumas para $j\ge1$ quedan dominadas por
$$
 C R D^{-p}\sum_{j\ge1}2^{j(1/2-p/12)},\qquad
 C R\sqrt b\,D^{-p/2}\sum_{j\ge1}2^{j(1/2-p/24)}
$$
sin y con $E$, respectivamente. Para cada $q>0$ sirve $p=12(q+2)$. El residuo terminal es $\le C D^{-p}N^{-p/12}\le C D^{-q}N^{-q}R$ porque $R\ge N^{-1/2}$. Para la primera línea de (2) basta fijar un orden numérico. Se obtienen las tres afirmaciones con los grados de dependencia declarados. El residuo permite que $b$ sea arbitrariamente pequeño.

## 5. Fuentes y alcance

Cotejé el 14 de diciembre el [tomo II de densidad fija, cap. 35 §1](../../avances/objetivo_2/manuscrito_paisaje.md), 08402d919997f285, con [dictamen §14](../../avances/objetivo_2/paisaje/revision.md), fd6cfdfdbc8191df, y el [tomo IX, cap. 198 §§1–4](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, con [dictamen §6](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. Ambos son favorables bajo sus hipótesis interiores. El primero da el esquema de rastreo y primer éxito, el segundo trata la transferencia temporal de sucesos raros. Se comprueba aquí directamente el uso de dos tiempos distintos. Los resultados (Corto), (Raro) y (TransporteRaro) de esos tomos no se emplean como entradas cuantitativas. En particular [226] no presupone un control uniforme de $A_0$ ni una estimación previa de la probabilidad de presencia.
