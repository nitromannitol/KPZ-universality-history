# Revisión del defecto medio del libre de Poisson

**13 de diciembre de 2026. Dictamen favorable a [67, (1)–(7)](67_defecto_medio.md).** Verifiqué la construcción estacionaria, el control de todos los puntos de salida, la adaptación de la inducción al libre y las dos restas de medias. La estimación en los mismos relojes de (7) conserva la escala $s_d$. La ganancia $\ell^{-\gamma}$ se obtiene en las medias. En §3 indico una precisión necesaria sobre qué leyes cambian en [41]–[42]. En §5 doy además una segunda prueba de (4) que prescinde de trasladar [57] al libre.

Tomo como entradas los lemas de comparación de la línea del eje con las precisiones del [manuscrito integrado](manuscrito_eje.md). Verifico sus hipótesis que dependen de las visitas y el uso de las conclusiones. La forma del libre se comprueba directamente a continuación. La prueba prescinde de una ley límite de fluctuaciones para el libre de Poisson, de la expansión de [25, (2)] y de la tasa de [65].

## 1. La salida estacionaria y la independencia que se necesita

Sea $N_b$ un reloj de tasa $b>1$ en la recta. La normalización correcta es $f(t)=N_b((0,t])$ si $t\ge0$ y $f(t)=-N_b((t,0])$ si $t<0$. Para una fila $P$ independiente de tasa uno,
$$
       W(t)=\sup_{s\le t}\{P((s,t])-N_b((s,t])\}.
$$
El supremo es finito por la ley fuerte y es un máximo porque los valores son enteros. La opción $s=t$ da cero. La expresión usa sólo incrementos hasta $t$. Esto importa ya que el nivel absoluto $f(t)$ para $t<0$ sí utiliza marcas posteriores a $t$. El anclaje de la función en cero no afecta a $W$.

Los incrementos son estacionarios, así que $W$ es estacionario. En una marca de $P$ suben $W$ y $\widetilde f=f+W$. En una marca de $N_b$, si $W$ era positivo baja y $\widetilde f$ no cambia. Si $W$ era cero lo sigue siendo y $\widetilde f$ sube. Casi seguramente no hay empates de épocas entre las dos fuentes.

Condicionalmente a las épocas de la superposición en un intervalo determinista $(u,t]$, el estado inicial $W(u)$ conserva su ley $\pi$ y es independiente de las etiquetas. La matriz de transición $K$ sube con probabilidad $1/(1+b)$ y baja con $b/(1+b)$, con un lazo en cero para la bajada frustrada. La estacionariedad en tiempo continuo implica $\pi K=\pi$ por el desarrollo a primer orden en la longitud del intervalo. El balance del flujo que cruza cada frontera $\{0,\ldots,j\}$ da $\pi_{j+1}=\pi_j/b$. Se obtiene $\pi_j=(1-b^{-1})b^{-j}$ y balance detallado para $K$.

Con las épocas todavía fijas, al invertir la cadena se parte de $\pi$ en $t$ y se usa $K$. Una marca de salida es una **bajada o lazo en cero de la cadena invertida**. Su probabilidad dados el estado y todos los pasos invertidos ya vistos es siempre $b/(1+b)$. Por inducción las etiquetas de salida son Bernoulli independientes y también independientes de $W(t)$. El estado final original mantiene ley $\pi$ dadas las épocas, de modo que al quitar el condicionamiento el adelgazamiento de la superposición da un Poisson de tasa $b$ independiente de $W(t)$. Agotar el pasado por intervalos deterministas prueba la afirmación de [67, §2] sobre toda la historia de incrementos de salida.

Escribamos $\mathcal H_i(t)$ para la historia de incrementos de la salida de la fila $i$ hasta $t$. Si $(W_1(t),\ldots,W_{i-1}(t))$ tiene ley producto y es independiente de $\mathcal H_{i-1}(t)$, también lo es del par formado por esa historia y la fila nueva. Tanto $W_i(t)$ como $\mathcal H_i(t)$ son funciones de este par. Son independientes entre sí por la prueba de una fila. Se conserva así la propiedad para el vector de $i$ estados y la nueva historia. Esta inducción no requiere que los procesos de estados de distintas filas sean independientes a todos los tiempos.

Con $A_\lambda(b)=b\lambda+1/(b-1)$ se obtiene exactamente
$$
   \mathbb E f_m(m\lambda)=m A_\lambda(b),\qquad
   \left\|m^{-1}f_m(m\lambda)-A_\lambda(b)\right\|_2
         \le \sqrt{b\lambda/m}
                +\frac{\sqrt b}{(b-1)\sqrt m}.
$$
El segundo término viene de la varianza $b/(b-1)^2$ de cada estado. Es una desigualdad triangular. La posible dependencia entre $f(m\lambda)$ y la suma de estados se conserva.

## 2. Maximización y salida del borde

Con intervalos $(s,t]$, el máximo libre coincide con el máximo sobre particiones no decrecientes de la suma de las cuentas por fila. Para una cadena se eligen cortes en los huecos temporales entre sus marcas de filas sucesivas visitadas. Las cuentas de la partición incluyen todas las marcas elegidas. Se pueden repetir cortes para filas omitidas. A la inversa, concatenar las marcas contadas produce una cadena. Se obtiene por composición
$$
        f_m(t)=\sup_{s\le t}\{f(s)+L_m((s,t])\}.
$$
Para $m$ fijo, casi seguramente $\sup_{0\le r\le R}|P_i((t-r,t])-r|=o(R)$ en cada fila. Basta separar un intervalo acotado y aplicar la ley fuerte después. Cada tramo de partición cuesta a lo sumo dos de esos errores. Con $R=t-s\to\infty$ la suma de la derecha tiene deriva $1-b<0$ en $R$. Hay máximo y para medirlo bastan los racionales y $t$, por constancia a derecha entre marcas. Para detectar una salida en una de las semirrectas cerradas se agrega también su extremo.

Sea $b=1+\lambda^{-1/2}$. Entonces $A_\lambda(b)=a(\lambda)$ y para $0<h<b-1$,
$$
   A_\lambda(b\pm h)-A_\lambda(b)
       =\frac{h^2}{(b-1)^2(b-1\pm h)}.
$$
Para las tres entradas tomé una fuente de tasa $b-h$ y dos fuentes adicionales independientes de tasa $h$, sumándolas sucesivamente, con los mismos relojes de las filas. Si **algún** maximizador del caso central satisface $s\ge\eta m$, evaluarlo en el caso de tasa $b+h$ fuerza un incremento del máximo al menos igual al último conteo añadido en $(0,\eta m]$. Si $s\le-\eta m$, la entrada de tasa $b-h$ mejora el valor al menos en el primer conteo adicional en $(-\eta m,0]$. El signo en este segundo caso viene de la normalización negativa de $f(s)$.

Dividiendo por $m$, ambos conteos de prueba tienden a $h\eta$, mientras que las dos diferencias de máximos tienden a $A_\lambda(b\pm h)-A_\lambda(b)$. Se puede elegir $h$ para hacerlas menores que $h\eta/2$. Las convergencias en $L^2$ de §1 sirven bajo este acoplamiento por el triángulo. Así se excluyen en probabilidad ambas semirrectas para el conjunto completo de maximizadores. La elección de $s$ con los relojes no altera ninguna ley de prueba.

Para $0<\eta<\lambda$, en el acierto el exceso sobre $L_m((0,m\lambda])$ está entre cero y $f(\eta m)+L_m((-\eta m,0])$. Para $s<0$ se corta la cadena en el tiempo cero, usando que el libre permite filas vacías en ambos trozos. Para $s\ge0$ basta inclusión. Para todo $v>0$ la opción $s=0$ y la identidad de esperanza de §1 con tasa $1+v^{-1/2}$ ya dan $\mathbb E L_m((0,mv])\le m a(v)$. Por traslación se aplica en el último libre con $v=\eta$ sin invocar [67, (2)]. En el fallo basta la norma de §1 por Cauchy–Schwarz, pues el exceso es no negativo y está acotado por $f_m(m\lambda)$. El límite superior de su media por fila es $\le b\eta+a(\eta)$, que tiende a cero. Junto con la convergencia de §1 resulta (2) para cada $\lambda>0$ fijo. Las puntas fijas no son marcas casi seguramente.

## 3. Hipótesis que cambian en la inducción

Denoto por $A_d^L,B_d^L$ los coeficientes del libre y por $Q_d^L$ el núcleo centrado y escalado con ellos. La inducción se aplica de nuevo para obtener los coeficientes propios del libre. Verifiqué los pasos siguientes.

1. **Composición en [44, §§2–3](44_base_de_la_induccion.md).** Se vuelve a los intervalos cerrados. Para $t_0=u\le t_1\le\cdots\le t_d=v$ el peso es
   $$
         \sum_{j=1}^d \big[N_j(t_j)-N_j(t_{j-1}-)\big]
   $$
   con conteos acumulados bilaterales. Un tramo de longitud cero puede contribuir uno. Aun si se repiten tiempos en muchos cortes, la marca correspondiente pertenece a lo sumo a una fila. Por ausencia de simultaneidades la concatenación no duplica marcas y el razonamiento de §2 da la identidad exacta de maximización. La factibilidad es todo el compacto de cortes para $u\le v$. Cada peso es semicontinuo superior por las condiciones cerradas de pertenencia y el máximo lo es en las puntas. En un compacto de tiempos basta enumerar las cadenas de la lista finita de marcas, lo que da medibilidad y norma integrable por la cuenta total. Se cumplen las condiciones de [29, §1](29_varias_sustituciones.md). El piso negativo es inactivo para duración no negativa. Se mantienen las exclusiones de duraciones negativas de los ensayos que se extienden en diámetro.

2. **Base y colas.** [44, (4)] ya acopla el libre con la referencia. No hay que pagar (4a). En §§4.1–6 de esa nota, (6a) es para el libre y su aplicación por piezas en (8) sirve para toda duración. (6b) y (9) se heredan por dominación de las visitas en la misma muestra. Al partir una óptima en un prefijo y el resto, se aplica la tangente común y se obtiene la misma pérdida cuadrática, incluso si una de las dos sumas de cuentas es cero. Así valen los cuatro ensayos iniciales. En [45, §§2–5](45_momentos_por_franjas.md), el conteo total y la positividad del centro cubren el extremo grande de la cola. La prueba por mitades usa la composición y la independencia en cada caja determinista de las dos subfranjas. El corte recto y la familia de cortes de enlace para la minoración conservan el orden temporal. Se aplica la misma amplificación y desaparecen los fallos por inviabilidad.

3. **Geometría.** En [46, §2](46_tubos_y_cortes.md), tomar mínimo y máximo coordenados sólo permuta las dos evaluaciones de cada una de las funciones de punta en la fórmula cerrada anterior. La suma de pesos se conserva. Los dos cortes resultantes siempre son viables. Por compacidad se tienen extremas y las restricciones a subfranjas conservan la optimalidad por sustitución. En §§3–5 se pueden ensayar las dos mitades y encerrar todos los cortes de todos los óptimos aun en tramos vacíos. Los tubos deterministas para la copia de relojes cubren los tramos horizontales enteros. Para la igualdad de máximos se exige contención en el ambiente inicial y en la copia, tal como en [46, §5]. En [47, §§2–3](47_perfiles_y_compactos.md) cambiar la salida o la entrada conserva el corte común en el acierto de localización. La aproximación de las salidas se pide para un perfil a la vez.

4. **Reunión y separación.** [48, §§2–5](48_ventanas_en_productos.md) usa la aditividad de los centros comunes para recuperar los óptimos al tope exterior. Los perfiles de las alternativas cerradas siguen siendo semicontinuos superiores por compacidad. Los ensayos de una o dos copias usan independencia de las piezas antes de condicionar en los exteriores. En [49, §§2–4](49_propagacion_fuerte.md) y [51, §§2–5](51_ventanas_grandes.md) los rectángulos de los acoplamientos se fijan antes de revelar los relojes. Se conserva la ley de cada pieza a variar. La inversión simultánea del tiempo y del orden de filas deja la ley del libre con puntas cerradas invariante. [50, §§2–4](50_cierre_centros.md) recupera las medias crudas por maximización sobre un corte entre grupos de filas. En ese corte no se exige marca de ninguna de las dos piezas. La comparación entre cartas de [43, §§1–2](43_consistencia_de_centros.md) sigue valiendo porque un par de puntas físicas determina el mismo libre antes de sustraer los centros. El argumento de inclinación usa la estacionariedad de la referencia límite y las pruebas a alturas menores.

5. **Inserción y calibración.** En [67, §3] la frase que atribuye las sustituciones de [41]–[42] a la referencia requiere una precisión. Las caras brownianas y el suavizado de [28] se conservan. La ley insertada en [41, §1](41_insercion_sin_recorte.md) y el par de la comparación de [42, §5](42_una_cara_larga.md) sí emplean la ley real. En [52, §§2–3](52_productos_separados.md) el separador de la expansión es browniano. Un flanco largo real se acopla con su referencia usando [47, (2)] para la entrada fijada y en forma independiente de los demás factores. Al aplicar [42] a la pareja ya trasladada se conocen (B), (U), (S) a la altura menor. En [53, §§2–3](53_calibracion_interior.md) las leyes de celda **del libre de Poisson** se construyen de nuevo con $Q_u^L$, $u<m$. Tienen invariancia diagonal, integrabilidad y (B) para satisfacer [34, (1)] y la proximidad de las listas finitas a la hoja por el triángulo. Se recalibran los dos coeficientes por [36, §6](36_inclinacion_de_la_hoja.md). Para [41] se usan las cuatro pruebas y las estimaciones de una sola ley a la altura menor, estables bajo el ajuste por [39, (8)](39_pruebas_de_distancia.md). Los dos flancos permanecen brownianos e independientes de esa pieza. Por tanto las hipótesis que sí afectan a la ley real están disponibles antes del paso actual.

6. **Cierre.** El ajuste de [54, §2](54_cierre_en_compactos.md) difiere del centro provisional en $O_n(e_m)$ en las unidades de $m$. En la norma de [44, (7)] el costo adicional es $O_n(e_m m^{-1/3})=o(\ell^{-1/200})$ por $m>m_b$, como en la edición integrada. Esto justifica reunir la franja completa antes de conocer la comparación de sus centros. Las comparaciones de subproductos, el orden de elección de constantes y los pasos de [55, §§2–3](55_comparacion_en_ley.md) se mantienen. La prueba de dos medias de su §4 simplifica el paso del piso negativo al cero, idénticos aquí sobre duraciones admisibles.

Con estas verificaciones no veo una hipótesis adicional de regularidad de la ley discreta ni una apelación a una comparación previa de los defectos. En especial, el ensayo (S) conserva las leyes del núcleo construido con relojes de Poisson y de sus copias independientes, sin condicionar al acierto del acoplamiento.

## 4. Transferencia del centro al libre

Con los parámetros de [57, §1](57_centro_de_forma.md) tomo $\ell$ común, exponente $\nu+3$ en la inducción y $q=\lfloor\ell^{\nu+2}\rfloor$. Para $0.9\ell\le\lambda\le1.1\ell$, de [55, (2)] desde $m_0$ se deduce para el libre $B_q^L\ge1+c/\sqrt\ell$ y $A_q^L-\lambda B_q^L\ge c\sqrt\ell$ como en [57, (3)]. Esto usa sólo los centros brownianos de la base. En [57, §2] las duraciones enteras con $V/q\in[3\ell/4,5\ell/4]$ se tratan con [43, (4)] y los momentos en su propia carta. Las demás hasta $\ell^{\nu+6}$ se tratan con [44, (8)], ya verificada para el libre. En las mayores, al redondear los cortes hay a lo sumo $(V+1)^q$ secuencias y para cada una una cuenta superior de ley Poisson de media $V+q$. El término $q\log(V+1)$ se absorbe en una fracción de $cV/\ell$ uniformemente desde ese umbral. Así resulta [57, (4)].

En [57, §3], cada bloque de $q$ filas continúa siendo independiente de los demás. El conteo de los $l$ orígenes ordenados y los $l$ índices marcados emplea sólo esa independencia, sin fijar de antemano los cortes óptimos. La ampliación por redondeo hacia afuera no pierde ninguna marca y cuesta a lo sumo $2B_q^L$ en la recta por bloque. La cota integrada de (6) es uniforme en el número $n$ de bloques, de modo que se puede primero dejar $n\to\infty$ con $\ell,\lambda$ fijos y usar [67, (2)]. Se obtiene
$$
    a(\lambda)\le A_q^L(\lambda)+C\ell^{1/10}s_q/q .
$$
Para el otro sentido, por la opción $s=0$ de §2 y [55, §1, parte 3] adaptada,
$$
    q a(\lambda)\ge \mathbb E L_q(0,q\lambda)
                  \ge q A_q^L(\lambda)-C s_q .
$$
Ambas cotas valen uniformemente en $[0.9\ell,1.1\ell]$.

Para $0.95\ell\le\lambda\le1.05\ell$ se toman $\lambda\pm w_q/q$ dentro de ese intervalo mayor. [43, (4)] con $z=\pm1$ y las últimas cotas dan diferencias respecto de la recta por $a(\lambda)$ con pendiente $B_q^L$ de módulo $\le C\ell^{1/10}s_q/q$. La pendiente de apoyo de $a$ es $b(\lambda)$, y los dos signos acotan $w_q|b-B_q^L|/s_q$ por $C\ell^{1/10}$ como en [60, §1](60_centro_fisico_y_topologia.md). Al transferir a $m_0\le d\le\ell^\nu$, el costo normalizado es
$$
      C e_d+C\ell^{1/10}\big[(d/q)^{2/3}+(d/q)^{1/3}\big]
          \le C'e_d
$$
por [55, (2)] y $d/q\le2\ell^{-2}$. En alturas inferiores se eligieron exactamente $a,b$. Esto prueba [67, (4)] en el dominio de [60, (1)]. El traslado a pendientes comparables arbitrarias de [67, (1)] se hace en §6.

## 5. Comprobación alternativa de (4) desde el borde estacionario

Hay una forma de comprobar este paso sin exportar [57] al libre. Para $m\ge2$ y $\lambda\ge1$ se obtiene del argumento de salida la cota uniforme
$$
       0\le a(\lambda)-m^{-1}\mathbb E L_m(0,m\lambda)
                       \le C\lambda m^{-1/10}.                  \tag{R}
$$
En efecto, sea $\delta=m^{-1/5}$ y usemos en §2 $\eta=\lambda\delta$, $h=\delta/(8\sqrt\lambda)$. Las diferencias deterministas para $b\pm h$ son
$$
    \frac{\sqrt\lambda\,\delta^2}{64(1\pm\delta/8)}
         \le h\eta/2,\qquad h\eta=\sqrt\lambda\,\delta^2/8 .
$$
Por §1 las tres varianzas de los valores estacionarios divididos por $m$ son $\le C\lambda/m$, y lo mismo vale para los dos conteos divididos por $m$. Chebyshev y unión, con margen una fracción fija de $h\eta$, dan probabilidad de mala salida $\le C/(m\delta^4)=C m^{-1/5}$. El costo medio por fila en el acierto se acota por $b\eta+a(\eta)\le C\lambda\sqrt\delta$, incluso si $\eta<1$. En el fallo se usa $\|f_m(m\lambda)/m\|_2\le C\lambda$ y Cauchy–Schwarz. Resulta (R).

Tomemos ahora [55] para el libre con grado $M=20(\nu+1)$ y $q=\lfloor\ell^M\rfloor$. Hasta el final de este apartado uso $A^L,B^L$ para los centros de este grado mayor y escribo $e_j^{[M]}=\ell^{-1/500}j^{1/(2000 M)}$. Por (R) y la cota de momentos puntuales de [55], para $0.9\ell\le\mu\le1.1\ell$,
$$
      |U_q(\mu)|=|A_q^L(\mu)-a(\mu)|
          \le C\big(\ell q^{-1/10}+\sqrt\ell q^{-2/3}\big)
          \le C'\ell q^{-1/10}.
$$
Apliquemos [43, (3)] a la corrección $U_q$ entre $\lambda\in[0.95\ell,1.05\ell]$ y $\mu=\lambda+\Delta$, $\Delta=\ell q^{-1/20}$. Ambas pendientes pertenecen a $J_q$ para $\ell$ grande. Se tiene
$$
 \Delta|B_q^L(\lambda)-b(\lambda)|
    \le 2C'\ell q^{-1/10}
     +C e_q^{[M]}\sqrt\ell q^{-2/3}(1+q^{1/3-1/20})^2
    \le C''\ell q^{-1/10}.
$$
En consecuencia $|B_q^L-b|\le C q^{-1/20}$. En $m_0\le d\le\ell^\nu$ se usa [55, (2)]. Los errores adicionales a $C e_d^{[M]}$, normalizados en las unidades de $d$, son
$$
        O\big(\sqrt\ell\,d^{2/3}q^{-1/10}
                   +\sqrt\ell\,d^{1/3}q^{-1/20}\big)
             =o(\ell^{-1/500}).
$$
Para regresar a los centros del grado $\nu+3$, se comparan las pruebas de media de [55, (1)] de los dos grados en $z=0,1$. Para cada $z$ la diferencia cruda $\mathbb E L_d-\mathbb E P_d^{\rm raw}$ es independiente del grado, por lo que se cancela. El costo de cambiar de coeficientes, en la norma de (4) dividida por $s_d$, es $\le C(e_d^{[M]}+e_d)\le C'e_d$ porque $M>\nu+3$. Esto recupera (4) para los coeficientes originales. Esta comprobación requiere la inducción del libre de §3, pero prescinde de seleccionar bloques con exceso en un horizonte sin tope.

## 6. Medias en dos duraciones y momentos en los mismos relojes

Para $c\ell\le\lambda\le C\ell$, se puede tomar $\lambda$ como parámetro de crecimiento de ambas inducciones. Elijamos $N>\nu$ con $\nu/[2000(N+3)]<1/500-\gamma$ y usemos [55] con grado $N+3$ para aplicar [60, (1)] y §4 de este dictamen con grado $N$. Entonces $d\le\ell^\nu\le\lambda^N$ y
$$
      \lambda^{-1/500}\max(d,\lceil\lambda^{1/50}\rceil)^{1/(2000(N+3))}
                    \le C_{\nu,\gamma,c,C}\ell^{-\gamma}.
$$
Las dos pruebas se hacen **en la carta común de $\lambda$**, en $V_z=d\lambda+w_d z$, $z=0,1$. Así se controla la corrección lineal sin estimar por separado los residuos de curvatura de las dos formas.

Si $d\ge\lceil\lambda^{1/50}\rceil$, las pruebas de media de [55, (1)] con un perfil puntual en cada extremo dan para ambas leyes reales
$$
  \mathbb E(\text{peso real en }V_z)-\mathbb E P_d^{\rm raw}(0,V_z)
   =d(A_d-a)+w_d z(B_d-b)+O(s_d\ell^{-\gamma})
$$
con los coeficientes de la ley correspondiente. En las visitas se cambia el piso negativo por cero con error menor que cualquier potencia fijada de $\ell^{-1}$ por [44, §2]. En el libre la expresión vale $O(s_d\ell^{-\gamma})$ por (4). En las visitas vale
$$
        -d(a-g)-w_d z(b-b_\lambda)+O(s_d\ell^{-\gamma})
$$
por [60, (1)], para toda pendiente de apoyo $b_\lambda$ de $g$. Al sustraer las dos expresiones, la misma media browniana cruda se cancela para cada $V_z$. Para el defecto libre menos visitas el signo del término transversal es por tanto positivo delante de $b-b_\lambda$.

Si $d<\lceil\lambda^{1/50}\rceil$, ambas duraciones pertenecen a $[d\lambda,3d\lambda]$. Por [44, (4)–(4a)] el costo normalizado para las dos comparaciones crudas es a lo sumo
$$
       C\big(d^{2/3}\lambda^{-19/100}
           +d^{5/3}\lambda^{-1/2}\log(2+\lambda)\big)
                 =O(\ell^{-\gamma})
$$
con fallo de potencia arbitraria. Para cualquier momento fijo, la cuenta total de Poisson y las oscilaciones de los movimientos en el intervalo abarcador tienen momentos de orden doble acotados por un polinomio. Se absorbe así el fallo por Cauchy–Schwarz. Se vuelve a usar [60, (1)] con coeficientes de la base. Esto completa (5) y (6) y da (1) tomando las dos diferencias. Por [61, (1) y §6](61_bordes_logaritmicos.md) el costo de sustituir las visitas por OSBD con piso cero es $O(\log(2+\ell))$ en cada media. Se admiten selecciones medibles distintas de perfiles en ambas cajas.

Para (7), por monotonía de OSBD el supremo del módulo se reduce al máximo en los extremos $S,F$. En los mismos relojes basta sumar las tres normas de orden $p$ de
$$
 L_d-da(\lambda),\qquad
 \max(0,h_S)-dg(\lambda),\qquad
 \max(0,h_F)-dg(\lambda)
$$
a duración $d\lambda$. Cada norma está acotada por $C_p s_d$ usando [55, §1, parte 3], los dos cambios de centro, el acoplamiento de base en las alturas menores y [61, §6]. Para los momentos brownianos puntuales en la base basta [44, §4.1]. De este modo se obtiene lo necesario de [66, (3)] sin usar la comparación cuantitativa con Tracy–Widom. El costo adicional de cambiar $dv(\lambda)$ por cualquiera de los defectos medios admisibles queda cubierto por (1).

La comparación es puntual en tiempo y altura, con constantes uniformes y con supremo en perfiles. No demuestra una cota del supremo sobre tiempos o pendientes en (7). Para ver por qué la coincidencia de las leyes centradas y la cancelación de las medias solas no bastan para mejorar (7), tomemos una variable $U$ equiprobable en $\{-1,1\}$ y los pesos ordenados $4+U$ y $1-U$. Al restar sus medias tienen idéntica ley y la diferencia centrada vale $2U$. Es un ejemplo lógico sobre la inferencia a partir de marginales. En el modelo se necesitaría información adicional sobre la dependencia en los relojes comunes para deducir una ganancia de potencia en esa norma.
