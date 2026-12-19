# Cota uniforme para la presencia de una discrepancia en un bloque corto

**14 de diciembre de 2026.** El costo de ver algún sitio con masa en un bloque de $m$ gradientes es a lo sumo del orden de $\sqrt{m/N}$ incluso si $m$ permanece acotado. Se usa un promedio de distancias en un número fijo de cortes. No se precisa una cota uniforme del número de ramas discretas.

## 1. Enunciado

En la ley ordinaria de [219] sean $\ell,N\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$ con $\nu\ge1$ fijo. Para todo entero $m\ge1$, en el equilibrio de las dos pendientes sobre los mismos relojes,
$$
           p_m=\Pr\{Z_m(0)>Z_0(0)\}
                       \le C_\nu \min(1,\sqrt{m/N}) .             \tag{1}
$$
Además para la primera transferencia de masa estrictamente positiva en la columna cero,
$$
      \Pr\{\mathcal T^+\le u\}\le
                 C_\nu \min(1,\sqrt{(1+u/\ell)/N})\quad (u\ge0).  \tag{2}
$$
Para $u\ge\ell$ se reconoce $\sqrt{u/H}$ con $H=\ell N$. Para tiempos menores la escala microscópica requiere otro argumento.

## 2. Comparación de dos datos próximos en una losa

Fijaremos un número grande $D$ que no crece con $\ell,N$. Sean
$$
 \begin{gathered}
    L=\lceil D^{50}\rceil,\qquad W=L m,\qquad
    K=(W/2)^{3/2},\qquad T=K\ell,\qquad S=\sqrt{\ell W/2},\\
    J=\lceil D^6\rceil,\qquad u_i=1/3+i/(3J)\quad(0\le i\le J).
 \end{gathered}
$$
Tomamos $W\le N$. Usaremos la losa $[-T,0]$ con tiempo relativo transcurrido en $[0,1]$ y posiciones centradas en $-K+Ku$, en unidades de $W$. Al emplear [209] o [213] podemos trasladar por un entero a la columna inicial más cercana a $-K$, cambiando a lo sumo $1/W$ los centros en esas unidades. Los premios se centran restando $v$ por la duración y sumando $r$ por el avance como en [209].

Sea $C_0$ una constante fija grande, independiente de $D$, y sean $f,g$ dos entradas deterministas reales en la misma ventana de columnas $I$ de radio $C_0 D W$ alrededor de $-K$, sin otras entradas. Para cada una y cada destino $j=0,\ldots,2W$, se elige el camino de posiciones mínimas entre los óptimos si hay acceso. Tal mínimo se realiza tomando mínimos de dos en dos. Al tocarse dos óptimos de una misma consulta se pueden intercambiar en el contacto conservando la optimalidad, ya que ambos prefijos maximizan con la misma entrada y los sufijos conservan el valor. Las posiciones se ordenan por el destino para una entrada fija, por intercambio de los prefijos si se invierten en algún tiempo. La familia de caminos a comparar es finita casi seguramente en el intervalo de columnas involucrado. Para desempatar certificados con las mismas posiciones se fija un orden boreliano de las listas de cobros en orden temporal. La elección de un camino de posiciones mínimas con este desempate se conserva al quitar marcas ajenas a su certificado, pues quedan menos competidores y se permiten omisiones. Se satisfacen las condiciones para la comparación de [213, §5].

Hay $\theta=\theta(D)>0$ tal que, para todo $D$ suficientemente grande, luego $m\ge m_0(D,\nu)$ y $\ell$ suficientemente grande, **uniformemente en los precios** con $\operatorname{osc}_I(f-g)\le\theta S$, se tiene
$$
 \frac1W\sum_{x=0}^{W-1}
   \Pr\left\{\begin{array}{l}
       \text{hay acceso y los elegidos de }g\text{ hacia }x\\
       \text{y de }f\text{ hacia }x+m
                     \text{ no tienen cobros comunes}
   \end{array}\right\}
               \le C D^{-39}.                                    \tag{3}
$$
La constante puede depender de $C_0,\nu$, pero no de $D$. Los fallos que simplemente tienden a cero al crecer $m,\ell$ para $D$ fijo se toman menores que $D^{-80}$ antes de usar (3).

## 3. Posiciones en un destino y un corte

Salvo fallo $\le C D^{-80}$ podemos exigir lo siguiente para los relojes de la losa, cualesquiera sean las entradas en $I$.

* Hay acceso entre todo $I$ y todo destino de $[0,2W]$. Las posiciones en cada $u_i$ de todos los óptimos están en radio $C_1 D W$ respecto de $-K+Ku_i$, con $C_1$ fijo según $C_0$.
* El premio centrado en el tercio medio de cada óptimo se acota inferiormente por $-C_2 D^2 S$, con $C_2$ fijo.

Para la primera propiedad usamos [209, (2)] y [226, (1)] con $b_0=C_0 D W$, $b_1=2W$, tomando orden de momento $100$ antes de unir los $J+1$ cortes. La restricción de los radios vale para $m$ suficientemente grande a $D$ fijo. En la segunda propiedad el tramo maximiza entre sus propias puntas, de posiciones en el radio anterior. Aplicamos de nuevo [209, (2)] y [183, (2)] en ese compacto de duración $1/3$ con constante del paisaje $\le D$, usando la parábola para las puntas. Las excepciones de la cola del paisaje son menores que $D^{-80}$ para $D$ grande y las de acoplamiento se absorben a $D$ fijo. Esas dos propiedades son sucesos de los relojes.

Dado ese radio de posiciones tomemos
$$
              b=\frac{\lambda_0}{4}(3J)^{-2/3}
$$
con $\lambda_0$ de [213]. Para cada $x$ determinista, fuera de la excepción anterior y de un suceso de probabilidad $\le C D^{-80}$, los elegidos de $f,g$ hacia $x$ distan a lo sumo $bW$ en **todos** los cortes $u_i$, con la elección apropiada de $\theta$. En efecto el de $g$ es candidato para $f$ con pérdida a lo sumo $\theta S$. Consideremos un corte $u_i$ y la prueba de existencia de dos posiciones en el radio, a distancia $> b W$, con pérdida a lo sumo $\theta S$ para $f$. Condicionamos en los relojes hasta el corte, sin exigir los controles anteriores. Se obtienen precios prefijados en los sitios del radio, con $-\infty$ posible. Basta probar la casi igualdad respecto del máximo restringido a ese radio, pues las dos posiciones tienen que ser admisibles allí. Si todos los precios son $-\infty$ la prueba no se cumple.

En la losa restante, independiente, se aplica [209, (2)] a la sección desde el corte hasta el destino único, para posiciones en el radio. Se puede usar la escala de toda la losa añadiendo relojes independientes antes de ese corte. Los precios se centran aditivamente y dividen por $S$. En el acierto la prueba exige dos posiciones en una lista finita prefijada, separadas por $b$ en las unidades de $W$, que maximicen con tolerancia $\theta+4 R^{-4}$ una suma de esos precios con la sección del paisaje de duración $1-u_i$. Aquí $R$ es el de [209]. El costo del fallo se elige primero menor que $D^{-90}$, al igual que se toma $4R^{-4}\le\theta$.

Precisamos por qué esta última probabilidad puede hacerse tan pequeña como se quiera a $D$ fijo, uniformemente en la lista y sus precios. Por la ley de la sección usada en [87, §6, párrafo anterior a (11)] el residuo parabólico es una Airy de una línea estacionaria con las unidades de altura $(1-u_i)^{1/3}$ y posición $(1-u_i)^{2/3}$, admitiendo reflexión. La parábola se puede incorporar a los precios. Al reanclar en el extremo izquierdo de un intervalo compacto prefijado que contenga la lista, los incrementos del residuo tienen una ley absolutamente continua respecto de los de un browniano de varianza dos por [Corwin y Hammond, proposición 4.1](https://arxiv.org/pdf/1108.2291#page=20). La varianza se conserva por el cambio de unidades. Si se usa reflexión, se reanclan los incrementos reflejados, operación que preserva la ley browniana al leer desde el nuevo extremo izquierdo. La ley de referencia de los incrementos no depende de la posición del destino por estacionariedad, y hay una lista finita de duraciones a $D$ fijo.

En la ley browniana, entre dos posiciones separadas por $b$ cabe un hueco de largo $b/4$ de una lista de tamaño $O(1+D/b)$. Si las dos candidatas tienen pérdida $\le2\theta$, los máximos restringidos a los dos lados del hueco son finitos y difieren en $\le2\theta$. La diferencia contiene el incremento gaussiano en el hueco, independiente del resto una vez reanclados los dos lados. Su densidad condicional es $\le C/\sqrt b$. De ahí un costo $\le C(1+D/b)\theta/\sqrt b$. La continuidad absoluta de las medidas de probabilidad da entonces $\theta>0$ tal que para las leyes de los residuos y cada prueba el costo sea $\le D^{-90}$. No se ha pedido un módulo cuantitativo en $D$ de esa continuidad. Sumando sobre $J+1$ cortes se obtiene la afirmación para cada $x$. No se condicionó en el éxito de la localización al aplicar el argumento gaussiano.

## 4. Promedio sobre los destinos

En cada $u_i$, sea $a_x$ la posición del elegido de $f$ hacia $x$. Cuando se cumplen los controles iniciales de §3 se tiene
$$
           \sum_{x=0}^{W-1}(a_{x+m}-a_x)\le 2m C_1 D W
$$
por monotonía y telescopado. El porcentaje de $x$ con algún cambio mayor que $bW$ en los $J+1$ cortes es a lo sumo
$$
             \frac{2C_1D(J+1)}{L b}\le C D^{-39}.
$$
Fuera de esos $x$ y de la excepción del destino único del §3, el camino de $g$ a $x$ y el de $f$ a $x+m$ están a distancia $\le2b W$ en los cortes. Si no cobraran ninguna marca común, el camino de $g$ sería testigo en el tercio medio contra el elegido de $f$ de [213, §5]. La banda permitida allí por paso tiene radio $\lambda_0 W (3J)^{-2/3}>2 b W$ y el premio del testigo debe superar
$$
       -d_0 J S(3J)^{-1/3}<-C_2 D^2 S
$$
para $D$ grande. La última condición se cumple por §3.

Detallamos la dependencia en $D$ de esta aplicación de [213]. Para cada $x$ y $D$ fijo la masa en la integración de Mecke es a lo sumo uno porque se elige un sólo certificado para $f$ al destino $x+m$, incluyendo su sitio inicial. Las cotas de [213, (2)–(3)] tienen $d_0$ independiente de $D$ para $J$ grande y luego $K$ suficientemente grande. Lo único adicional es el tope superior simultáneo de los incrementos centrados a cada paso, recortados en $J^{2/5}$ en unidades $S(3J)^{-1/3}$. En coordenadas de paso el radio de las posiciones es $O((1+C_1D)J^{2/3})$. Por [209] en cada paso y [183, (2)], el máximo del residuo de la parábola del paisaje en ese radio es a lo sumo
$$
                  C M_* \log^{2/3}(2+C_1 D J)
$$
con $\Pr(M_*>z)\le C e^{-c_1 z^{3/2}}$. Así el tope simultáneo falla con probabilidad $\le C D^{-80}$ por unión sobre los $J$ pasos, absorbiendo los errores de [209] al tomar $K$ grande para $D$ fijo. La parte con topes cuesta $\le\exp(-d_0 J^{3/5})$ por [213, §§3–5]. Como en esa prueba, se usa asociación entre la elección decreciente del certificado y la prueba creciente recortada en el fondo de Poisson, sin condicionar en los topes ni en los precios de otros cortes. Promediando en $x$ se obtiene (3). El argumento admite $K\le\ell^{2\nu+2}$ y los grados polinómicos anteriores con margen fijo.

## 5. Absorción del supremo de presencia

Elegimos $C_0$ suficiente para la inclusión que sigue y $D$ grande, con $m_0=m_0(D,\nu)$ suficiente para §§2–4 y $D W\le K/8$. Sea $A_0$ de [226]. Trabajamos con $m\ge m_0$, $W=Lm\le N$. Por estacionariedad, $p_m$ es el promedio para $0\le x<W$ de la probabilidad de $V_x=\{Z_{x+m}(0)>Z_x(0)\}$. A cada $x$ aplicamos [226, (2)] en las dos consultas exteriores, $s=t=0$. Como $K/\sqrt N\le C W$, si tiene éxito la localización, los dos orígenes exteriores están en $I$ para $C_0$ fijo suficientemente grande, y el fallo intersectado con $V_x$ cuesta
$$
              \le C D^{-80} A_0\sqrt{D W/N}.
$$
En $V_x$ y el acierto se requiere $U=\{\operatorname{osc}_I Z(-T)>0\}$ por [226, (3)]. Distingamos $V'=\{\operatorname{osc}_I Z(-T)>\theta S\}$. Por la definición de $A_0$ y la media espacial de la discrepancia,
$$
       \Pr(U)\le C A_0\sqrt{D W/N},\qquad
       \Pr(V')\le C\theta^{-1}D\sqrt{W/N}.                        \tag{4}
$$
En particular $U,V'$ se leen antes de la losa. La media usada en (4) es a lo sumo $(2 C_0 D W+1)\delta$ y $S=\sqrt{\ell W/2}$.

Condicionemos sólo en el pasado hasta $-T$ y tomemos las restricciones $f=h^r$, $g=h^{r+\delta}$ a $I$ en ese corte, reanclando cada una en un sitio fijo de $I$ en ese corte para usar sólo los gradientes del pasado. En $V_x$ con éxito de localización, los óptimos de las dos consultas exteriores restringidas siguen siendo óptimos del problema completo, porque se conserva al menos un origen ganador para cada una. Sus dos caminos no tienen cobros comunes por [215, §3]. En $U\setminus V'$ se puede por tanto usar (3), promediando en los $W$ destinos y olvidando el requerimiento de localización dentro de la prueba condicional. Sumamos (4) y el fallo anterior para deducir
$$
        p_m\sqrt{N/m}
           \le C\theta^{-1}D\sqrt L
               +C(D^{-80}+D^{-39})\sqrt{D L}\, A_0 .             \tag{5}
$$
El segundo coeficiente es menor que $1/2$ para $D$ suficientemente grande, pues $\sqrt{D L}\le C D^{25.5}$. Tomamos después $\theta$ y $m_0$ según ese valor fijo. Para $Lm>N$ la izquierda de (5) es $\le\sqrt L$. El supremo en $m\ge m_0$ da $A_0\le C_\nu+A_0/2$, quizá ampliando $C_\nu$ por uno. Para $m<m_0$, usamos $p_m\le p_{m_0}\le C_\nu\sqrt{m_0/N}$. Como $m_0$ es fijo, eso prueba (1) para todos los tamaños. La estimación trivial por la masa media $m\delta$ en los tamaños acotados habría perdido un factor no acotado de orden $\sqrt\ell$.

## 6. Paso al tiempo y alcance

En [226, (2)] podemos tomar ahora $m_0=1$ y $A_0\le C_\nu$. Si $u\le\ell N$, usamos $x=y=0$, $s=u$, $t=0$, de modo que $V$ es la existencia de una disminución estricta en $(0,u]$ salvo el evento nulo de marca en cero. Tomamos
$$
              K=C_3(1+u/\ell),\qquad D=1
$$
en [226], con $C_3$ fijo suficientemente grande para tener $DW\le K/8$ y $u\le T/10$. Se tiene $W\le C(1+u/\ell)^{2/3}$ y la longitud $L$ de esa nota se acota por $C(1+u/\ell)$. Su primera desigualdad da (2). Para $u>\ell N$ se usa la cota trivial. El mismo resultado vale para el tiempo anterior por estacionariedad.

El argumento de absorción se inspira en [226, §4], misma fuente de la línea superior, tomo II cap. 35 §§2–3. Se usa allí una estimación de la cantidad de ramas y una prueba de ausencia de rivales disjuntos para precios fijados. Aquí se promedian distancias en $J+1$ cortes con $J$ fijo después de determinar $D$, y las pruebas de los relojes son [209], [213] y [226]. La única comparación browniana adicional es la cita de Corwin y Hammond en §3, consultada el 14 de diciembre. Todo el argumento anterior a (5) es uniforme en el dato anterior permitido. Las pruebas de [212]–[215] y [217] no usan (1), y no se ha invocado la ley de Palm ni el control de [224] en esta absorción.
