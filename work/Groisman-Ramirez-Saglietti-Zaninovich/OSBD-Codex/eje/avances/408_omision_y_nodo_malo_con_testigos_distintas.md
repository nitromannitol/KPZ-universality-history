# Omisión y nodo malo con testigos distintas

**15 de diciembre de 2026. Objetivo A.** Probamos una estimación para la resta por etapas de [405, §2]. El intervalo en que cambia el costo de exigir visitas puede ser distinto del que contiene el nodo malo. Se permite que las testigos de ambos sucesos cuesten ya del orden del paso de la malla. En la separación de la derecha se conserva el precio del presupuesto menor.

## 1. Sucesos en la raíz libre

Usamos la caja determinista de [119, §1], de $M$ filas ordinarias de Poisson de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$. Escribimos $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $q_h=h/\ell$ y $K$ para polilogaritmos de grado fijo que pueden cambiar. Sea $f$ una frontera con $m$ filas a cada lado y sean $I$ de $R$ filas a la izquierda y $J$ de hasta $H$ filas a la derecha, dejando libres esas $m$ filas por lado. Se pide margen macroscópico a ambos lados de todos esos objetos. Los conjuntos de filas son deterministas y no necesitan ser intervalos. Con $\eta>0$ fijo suponemos
$$
 \begin{gathered}
      \ell^\eta\le m\le\ell,\quad 1\le R\le\ell,\quad 1\le H\le\ell,\\
       1\le b\le\sqrt\ell\,\ell^{-\eta},\qquad
       \sqrt\ell\,\ell^\eta\le d\le s_m\ell^{-\eta},
          \qquad r=\lceil(d/\sqrt\ell)^3\rceil.
 \end{gathered}                                                     \tag{1}
$$
El caso sin $J$ se obtendrá también con $H$ ausente. En particular $s_r\asymp d$, $r$ crece como potencia y $9r<m/4$ para $\ell$ grande. Los déficits se miden respecto del libre de la raíz, salvo cuando se dice que son locales. Se admiten ambos lados de las marcas.

* $\mathcal E(u)$ exige dos cadenas de déficit $\le u$ disjuntas en marcas en las $m$ filas posteriores a $f$.
* $\mathcal P(u)$ exige dos cadenas de déficit $\le u$ disjuntas en marcas en las últimas $\lfloor m/2\rfloor$ filas hasta $f$ y con el mismo corte de salida en $f$.
* $\mathcal D_i(u)$ exige una cadena de déficit $\le u$ que omita $i$ y tenga déficit **local** $\le\ell^\zeta$ en la banda de $9r$ filas centrada en $i$, entre sus propios cortes a las fronteras de esa banda. Sea $\mathcal D_I$ la unión en $i\in I$.
* $\mathcal R$ exige algún corte $y$ en $f$ con $C_f(y)+F_f(y)\ge L-20b$ en el cual algún óptimo libre del sufijo omita alguna fila de $J$. Aquí $C_f,F_f,L$ son los dos libres y el máximo de [119].

Para $\iota=1$ sea $\mathcal P_\iota=\mathcal P$, y para $\iota=0$ el suceso seguro. Para cada $\epsilon>0$ y $\zeta>0$ suficientemente pequeño según $\epsilon,\eta$, se cumple
$$
 \boxed{\begin{aligned}
    \Pr\{\mathcal E(20b),\mathcal D_I(Kd),\mathcal P_\iota(Kd)\}
       &\le C_\epsilon\ell^\epsilon
                     \frac b{s_m}q_R(d/s_m)^{4\iota},\\
    \Pr\{\mathcal E(20b),\mathcal D_I(Kd),\mathcal P_\iota(Kd),
                    \mathcal R\}
       &\le C_\epsilon\ell^\epsilon
                     \frac b{s_m}q_R q_H(d/s_m)^{4\iota}.
 \end{aligned}}                                                       \tag{2}
$$
No se pide relación entre las cadenas que dan los distintos sucesos. Tampoco se fija la posición de salida en $f$. Las constantes pueden depender del polilogaritmo de partida y de los márgenes. En los argumentos de probabilidad omitimos errores aditivos de potencia arbitraria tras justificar cada regularidad en la ley correspondiente. Se eligen de antemano órdenes que permitan todas las uniones polinómicas.

## 2. Elevar la cara posterior hasta el paso de malla

Por [08, §§2–3] como en [136, §5], en $\mathcal E(20b)$ hay una frontera $k$ en el tercio central de la banda derecha, en una lista determinista de tamaño $K$, con $\mathcal A_k(20b,U)$ de [119], donde $U=c_* w_m/\log^3(2+\ell)$ para $c_*>0$ fijo pequeño. Sólo se ha usado el par en $\mathcal E(20b)$ en la regularidad simultánea. Abreviemos $\mathcal A_k(u,U)$ por $T_k(u)$ y pongamos
$$
                    Q_i(v)=\mathcal D_i(v)\cap\mathcal P_\iota(v).
$$
Para cada $k,i$ fijos y $1\le u\le d\ell^{-\eta/2}$ se tiene
$$
    \Pr(T_k(u),Q_i(Kd))
                \le K'\frac u d\,\Pr(T_k(K'd),Q_i(K'd))
                                  +O_A(\ell^{-A}).                  \tag{3}
$$
Importa la posibilidad de perder $O(d)$ en el presupuesto de todas las testigos.

Usamos el cambio en [119, §2] en la cara posterior a $k$. Tomamos la celda de largo $U/10$ de uno de los cortes separados. El otro está fuera de la terna formada por la celda y sus vecinas. En la regularidad de esa prueba, con las longitudes inferiores, la inserción terminal, el exterior de la terna en la primera longitud, el incremento de la central con sus tiempos y el total $n$ de las vecinas fijos, se redistribuye ese total por listas uniformes y pesos binomiales con la barrera inferior. En la orientación creciente $n\asymp U$ y la cuenta $j$ de la primera vecina cumple $|2j-n|\le K\sqrt U$. Por (1) podemos aumentar $j$ en cualquier entero $h$ entre $d/2$ y $d$ para $\ell$ grande. En efecto $K d/\sqrt U=o(1)$ aun para el grado de los polilogaritmos de [119, §2]. La razón de pesos está acotada inferiormente por constante positiva y la primera longitud sigue sobre la barrera. No exigimos las cotas de regularidad en la imagen.

El perfil posterior sube en $h$ en la central y entre cero y $h$ en el resto, sin cambio fuera de la terna. El nuevo libre de la raíz sube entre $h-u$ y $h$. Los prefijos hasta $k$ se conservan físicamente. Todas las testigos de $Q_i(Kd)$ y de $T_k(u)$ pueden reoptimizar la continuación desde sus propios cortes a déficit $\le Kd+d$ o $u+d$, respectivamente. Ningún requisito de $Q_i$ fuera de esos presupuestos lee la cara modificada. En particular, la exigencia de déficit local en la banda de $i$ queda intacta.

En la terna de la imagen pasan todos los óptimos. A listas fijas, el supremo de $C_k+F_k$ en la central es afín en $j$ de pendiente uno y el de fuera de la terna no cambia. En el origen ambos distaban a lo sumo $u$. Hay a lo sumo $2u+3$ cuentas de origen por imagen y cada una determina $h$. Se suman los $\gtrsim d$ aumentos antes de retirar las listas. Al reunir las celdas, la condición en la imagen cuesta multiplicidad a lo sumo cuatro mirando el corte de un óptimo cualquiera. Con ello se obtiene (3). Se conservan varios prefijos a la vez precisamente porque aquí sólo se aumenta hasta $d$.

## 3. Retirar la banda izquierda y conservar un prefijo

Para los sucesos de la derecha de (3) se tiene, con $\delta>0$ arbitrariamente pequeño,
$$
 \begin{aligned}
    \Pr(T_k(K'd),Q_i(K'd))
       &\le C_\delta\ell^{-1+\delta+4\zeta}
              \Pr(T_k(K''d),\mathcal P_\iota(K''d))+O_A(\ell^{-A}),\\
    \Pr(T_k(K''d),\mathcal P_\iota(K''d))
       &\le K'''\frac d{s_m}(d/s_m)^{4\iota}+O_A(\ell^{-A}).
 \end{aligned}                                                     \tag{4}
$$
En la primera línea se aplica el argumento de [136, (3)] a la banda de $9r$ filas de $i$. Está antes de las últimas $\lfloor m/2\rfloor$ filas previas a $f$. En esa banda y entre los propios cortes de las cadenas, las duraciones están en $9r\lambda+[-K_1w_r,K_1w_r]$ por [08, (2)] ya que $K'd\le K_2s_r$. Los dos libres de banda para el original y una copia independiente, en todos esos pares de extremos, distan a lo sumo $K_3s_r$ por [113, §1], redondeo y unión polinómica. Usando también el nuevo óptimo en sentido inverso, las cadenas pasan a la copia preservando todo lo exterior y los cortes con déficit $\le K''d$. En particular se conservan los dos sucesos del miembro derecho.

La lista en la caja nueva de pares de entrada y salida se forma como en [136, §2]. En la entrada, para $0<\delta'<\delta/4$ suficientemente pequeño, [119, (3)] a ancho $w_r\ell^{\delta'}$ con presupuesto $K''d$ da $\le\ell^{\delta'}$ celdas salvo fallo arbitrario. Subdividiendo a ancho $w_r$ y usando la duración mencionada se obtienen $\le K_4\ell^{2\delta'}$ pares. Después de truncar a ese número y retirar las regularidades conjuntas, los pares y los dos sucesos de la copia son independientes de la banda original. En ésta se requiere, en un par, omisión con déficit local $\le\ell^\zeta$ por alguna cadena. En vez de pedir canonicidad se usa [341, (2)] para las celdas, con $\zeta<1/4$. El precio por par es $\le C_\delta\ell^{-1+\delta/3+4\zeta}$. Esto da la primera línea de (4).

Para la segunda, si $\iota=1$, tomamos como propiedad de **una** testigo hasta $k$ lo siguiente. Si $y$ es su corte en $f$, hay otro prefijo hasta $f$ con ese mismo corte, disjunto del primero en las últimas $\lfloor m/2\rfloor$ filas hasta $f$ y con valor $\ge C_f(y)-K''d$. Esta propiedad sólo lee el prefijo, sus cortes y los relojes hasta $f$. Sea $Z$ el suceso de que una testigo de déficit $\le K''d$ satisfaga la propiedad. Entonces
$$
             \mathcal P(K''d)\ \subseteq\ Z\
                                 \subseteq\ \mathcal P(2K''d).
$$
Para la primera inclusión basta que el déficit de un prefijo no excede al de la cadena. Para la segunda se prolonga el otro prefijo desde $y$ por la misma cola que la testigo. Si $\iota=0$ usamos $Z$ seguro. Aplicamos [119, (1)] a $Z$ en $k$ porque $K''d/\sqrt U$ es pequeño como potencia. Esto cuesta $K_5 d/s_m$ multiplicado por la probabilidad de $Z$. [130, (1)] con la banda de $\lfloor m/2\rfloor$ filas da el segundo factor en (4). Se han retirado todas las condiciones de la banda privada antes de esa aplicación.

Tomando $u=20b$ en (3) y sumando en $i$ y en la lista de $k$ resulta la primera estimación de (2).

## 4. Retirar además una banda derecha

Escribimos $D=\sqrt\lambda$ y elegimos $r_0=\lceil\ell^\delta\rceil$ con $0<\delta<\eta/4$ tan pequeño como haga falta. En $\mathcal R$ completamos el sufijo por un prefijo libre. Para algún $j\in J$ tenemos $\mathcal O_j(20b)$, donde $\mathcal O_j(v)$ exige una cadena de déficit $\le v$ cuya restricción a las $9r_0$ filas centradas en $j$ sea óptima libre entre sus propios cortes y omita $j$. En efecto se puede sustituir cualquier tramo de un óptimo libre. Esta banda comienza después de $f+3m/4$.

Antes de usar (3), para $i,j,k$ fijos tenemos
$$
 \begin{aligned}
   &\Pr(T_k(20b),\mathcal O_j(20b),Q_i(Kd))\\
   &\qquad\le C_\delta\ell^\delta(b/D)
                   \Pr(T_k(2D),\mathcal O_j(2D),Q_i(K_6d))
                                       +O_A(\ell^{-A}),\\
   &\Pr(T_k(2D),\mathcal O_j(2D),Q_i(K_6d))\\
   &\qquad\le C_\delta\ell^{-1+\delta}
                    \Pr(T_k(u_0),Q_i(K_7d))+O_A(\ell^{-A}),
                   \qquad u_0=K_8s_{r_0}. 
 \end{aligned}                                                      \tag{5}
$$
Para la primera línea se usa [136, (6)] con las condiciones que ahora se mantienen en la imagen. En las $\lceil\log^{12}(2+\ell)\rceil$ filas inmediatamente después de $k$, se aumenta la cantidad de puntos en el rectángulo de una de las dos entradas separadas, antes de la banda de $j$. La otra cadena atraviesa esas filas enteras fuera del rectángulo por la cota de duración, pues $U$ domina su ancho temporal. La comparación de los dos óptimos restringidos de [136, §5] deja $\le K_9 b$ posibles cantidades de origen por imagen, con $\lfloor D\rfloor$ imágenes y masas comparables. Los supuestos de esa comparación son $20b=o(D)$ con margen de potencia y que $m$ crezca como potencia. Todas las cadenas originales siguen disponibles con sus cortes, el aumento del máximo es $\le D$ y las dos bandas privadas y la banda anterior a $f$ quedan intactas. En particular la optimalidad local pedida en $\mathcal O_j$ permanece y en $Q_i$ sólo se amplía el déficit global. La multiplicidad de intervalos de entrada se estima en la imagen a déficit $2D$ de la primera cadena de la separación, como en [136, §5], con pérdida menor que $\ell^\delta$ incluidos los polilogaritmos.

La segunda línea es el mismo argumento de la primera de (4) para la banda de $j$, con [341, (2)] a presupuesto local uno y pérdidas escogidas menores que $\delta$. La lista de celdas se hace sólo para la testigo de $\mathcal O_j$, que tiene déficit $\le2D$. **Las cadenas de $Q_i(K_6d)$ pueden tener mayor déficit.** Para ellas no se exige duración de orden $r_0\lambda$ en la banda de $j$. Conservaremos sus prefijos hasta $f$ y reoptimizaremos la continuación desde allí. Justificamos el presupuesto de esta operación a continuación.

Es suficiente conservar en cada una el prefijo hasta $f$, pues la disjunción y el corte común de $\mathcal P$ y toda la banda de $i$ quedan en él. Completamos **primero en la caja antigua** por un sufijo óptimo desde el corte en $f$. El déficit global no aumenta. Por [08, (2)] con $K_6d\ll s_M$, cada corte está en $f\lambda+[-K_{10} w_M,K_{10} w_M]$. En la caja del sufijo la pendiente cambia así en relativo a lo sumo $K_{11}M^{-1/3}$. Aplicando [08, (2)] con déficit cero en esa caja, la duración en las $9r_0$ filas de $j$ está en $9r_0\lambda+[-K_{12}w_{r_0},K_{12}w_{r_0}]$, pues $r_0\le M$. La regularidad es simultánea en los cortes. Pasamos estos sufijos a la copia reoptimizando en la banda, a pérdida $\le K_{13}s_{r_0}$, y del mismo modo se controla el cambio del libre de raíz por su nuevo óptimo. Se obtiene $Q_i(K_7d)$ porque $s_{r_0}=o(d)$. Reoptimizar después de $f$ puede hacerse también en la caja nueva. Las testigos de $T_k(2D)$ se trasladan directamente pues ya tienen presupuesto pequeño.

Finalmente $u_0\le d\ell^{-\eta/2}$, de modo que (3) y (4) se aplican a la última probabilidad de (5). El producto de las amplificaciones y el costo de la separación es
$$
        (b/D)(u_0/d)(d/s_m)\le K_{14}\ell^{\delta/3} b/s_m .
$$
Aparecen los dos factores de omisión $\ell^{-1}$ por par de filas y el de la salida común de (4) cuando se pide. Se suma en $i,j,k$ y se toman $4\zeta+4\delta<\epsilon$ con holgura para los polilogaritmos. Queda probada (2). $\square$
