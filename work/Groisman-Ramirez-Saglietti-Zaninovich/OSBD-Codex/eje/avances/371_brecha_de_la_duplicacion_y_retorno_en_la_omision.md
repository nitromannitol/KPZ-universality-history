# Brecha de la duplicación y retorno en la omisión

**15 de diciembre de 2026. Objetivo A.** El fallo del test de inversión en [04, §3] contiene más información que la disjunción en un tercio de la banda. Conservamos el corte común de las cadenas y la brecha que las produce. El primero da cuatro potencias por [130]. La segunda sobrevive a la amplificación de un retorno.

## 1. El evento de brecha

Sean $M$ filas independientes de Poisson de tasa uno y tiempo $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^P$, parámetros positivos fijos. La fila determinista $i$ tiene márgenes de proporción fija. Tomamos $m\ge\ell^{c_1}$, $m/M\le\ell^{-c_2}$, $s_m=\sqrt\ell m^{1/3}$, $D=\sqrt\lambda$. Usamos la canónica de últimos cruces. En $O_i$, la omisión de esa fila por la canónica, $s$ es el último máximo privado de [04, §2], que se lee sin los puntos de $i$. Usamos ambos lados de las marcas. Queda despreciada con potencia arbitraria la excepción de los márgenes temporales. Denotamos por $A,C$ las caras de las filas anteriores y posteriores a $i$, leídas cada una en su propio sentido creciente.

En la cara de $A$ duplicamos la primera longitud justo antes de las últimas $m$ filas de esa cara, como en [124, §§1 y 3]. Si $k=i-1-m$, la brecha es
$$
       G^-(u)=A(u)-\sup_{z\le u}
                     [C_k(z)+L_{R_{k+1:i-1}}(z,u)] ,
$$
donde $C_k$ es el libre de las primeras $k$ filas y $R$ denota las letras expulsadas. Definimos $G^+$ con la cara de $C$ en los órdenes invertidos, referida al tiempo físico. Sea $K_0$ un polilogaritmo fijo. Para
$$
                \ell^\eta\le b\le s_m\ell^{-\eta},
                 \qquad t=b/s_m,\qquad \eta>0 ,
$$
denotamos por $\mathcal B(b)$ la existencia de un $u$ con $|u-s|\le b^2$ y $\min(G^-(u),G^+(u))\le K_0 b$. Es indiferente permitir una constante fija en el ancho. Escribimos $K$ para polilogaritmos variables, con dependencia permitida de los parámetros fijos. Para todo $\epsilon,L_0>0$,
$$
 \boxed{\begin{aligned}
  \Pr(O_i,\mathcal B(b))
     &\le C_\epsilon\ell^\epsilon\, U(b)+O_{L_0}(\ell^{-L_0}),\\
   U(b)&=\min\{t^4,\ \ell^{-1}(t^4+m^{-4/3})\}\\
       &\le \ell^{-1}t\,\big(t^3+\ell^{1/4}/m\big).
 \end{aligned}}                                                     \tag{1}
$$
El error arbitrario se conserva para usos con tests y recortes. Para la segunda desigualdad basta aplicar $\min(x,y)\le x^{1/4}y^{3/4}$ a $t^4$ y $\ell^{-1}m^{-4/3}$ y sumar $\ell^{-1}t^4$.

En $O_i$, $A(s)+C(s-)$ es el libre de la raíz. Por [04, §2] y [07, (MC3)], a distancia $b^2$ las dos pendientes se cancelan con error $K b$, incluida la unidad de la caída en $s$. Por la duplicación de [04, §3] o [124, §3], si $G^-(u)\le K_0 b$ hay dos cadenas de déficit $\le K b$ en la raíz, disjuntas en las $m$ filas inmediatamente anteriores a $i$ y con el mismo corte en la frontera tras $i-1$. En efecto en la palabra duplicada la suma de sus pesos hasta $u$ alcanza $2A(u)-G^-(u)$, se reponen los prefijos reales y se añade el sufijo desde $u$ omitiendo $i$. Para la otra cara se procede en sentido inverso. Esto cuesta $K t^4$ por [130, (1)].

## 2. La misma brecha con el costo de la omisión

Sea $n_0=\lceil\log^{12}(2+M^2\lambda)\rceil$ y sea $V$ la banda privada de $2n_0+1$ filas centrada en $i$. Ponemos $d=\max(b,D)$, $n=d^2/\lambda\ge1$. Se tiene $n/m^{2/3}\le C(\ell^{-2\eta}+\ell^{-2c_1/3})$ y $d\ll s_m$ con margen de potencia. Conservamos las dos cadenas anteriores y haremos la sustitución de [131, §3] en $V$. Explicamos la duración necesaria cuando $b>D$.

Para la disjunción en la cara izquierda ponemos $f=i-1-2n_0-2$. La separación temporal de los cortes en $f$ es $\le Kd^2$, pues ambos llegan al mismo corte después de $i-1$. En efecto todo el tramo desde $f$ hasta el final de $V$ tiene duración $\le Kd^2$ para esas cadenas. Se amplía hasta una franja de $\lceil n\log^{C_1}(2+M^2\lambda)\rceil$ filas con $C_1$ grande. Esta altura es $o(m)$ con margen. Por [08, (2)] como en [131, §2] la duración ampliada es comparable a la altura por $\lambda$, pues para esa altura $a$ el error relativo es a lo sumo
$$
       C a^{-1/3}\sqrt{\log(2+M^2\lambda)}
                            +K n^{1/4}a^{-1/2}=o(1).
$$
Se conservan $\lfloor m/2\rfloor$ filas disjuntas inmediatamente antes de $f$. En la cara derecha se toma la frontera reflejada.

Al cambiar $V$ por una copia independiente se reoptimiza el tránsito de cada cadena entre los mismos cortes en $V$. Simultáneamente en las dos leyes, salvo fallo arbitrario, los libres en esa banda a duraciones $v\le Kd^2$ están en $v\pm K'd$ por concentración por fila y suma del error a lo largo de cualquier partición de un intervalo en $2n_0+1$ filas. También la nueva canónica tiene en $V$ duración $\le Kd^2$. Por tanto el libre de la raíz sube a lo sumo $K'd$ y los dos testigos quedan en la copia con déficit $\le K''d$. Los cortes en $f$ y la disjunción en las filas indicadas se conservan. El suceso necesario en la copia, para una u otra orientación, cuesta $\le K(d/s_m)^4$ por [131, (1)].

Dado el exterior de $V$ se requiere en las filas antiguas el ensayo privado de [131, §3] para $O_i$. Su precio es $K Z/\ell$ con $Z$ una lista exterior de momentos polilogarítmicos de todo orden. Se trunca a $\ell^{\epsilon/2}$ fuera de fallo arbitrario. Tras quitar las regularidades, el ensayo necesario en las filas nuevas es condicionalmente independiente del antiguo dado ese exterior. Se multiplica la cota truncada por el precio sin condicionar de [131, (1)]. Como $(d/s_m)^4\le C(t^4+m^{-4/3})$, queda (1). No se exigió que el cruce común o el máximo privado original siguieran siendo los mismos en la copia.

## 3. Retorno con brecha y con soporte exterior

Sea $\mathcal R(a,v)$ el retorno de [04, §4]. Se exige un cruce privado sin tomar $i$, o una visita que toma una marca de $i$, a distancia temporal al menos $a$ de $s$ con déficit $\le v$ respecto del privado. Sean $\ell^{c_3}\le a\le b^2$, $c_3>0$, $v\ge0$. Se tiene
$$
   \Pr(O_i,\mathcal B(b),\mathcal R(a,v))
    \le C_\epsilon\ell^\epsilon U(b)\min(1,(v+1)/\sqrt a)
                           +O_{L_0}(\ell^{-L_0}).                  \tag{2}
$$
Por otra parte, si $Y$ es un suceso medible en los relojes de las filas $\le i-1-m$ y $\ge i+1+m$, y $\mathcal G(b)$ exige $G^-,G^+>0$ en toda la ventana de radio $b^2$ en torno a $s$, entonces
$$
 \begin{split}
  \Pr(O_i,Y)&\le C_\epsilon\ell^{-1+\epsilon}\Pr(Y)+O_{L_0}(\ell^{-L_0}),\\
  \Pr(O_i,Y,\mathcal G(b),\mathcal R(a,v))
     &\le C_\epsilon\ell^{-1+\epsilon}\Pr(Y)\min(1,(v+1)/\sqrt a)
                              +O_{L_0}(\ell^{-L_0}).
 \end{split}                                                       \tag{3}
$$
La primera línea resulta del ensayo privado de §2 con $Y$ en el exterior.

Para (2) y la segunda línea de (3) usamos el reparto de [04, (R1)] y [20, (5)]. Si $v+1\ge\sqrt a$ bastan (1) o la primera línea de (3). Para una rival futura se sube la cara de $C$ y para una pasada la de $A$. Se fijan en esa cara las letras expulsadas y los terminales de la inversión de [04, §3]. El único piso para la primera longitud es la segunda longitud de la palabra en esa cara. Con las dos listas uniformes en las vecinas de la celda de $s$ de ancho $a/4$ y los datos de [08, §4], el reparto de la cuenta conjunta es binomial con indicador de piso. Se fija también la otra cara y la fila $i$. Se hace esta desintegración en la ley inicial, antes de pedir omisión o éxito de cualquier prueba. Se puede requerir que las fronteras de las celdas carezcan de marcas, lo que ocurre casi seguramente.

Con las cuentas regulares hay al menos $\sqrt a/K$ incrementos enteros positivos $j\le\sqrt a$ de peso comparable que suben la primera longitud en $j$ en la central y entre cero y $j$ en las vecinas. En particular se respeta el piso. Se conservan $O_i$ y $s$ como en [20, (5)]. El máximo privado aumenta en $j$ y el conjunto de cruces óptimos se contrae conservando el último, incluida la marca de la caída. Las visitas aumentan a lo sumo en $j$, ya que la cara modificada sólo se consulta en una punta. Se conserva la condición estricta para las visitas futuras.

En cada reparto de origen el máximo privado en la central y el máximo de las rivales exteriores del lado ensayado distan a lo sumo $v$. Este último usa todos los cruces privados fuera de la terna por ese lado y todas las visitas cuya marca extrema por ese lado está allí. Es fijo al variar el reparto, ya que para una última marca futura se usa $C$ sólo a partir de ese tiempo y para una primera pasada se usa $A$ sólo hasta ese tiempo. El máximo privado en la central es afín de pendiente uno en el reparto. Esto deja a lo sumo $2v+3$ posibilidades inversas por imagen. La celda en la suma de imágenes se conoce por $s$.

En (2) la cara no modificada mantiene su brecha. En la modificada, por [124, (1)] el perfil de entrada a las últimas $m$ filas aumenta entre cero y $j$ en todo tiempo, por iteración de la fórmula inversa con los mismos terminales y expulsiones. En particular la brecha duplicada no sube en más de $j\le b$ en **ningún** corte. Esto se verifica en la lista común de tiempos de las dos realizaciones. Queda $\mathcal B(b)$ con el polilogaritmo aumentado en uno, aun si su testigo estaba en una vecina. En la segunda línea de (3), al contrario, la realización menor tiene brecha estrictamente positiva donde cambia la primera línea. La propagación de [124, §2, (4)] impide que cambie el perfil de entrada a las últimas $m$ filas, pues allí la brecha es cero. En detalle, una diferencia a ese nivel forzaría en el nivel siguiente una diferencia con brecha de la realización menor a lo sumo cero, y así hasta la salida. Todas las diferencias son con el mismo orden por la monotonía anterior. Por inversión se conservan los relojes exteriores completos y por tanto $Y$. No se necesita que se conserve $\mathcal G(b)$.

Se aplican (1) y la primera línea de (3) en las imágenes respectivas. La suma con las multiplicidades anteriores da (2) y (3), absorbiendo polilogaritmos. Las únicas regularidades de reparto se usaron en las fuentes, con excepción de potencia arbitraria por [04, §2] en torno a $s$. $\square$
