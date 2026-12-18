# Revisión adversarial independiente de [378] · Recuperación cuantitativa de la lámina

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [378, §§1–4](378_cuspides_de_raiz_y_precio_logaritmico_de_fijar_los_origenes.md), SHA-256 d500083694d0279c65ae5c0600bcd439dcc440e8c3a730c248205050a1e2937a. Obtengo (1) con los cuantificadores escritos. La dependencia conjunta permitida en las curvas iniciales y el control escalar $\delta_0$ son dos entradas distintas. La conclusión contempla abscisas repetidas y falta de acceso. No encontré un paso inválido ni una corrección matemática pendiente.

## 1. Hipótesis y versiones

Usé [376, §2, (2)](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) 89ecd94953beeeac para las definiciones, y la clase de tests y las convenciones de [377, §1, (2)](377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) 85384874a7160103, con [dictamen propio de ese capítulo](revision_377.md) 444b18cf3d202220. Los identificadores abreviados son prefijos SHA-256. Tomo la desigualdad de tests con costo $\Delta$ como hipótesis. Consulté en lectura la [nota de horizonte del interior, inicio y §§1, 3 y 5](../../avances/auditoria_kpz/lecturas/horizonte.md) a19bd033d8727e01 para identificar el antecedente de las rampas y el costo de densidad. Las estimaciones que siguen se verifican directamente. No requieren el paso de concentración impugnado en DZ ni una tasa de densidad fija.

En duración uno y para una lista determinista finita, las curvas bilaterales tienen varianza dos, se anclan en cero y sus derivas son $a_i=i/(k+1)$. El núcleo es independiente de ellas. Los tests admiten un peso boreliano acotado de las curvas y un test suave de las alturas, también elegible mediblemente según las curvas. Este último detalle permite trasladar las alturas por un vector aleatorio antes de medir la diferencia. Si se invoca [377] para producir $\Delta$, hay que respetar sus condiciones, entre ellas $|y_i|\le u$. El argumento abstracto de [378] sólo depende de las posiciones mediante $D$ una vez dado el costo de tests para esas posiciones.

Los horizontes son finitos y continuos por la brecha positiva de derivas hacia la izquierda, también tras sumar funciones continuas acotadas. Los supremos que definen las acciones se entienden reales o $-\infty$ casi seguramente. Para las celdas de [377] se puede usar en cada intervalo un conjunto numerable denso en él. Para una celda reducida a un punto se toma ese punto. Así se conservan la medibilidad y los competidores en las fronteras. La finitud superior casi segura para la ley original se conserva por continuidad absoluta en las curvas. No hace falta alcanzar el supremo.

## 2. Cúspides y energía

En (2) la diferencia consecutiva de derivadas, dividida por $W$, es
$$
 \rho_j(z)\mathbf1_{\{z<x_j\}}+\rho_{j-1}(z)\mathbf1_{\{z>x_{j-1}\}}
 \qquad (j\ge2)
$$
casi por doquier. En la propia fila $i$, a izquierda de $x_i$ desaparece toda la suma negativa y a derecha desaparece la positiva. Esto usa el orden débil, por lo que incluye centros coincidentes. La contribución $\phi_i(x_i)-\phi_i(p_1)$ cubre la integral de $W\rho_i$ entre esos dos puntos. Si $p_i<\min(x_i,p_1)$, el sumando $j=i$ de la diferencia telescópica cubre además el tramo desde $p_i$ hasta ese mínimo. Si $i=1$ tal tramo es vacío. La unión contiene al menos uno de los dos segmentos de longitud $r$ desde $x_i$, pues el máximo de las distancias se da en $p_1$ o $p_i$. La integral en ese lado es la última expresión de (4), incluso si $r>T$.

Las primitivas se anclan en cero y sus derivadas tienen soporte en una unión finita de intervalos acotados. En cada fila, Cauchy–Schwarz cuesta a lo sumo $2k$ veces la suma de las integrales cuadráticas de las porciones presentes. Cada $\rho_m$ aporta a lo sumo $2\log(1+T/b)$ por fila. Aun con superposición total el resultado es $CW^2 k^3\log(1+T/b)$. De $k,D\le e^h$, $V\le C e^{3h}$ y $b=e^{-16h}$ se deduce $\log(1+T/b)\le C(C_0)h$. Tras elegir las dos constantes absolutas de los radios y alturas se obtiene (3), sin diámetro de los centros ni separación mínima.

## 3. Oscilaciones, radios y signo en el infinito

Poniendo $p_{i+1}=x_i$ escribí el incremento centrado de (5) como suma de los incrementos de $\bar B_j$ de $p_{j+1}$ a $p_j$. Su varianza es $2(p_1-p_i+|p_i-x_i|)\le6t$. Entre dos listas a distancia uniforme $s$ o menor, se usa en cada curva la desigualdad cuadrática para el cambio de ambos extremos, aun en intervalos solapados. La suma de varianzas es a lo sumo $8is$.

La malla de nivel $m$ tiene $2i2^m+1$ valores. Los multiconjuntos de tamaño $i$ tienen cardinal $\binom{2i2^m+i}{i}\le \exp(Ci(m+1))$. El redondeo hacia abajo conserva el orden y cada lista de la malla fina tiene un único padre. Esto justifica contar sólo las listas finas en cada paso. La varianza del cambio baja a $8t2^{-m}$ o menos. Con la constante de la barrera elegida grande, la unión de las colas gaussianas cuesta $C e^{-v-m}$ en ese nivel, y la serie de las barreras está dominada por $C\sqrt{t(i+v)}$.

Comprobé la normalización del paisaje en [Dauvergne, Ortmann y Virág v7, lema 10.4, p. 56](https://arxiv.org/pdf/1812.00309v7#page=56) y en la [ecuación (104), p. 57](https://arxiv.org/pdf/1812.00309v7#page=57). A tiempos iguales la estimación espacial para $K=R+(x-y)^2$ es subgaussiana en unidades de raíz de distancia, con constantes universales. En (104) la caja puede crecer hasta contener cualquier par sin pagar su tamaño. La continuidad permite la misma malla con un solo argumento variable y sin exigir independencia de los incrementos. Las colas de una altura corregida se siguen también del [teorema 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15) y de las [simetrías del lema 10.2, p. 54](https://arxiv.org/pdf/1812.00309v7#page=54).

Al unir $t=2^m b$ con $v=40h+m$, el fallo es $\le Ck e^{-40h}\le C e^{-30h}$. El primer radio de la sucesión que cubre $r$ es a lo sumo $2(r\vee b)$ y su índice es $\le C(h+\log(2+r))$. Se cubren simultáneamente todas las listas para esos centros deterministas. Ni la elección posterior de un competidor ni la coincidencia entre columnas exige una nueva unión.

Las derivas aportan exactamente $\sum_{j=1}^i(p_j-x_i)/(k+1)$. Reservando el último término cuando $p_i<x_i$ se obtiene el descuento de (6). Para $q=p_1-x_i$, la parábola aporta $-q^2-2(x_i-y_i)q$. La cota se cierra en tres rangos.

* Para $r\ge T$, si $r=|q|$ domina el cuadrado. En el otro caso $r=x_i-p_i$ y la parte parabólica más el término lineal está acotada por $CD^2$. Al dividir por $r$ los dos términos positivos a absorber decrecen. En $T=C_0 k^2V$ se tiene
$$
 \sqrt{\frac{h+k+\log(2+T)}{T}}+\frac{D^2}{T}
 \le \frac{C\sqrt{1+\log C_0}}{k\sqrt{C_0}}+\frac1{C_0 k^2}.
$$
  Por eso se puede absorber el costo completo en $1/(k+1)$ con $C_0$ absoluto. Este caso exige el control de la separación de derivas que da la elección prescrita.
* Para $b\le r\le T$, el máximo en $d>0$ de $(-d^2+(1+2D)d)/\sqrt d$ es $O(D^{3/2})$. También $\log(2+T)\le C(C_0)h$. El costo es a lo sumo $C(C_0)\sqrt{Vr}$, cubierto por (4) ya que $\sqrt{b+r}-\sqrt b\ge(\sqrt2-1)\sqrt r$. Se elige $C_1$ después de $C_0$.
* Para $r<b$ basta $C\sqrt{Vb}\le C e^{-13h/2}$.

El anclaje $F_i(0)$ se cancela en $S_{P,i}$. En la referencia se resta $F_i^{B+\phi}(x_i)$, que domina $B_i(x_i)+\phi_i(x_i)$ por la lista constante. Esto da el signo correcto para la cota superior en (7). Para la inferior en ambos modelos basta usar la abscisa $x_i$ en la acción del horizonte completo. El argumento no compara módulos de $A$.

## 4. Traslado de ley y falta de acceso

Sea $H=\sum_j\|\phi'_j\|_2^2$. Para las dos semirrectas brownianas de varianza dos, el logaritmo de la densidad de la ley trasladada tiene parte gaussiana centrada de varianza $H/2$ y constante $-H/4$ bajo la ley inicial. Así $\mathbb E Z^2=e^{H/2}$. La densidad admite versión boreliana en las curvas por aproximación con integrales de funciones escalonadas. El peso se aplica sólo a ellas y deja independiente al núcleo. Con $L=e^{10h}\mathbb E Z^2$, el costo de quitar $(Z-L)_+$ es a lo sumo $e^{-10h}$ en cada modelo.

Para un test BL $f$ del vector restado, bajo el peso $Z$ el test en las acciones originales es $z\mapsto f(z-(U_i^B(x_i))_i)$. La convolución en $\mathbb R^k$ con desviación $e^{-10h}$ cuesta a lo sumo $ke^{-10h}$ por modelo, porque el peso truncado tiene media a lo sumo uno. Cada derivada hasta orden dos, incluidas las repetidas, cuesta $\le C e^{20h}$ por la norma integral de la derivada del producto gaussiano. Se asigna cero por separado a los vectores con alguna coordenada faltante. Tras dividir por la cota de derivadas y usar $g=(Z\wedge L)/L$, el costo de comparación es $\le CLe^{20h}\Delta$. El error de suavizado queda fuera de ese factor. Se obtiene (8).

Para controlar la pérdida de masa puse $c_M(z)=[z]_M$ incluyendo $c_M(-\infty)=-M$. La referencia es finita casi seguramente. El test constante uno extendido por cero da fallo escalar de $Q_{A,i}$ a lo sumo $\delta_0$, y probabilidad de que falte alguna coordenada de $S_A$ a lo sumo $\varepsilon_*$. Aplicando el test $c_M/M$ en la recta y la coordenada $i$ recortada y dividida por $M$ en el vector se obtiene
$$
 \begin{aligned}
 |\mathbb E c_M(Q_{A,i})-\mathbb E c_M(Q_{R,i})|&\le 2M\delta_0,\\
 |\mathbb E c_M(S_{A,i})-\mathbb E c_M(S_{R,i})|&\le 2M\varepsilon_* .
 \end{aligned}
$$
En la segunda desigualdad se paga hasta $M$ en todo fallo vectorial, incluso si la coordenada observada existe. La rampa $\min(1,(|z|-M+1)_+)$ se aplica en la parte finita y se suma aparte el fallo escalar. Para $M=C_2(D^2+h)$ la cola a una altura da el término $C e^{-20h}$ en la referencia y el total en $A$ es $\le C e^{-20h}+2\delta_0$.

El orden de las dos variables en el mismo ambiente convierte la diferencia de sus medias recortadas en media de la distancia. Con (7) se obtiene la desigualdad de §4 para cada $i$. En el evento de que todos los $Q_{A,i}$ estén en $[-M,M]$, todos los $S_{A,i}$ son reales. Allí la suma de las distancias recortadas domina el error de cualquier test BL. En el complemento basta dos veces su probabilidad. Para comparar las proyecciones de los dos vectores $S$ se puede usar el test compuesto con la proyección, extendido por cero, y pagar a lo sumo $\varepsilon_*$ adicional por completar la masa faltante. Ningún paso divide por la probabilidad de acceso. Por último, $kM e^{-6h}\le C e^{-l}$ y el factor polinómico delante de $e^{CE}\Delta$ cabe en el exponencial ampliando la constante. Queda (1).

## 5. Alcance

Con $k,D$ acotados se tiene $E\le C_{k,D}(1+l)^2$. Para $\Delta$ suficientemente pequeño y positivo basta elegir $l$ igual a una constante pequeña por $\sqrt{\log(1/\Delta)}$. Para $\Delta=0$ vale la familia de cotas a cada $l$ finito. La tasa indicada para errores escalares y de acciones de orden $N^{-\eta}$ se deduce tomando $l$ proporcional a $\sqrt{\log N}$ con constante suficientemente pequeña. Es una comparación de subprobabilidades sobre listas deterministas en una duración fija. Las estimaciones de entrada para OSBD, la composición entre épocas y el control entre puntos de consulta quedan fuera de esta implicación.
