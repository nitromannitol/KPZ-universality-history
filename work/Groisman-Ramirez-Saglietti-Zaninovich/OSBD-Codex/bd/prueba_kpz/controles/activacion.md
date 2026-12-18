# Control independiente de la activación

2026-12-15 05:41:59 -0300, Santiago. **Dictamen favorable con precisiones editoriales.** Revisé [activacion.md v1](../fuentes/activacion.md), SHA-256 `623b962804f5481e4cfdb88b779b5f0cfdbe9ae19c04797c7a3555cf32053aab`. No encontré una falla en (A10) ni en el cierre (A13)–(A14). La variante de §10 también cierra **si se han probado antes las dos líneas de (A30)**. No certifico con este dictamen una futura redacción distinta de esos insumos. La activación puede prescindir de (A1), de la versión de potencia cuatro de (A2), del paso cuantitativo al equilibrio y del módulo angular fuerte de [084].

El modelo controlado fue la ley de los Poisson ordinarios de la recta, tasa uno, con $U$ bilateral y su regla de pares $V$, regresos al mismo reloj. Tomé perfiles deterministas en la banda de §4 e integración a horizonte fijo en la medida seleccionada $\Lambda_a$. Los precios y los grupos se fijan antes de observar el ambiente. Se obtiene uniformidad en los parámetros indicados, en compactos de pendientes interiores con margen. En equilibrio se conserva el alcance pedido sólo para $U$ y peso uno.

Control interno independiente de la prueba nueva de mezcla. Trabajé antes en las ideas de contactos, silencios y pisos de [087] y revisé otros pasos de la serie anterior. Volví a derivar aquí las desigualdades y a cotejar sus premisas sin recurrir a dictámenes previos.

## 1. Las dos orientaciones y la preparación angular

Cotejé [01 v2 §§1–5](../capitulos/01_relojes.md), [02 v1 §5](../capitulos/02_diferenciabilidad.md) y [03 v2 §§1–5](../capitulos/03_equilibrio.md). 
El cono con $4^j$ sirve para $V$ desde ambas puntas. (A3) da el techo afín a llegada fija. Para el piso la marca preliminar en la arista de la semilla da las dos posibles partidas a la derecha de (A3) en los relojes restantes, pagando sólo la variación de forma de la reserva. En la ocurrencia disjunta se certifica con todas las marcas usadas, incluidas las de salto. El cruce de dos saltos contrarios en $V$ mejora la suma al quedarse ambos y permutar sufijos, por el pago diagonal izquierdo.

En §2 la elección de $l$ paga $O((\log L)^2/L)$ en el logaritmo de la longitud. En (A6) la separación entre las dos fechas compensa $L^P\sqrt L/\sqrt u$. La martingala de (3.7) sólo se usa al precio central, eligiendo como desplazamiento de prueba el redondeo de $cs$. El techo sobre las sublistas se paga en ambos precios a todos los destinos y épocas redondeadas en una caja polinómica en $Mt$ con $\log(Mt)=O(L)$. En (A8) el término con signo desaparece por suma de los $d_k$, salvo una unidad. El cociente entre la oscilación media permitida y $w$ es $O_\delta((\log L)^3/L)$, suficiente para la codificación. A código fijado la independencia es entre intervalos temporales distintos. La de las réplicas finales viene de bandas disjuntas a cada fecha. El margen de los conectores es $bu d$ y el error escalado de las familias fallidas es $O(L^A 2^{-m})=o(1)$. En (A9), el conector depende de la mejor banda sólo por su posición de salida, elegida antes de abrir la losa fresca. Recupero la contradicción para $\delta$ pequeña fija.


## 2. De la perturbación de intensidad a la mezcla

Comprobé los tres márgenes de §3 por separado.

1. Con $s=h^{1/40}$ y $t\asymp s(\log h)^{-250}$ se tiene $t\to\infty$ más rápido que toda potencia fija de $\log h$. El argumento de (A4) a $(\log s)/20$ da longitud $o((\log h)^{-250})$ en velocidades, incluso cuando $c$ varía en el compacto. A ambos lados se puede integrar la mitad exterior de la variación de precio. El coste de forma $\epsilon_h s^{-1/20}/2$ excede $s^{-1/10}$. Los techos de los intervalos deben imponerse en todos los destinos posibles, pues (1.10) a priori está formulado a llegada fija. La unión polinómica lo permite. La proporción de intervalos malos es $O(s^{1/10}(m^{-2/5}+t^{-2/5}))=o(\epsilon_h)$. Multiplicar por los $\lceil(\log h)^{250}\rceil$ intervalos por bloque deja $o(1)$ bloques malos en proporción.
2. Se elige por unión un registro determinista, luego una ruta en el ambiente de base. Su tiempo en la región fija es $\ge m/2$. Las adiciones en la columna que ocupa a cada época se pueden usar todas. En la regla de pares el reloj de esa columna es precisamente el de la permanencia izquierda. La densidad cuadrática de la superposición permite cobrar una probabilidad ordinaria al menos igual al cuadrado de la de éxito de la construcción por $e^{-V\alpha^2}$. Respecto de $b_h\alpha m$ los costes de localizar la región y de cambiar intensidad son de órdenes $(\log h)^{-7}$ y $(\log h)^{-38}$, respectivamente. El coste de descartar largas se quita por una resta de probabilidades, ya que el cono en $J_0$ da $e^{-c h^{3/4}\log h}$.
3. La opción barata pierde $O(Nm^{3/5})=O(h^{22/25})$. Por Jensen, para todo coste $\le B_h$ el techo de $Y$ es $O(\sqrt{L(N+B_h)}+N+B_h)=o(\alpha L)$, independientemente de $X$. En (A12) se paga $O_C(h)$ por corregir $X$ y después una masa $A h/(\alpha L)$ de la mezcla de referencia gana $\ge(c_0-o(1))Ah$. El coste añadido es $o(B_h)$ incluso con $A$ grande fijo. Esto excluye (A12) y también da $S_*/h\to\infty$ al partir de la opción barata. No se presupone una pendiente positiva de una función de grandes desviaciones.

## 3. Realización y cota superior para dos listas

La reducción de la mezcla a cuatro tipos conserva la normalización y las tres medias. Al terminar el paso $l$ el tiempo difiere de $lm$ en a lo sumo $4m$ y el desplazamiento de $lcm$ en $\le4J_0$. Dentro de cada paso el error sigue siendo $O(J_0)$. Las esperas finales tienen largo total $\le4m$. Queda una corrección de desplazamiento $cR+O(J_0)$ donde $J_0=o(R)$ y $R=o(h)$. En la estimación del premio, $N'\bar a=L g(c)+S_*-R(g(c)+S_*/L)$, con pérdida $O(R)$ uniforme. El coste de los bloques nunca sube al redondear y el conector fresco tiene probabilidad $1-o(1)$. Esto basta para el primer renglón de (A10) con $S=S_*-h$.

En el segundo, prolongar por esperas mueve las fechas en total $\le 2m$ y deja los sitios en una caja $O(L)$. No se exige que los extremos nuevos estén en el tubo original. Sólo se emplean los dos márgenes de orden $h$ en coste afín y desplazamiento. Para cada pareja de cortes y sitios, un coste $\le0.90 B_h$ implica un registro de coste $\le0.92 B_h$ por el cono a $CL$ y $N\log(1+L)=o(B_h)$. A registro fijo, todos los puntos intermedios están dados por los desplazamientos sucesivos. Por ello el coste es la suma de los costes de tipo. Suprimir los bloques de largo $>J_0$ pierde en desplazamiento y en premio corregido a lo sumo $C B_h/\log h$, ya que $J_0/m\asymp h^{1/5}$. Completar a $N$ con la *mezcla* barata pierde $o(h)$ y cuesta $o(B_h)$. Resultaría (A12). El factor de dos en el exponente para dos listas se justifica por ocurrencia disjunta de los sucesos crecientes **sin el recorte de largo como restricción**. Sus certificados se preservan al prolongar y la unión de extremos es polinómica. Los números $1.1,1.2,1.4,1.7,1.8$ dejan margen estricto para las operaciones posteriores.

## 4. La selección por déficit

Las dos clases de (A15) permanecen ordenadas con filas vacías. Los extremos finitos del intervalo son congruentes y la desigualdad estricta en $J_i$ garantiza al menos un nivel. Elegir el más próximo a $Q_j-P_i$ cuesta a lo sumo $1+\max((Q_i-Q_j)^+,(P_j-P_i)^+)$, lo que da (A16) a partir de $D_i\le z$. Este cálculo para $D'_i$ se usa en la entrada de edad cero sólo tras compararlo allí con el déficit ordinario a coste constante.

En (A17) la separación de precios consecutivos es de orden $(j+1)^{-2}$. Si la potencia de (A2) es $P_0$, la ganancia afín en el cruce es $\ge c s/(j+1)^{2P_0}$ y el coste de fallo tiene exponente $c s/(j+1)^{4P_0}$. La ventaja de desplazamiento supera una unidad incluso a $j$ grande porque $2^j/(j+1)^{2P_0}$ tiene ínfimo positivo. Al cruzar, la lectura al sitio izquierdo con precio mayor y la del derecho con precio menor obtienen las dos continuaciones por intercambio, dando el signo de gradiente empleado. La lectura más antigua requiere el techo del prefijo, incluido en la prueba. La última recta real se compara a la edad efectiva. La reducción de $V$ por $\mathcal L$ sólo compara diferencias de $U$ sin mover ambos sitios o desplazándolos juntos una columna. La banda inicial se usa por orden antes de condicionar en la historia.

Para (A18), $u-a<L$ implica $u\in[a_0,0]$. El máximo de edad cero ante los precios fijos tiene entonces el peso de una consulta que empieza a $u$, cubierta por $\mathfrak M$. La ganancia en la referencia se domina por el cono de llegada, y los indicadores del nivel de largo y de $E$ se intersectan por el mínimo de las dos probabilidades condicionales, sin presuponer independencia.

A edad suficiente el cambio $a\mapsto a+L$ es el mismo para todos los $u$ retenidos. Siguen siendo idénticos los precios, la arista y el peso definidos a partir del futuro de $u$. El coste adicional para $B_i(u-L)\in[k,k+1)$ es controlable por $\mathcal H e^{-\theta k}w(Cm+k+1)$. No se sustituye un perfil condicionado por el ordinario. Se controla la condición observable sobre los dos extremos antes de reintegrar y el perfil que queda al retirar es independiente del futuro. El cociente
$$
       \sup_{j\ge0}\frac{(j+1)^{4P_0}}{(\log n+j)^{100}}
$$
tiende a cero para $P_0=4,6$, por lo que (A19) absorbe el coste de los testigos trasladados por $\ell$. La tasa $c$ de la segunda cota de (A14) es independiente de $\theta$. Se puede elegir $\theta<c$, luego $x_0$ para contraer $\mathcal H$ y obtener $\mathcal H\le C\mathcal A$, antes de cerrar $\mathcal A$. Ambos supremos son finitos al fijar datos, horizonte y peso acotado.

## 5. El primer bloque elegible y el redibujo

En (A20) el signo negativo del desplazamiento se paga con $-p$, y la desigualdad se reduce a que $v(r)-d_0 r$ decrece hasta el precio de apoyo $R(d_0)$. Para obtener (A23) basta la oferta central en el perfil verdadero y controlar los dos errores de entrada mediante $B_y$ a la fecha de inicio. El segundo ensayo se hace en todos los $O(h)$ candidatos finales del tramo largo, antes de seleccionar $y_*$. En el tramo final $a_1$ garantiza acceso a $j$ con margen. La suma de los $E_B$ a posiciones prefijadas tiene cola $\exp(-c mB)$ en el nivel declarado por (A20) con $\theta$ fijo pequeño, aun pagando $C^m$.

La malla de §6.2 incluye ambas fechas del eje corto. Para un tiempo interior se puede esperar desde el punto anterior de malla o hasta el siguiente. Se conserva el margen por las holguras de los radios. La conexión hacia $y$ da el techo de (A24) porque el tramo verdadero realiza el núcleo, sin imponerle estar dentro del tubo de la intervención.

El fallo de la primera prueba por bloque tiene exponente $h^2/B\asymp h^{9/10}$. Por Markov, el fallo de la segunda cuesta $\le Ce^{-0.3B_h}$, absorbible porque $B_h/h^{9/10}\to\infty$. Se hace la unión sobre todas las secuencias después de usar independencia en los bloques para cada secuencia fija. El coste de la unión es $O(m\sqrt h)$ en logaritmos, frente a $c m h^{9/10}\asymp c\mathcal R h^{-1/5}$. El factor $w(C\mathcal R)$ de (A19) paga $O(\mathcal R h^{-50})$ en logaritmos. Ello conserva (A21) con cualquier factor polinómico en $\mathcal R$ de este paso. Para edades cortas el conteo por (A16) es necesario en el argumento escrito, porque usar allí $w(C\mathcal R)$ sin un fallo exponencial no cabría en (A29).

Fijados los relojes viejos, la primera travesía de (A10) sólo requiere el interior resorteado, también en los desplazamientos por arista de $V$. La segunda prueba se estableció para ese exterior preciso. Restar los fallos de la nueva muestra da (A25). Los conectores en los dos márgenes no cambian. La ganancia en el tramo y su versión que usa la conexión final hacia $j$ dan (A26) a partir de la misma referencia $h_i$. Es suficiente fijar $C_*$ después de los costes geométricos y de forma de (A24)–(A27).

En (A27) se cobra todo el segmento entre la primera y la última utilización. Las esperas de la ruta que se reconstruye en los relojes viejos no exigen ausencia de las marcas retiradas. Los usos de borde tienen radio $h+3\le2h$ para $h$ grande. Retroceder un poco el extremo inicial para incluir una llegada gratuita cuesta menos que la holgura de $C_*$. Los dos máximos de clase a $u-S_0$ usan precios de la **imagen**, que sí pueden haber cambiado a ese corte. Al seguir sus continuaciones hasta $u$ conservan clases estrictamente distintas en el sentido de la convención de (A15), aun si la clase F contiene empates. Sus certificados no tienen marca común, por posición posterior en $U$ y por mejora estricta de las dos permanencias en $V$ tras suprimir las permanencias derechas gratuitas. Las dos listas estarían prohibidas. Si un máximo aumentó más de $h$, su incremento tras recorte es al menos $\min(h,(C_7-C_6)B)\ge1$ por (A28).

Se elimina la selección sumando las $O((1+\mathcal R)^3)$ opciones deterministas para cada $i,u$ tras multiplicar por $e^{-1.2B_h}$. En la imagen ordinaria el conjunto de niveles posibles está en un solo intervalo de longitud $O(B)$ alrededor de $G-F$ sobre toda la evolución. El límite $|d|$ de aristas por nivel y tiempo sigue vigente. Cada incremento de los máximos recortados se paga durante a lo sumo $S_0$ unidades en la integral móvil. El peso cambia por $e^{C\sqrt B}$ y el resto se normaliza por $\mathfrak M$. En (A29) se tiene
$$
   \sqrt h+h/(\log h)^{102}+h^{11/20}=o(h/(\log h)^{100}).
$$
El coeficiente de $\mathcal A$ se hace pequeño con $h_0$ y el primer término tiene supremo finito después de dividir por $w(z+|d|)$.

## 6. Déficit trasladado, equilibrio y aplicaciones

En §8 el menor ganador a precios fijos sobre el perfil anterior es medible dadas las dos informaciones extremas. La copia hacia $k+1$ en la regla $U$ basta con una marca de ese sitio durante la losa cuando $k>i$. El coste condicional del fallo es $e^{-L}$. Se dispone primero del retroceso con la constante pendiente propia de $D'_i$, luego se invoca (A13) ya concluido para $D_i$. El coeficiente $Cw(CL)e^{-cL}$ puede absorberse. El paso al equilibrio se hace por abiertos en gradientes y Fatou, sustituyendo el umbral cerrado $z$ por $z+1$. Para la primera desigualdad condicional de (A14) hay que repetir el retroceso. Es correcto no aproximar el suceso arbitrario $E$ en ley débil.

Cotejé las interfaces con [085 v1 §§4–6](../../avances/085_exterior.md), [087 v1 §2](../../avances/087_pares.md), [090 v1 §2](../../avances/090_ganancia.md) y [103 v1 §2](../../avances/103_transferencia.md). El peso truncado está por debajo de su prolongación tangente. La trasposición de $V$ cambia la orientación de los precios pero conserva la regla. El cobro del cambio se hace en referencia izquierda o con etiquetas cambiadas en referencia derecha. Los pesos internos de los dos grupos en [090] tienen los residuos permitidos y el dato invertido cae en la banda. El coste del horizonte inverso corto se obtiene antes de la selección, como en (A18). Si se mantiene [103], al trasladar el corte se necesitan $d$ de magnitud no acotada, admisibles en la formulación examinada. El uso de $d=\pm1$ es suficiente para las otras aplicaciones descritas.

## 7. Vía de edad finita de §10

**Insumos y orden.** La primera línea de (A30) se lee en [082 v1 §7](../../avances/082_hueco.md), (524), por traslación y con margen en el logaritmo. El paso por (515) aparece en §8, después de ese piso. La segunda línea vale por (507) de [081 v1 §§1–5](../../avances/081_separacion.md), y se puede usar también la última inducción de [085] §3 **antes** de la frase que introduce $T_n$. Para esta segunda opción hay que conservar un control de cola de los gradientes de la recta a edad finita. En la cadena antigua se obtiene de [010 v2 §2](../../avances/010_semilla.md) y [004 v1 §§1–4](../../avances/004_gradientes.md). No debe extraerse de §5 de la prueba que se está preparando. Tampoco hay que usar (559) en la prueba de (A30). En la ruta original de la nota (A2) con potencia cuatro es la consecuencia de (184) de [032 v1 §3](../../avances/032_apoyos.md) en el alcance espacial de [081]. Esa ruta queda separada de la actual.

**Piso de $F$.** La suma de los $N$ excesos de media es el sesgo a $Nt$ menos el de $2Nt$. Por (1.10) su promedio es $\le C\sqrt{Nt\log(2Nt)}/N$. No se condicionan los relojes en la elección del índice, que sólo usa medias. Se tiene $s+t\asymp t^9$, $2but\gtrsim t L^{-D}$ y $u$ acotada. Así $\ell(s+t)^{P+3}\ll2but\ll(s+t)^{1/6}$ uniformemente en las fechas usadas. El coste del fallo de acceso en la oferta desde cero se paga por Cauchy con momentos polinómicos a esa edad. Las dos lecturas pueden tener media negativa. Basta la cota superior de su media y la cota de la parte negativa para la primera norma absoluta.

**Cota inferior angular.** Al negar (A2) con potencia seis, los dos defectos respecto de cualquier apoyo $c$ son no negativos y suman a lo sumo $\lambda^6$ en los extremos. La interpolación convexa da el techo en todo el intervalo. En (A31), para $p'=p\pm\lambda/2$, se usa
$$
        v(p')-v(p)-c(p'-p)\le\lambda^6.
$$
Se elige el signo según el exceso del desplazamiento del sufijo. La tolerancia inicial satisface $B_0^2/H=l^4$, suficiente para todas las pruebas, y $H\lambda^6=\lambda^{-6}$. Ambos términos caben en el margen de $R_0$. En duraciones menores que uno basta el techo positivo de (1.10), incluida su aclaración posterior, y la espera para el piso de $W$. Los dos tubos trasladados usan conjuntos disjuntos de puntos espacio-tiempo. Los máximos con piso dependen sólo de dichos conjuntos, y el error en norma $1024$ al volver a los máximos libres es despreciable por Hölder y el fallo superpolinómico.

Al descomponer $2s$, los sitios a que se aplica (A32) están determinados por la segunda losa independiente. Maximizar cuesta el factor $H^{1/1024}$ en primera norma. El resto de la suma diádica es $(s/H)O(\sqrt{H l})$, de orden $\lambda^{-7/2}\sqrt l$ para $s\le T$. El exponente disponible en el refinamiento es
$$
       1024(29/8-7/2)-12=116.
$$
Se paga la potencia de logaritmos con seis unidades. Restar $3(19/2)$ de $110$ permite reservar todavía $80$ para el fallo global a horizonte $T$. El coste del defecto de forma $T\lambda^6=\lambda^{-7/2}$ es menor que $B_1$. El radio $10\lambda^{-37/8}$ corresponde a $10B_1/\lambda$.

La segunda comparación de copias sólo necesita la segunda norma, de ahí el coste $CT\lambda^{20}$ al retirar la restricción. Para la cota opuesta se usa el máximo **sin** restricción. A cada tiempo sin marca de una ruta confinada una inserción en el sitio ocupado gana al menos una unidad. La covarianza pagada por (1.5) no exige que la propia ruta siga siendo óptima al insertar. La cota inferior es así de orden $T/R_1\asymp\lambda^{-39/8}$ y la superior es $O(\lambda^{-37/8}l^{2P})$. Hay una potencia estricta de diferencia. La potencia seis en (A2) sólo cambia la potencia $16$ por $24$ en los testigos, todavía absorbible por el denominador de $w$. No vi uso oculto de una tasa de equilibrio ni de la forma angular que se quiere deducir.

## 8. Precisiones editoriales

* En la segunda prueba de §6.2 diría «se prohíbe la ocurrencia simultánea de las dos listas disjuntas de la segunda línea de (A10)». Prohibir el primer suceso de (A10) haría imposible el redibujo.
* En §3.1 indicar que en los intervalos cortos se imponen los techos afines a todos los destinos de $[-Cm,Cm]$ y el cono desde todas las partidas. La primera familia responde a la dirección de (1.10).
* En (A17) y (A20) precisar que se reducen $\gamma,\delta_0$ después de fijar $d_0,p,\Delta$ y $D_0$. Son elecciones deterministas, no se requieren constantes uniformes cuando $\gamma\downarrow0$.
* Si se adopta §10, conviene identificar el capítulo previo que suministre (A30) y citar por separado la cota preliminar de gradientes empleada en esa prueba. La economía real es prescindir de la tasa de paso al equilibrio y de [030]–[032] en este orden.


## Adenda propia. Aplicación directa de la proposición 6 al único margen necesario

Propuesta distinta de la auditoría. Si se conserva la [proposición 6 de 04 §§1–3](../capitulos/04_franjas.md), SHA-256 `9e514ffbbbd0bf9bcf1a8dc4027f136122c222097e4513711fcc14032546a5ae`, se puede omitir (551) por completo antes de activar. Se puede omitir también el enunciado general (A4), toda la repetición de la comparación de franjas y la elección de exponentes en función de $P,D$. Uso la primera línea de (A30), (1.10) y (1.11). La geometría siguiente es para $U$. Su margen de forma se transfiere a $V$ por (A3) como en §1.

**Lema que puede preceder directamente a (A11).** Para $c$ en un compacto interior de velocidades, $p=R(c)$ y $\epsilon=(\log h)^{-250}$, para ambos signos y $h$ suficientemente grande,
$$
 \Gamma(c\pm\epsilon)>h^{-1/400},\qquad
                \Gamma(x)=v(p)-px-g(x).
$$
En particular el contacto es único para cada precio interior, pues $\Gamma$ es convexa y no negativa. Esta conclusión se basta para definir $v'$ y deducir su continuidad por monotonía e inversión.

**Demostración.** Supongamos que falla para una sucesión $h\to\infty$. Sea $L=(\log h)/500$, $M=e^{\sqrt L}$ y
$$
 I(b)=\{x\in[-1,1]:\Gamma(x)\le b\}.
$$
Para $b=e^{-l}$, $L/2\le l\le L$, son intervalos de longitud $\ge\epsilon$ por convexidad, en un mismo compacto interior por (4.10) y compacidad de los precios. Como la variación total de $\log|I(e^{-l})|$ es $O(\log L)$, en alguno de los $\asymp\sqrt L$ bloques de largo $4\sqrt L$ se cumple en su extremo derecho $l$, con $b=e^{-l}$,
$$
 |I(b M^4)|=(1+o(1))u,\quad
 I(b)=[d-a,d+a],\quad u=2a\ge\epsilon.
$$
Sea $\kappa=bM^3$. Para $\sigma=\pm1$, cualquier apoyo $x$ de $p+\sigma\kappa$ cumple $\Gamma(x)\le2\kappa$ por comparación con $c$. Pertenece al intervalo ampliado. Con $e_\sigma=d+\sigma a$ resulta
$$
 v(p+\sigma\kappa)-v(p)-\sigma\kappa e_\sigma
      =-\Gamma(x)+\sigma\kappa(x-e_\sigma)\le o(\kappa u).
$$

Usemos (4.1) con estos datos. Para
$$
 t_- = b^{-2} M^{-4},\qquad t_+= b^{-2}M^{-2}
$$
se tiene $\log t_\pm\asymp L$. En la banda de (4.1) el déficit medio a duración $s\in[1,t_+]$ es $\le C\sqrt{s L}$ por (1.11), pues $bs\le\sqrt s$ y el redondeo cuesta una constante. A tiempos acotados basta el techo determinista del déficit con piso. Sólo en $t_+$ usamos §10.1 para obtener
$$
               F(t_+)\ge c_0\sqrt{u t_+}/L^P .
$$
En efecto §10.1 sólo pide $\log t_+\asymp L$ y $u$ al menos una potencia inversa de $L$. Tomamos $(t,n)$ con $1\le t\le t_+$ maximizando $\mathbb E D(t,n)/t^{1/4}$ en la banda hasta factor dos. La cota superior hasta $t_-$ es $C\sqrt L\,t_-^{1/4}=o(\sqrt u\,t_+^{1/4}/L^P)$, de modo que $t\ge t_-$. Como el cociente elegido tiende a infinito, las edades inferiores a uno y la constante de (4.1) se absorben y se obtiene (4.2) con $\gamma=1/4$. Además $Q=F(t)\ge c_1\sqrt{ut}/L^P$. En particular con $N=\lceil M\rceil$ y $A=C_2\sqrt{tL}$ valen
$$
 bt+\frac{A}{\sqrt N}=o(Q),\qquad
                    A+bt=o(\kappa u t).
$$
Basta usar $b\sqrt t\le1/M$, $\kappa\sqrt t\ge M$ y $u\ge(500L)^{-250}$.

Para cualquier $s\in[t/10,t]$, (1.11) da una lista hasta el entero más próximo a $e_\sigma Ns$ con $Z\ge-bNs-C\sqrt{NtL}=-o(NQ)$ salvo fallo $o(1)$. En las $N$ losas pedimos los techos de prefijo y sufijo de [04 §4](../capitulos/04_franjas.md) a los tres precios $p,p\pm\kappa$ con error $A$, aumentando $C_2$. Sirve la misma unión por destinos y cortes de malla pues $\log(Nt)=O(L)$.
 Sumando (4.7) con el término de apoyo acotado por $o(\kappa u t)$ y pagando una unidad en el redondeo del desplazamiento total obtenemos
$$
 \sum D_k\le 1+o(Nut)
      + C\kappa^{-1}(NA+bNt+\sqrt{NtL})=o(Nat).
$$
Se cumple (4.3), sin estimación lateral de martingala.

Finalmente para $K\ge2$ fijo y $s=t/K$ tomamos las reservas de la proposición 6. Sus desplazamientos difieren de $ds$ en a lo sumo $as/2+2$. Por (1.11) y redondeo, con fallo $O(t^{-4})$ hay acceso con $Z\ge-bs-A$. En el mismo evento, quitando otro fallo $O(t^{-4})$, valen los techos de todos los prefijos y sufijos a los tres precios. Si la lista óptima se aparta en $D$ de la recta de velocidad $d$ desde su partida, se usa $p\pm\kappa$ en el prefijo con signo del desvío y $p$ en el resto. Resulta
$$
       -bs-A\le Z\le 2A-\kappa D+\kappa(a+o(u))s .
$$
Por ello $D\le2as$ para $h$ suficientemente grande según $K$. El radio tiene coeficiente independiente de $K$. El fallo cuesta $o(1)$ en esperanza del defecto por la cota cruda $Ct$ con piso. Esto verifica la última hipótesis de la proposición 6 y da la contradicción.

El uso de intervalos de nivel evita deducir un teorema previo sobre la inversa de la pendiente. Se mantiene un argumento de forma para descartar una pérdida tangente demasiado pequeña en la única escala de (A11). La adenda no presupone curvatura ni una estimación del contacto seleccionado.
