# Revisión independiente de [387] · Búsqueda adaptativa de los cortes

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión precisada.** Revisé [387, §§1–4](387_busqueda_adaptativa_en_una_lamina_de_ancho_creciente.md), SHA-256 66e0af13ec2a290df9b00c18ddc576892e14d02985558f212d5aad27f9a0aab7. Se obtiene (2) bajo (1), para el crudo y con piso en el mismo acoplamiento. No hallé una brecha pendiente. Comprobé las precisiones de §§3–4 sobre la independencia del desplazamiento y el nuevo exponente polinómico de [386]. Al revertir sólo ambas en memoria se recupera la versión inicial 330dec5b22e82179.

## 1. Localización y módulos

Fijados $b,J,\eta,c_0$, se puede tomar $\xi$ determinista en el intervalo indicado. Cubriendo $[-Y,Y]$ con $\lceil 2Y/D\rceil$ piezas iguales y ampliándolas a longitud $D$ quedan centros en $[-Y,Y]$ y a lo sumo $5Y/D$ cajas, también para $D>2Y$. Para un par de la banda se elige una pieza que contenga $x$. Las distancias al centro de las dos abscisas son a lo sumo $D/2$ y $3D/2$. Al aproximar por la malla no se excede $3D$. Los pares de malla considerados pueden tener separación de hasta $6D$, lo cual sigue dando costo de forma $O(D^2)$ en $z=x$.

En [383] basta fijar $m=2$ y $L=4Y+2R_0\le C n^{b+\xi}$. Las mitades y el intervalo completo pertenecen al dominio. Por (1) de [387], $K^{1/3}$ domina toda potencia fija de $n$. Podemos exigir
$$
           0<\epsilon<1/4,\qquad
           \epsilon(b+\xi+A_0/2)<\xi/2 .
$$
Así los errores respecto de la forma en los tres tiempos tienen supremo menor que $n^\xi/2$ salvo fallo rápido, por Markov a orden alto. El costo del módulo en los extremos exteriores en norma de cada orden fijo $p$ es a lo sumo
$$
 C_p\left[L^\epsilon(K^{-(1-\epsilon)/3}
                       +n^{-A_0(1-\epsilon)/2})+Y n^{-A_0}\right].
$$
Deja un margen de potencia frente a $n^{-J}/20$. El control de falta de acceso de [383] es para todas las parejas de la caja a esas duraciones. Los momentos se aplican con piso, la composición se efectúa con el crudo y las consultas interiores coinciden con éste en el acierto.

Para un centro $u_j$ se puede restar el entero $\lfloor\theta+\omega K^{2/3}u_j\rfloor$ a todas las filas, dejando la misma fase trasladada en los tres tiempos. Si $r=|z-u_j|>R_0$, las separaciones de ambas mitades en [361] son al menos $\omega(r-3D)-2K^{-2/3}\ge c_1 r$ para $n$ grande. Los tiempos regularizados son $1/2+1/K$ y los pesos se dominan por $C(1+r)^{1/4}$. Para el paisaje, en duración $1/2$ el descuento es el doble del cuadrado y el momento ponderado se obtiene de [289, (2)] por [290, §3], sumando sobre pares de cajas a orden mayor que ocho.

Con $Z_j\le n^\xi$, para $R_0<r\le K^{1/3}$ el cociente del error por el descuento es $O(n^\xi r^{-7/4})=O(n^{-3\xi/4})$. Más lejos es $O(n^\xi K^{-7/12})$. El descuento mínimo exterior domina $D^2+n^\xi$ porque $R_0^2=D^2n^{2\xi}$. Así se excluyen todos los cortes exteriores simultáneamente. En particular no se emplean los valores con piso para descartar competidores inaccesibles.

Con $\lceil 2R_0^3\rceil$ celdas iniciales se cumple la condición de $q_0$. Eventualmente $q_0>n^{-A_0}$ y $n^{-A_0}/2<q_s\le n^{-A_0}$. Para $q_s\le q\le q_0$ la derivada de la forma en cada mitad da $C R_0 q\le C\sqrt q$. En norma de orden $p$, la fluctuación dividida por $\sqrt q$ cuesta a lo sumo
$$
 C_p L^\epsilon \left(K^{-(1-\epsilon)/3}q^{-1/2}+q^{-\epsilon/2}\right)
     =o(n^{\xi/2}).
$$
La unión en $O(\log n)$ escalas da (3) a todo orden de fallo. Estas estimaciones preceden a la decisión de visitar una celda.

## 2. La bisección y el presupuesto

Sea $V$ el máximo global de una pareja en su caja. En el acierto se alcanza en $I_j$, por continuidad en la referencia y por finitud de los valores en la partición discreta. Las celdas se pueden tomar cerradas, compartiendo los extremos, incluso para un máximo en la frontera. Si una celda presente de ancho $q$ contiene un maximizador, la suma redondeada en su centro es al menos $V-n^\xi\sqrt q-2\gamma$. El máximo actual no supera $V$, por redondeo inferior. La celda se conserva y alguno de sus hijos contiene el mismo punto. Inducción da el error declarado a toda escala. En la última vale $n^\xi\sqrt{q_s}+2\gamma\le n^{-J}/20$.

Recíprocamente, en cada celda conservada existe una pareja con valor verdadero en el centro al menos $V-5n^\xi\sqrt q-2\gamma\ge V-6n^\xi\sqrt q$. Esto vale para cualquier desplazamiento de redondeo. En el paisaje trasladado por $u_j$ se trata de [385, (1)] en la misma duración total uno, con $R=R_0\ge3D$, $h=q\le1$ y $a=6n^\xi$. La malla completa de ese nivel es determinista y se puede extender a la recta. El conteo de [385] incluye a la vez todos los extremos de la caja, aunque la pareja que testifica pueda variar de celda en celda.

En la ejecución sin tope, sobre el acierto geométrico, el total de consultas de centros etiquetados es a lo sumo el número inicial más dos veces la suma de esos conteos de la referencia en los niveles anteriores al último. La norma de orden entero $p$ de este mayorante incondicional se acota por
$$
 C_p (Y/D) R_0^3\{1+n^{2\xi}(\log n)^2\}
 \le C'_p Y D^2 n^{5\xi}(\log n)^2 .
$$
Un logaritmo corresponde a los niveles y otro al factor en [385, (2)]. Se usó sólo la triangular. La probabilidad de exceder $k_0$ en el acierto es a lo sumo $C_p n^{-5p\xi}(\log n)^{2p}$. Basta elegir $p$ después del orden de fallo deseado. No se necesita una estimación del mismo conteo en OSBD ni una ley condicionada en las decisiones anteriores.

## 3. Presupuesto para [386]

La suma de celdas de todos los niveles de una caja es $O(R_0 n^{A_0})$ por la serie geométrica hasta $q_s$. Una malla exterior regular tiene $O(Yn^{A_0})$ puntos. Aun admitiendo una etiqueta por pareja de extremos y por mitad, hay $O((Y/D)R_0n^{A_0}(Y n^{A_0})^2)$ consultas posibles. Así $b_1$ se puede fijar en función de los parámetros iniciales. La cantidad de conjuntos de centros de tamaño a lo sumo $k_0$ queda acotada por $(1+n^{b_1})^{k_0}$ mediante listas rellenadas con un símbolo vacío. Esto permite fijar $C_4$ antes de $h_*$ y de invocar [386].

Para un conjunto determinista $\mathcal S$, se toman todas las consultas de sus celdas dentro de las respectivas cajas. El orden de las decisiones no forma parte del dato que se necesita fijar en este paso. La primera mitad tiene a lo sumo $k_0$ destinos distintos y la segunda, a lo sumo $k_0$ orígenes distintos. La opción de contar destinos en [386] es esencial en la primera. Se admiten las repeticiones, que también podrían retirarse y restituirse. Un vector vacío se compara sin costo.

En las unidades de duración propia las coordenadas se multiplican por $2^{2/3}$ y la duración reducida es $K/2$. Las fases respectivas son $\theta$ y $\{\theta+K/2\}$. La altura al regresar lleva factor $2^{-1/3}$, así que el error $\beta$ basta. Al componer se usa la misma fila $\lfloor\theta+K/2+\omega K^{2/3}z\rfloor$ en las dos caras y los precios se cancelan allí. En cada consulta la separación en las nuevas coordenadas más uno es $\le1+2^{2/3}(R_0+3D)\le C R_0$.

Se usa el exponente polinómico ampliado de §4 de la versión actual. Basta tomarlo mayor que $b_1$, $b+\xi$ y $3b+10\xi+1$, aumentando el umbral. Cubre los radios, las cantidades de respuestas y $h_*$, con $J_1$ fijo. En [386, (1)] se paga como máximo
$$
 \begin{aligned}
 k_0^3+k_0^2(h_*+C R_0^3)
  &\le C\{n^{30\xi}Y^3D^6\log n+n^{23\xi}Y^2D^7\}\\
  &\le C' n^{30\xi}Y^3D^6\log n
 \end{aligned}
$$
antes de los cuatro logaritmos. La segunda cota usa $D/Y\le3$. Se tiene $n^{30\xi}(\log n)^5=o(n^\eta)$ y $\log\log(K/2)\ge\frac12\log\log K$ para $K$ grande. Queda margen para cualquier constante fija de [386], sin exigir relación adicional entre $M$ y $K$.

El producto de ambos acoplamientos tiene las dos marginales correctas por independencia de los incrementos de relojes y de las dos láminas de referencia en intervalos temporales de interiores disjuntos. En particular el fallo se acota por $2e^{-h_*}$. En este producto el conjunto $\mathcal S$ se fijó antes de observar las respuestas.

## 4. Transcripciones y leyes condicionales

Fijado el desplazamiento $t$, la respuesta $v$ determina el índice entero $\lfloor(v-t)/\gamma\rfloor$. Para una clase cualquiera $E$ de transcripciones y un conjunto fijo $\mathcal S$, consideremos el predicado sobre el vector de respuestas de $\mathcal S$ que simula el algoritmo y exige transcripción en $E$ y conjunto final exactamente $\mathcal S$. Una solicitud de lectura fuera del conjunto vuelve falso el predicado. Una tanda que excedería el tope causa antes la interrupción, sin lectura de sus coordenadas. El predicado es medible y en el vector marginal coincide con el evento completo. Si el vector de referencia está a distancia mayor que $\beta$ de las fronteras en todas sus coordenadas, las perturbaciones de norma a lo sumo $\beta$ preservan los índices. Así preservan también los empates, las comparaciones débiles y toda la secuencia de decisiones.

Se sigue la cota inferior (4) primero con seguridad sólo en $\mathcal S$. Exigir seguridad global en su miembro derecho reduce la probabilidad y da la fórmula impresa. Este orden evita condicionar el acoplamiento de [386] en la búsqueda o extenderlo de modo consistente a otros conjuntos. Las masas de transcripciones con conjuntos finales distintos son disjuntas. Incluyendo el indicador de interrupción las dos leyes tienen masa uno, y el mismo razonamiento para $E^c$ controla la otra diferencia. En la convención de variación total por supremo en eventos, a desplazamiento fijo se obtiene
$$
 d_{\rm TV}(\nu_{A,t},\nu_{R,t})
 \le \Pr_{R,t}(\text{inseguridad global})
         +2\exp\{C_4 k_0\log n-h_*\}.
$$
El segundo sumando es $\le2n^{-(2J+10)k_0}$. Para el primero se integra en el desplazamiento después de la estimación uniforme en eventos. Cada respuesta posible se aleja de las fronteras salvo un conjunto de desplazamientos de medida relativa $\le2\beta/\gamma$. Así el promedio del primer sumando es $\le2 n^{b_1+2A_0-J_1}$. No se ha multiplicado la precisión por el número de conjuntos, ni se ha supuesto regularidad de densidades.

Las probabilidades de cada transcripción son medibles en $t$ por la construcción finita. Se puede usar en la diagonal el mínimo de las dos masas por transcripción, y fuera de ella el producto de los residuos dividido por la masa residual cuando sea positiva. Se obtiene una elección medible y el fallo promedio de coincidencia queda dentro del presupuesto. Se levantan los resultados por las leyes condicionales del campo respectivo dado el desplazamiento y su transcripción. Sirven las configuraciones localmente finitas en cada fila del producto numerable de relojes y el paisaje en el espacio continuo de convergencia en compactos. La precisión nueva sobre independencia es correcta. Se restituye en cada marginal la ley producto con el desplazamiento. La dependencia de la pareja acoplada respecto de éste no interviene en las cotas.

El fallo de tope de OSBD queda incluido en el de la referencia o en una discrepancia de transcripciones. Los dos fallos geométricos se pagan por las marginales. Fuera de esa unión, las sumas máximas finales coinciden y la aproximación de un punto de la banda cuesta a lo sumo $4 n^{-J}/20$ entre los dos campos, por los dos errores de búsqueda y los dos de malla. El supremo se puede medir por separado sobre cada intersección de la banda con un par de celdas deterministas, usando listas densas en la intersección efectiva y continuidad de la referencia. Esto incluye puntos aislados y celdas semiabiertas. El fallo simultáneo de acceso queda ya incluido. El acoplamiento sirve para el crudo y el piso, y el levantamiento permite tomar productos en intervalos independientes.

## 5. Insumos y alcance

Los identificadores abreviados son prefijos SHA-256. Tomé los resultados anteriores con sus revisiones separadas y comprobé la implicación hacia [387].

* [385, (1)–(2)](385_cortes_casi_optimos_simultaneos_por_dos_horizontes.md) 3eba4c4c3c0e254f, [dictamen](revision_385.md) 953f3c5e03d9f5b1. [386, §§1–2 y 7](386_consultas_repetidas_con_precision_y_probabilidad_separadas.md) a7c3b5e01ffe59ae, [dictamen](revision_386.md) f0ce38d50922c655. El conteo pertenece al paisaje. El acoplamiento exponencial pertenece a cada lista determinista en una mitad.
* [383, (1)–(2)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) e0e5a99d5e110c98, [dictamen](revision_383.md) 47ddba094d8cb2b6. [381, (1) y §5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a, [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77, [289, (2)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) 9b4c417df89128ae y [290, §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) 4fbb368284592d60.

Se trata de una banda completa a duración fija, con dirección $0<c\le c_0<1$, fase y marco deterministas. La uniformidad en la banda permite observar extremos elegidos dentro de ella. La construcción no exige un acoplamiento común al continuo de direcciones, fases u horizontes.
