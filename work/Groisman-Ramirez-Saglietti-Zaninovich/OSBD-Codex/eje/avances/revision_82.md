# Revisión independiente de la tasa en variación para la hoja browniana

**13 de diciembre de 2026. Dictamen favorable** a [82, (1)](82_variacion_hoja_browniana.md). La comparación de puentes es válida con los dos pisos aleatorios y no requiere controlar el inverso de la aceptación. La escala y el signo de [82, (3)] coinciden con el enunciado de Landon.

**Advertencia sobre la fuente.** La prueba de Landon contiene inconsistencias de normalización en §3. En particular su Lema 3.2 es falso con el evento impreso en (3.14). No encontré un contraejemplo a su Teorema 1.1. En §5 de este dictamen doy una demostración alternativa del acoplamiento necesario para $\beta=2$, usando la rigidez GUE a tiempo fijo de Erdős, Yau y Yin. Con esa vía [82] queda a salvo de las inconsistencias. En §6 propongo además una tasa explícita más fuerte, separada del dictamen sobre el texto original y sujeta a otra lectura.

## 1. Alcance de la cita y cambios de escala

Verifiqué [Landon, Teo. 1.1 y (1.1)–(1.3), p. 1](https://arxiv.org/pdf/2009.11176v1#page=1) y su [versión en HTML](https://arxiv.org/html/2009.11176v1). El teorema cubre todo par $M\ge m$ suficientemente grande, con el mismo exponente positivo en los índices, el radio de tiempos, la precisión y la probabilidad de fallo. La comparación es entre procesos estacionarios de los dos tamaños conducidos por los mismos ruidos. Se usa el borde inferior, en orden creciente, con centro $-2j^{2/3}$. No se necesita identificar el proceso límite de ese artículo.

En efecto para las líneas decrecientes $W_i^{(j)}$ definamos
$$
 Y_i(t)=-j^{1/6}e^{-t/(2j^{1/3})}W_i^{(j)}(e^{t/j^{1/3}}).
$$
Por [31, §2.1](31_pisos_en_el_maximo.md) y [76, §3](76_traslacion_de_la_hoja.md) el tiempo logarítmico se multiplica por $j^{-1/3}$ y el espacio por $-j^{1/6}$. En el ruido queda varianza $j^{1/3}j^{-1/3}=1$ y en la repulsión coeficiente $(-j^{1/6})^2j^{-1/3}=1$. La deriva de confinamiento es $-Y_i/(2j^{1/3})$ y la densidad de equilibrio es proporcional a $\Delta(Y)^2\exp(-\sum_iY_i^2/(2j^{1/3}))$ en la cámara creciente. Por tanto $Y_i=\lambda_i^{(j)}$ en ley de procesos y $X_i^{(j)}=-(Y_i+2j^{2/3})$, como requiere (3). La ventana usada queda después de $-j$. Reducir el exponente de la cita preserva todas las cotas.

En una ley marginal la reversibilidad de este proceso se sigue ya de la matriz de Ornstein–Uhlenbeck estacionaria. Al restar la ecuación integrada en tiempo inverso de la directa se obtiene dos veces el incremento, pues las integrales de deriva se cancelan. Por continuidad vale simultáneamente en las puntas del intervalo, con los dos ruidos reconstruidos en la misma realización, como en [76, (5)](76_traslacion_de_la_hoja.md). Esto justifica [82, (4)](82_variacion_hoja_browniana.md) para todo índice y cualquier intervalo determinista por reflexión. Basta la ley marginal en cada sentido.

El cambio a $v$ da el término determinista
$$
  2j^{2/3}(\sqrt{\theta_j}-1)-2v j^{1/3}
       =-j^{2/3}(\sqrt{\theta_j}-1)^2
       =-\frac{4v^2}{(1+\sqrt{\theta_j})^2}.
$$
El tiempo común de comparación puede ser $2v$. En $I^+$ el costo temporal de cada cambio es $O(R^2m^{-1/3})=o(h)$ pues $202p<1/3$. El costo de altura fuera de las oscilaciones es $O((RU+R^3)m^{-1/3})=o(\delta)$ pues $87p<1/3$. Los índices caben en $m^\alpha$ y el acoplamiento cuesta $m^{-\alpha}=o(\delta)$. Las dos oscilaciones de tamaño $\delta/10$ dejan margen. El factor de tiempo cercano a dos en el cambio logarítmico no permite por sí solo comparar leyes de puentes. En §3 se verifica la igualdad exacta de sus varianzas.

## 2. Datos espectrales y malla

En [81, (1)–(2)](81_conteo_y_brechas_gue.md) la derivada del vector de Hermite tiene factor $j^{-1/12}j^{-1/6}=j^{-1/4}$. Para $l=j^{-1/3}/U$, Mehler da para las normas al cuadrado las cotas $Cj^{-1/6}l^{-1/2}$ y $Cj^{-1/2}l^{-3/2}$. El determinante de Gram de dos vectores se acota por la primera norma al cuadrado por la norma al cuadrado de su diferencia. Resulta $CU^2|v-w|^2$, que se integra en $[-U,U]^2$ sobre $|v-w|\le 9\delta$ a costo $CU^3\delta^3$. Es una cota para **cualquier pareja**. Multiplicar de nuevo por el número de índices perdería potencia.

Para la segunda línea de [81, (1)](81_conteo_y_brechas_gue.md), al tomar $l=A/(u j^{1/3})$, $u\ge2A$, se tiene $jl^3\le1$. Los cocientes de las sumas de Mehler a $l/2$ y $2l$ acotan los extremos de la suma a $l$ por fracciones $\le Ce^{-3A/8}$ y $\le C'e^{A-B}$. Al quitar el peso en $[j-B/l,j)$ se gana al menos $e^{lj-B}$. Esto da intensidad $\ge c\sqrt u$ en $-u$. El determinante para $\mathbb E e^{-N}$ y Markov dan el fallo exponencial para la cuenta baja. El umbral $U/2$ en [82, §2](82_variacion_hoja_browniana.md) admite $k+1$ índices y es menor que $j^{2/3}$ para $j=m,M$.

Por (4) del capítulo revisado, cubrir el intervalo completo de tiempo y luego sus pares a distancia $h$ cuesta en cada tamaño a lo sumo
$$
 C(k+1)\big(e^{-cU^2/R}+(1+R/h)e^{-c\delta^2/h}\big)
$$
además del fallo inicial de [81]. Los exponentes en las dos exponenciales son de orden $m^{11p}$ y $m^{40p}$. En las brechas se cancela la parábola de (5). Al deshacer el factor $\sqrt{\theta_j}\ge1/2$ una brecha $\le4\delta$ se vuelve $\le8\delta$ y el paso a la malla cuesta $\le2\delta/10$. La unión sobre tiempos deterministas da $C(R/h)U^3\delta^3=Cm^{-21p}$, incluyendo la brecha al piso. No se usa la ley de las líneas en un tiempo elegido por la brecha.

## 3. Desintegración y comparación de puentes

Fijado el tamaño $j$, en cualquier intervalo interior de tiempos físicos positivos las líneas ordenadas tienen el remuestreo de [28, §1](28_suavizado_browniano.md). En detalle, al fijar ambos estados extremos el cociente de Vandermondes de la transformación de Doob es constante. Quedan puentes ordinarios con el indicador de no colisión. Fijadas además las líneas inferiores, el único dato de ellas que interviene en la restricción de las primeras $k$ es la línea $k+1$. En la coordenada $v$ la varianza por unidad es exactamente $j^{1/3}\,2j^{-1/3}=2$ y la corrección sustraída es afín, por la definición de [80, §2](80_hoja_por_dos_semiejes.md). Por la torre de expectativas, al retener sólo los datos $e_j$ de [82, §4](82_variacion_hoja_browniana.md) la ley marginal sigue dada por $\nu_j$. La aceptación es positiva casi seguramente, pues con puntas estrictas y piso continuo se pueden trazar curvas separadas encima del piso y usar el soporte de los puentes. Las leyes son medibles en esos datos por construcción con puentes de extremos nulos y el evento abierto de orden estricto.

Sea $\pi$ la ley acoplada de los datos y $r_I$ la restricción a $I$. Las dos leyes que se comparan son
$$
      \int (r_I)_\#\nu_m(e_m)\,d\pi(e_m,e_M),\qquad
      \int (r_I)_\#\nu_M(e_M)\,d\pi(e_m,e_M).
$$
Esta fórmula utiliza únicamente las marginales de $\pi$. No atribuye a los interiores la ley $\nu_j$ bajo el condicionamiento conjunto del acoplamiento de Landon.

Para datos a distancia $\le\delta$, el mapa $T$ de [82, §4](82_variacion_hoja_browniana.md) mueve cada línea en a lo sumo $\delta$ y conserva su restricción a $I$. Dadas las dos posiciones interiores $x,y$ en los extremos de $I$, la imagen de los tres puentes libres coincide con los del destino, pues los desplazamientos son afines en cada tramo. Para calcular $L$ se divide la densidad de $x,y$ del destino por la del origen. En el logaritmo quedan los cambios de
$$
       -\frac{(x-a)^2+(b-y)^2}{4}
                    +\frac{(b-a)^2}{4(4R+2)} .
$$
En caminos de norma $\le C_1 U$ esto cuesta $\le C U\delta$ por línea. El denominador de normalización del puente entero tiene el signo positivo mostrado.

Si $p_m\ge p_M$, para $B_m^c$ bajo $\nu_m$ las brechas bajan a lo sumo $2\delta$ al llevarlas al otro sistema, incluso contra el piso. La razón de densidades sobre ese conjunto es $L p_m/p_M\ge e^{-C kU\delta}$. La masa común de las dos medidas sobre el espacio con las puntas de $m$ es entonces al menos
$$
                 e^{-C kU\delta}(1-\nu_m(B_m)).
$$
No hace falta equivalencia global de las dos leyes condicionadas. Para $p_M>p_m$ se repite en el otro sentido con $T^{-1}$. Al proyectar y usar dos veces el déficit de masa común se obtiene la cota de [82, §4](82_variacion_hoja_browniana.md). La elección de sentido no altera la cuenta porque se pueden sumar ambas probabilidades de fallo. Integrarlas sobre $\pi$ devuelve las probabilidades marginales de §§1–2. Fuera de la cercanía de datos se paga dos. Esto prueba (10) con $kU\delta\le m^{-70p}$, sin imponer la cercanía del acoplamiento sobre el remuestreo.

## 4. De las líneas a la hoja

Verifiqué la interfaz finita de [80, (4)–(7)](80_hoja_por_dos_semiejes.md). En $[0,2R]^2$ las entradas físicas son no negativas y menores que uno. Se aplican [Dauvergne, Ortmann y Virág, Prop. 4.1](https://arxiv.org/pdf/1812.00309v7#page=23) y [Lema 5.3, (27)](https://arxiv.org/pdf/1812.00309v7#page=27) con $z=1$ e índice de corte $i\le k<j$. El tramo invertido de $(1-u,1)$ a $(1,i)$ es un ínfimo de índice creciente. Como $W^*(1)=W(1)$ y los conjuntos de líneas tienen la misma ley, el par formado por el vector en el corte y la familia de pesos del primer tramo tiene la ley del par con el ínfimo sobre las líneas originales. Ambas familias se expresan mediante el pasado ordenado. Se puede por tanto adjuntarles el futuro por Markov dado el vector en el corte. Se conservan las alturas absolutas, con término $A_i^{(j)}(0)$ y corrección afín total $2(y-x)j^{1/3}$ después de escalar.

El mapa común $\Gamma_k$ de [80, (1)](80_hoja_por_dos_semiejes.md) es continuo y contrae variación al tomar imágenes de leyes. El cambio del corte de [76, (2)](76_traslacion_de_la_hoja.md) a tiempo uno sólo amplía los caminos admitidos. La probabilidad de discrepancia de núcleos completos es $\le Ce^{-ck}$ en cada tamaño. Así (10) da el resultado entre tamaños finitos con el mismo radio. Se mantiene $m$ fijo al enviar $M$ al infinito por [DOV, Teo. 1.3](https://arxiv.org/pdf/1812.00309v7#page=3). La cota se conserva en las pruebas continuas acotadas por uno y, por regularidad en el espacio polaco de funciones continuas, en variación total. La traslación diagonal es válida en ambas leyes. Ningún paso requiere una tasa previa de convergencia débil en cuadrados crecientes.

## 5. Advertencia sobre la prueba externa y alternativa para el acoplamiento

### 5.1. Lo que falla al leer literalmente la fuente

En [Landon, §3, (3.1)](https://arxiv.org/pdf/2009.11176v1#page=6) figura tiempo inicial $-1$ frente a $-N$ en (1.1), incompatible con la ventana de (3.5). En [§3.1, (3.11)–(3.15)](https://arxiv.org/pdf/2009.11176v1#page=7) hay dos problemas adicionales.

* Con la densidad de (2.1) el término principal del cuantil reescalado es $(3\pi i/2)^{2/3}$ y el resto natural es $O(i^{4/3}N^{-2/3})$. Esto se ve integrando $\rho_{\rm sc}(-2+u)=\sqrt u(1+O(u))/\pi$ e invirtiendo.
* En (3.14) se añadió un factor $N^{-2/3}$ o $M^{-2/3}$ a la tolerancia de rigidez después de haber escalado las partículas. Ya para $\beta=2$, $i=1$, $t=0$ y $0<\xi<2/3$, esa condición exige una partícula en un intervalo de longitud $2N^{\xi-2/3}$ a distancia acotada del borde. Por [81, (2)](81_conteo_y_brechas_gue.md) a radio fijo, la esperanza del número allí es $O(N^{\xi-2/3})$. Así la probabilidad tiende a cero, contradiciendo (3.15). La escala que sí sirve figura en [Landon, (2.4)](https://arxiv.org/pdf/2009.11176v1#page=5).

En cambio el tiempo $t_1=K^{10^{-6}}$ en [Landon, fin de §3.8](https://arxiv.org/pdf/2009.11176v1#page=20) es creciente. Con $t_0=-3t_1/4$ se obtiene el intervalo simétrico de radio $t_1/4$. El problema con los tiempos desaparece al usar el origen de (1.1). Para evitar depender de posibles correcciones del resto de esa prueba, doy el argumento siguiente. Retengo la idea de Landon de usar ruidos comunes en los sistemas finitos.

### 5.2. Rigidez y comparación con ruidos comunes

**Afirmación adicional.** Para cualquier $0<\epsilon<2/15$, $D>0$ y $M\ge m$ grandes se pueden acoplar los procesos de [82, §2](82_variacion_hoja_browniana.md) de modo que con fallo $\le C_{\epsilon,D}m^{-D}$ se tenga
$$
 \max_{i\le\lfloor m^{2/5}/8\rfloor}\ 
 \sup_{|t|\le m/2}|X_i^{(m)}(t)-X_i^{(M)}(t)|
                      \le C_\epsilon m^{-2/15+\epsilon}.           \tag{R1}
$$
En particular basta para (3) con $\alpha=1/100$.

Escribo $x_i^{(j)}=-X_i^{(j)}$, en orden creciente. En todos los tamaños se pueden usar los mismos conductores independientes $B_i$, con estados iniciales estacionarios en $-j$ independientes de los ruidos, para resolver
$$
 dx_i^{(j)}=dB_i+
 \left(j^{1/3}-\frac{x_i^{(j)}}{2j^{1/3}}
          +\sum_{r\ne i}\frac1{x_i^{(j)}-x_r^{(j)}}\right)dt .
$$
En efecto la deriva es localmente Lipschitz en la cámara abierta. La solución estacionaria sin colisiones de §1 da por unicidad en compactos de la cámara que la construcción con los ruidos dados existe en cada intervalo finito y tiene esa misma ley marginal.

Considero primero un par de tamaños $n,j$ con $n\le j\le 2n$. Sea $\gamma$ la función cuantil de la ley semicircular en $[-2,2]$, con los extremos tomados por continuidad. Defino
$$
 a_j(r)=j^{2/3}(2+\gamma(r/j)),\qquad
       \widehat r_j=\min(r,j+1-r)\quad (r=1,\ldots,j).
$$
En ambos tamaños, salvo fallo de potencia arbitraria en $n$, simultáneamente para $-n\le t\le n$,
$$
        |x_r^{(j)}(t)-a_j(r)|\le C_\epsilon n^\epsilon
                                     \widehat r_j^{-1/3}.           \tag{R2}
$$
Para un tiempo fijo aplico [Erdős, Yau y Yin, *Rigidity of Eigenvalues of Generalized Wigner Matrices*, Teo. 2.2, (2.25)](https://arxiv.org/pdf/1007.4652v7#page=8) a los valores $j^{-2/3}x_r^{(j)}-2$ de GUE normalizada. En efecto las entradas independientes en el triángulo superior tienen media cero y varianza compleja $1/j$ o real $1/j$ en la diagonal. La matriz de varianzas es la proyección sobre las constantes y se cumplen [sus (2.2)–(2.4)](https://arxiv.org/pdf/1007.4652v7#page=5) y [la cola (2.17)](https://arxiv.org/pdf/1007.4652v7#page=7). Con el parámetro de ese teorema igual a $\lceil A_0\log\log j\rceil$ la pérdida es $j^{o(1)}$ y el fallo menor que toda potencia inversa. Se multiplica por $j^{2/3}$ al volver a estas unidades. Se usa una malla temporal de paso $n^{-4}$ y se pagan oscilaciones superiores a $n^{-1}$ por [82, (4)](82_variacion_hoja_browniana.md) en $O(n^6)$ ensayos. Como se explicó en §1, (4) es marginal y no usa (3).

Pongo $K=\lfloor n^{2/5}\rfloor$, $L=\lfloor K/8\rfloor$, $T_j=4j^{2/3}$, $g_j(v)=\sqrt{(1-v/T_j)_+}$ para $v\ge0$ y $a=(3\pi K/2)^{2/3}$. En la coordenada $v=a_j(r)$ vale
$$
      dr=\pi^{-1}\sqrt v\,g_j(v)\,dv .
$$
Luego $a_j(r)\ge(3\pi r/2)^{2/3}$ y para $r\le K$ la diferencia es $O(r^{4/3}j^{-2/3})$. En particular, en el evento (R2) las partículas con $i\le L$ están en $[-a/2,a/2]$ porque $8^{-2/3}=1/4$. Las del intervalo $L<i\le K$ satisfacen
$$
       |x_i^{(n)}-x_i^{(j)}|
           \le C_\epsilon (n^\epsilon K^{-1/3}+K^{4/3}n^{-2/3})
           \le C'_\epsilon n^\epsilon K^{-1/3}=:b .              \tag{R3}
$$

### 5.3. Las partículas posteriores a $K$

Para $|s|\le a/2$, sea la contribución exterior a la deriva
$$
 F_j(t,s)=j^{1/3}-\frac{s}{2j^{1/3}}
                  -\sum_{r=K+1}^{j}\frac{1}{x_r^{(j)}(t)-s}.
$$
Uniformemente en esos $s,t$ afirmo
$$
\begin{split}
 |F_j(t,s)-H(s)|&\le C_\epsilon n^\epsilon K^{-2/3},\\
 H(s)&=\frac{2\sqrt a}{\pi}
             -\frac{s}{\pi}\int_a^\infty\frac{dv}{\sqrt v(v-s)} .
\end{split}                                                       \tag{R4}
$$
La función $H$ es común a los dos tamaños. En efecto, para $r>K$ ambos denominadores antes y después de reemplazar por el cuantil son $\ge c r^{2/3}$. El costo por (R2) es a lo sumo
$$
 C_\epsilon n^\epsilon\sum_{r=K+1}^{j}\widehat r_j^{-1/3}r^{-4/3}
                     \le C'_\epsilon n^\epsilon K^{-2/3},
$$
separando en $j/2$. Pasar de la suma en los cuantiles a la integral entre $K$ y $j$ cuesta $O(K^{-2/3})$ por monotonía. Con $a_*=a_j(K)=a+O(a^2/T_j)$ y
$$
             j^{1/3}=\frac1\pi\int_0^\infty g_j(v)v^{-1/2}\,dv ,
$$
queda por comparar con $H(s)$ la expresión
$$
  \frac1\pi\int_0^{a_*}\frac{g_j(v)}{\sqrt v}\,dv
    -s\left(\frac{1}{\sqrt{T_j}}+
           \frac1\pi\int_{a_*}^\infty
               \frac{g_j(v)}{\sqrt v(v-s)}\,dv\right).
$$
Cambiar ambos cortes a $a$ y reemplazar $g_j$ por uno en la integral inicial cuesta $O(a^{3/2}/T_j)$ en total. En la segunda integral se necesita la cancelación exacta
$$
      \frac1\pi\int_0^\infty (1-g_j(v))v^{-3/2}\,dv
                     =\frac{1}{\sqrt{T_j}} .
$$
Se integra por partes y se usa $\int_0^1 (u(1-u))^{-1/2}du=\pi$. Dado que $0\le1-g_j(v)\le v/T_j$, se tiene
$$
 \left|\frac1\pi\int_a^\infty
      \frac{1-g_j(v)}{\sqrt v(v-s)}\,dv-\frac{1}{\sqrt{T_j}}\right|
 \le C\left(\frac{\sqrt a}{T_j}
                +\frac{|s|}{T_j\sqrt a}\right).
$$
El primer costo proviene del tramo omitido hasta $a$, el segundo de reemplazar $1/v$ por $1/(v-s)$ arriba de $a$. Tras multiplicar por $|s|$ el error es $O(a^{3/2}/T_j)=O(Kn^{-2/3})=O(K^{-2/3})$. Esto demuestra (R4).

### 5.4. Principio del máximo

Se tiene $H'(s)=-\pi^{-1}\int_a^\infty \sqrt v\,(v-s)^{-2}dv\le-cK^{-1/3}$ para $|s|\le a/2$. Sean $w_i=x_i^{(n)}-x_i^{(j)}$ y $V(t)=\max_{i\le L}|w_i(t)|$. Los $w_i$ son de clase $C^1$ porque el ruido es común y las partículas de cada sistema no chocan. Para $i\le L$,
$$
 w_i'=-\sum_{\substack{1\le r\le K\\r\ne i}}
   \frac{w_i-w_r}{(x_i^{(n)}-x_r^{(n)})(x_i^{(j)}-x_r^{(j)})}
       +F_n(t,x_i^{(n)})-F_j(t,x_i^{(j)}).
$$
Cuando $V>b$, cada índice que realiza $V$ domina en módulo también a las diferencias de $L<r\le K$ por (R3). La suma con su signo negativo, al multiplicar por el signo de $w_i$, es no positiva pues cada denominador es positivo. Por (R4) y la derivada de $H$, casi en todo tiempo
$$
          ((V-b)_+)'\le -cK^{-1/3}(V-b)_+
                                  +C_\epsilon n^\epsilon K^{-2/3}.
$$
La función es absolutamente continua y sobre el conjunto donde se anula, su derivada vale cero casi en todas partes. En $-n$ basta $V\le C_\epsilon n^\epsilon$ por (R2) y la expansión de los cuantiles. Integrando, para todo $|t|\le n/2$,
$$
        V(t)\le b+C_\epsilon n^\epsilon
                     (K^{-1/3}+e^{-cnK^{-1/3}/2})
              \le C'_\epsilon n^{-2/15+\epsilon}.
$$
Para $M\ge m$ se encadenan las alturas $m,2m,\ldots$ terminando en $M$ con última razón de a lo sumo dos. Los intervalos de índices y tiempos pedidos en (R1) están en todos los de la cadena. Los errores en la norma y las probabilidades de fallo se suman por series geométricas. Esto demuestra (R1). La prueba usa la rigidez global marginal y el signo de la interacción, sin aplicar estimaciones inversas de brechas seleccionadas.

## 6. Consecuencia cuantitativa adicional para revisar

Con (R1) se puede repetir [82, §§2–5](82_variacion_hoja_browniana.md) con los siguientes parámetros. Propongo para todo $\varepsilon>0$ y $1\le R\le m^{2/105}$ la cota en $[-R,R]^2$
$$
  \|\operatorname{Ley}(P_m)-\operatorname{Ley}(\mathcal S)\|_{\rm var}
           \le C_\varepsilon (1+R)^7 m^{-2/15+\varepsilon}.      \tag{R5}
$$
Basta $0<\varepsilon<1/30$. Con $\Lambda=\log m$ tomo
$$
  k=\lceil C_0'(1+R)^3\Lambda\rceil,\qquad
  U=C_1'(1+R)^2\Lambda,\qquad
  \delta=m^{-2/15+\varepsilon/2},\qquad
  h=\delta^2/\Lambda^2 .
$$
Elijo $C_0'$ de modo que [80, (4)](80_hoja_por_dos_semiejes.md) cueste $O(m^{-2})$ y $C_1'$ suficientemente grande. Para $m$ grande, $k+1\le\lfloor m^{2/5}/8\rfloor$, $k+1\le c(U/2)^{3/2}$, $U\le m^{2/3}$ y los tiempos de comparación están en $[-m/2,m/2]$. En (R1) uso $\epsilon=\varepsilon/4$. El costo temporal es $O(R^2m^{-1/3})=o(h)$ ya que $4/105-1/3=-31/105<-4/15$. El costo de altura es $O((1+R)^3\Lambda m^{-1/3})=o(\delta)$. Las dos uniones de oscilaciones cuestan menos que toda potencia inversa porque $U^2/R\ge c\Lambda^2$ y $\delta^2/h=\Lambda^2$.

El fallo por brechas se acota ahora por $C(R/h)U^3\delta^3\le C(1+R)^7\Lambda^5\delta$ y el de la densidad de los puentes por $C k U\delta\le C(1+R)^5\Lambda^2\delta$. Integrar y pasar al límite como arriba da (R5). Por ejemplo, esto permitiría tomar cualquier $0<p<2/405$ en [82, (1)](82_variacion_hoja_browniana.md), eligiendo $\varepsilon<2/15-27p$. Este refuerzo sólo se refiere a una franja de la referencia. Las estimaciones de variación conjunta para franjas con filas compartidas y las comparaciones con la ley de OSBD requieren argumentos separados.
