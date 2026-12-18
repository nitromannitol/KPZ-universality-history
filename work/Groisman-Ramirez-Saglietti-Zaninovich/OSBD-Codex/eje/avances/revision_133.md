# Revisión independiente de [133] · Conteo con duración y relojes anteriores

**13 de diciembre de 2026. Dictamen favorable.** Revisé [133](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md), prefijo SHA-256 8ce5392a19b997ad. No encontré una implicación inválida en (1)–(5) bajo [131, (2)–(3)] y [132, §§1–3]. Contrasté la ley de la fibra ampliada y las implicaciones de [132] que necesita este argumento. La prueba aprovecha que el test lee **relojes físicos** de las primeras $l$ filas durante todo $[0,T]$. La etiqueta marcada, el prefijo de la canónica y la propia duración $V_J$ no se agregan a la información del test.

Se trata del módulo de una esperanza con test acotado, para una raíz determinista de $M$ filas de Poisson independientes de tasa uno y duración $T=M\lambda$. La uniformidad es en las posiciones, tamaños y retardo deterministas de [133, §1], en $\lambda/\ell$ en un compacto fijo de $(0,\infty)$ y en los tests allí admitidos. Se puede usar una versión boreliana acotada de cada test en los relojes indicados. No se obtiene un máximo simultáneo sobre cajas elegidas con los relojes.

## 1. Saltos, pivote y fórmula de Mecke

Uso las identidades de [05, §§1–2](05_conteo_interior.md) a corte temporal ordinario $z$, con $A_i,C_i$ en el ambiente sin la marca. Escribo $R_i^0=A_i+C_i$ sólo en esta sección. Insertar en la fila $k$ deja $A_i$ sin cambios para $i<k$ y lo sustituye por $\max(A_i,A_k+1)$ para $i\ge k$. El menor maximizador posterior selecciona $k$ precisamente cuando la canónica recoge la marca insertada. En efecto, los índices mayores elevados por la inserción están dominados por $k$ y, si el índice seleccionado es $k$, el peso pasado hasta él aumenta en uno y exige esa marca. El predecesor es el inicio de la meseta izquierda de $A_k$, con el código cero si $A_k=0$. Si un índice anterior a la meseta pudiese dar el mismo peso sin la marca, también ganaría por desempate después de insertarla. Esto justifica la regla con los últimos cruces.

Con $h\ge1$, el pivote en $h$ requiere $A_h>A_{h-1}$ y
$$
 R_i^0\le R_h^0\quad (i<h),\qquad R_i^0\le R_h^0+1\quad(i>h).
$$
En los índices de la derecha a los que la inserción también suma uno ya se tiene $A_i=A_h$, $C_i\le C_h$. Para $k=h+j$ con $j>0$, obtener predecesor $h$ exige $A_k=A_h$. Ganar estrictamente a $h$ exige entonces $C_k=C_h$, pues son enteros y $C_k\le C_h$. Con esas dos mesetas los índices en $[h,k)$ quedan estrictamente por debajo del candidato y las restantes condiciones son las del pivote. Esto prueba la equivalencia exacta con $W_j$ en la medida de [132, §1](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md). Para $j=0$ es la propia definición y $W_0=1$.

Si $\omega$ denota el ambiente y $P_{h,j}(\omega)$ el conjunto de las marcas contadas con ese predecesor y desplazamiento, la identidad para un peso acotado $F$ es
$$
 \int_0^T\!\int W_j F(\omega,z)\,d\nu_{h,z}(\omega)\,dz
 =\mathbb E\sum_{a\in P_{h,j}(\omega)}
           F(\omega\setminus\{a\},t_a).
$$
No hay denominador de probabilidad de pivote ni factor de intensidad. Para $F=Y$ el lado derecho usa exactamente $Y(\omega)$ pues $h+j>l$. Por linealidad se pueden sumar los $g_p(j)$ **antes** de condicionar en la fibra del ambiente sin la marca. Esto permite prescindir del traslado de aristas, la energía y la martingala de [05] y [18]. En cambio, con el indicador de una fibra mala el ambiente del lado derecho debe seguir siendo el de la marca retirada.

## 2. Alcance de [132] y orden de los parámetros

Tomaría $0<\rho<\min(c_1/3,\epsilon/4)$, con $r$ entero o redondeado hacia abajo reduciendo en caso necesario el exponente inferior fijo. Entonces $r^{2/3}\ell^{-\rho}$ crece como potencia, $n_*\asymp r^{2/3}\ell^{-\rho}$ para cualquier corte inferior polilogarítmico fijo, $n\le\ell$ y $n=o(r)$. Por los márgenes $h+n+2\le M$, $l\le h-r$ y $h-1$ sigue siendo interior con margen fijo algo menor.

**Ley exterior.** Fijados los tiempos ordenados a cada lado, las palabras de etiquetas son equiprobables. El nivel terminal de cada patrón de inserción permanece fijo. Por la biyección de [69, §2](69_bordes_colas_superiores.md) cada alternativa compatible de las primeras partes, junto al registro ya fijado, tiene una única palabra. El entrelazamiento da las paredes de [132, (1)], con la segunda parte del nivel $h+j+1$ en el pasado y la del nivel $M-h-j+2$ en el alfabeto reflejado. El pivote sólo añade en el interior $U_j\le V_j+1$, y en el extremo $X\le Y'+1$. La fijación de registros y tiempos no introduce una ponderación dependiente de las primeras partes. La información $\mathcal F_{2n}$ se obtiene de $\mathcal F_n$ olvidando partes, bajo la misma medida restringida.

**Lectura de los relojes e implicación geométrica.** La palabra expulsada de la primera fila se recupera con la inserción y el registro de las filas inferiores, renumerando los tiempos allí registrados. La primera longitud temporal se lee en el registro completo. En el futuro reflejado se recuperan los relojes físicos hasta $l$ con terminales hasta $l+1\le h$. En el pasado, cambiar alguno de ellos obliga a cambiar $A_l(\cdot)$ por [124, (1)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md), pues los terminales inferiores son fijos. En [132, (2)] la alternativa del terminal $A_i(z)$ incluye la fila expulsada $i+1$. Si cambian los mínimos, en cada realización una opción de terminal variable está a distancia $\le2H_1$ del mínimo, usando en la de mínimo mayor la opción minimizante de la otra. Así se tiene [132, (4)] en la salida $i+1$. El paso a dos cadenas por duplicación conserva la disjunción desde $l+1$, suficiente para las últimas $r$ filas. Añadir el sufijo desde $i+2$ cuesta, además de la brecha, a lo sumo $1+D+2H_1$ por el pivote y [132, (3), (5)].

Si falla una pared, las brechas son $U_{j+1}-\alpha_j$ y $\beta_j-V_{j-1}$, respectivamente. Las diferencias de la suma de las caras disjuntas frente a $A_h+C_h$ son $U_{j+1}-V_{j+2}$ y $U_{j-2}-V_{j-1}$. Se precisa el índice $-1$ cuando $j=1$ en la segunda expresión, cubierto por [132, (6)]. Las fronteras son $h+j+1$ y $h+j-2$, dentro del margen de [131, §2](131_salidas_proximas_y_marca_de_una_omision.md). Esto verifica el uso de [132, (8)] en las dos orientaciones.

**Radio inicial.** El rango $n\le M^{1/3}$ de [05, (10)] sería insuficiente. En [132, (6)] se tiene $n\lambda\lesssim w_M\ell^{-\rho}$ y el corredor para $z$ proviene del pivote y [08, (2)](08_geometria_minima.md) a alturas proporcionales a $M$. Las caras de $a\asymp M$ filas usadas para los incrementos de [132, §3] tienen pendiente comparable. Para añadir $j$ filas basta la duración del tramo final ampliado a $\max(j,n_0)$ filas, que es $\le Cn\lambda$ por [08, (2)] para $n_0\ge\lceil\Lambda^{12}\rceil$ y $j\le n+3$. El factor $C$ puede elegirse independiente de la potencia logarítmica de $n_0$. En este ancho [07, (MC3)](07_tres_brazos.md) produce error $K D\sqrt n$, y [113, (10)](113_colas_de_charlier_por_el_semigrupo.md) en las filas añadidas también, incluso para $j$ pequeño, usando $v=j\lambda$ en la cota inferior. El corredor del futuro incluye el desfase de una fila.

Se pueden fijar primero las potencias de excepción frente al grado de $T,M$ y las uniones, luego el polilogaritmo de esa regularidad y $K_1=\Lambda^b$ dominante con $b>1/2$, y por último $n_0=\lceil\Lambda^a\rceil$ con $a>\max(12,2b)$. Así $K_1/\sqrt{n_0}=o(1)$. En [131, (3)] el parámetro de la frontera móvil puede ser este $n_0$. La banda privada del ensayo de omisión de [01, §2] puede conservar su propio radio $\lceil\Lambda^{12}\rceil$. La frontera exterior de recambio en [131, §3] se aleja un polilogaritmo mayor que ambos, todavía $o(r)$. No hay que volver a elegir $K_1$ después de ese recambio.

## 3. Fibras malas y precio por predecesor

Para usar Mecke con $\mathcal G_n^c$, primero quito el fallo de [132, (6)] en la ley ordinaria previa a la inserción. Con $|W|\le C(n_0+1)^2$ y $T$ polinómico, la integral de esa excepción se hace menor que cualquier potencia prefijada. En el resto [132, (8)] da $\mathcal A_{h,n,r}$ antes de insertar. Las cadenas son subsecuencias. Al conservarlas sin recoger la nueva marca, el máximo puede subir a lo sumo una unidad y se mantiene la disjunción requerida. En un corte común en $z$ se puede escoger el mismo lado para ambas porque no había marca en $z$. Tras aumentar el polilogaritmo del déficit, la condición necesaria en el ambiente de salida es un único suceso $\mathcal A^+_{h,n,r}$ independiente de la identificación de la marca retirada.

Para un $h$ dado, la cantidad $|P_{h,0}|$ se acota por el número de marcas de $h$ en el intervalo temporal de un bloque de $n_0$ filas que la contenga, entre los cortes canónicos. Su longitud es $\le Cn_0\lambda$ salvo fallo arbitrario. La concentración de Poisson sobre todos esos intervalos por malla unitaria da $|P_{h,0}|\le K\ell$. En la excepción se usa el segundo momento polinómico del total. Para $j\ge1$ vale $\sum_{j\ge1}|P_{h,j}|\le1$, por monotonía de la cadena. De la identidad de §1 con $j=0$, $W_0=1$, se deducen la primera línea de [133, (2)] y, usando [131, (2)], la segunda a costo
$$
 K\ell\Pr(\mathcal A^+_{h,n,r})+O_A(\ell^{-A})
                  \le K'\ell n^2 r^{-4/3}+O_A(\ell^{-A}).
$$
Aquí $D\sqrt n/s_r\lesssim\ell^{-\rho/2}$, incluso al borde superior de radios.

Para la tercera línea se abre el módulo por suma de módulos en $j$ a escala $n_0$. Los índices cero y uno contribuyen a lo sumo
$$
 K(\ell p^2+p)n_0^2 r^{-4/3}+O_A(\ell^{-A})
                      \le K'\ell^{-1} r^{-4/3}+O_A(\ell^{-A}).
$$
Si $j\ge2$ el salto en el ambiente de salida impone la omisión canónica de la fila fija $h+1$. Esta fila está a distancia uno de $h$. Por [131, (3)] la intersección con $\mathcal A^+_{h,n_0,r}$ cuesta $C_{\alpha'}\ell^{-1+\alpha'}r^{-4/3}$ en esa misma ley ordinaria. El coeficiente de cada salto y el número de índices son polilogarítmicos, absorbibles con $\alpha'<\alpha$. Cobrar la omisión en el ambiente al retirar la marca no estaría justificado. La prueba de [133] la cobra después de insertar, al contar las marcas en la ley ordinaria de salida.

## 4. Media condicionada y selección del mayor radio

En $\mathcal G_n$ se tiene $X,Y'\asymp nD$. Sin las paredes individuales, el número de pares de composiciones débiles es
$$
 C_n=\binom{X+n-1}{n-1}\binom{Y'+n-1}{n-1}.
$$
Para imponer el orden $U_j\le V_j+1$ se resta $\binom{X+n-2}{n}\binom{Y'+n}{n-2}$ por el intercambio en el primer encuentro de [05, §§3,5]. En su representación de recorridos, en la abscisa $j-2$ se comparan $U_j$ y $V_j+2$. El extremo $X\le Y'+1$ fuerza encuentro para las puntas intercambiadas. Dividiendo por $C_n$ da el factor
$$
 H_n=1-(1-1/n)f_n,\qquad f_n=
 \frac{X(X-1)}{(Y'+1)(Y'+2)}
                  \left(1+\frac{e}{X+n-1}\right),
       \qquad e=Y'+1-X\ge0 .
$$
Para $X\ge2$, $f_n\le(X-1)/(X+e+1)$, por tanto $H_n\ge1/n$. A totales fijos, $f_n/n\le H_n$ y $n|f'_n|/(1-f_n)\le nX/(X+n-1)^2\le C$. Así $n|H_n'|\le C H_n$ e incluso en $X=Y'+1$ se cumple $H_{n-j}/H_n=1+O(1/n)$ para $j=1,2,3$.

Las paredes de [132, (7)] están a distancia al menos $K_1D\sqrt n$ de las cuerdas. En una composición libre de total $X$, la suma parcial de índice $i$ tiene ley binomial de parámetros $X,Q_i$ mezclada con el estadístico de orden $i$ de $n-1$ uniformes, por la mezcla multinomial con los espaciamientos uniformes. Las desviaciones de $Q_i$ sobre $i/n$ a escala $c K_1/\sqrt n$ tienen probabilidad $\le 2\exp(-c'K_1^2)$ por la cuenta binomial de uniformes. Dado $Q_i$, desviarse de $XQ_i$ más de $K_1D\sqrt n/2$ cuesta $\le 2\exp(-c'' K_1^2 D)$. Vale la misma cuenta para $Y'$. La unión en $i$ y el condicionamiento al orden cuestan a lo sumo $O(n^2)$, absorbibles por $K_1\gg\sqrt\Lambda$. Por variación total se pueden quitar las paredes al calcular $\mathbb E_n W_j$ con el error arbitrario indicado.

En la ley con orden, $W_j$ pide $j$ ceros iniciales de cada recorrido. Su precio sin paredes es $C_{n-j}H_{n-j}/(C_n H_n)$. Para $j=1,2,3$ los cocientes libres son productos de los factores $(n-i)/(X+n-i)$ y $(n-i)/(Y'+n-i)$ para $1\le i\le j$. De ahí, con $v=n^2/((n+X)(n+Y'))$,
$$
 \mathbb E_n W_j=v^j(1+O(1/n))+O_A(\ell^{-A}),
 \qquad |v-p|\le C K_1 p/\sqrt n .
$$
En el resto $W_j\le W_3$ para $j\ge3$, incluido $j=n_0=n$ si corresponde. Los primeros coeficientes son $p^2,-2p(1-p),1-4p+3p^2$. Resulta
$$
 \mathbb E_n W=(p-v)^2+O(K(p^2/n+p^3)).
$$
Como $n\le H^{2/3}\le\ell$, se absorbe $p^3$ en $O(p^2/n)$. Esto verifica [133, (3)] sin extrapolar el rango de alturas de [05, (N)] o de [18, (1)].

Para el mayor radio admisible,
$$
 I_n=\mathbf1_{\mathcal G_n}
        \prod_{u>n\ {\rm de\ la\ lista}}\mathbf1_{\mathcal G_u^c}
$$
es $\mathcal F_n$-medible. La definición exterior de $\mathcal G_n$ ensaya la constancia de los relojes **en la parte** de la fibra que cumple [132, (3)]. Para el test se puede elegir allí una alternativa por orden lexicográfico, con cero si esa parte es vacía. La lista se enumera en datos finitos de dos palabras, con sus tiempos fijados, y la inversión RSK y la elección son medibles. En $I_n=1$, la discrepancia $Y-Y_n$ está soportada salvo nulos en el fallo de [132, (3)], pagado por [132, (6)] en la ley inicial. Se usa por tanto
$$
 \int_0^T\!\int I_n Y W\,d\nu_{h,z}\,dz
  =\int_0^T\!\int I_n Y_n\,\mathbb E_n W\,d\nu_{h,z}\,dz
       +O_A(\ell^{-A}).
$$
La media de $W$ se calcula en la fibra **entera**, incluso si parte de ella se descartó al reemplazar $Y$. Nunca se exige que todas las alternativas sean regulares.

Con [133, (2)–(3)] el último radio cuesta $K\ell^{-1}/n_*$. En cada $n<n_*$, $I_n\le\mathbf1_{\mathcal G_{2n}^c}$ da costo $K\ell^{-1}n r^{-4/3}$, con suma geométrica $\le K'\ell^{-1}n_*r^{-4/3}$. Si ningún radio pasa se usa la tercera línea de (2). El total por fila es a lo sumo
$$
 K\ell^{-1}r^{-2/3}(\ell^\rho+\ell^{-\rho})
       +C_{\alpha}\ell^{-1+\alpha}r^{-4/3},
$$
salvo errores arbitrarios. Reducir $\rho,\alpha$ respecto de $\epsilon$ da (4). No se usa herencia de las paredes entre radios. La identidad de §1 sumada en $h$ y en los desplazamientos ahora da (5).

## 5. Bordes, duración y signo

Como $H\ge r\ge\ell^{c_1}$ y $J$ es interior, la regularidad de [08, (2)] excluye rachas omitidas de $n_0$ filas, incluyendo las iniciales y finales. Una racha así permitiría asignar a ese tramo duración cero. En particular todos los desplazamientos positivos son $\le n_0$. Para $J=[a,b]$ escribo $u$ para la primera fila visitada de $J$ y $v$ para la primera fila visitada después de $b$. En la regularidad existen ambas y la suma de desplazamientos de predecesor en $J$ es $v-u=H+O(n_0)$. El número de saltos por tales predecesores coincide allí con el número de marcas recogidas en $J$, ya que cada una tiene sucesora. Bastaría el error de dos de [133].

Los interiores de los saltos positivos son disjuntos. Al comparar la suma de $(j-1)_+$ con $N_J$ se pueden perder omisiones antes de $u$ y agregar otras después de $b$ hasta $v-1$. Todas están a distancia $\le n_0+1$ de las puntas. Son vecindades deterministas de margen macroscópico y por [01, §5](01_dos_omisiones.md) cada fila tiene probabilidad de omisión $\le K/\ell$. Así el costo esperado es $\le K'/\ell$, decisivo cuando $H$ es pequeño. El error de $O(n_0)$ en los desplazamientos ya viene multiplicado por $-2p+p^2$. El total de marcas domina los costos en las excepciones, con factores polinómicos absorbibles. Se obtiene en primera media
$$
 Y_J^{\rm saltos}=N_J-2pH+p^2(H+L_J)+O_{L^1}(K/\ell).
$$

La restricción canónica es libre entre sus propios cortes por sustitución. En esta parte se adapta la tangente de [18, §1](18_conteo_con_duracion.md) a la altura $H$, permitiendo $H\ll M$. Por [08, (2)] se tiene $|V_J-\lambda H|\le K\lambda H^{2/3}$ y la pendiente sigue siendo comparable. [113, (10)] simultáneo en los tiempos y lados, o las colas escalares por encierro en tiempos enteros, da el costo $K s_H$ del libre respecto de su forma local. La pérdida sobre la tangente es exactamente
$$
 \mu V_J+DH-(V_J+2\sqrt{H V_J})
     =\frac{(\sqrt{V_J}-\sqrt{\lambda H})^2}{D}
     \le K s_H ,\qquad s_H=\sqrt\ell H^{1/3}.
$$
Se integran las excepciones en la raíz determinista. Este paso no trata los tiempos escogidos como extremos prefijados.

Con $p^2(1+\lambda+2D)=p$ y $p'=-p^2\mu$, la expresión resultante es $N_J-pH-p'(V_J-\lambda H)$. El error total de la sustitución satisface
$$
 K(\ell^{-1}+p^2s_H)\le K' H^{1/3}/\ell
                =K' q_H H^{-2/3}\le K' q_H r^{-2/3}.
$$
Esto verifica (1). Retirar la duración exigiría otra estimación. La cota directa de su corrección por duración sola es de orden $Kq_H H^{-1/3}$ y no basta al tomar $r$ comparable con $H$.

## 6. Intentos finitos de refutación

Como control adicional enumeré las $21844$ palabras de longitud uno a siete sobre cuatro filas. Hallé la canónica por enumeración de todas las subsecuencias óptimas y comprobé el mínimo de las etiquetas simultáneamente en los cortes. Retiré por turno cada una de las $145636$ marcas distinguidas y ensayé todos los predecesores positivos posibles. Los $364090$ ensayos concuerdan con la equivalencia de §1, incluidos los empates y el desplazamiento cero. También comparé por recursión el número de recorridos ordenados sin paredes con la resta binomial de §4 en los $245$ casos $2\le n\le8$, $0\le Y'\le6$, $0\le X\le Y'+1$, sin discrepancias. Estos controles no intervienen en la justificación de los rangos asintóticos.
