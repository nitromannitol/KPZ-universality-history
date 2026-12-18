# Revisión adversarial de [237] · Ley relativa de un bloque ocupado

**14 de diciembre de 2026. Dictamen favorable a (1)–(9).** Revisé [237](237_ley_relativa_de_un_bloque_ocupado.md), SHA-256 de prefijo 9d9cb4568350f8f5. No encontré una brecha. El factor de rareza $z=\sqrt{n/N}$ se conserva hasta dividir la esperanza firmada. Sirve $e=\kappa/50$ con las elecciones de §2. El resultado concierne a un bloque determinista de la pareja ordinaria, cuya ley se condiciona finalmente por presencia. No se pondera por masa ni se selecciona un punto ocupado bajo Palm.

Tomé como lema [236, (1)–(3) y §2](236_centrado_en_intervalos_elegidos.md), f303f3ea8a1beeb6. Verifiqué que el único cambio desde el [dictamen favorable](revision_236.md) sobre 5caed9f2d07955bf es explicitar que $n$ es entero. Sólo se necesita la primera de las dos estimaciones de (3). Las funciones de prueba están fijadas de antemano y satisfacen las dos cotas unitarias de [236], en el máximo de las normas uniformes. Las constantes son uniformes para esa clase y para cada grado $\nu$ fijo.

## 1. Ley del par, unidades y separación suficiente

Uso [219, §1](219_soportes_y_cuatro_esperas.md) con $\delta>0$ y [212, §§1–2](212_horizonte_estacionario_en_ventanas_polinomicas.md) para el acoplamiento ordenado ordinario. Escribo $H_i(t)=h_i^-(t)-h_i^+(t)$ para la diferencia sin incrementar, reservando $Z_x$ para la masa de bloque de [237]. Con los gradientes $\eta_i=h_{i-1}-h_i$,
$$
 D Z_x=H_{x+n}(0)-H_x(0)=
 \sum_{x<i\le x+n}(\eta_i^{r+\delta}-\eta_i^r)\ge0,\qquad
 \mathbb E Z_x=\frac{\delta n}D=2z.
$$
La suma se anula exactamente al coincidir todos los gradientes del bloque. El centrado por $r$ corresponde a $F_{-z},F_0$ de [212] en el bloque de origen cero. Cambiar a $\rho$ suma $z\,\mathrm{id}$ a ambos perfiles incluso tras interpolar.

Para $z\ge n^{-\kappa}$, [222, (1)](222_atomo_con_tasa.md), 6e2e5492bab73e25, se aplica a esos dos índices y al indicador de [215, §1](215_igualdad_exacta_de_dos_equilibrios.md) con $a=0$, $b=1$. Las posiciones y los índices son de módulo a lo sumo uno y $n\le N\le\ell^\nu$. En el horizonte las derivas $-2z,0$ pasan a $-z,z$. La transformación de [236, §2] sólo usa la diferencia de las dos entradas para la corrección por máximo, de modo que sumar la misma función a ambas da precisamente el par de [236] con $l=z$. Se mantiene la dependencia del primer perfil con el máximo. El indicador en el numerador es el complemento del de coincidencia. Por [236, §2] el valor límite del numerador a ese parámetro es $2z c_z(f)$. En el acierto el error es $\le n^{-10\gamma}$ y en el fallo $\le 2$. Al dividir por $2z$ resulta $O(n^{-4\gamma+\kappa})$, suficiente para $e=\kappa/50$.

## 2. Escalas de la comparación rara

Fijados $\epsilon=1/8$, $p=10$, radio con factor cuatro y grado $4\nu+4$, se eligen los márgenes de [234](234_tres_ramas_hasta_una_escala_variable.md), 3c79021eab564029, y [235](235_cambios_del_antepasado_de_una_lista.md), 7756452e01d1e09e, y el umbral $A$ de este último. Se puede disminuir el margen común $a$ antes de fijar $b$. El grado $B$ de la cota superior en $q$ puede elegirse después de $\kappa$. [235, (1)] admite todo $B$ fijo con el mismo $A$.

Para $z<n^{-\kappa}$ y $n$ grande se tiene $n^\kappa/2\le m\le n^\kappa$, $z<1/m$, $0<l\le1$, $m\le n^\eta$ y
$$
 \frac WN=mz^2\le\frac1m,\qquad
 \frac K{W\sqrt N}=2^{-3/2}\sqrt{W/N},\qquad
 K\le\ell^{3\nu/2}.
$$
Además $K\asymp_\kappa m^{3(1+1/\kappa)/2}$, así que $\kappa<1/A$ da $q^{-A}\le K$, y basta $B>15(1+1/\kappa)/2$ para $K\le q^{-B}$. Los radios $C m^{2b}W$ con cualquier constante fija caben en $q^{-a}W$ porque $2b<a/5$. Esto sigue valiendo al agregar el desplazamiento $x\le W$ del centro. Los umbrales sobre $n$ que exigen estas comparaciones son fijos según $\nu$, aunque puedan ser grandes.

## 3. Localización con el factor de presencia

Cada altura se reancla en una columna fija a tiempo $-T$ antes de propagarla. Esto deja intactos los incrementos, las decisiones de los óptimos y el orden entre los valores de $H$ en tiempos diferentes, pues el cambio en $H$ es una sola constante. El evento $U$ se mide con los gradientes verdaderos de ese corte. La monotonía espacial de $H$ y la estacionariedad identifican su probabilidad con la de presencia en $|I|-1$ gradientes. Por [227, (1)](227_bloque_corto_en_el_eje.md), cf15b28e0d68f1c8, se obtiene
$$
             \Pr(U)\le C\sqrt{D_0W/N}=C z m^{(1+b)/2}.
$$

Para cada entero fijo $0\le x<W$ llamo $V_x=\{H_x(0)<H_{x+n}(0)\}$. Apliqué [226, (2)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, con $m_0=1$, $A_0\le C$ por [227], $D=D_0$ y las dos consultas a tiempo cero. Por [228, §2](228_momentos_relativos.md), e43b28b87d36042f, amplío el éxito de localización a $J_x$, incluyendo los destinos $0,2W$ con ambas pendientes. La ventana de [228] se toma con tamaño $W\le N$ y factor dos. En efecto $x+n\le2W$ y
$$
 \frac{D_0W}K=\frac{2^{3/2}m^b}{\sqrt W}\longrightarrow0,\qquad
 \frac{2\ell W}T=\frac{2^{5/2}}{\sqrt W}\longrightarrow0.
$$
Se cumplen $D_0W\le K/8$ y $2\ell W\le T/10$. En la prueba de [226] se agregan cuatro consultas en cada corte, pero la implicación de masa previa sigue usando sólo las dos de $V_x$. Así se conserva $L=n+D_0W+K/\sqrt N\le C D_0W$ y para cualquier orden fijo $h$,
$$
              \Pr(V_x\cap J_x^c)
              \le C_h m^{-bh} z m^{(1+b)/2}.
$$

En [218, (3)](218_transporte_en_la_escala_de_euler.md) se puede usar $\lfloor N\rfloor$ con índice $-\sqrt{\lfloor N\rfloor/N}$ para la pendiente $r+\delta$. Por tanto los centros en $J_x$ se apartan de $-K$ en a lo sumo $2W+C K/\sqrt N$. Los radios de $J_x$ quedan en $I$ con $C_0$ fijo grande. En cada lista los elegidos inferiores están ordenados por destino, de modo que $J_x$ implica $G$ por los destinos extremos. Si $i$ es un origen de $h^+$ hacia $x$ y $j$ uno de $h^-$ hacia $x+n$, en $V_x\cap J_x$ se tiene por [226, (3)]
$$
          H_i(-T)\le H_x(0)<H_{x+n}(0)\le H_j(-T),
                   \qquad i,j\in I.
$$
Esto implica $U$. La inclusión $V_x\cap(U\cap G)^c\subseteq V_x\cap J_x^c$ prueba (4) tomando $bh>d+(1+b)/2$. No requiere estimar $\Pr(U\cap G^c)$ sin $V_x$, ni unir los costos sobre los $W$ bloques.

## 4. Los dos flancos y el orden

La pareja auxiliar de pendientes $\widehat r_\pm=r\pm Dl/n$ se muestrea conjuntamente en el corte $-T$, independiente del pasado verdadero y de los relojes frescos tomados en conjunto. Los gradientes verdaderos hasta ese corte son independientes de los relojes de $[-T,0)$. De este modo la entrada auxiliar y los relojes frescos, juntos, son independientes de $U$. La ley auxiliar al final de la losa es la de [236] por estacionariedad. Esta independencia incluye la lista de trayectorias auxiliares y la salida sin recortar. No se condiciona en $G$ ni se supone independencia entre los dos pares a la salida.

Para comprobar la ubicación de los flancos tomé $\sigma=\pm1$ y $d=c(1+\sigma w)$ con $w=(1\pm\theta)\sqrt2\,l/\sqrt n$, $0<\theta<1/2$. Ambas pendientes auxiliares admiten direcciones interiores por [208, §2](208_forma_dual_y_curvatura_media.md), pues $\widehat r_\pm/\sqrt\ell\to-1$. En [208, (7)] se toma como extremo superior de la escala $\max(c,d)$, siendo el menor al menos su mitad. La separación relativa es comparable a
$$
                   l/\sqrt n=m^{2b}/\sqrt W\ge\ell^{-\nu/2}.
$$
Así sirve el grado indicado en [237]. Con uniformidad en los apoyos,
$$
 r(d)-r(c)=\sqrt\ell(1-(1+\sigma w)^{-1/2})(1+o(1))
            =\sigma(1\pm\theta+o(1))Dl/n .
$$
Por orden de los apoyos, toda dirección de $\widehat r_\sigma$ queda entre las dos probadas para el signo $\sigma$. Dejando bajar $\theta$ y usando $K\sqrt2\,l/\sqrt n=m^{2b}W/2$ se obtiene el desplazamiento de §3 con ese factor $1/2$.

El centro de origen para el destino $j$ es $j-\widehat c_\sigma T$. El signo $+$ lo lleva a la izquierda de $-K$ y el signo $-$ a la derecha, con margen que domina $2W+C_0m^bW$. Por [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md), el retroceso respecto de ese centro tiene norma de orden $p$ a lo sumo $C_{p,\nu}W$ para todo $p\ge1$ fijo, también para el máximo sobre los orígenes al mismo destino. En efecto $\widehat\ell_\sigma\sim\ell$, $\widehat c_\sigma T\sim K$ y el redondeo cuesta menos de un sitio. El grado ampliado basta. El radio $m^{2b}W/10$ deja las separaciones estrictas y su fallo cuesta $O(m^{-d})$ eligiendo un orden de momento mayor que $d/(2b)$. Se usan sólo los destinos $0,2W$ por orden en cada lista. Con $C_1$ fijo grande esto prueba la cota de $\Pr(U\cap\widehat G^c)$.

En $A_0'$ las cuatro restricciones retienen todos los elegidos originales, así que cada elección sigue siendo la inferior. Para los dos centrales, si los orígenes a un mismo destino fueran $i_+>i_-$, intercambiarlos con sus caminos aumentaría la suma de premios en $H_{i_+}(-T)-H_{i_-}(-T)\ge0$. Por optimalidad individual ambos serían aún ganadores y el nuevo de $h^+$ partiría más abajo, imposible. Los auxiliares quedan a los lados por $\widehat G$. En un encuentro hacia un mismo destino los dos sufijos son mínimos en posiciones entre sus propias puntas por sustitución, con independencia de los precios anteriores. Así no puede invertirse el orden (5).

Si $y=x+n$, el auxiliar positivo a $y$ y el positivo verdadero a $x$ parten en orden invertido respecto de sus destinos. Se encuentran por los avances unitarios y la ausencia de marcas simultáneas. Intercambiar las colas da
$$
   \widehat h^+_y+h^+_x\le\widehat h^+_x+h^+_y,\qquad
   \widehat h^-_x+h^-_y\le\widehat h^-_y+h^-_x ,
$$
donde la segunda usa el auxiliar negativo a $x$ y el verdadero negativo a $y$. Se intercambia en una lectura común, asignando la marca al prefijo si la lectura es posterior y al sufijo si es anterior. Se conserva la suma de cobros. Al restar los incrementos se obtiene (6), incluyendo los bloques marcados. El piso cero viene del orden verdadero.

## 5. Introducir el evento bueno y copiar perfiles

En [235, (1)] uso $i_0=-K$ y factor cuatro. Las ventanas de los cuatro datos restringidos caben por §2 y los destinos quedan en $[-4W,4W]$. El evento $C_*$ se toma en los relojes de la losa, simultáneo para los precios, con fallo $O(q^{10})=O(m^{-2})$. Es medible directamente en las listas finitas de marcas entre las columnas admisibles. Incluso la prueba de existencia de precios que violen el conteo se reduce, dada la lista de marcas, a elegir las columnas de precio finito y satisfacer sistemas finitos de comparaciones lineales entre premios. La cuenta es por entrada como en la [revisión de 235, §5](revision_235.md).

Con $d\ge2$, por (4) y las independencias respecto de $U$,
$$
 \Pr(V_x\cap(A')^c)
    \le C_d z m^{-d}+\Pr(U)(C_d m^{-d}+C m^{-2})
    \le C z m^{(1+b)/2-2}.
$$
Este es (7). Por [228, (2)] con longitud $n$ y orden dos, $\mathbb E Z_x^2\le C z$ y $\Pr(V_x)\le C z$. Por tanto $\mathbb E F(t)^2\le C z$. Como $F(t)$ se anula fuera de $V_x$, Cauchy–Schwarz antes de integrar da
$$
  \mathbb E\int_0^m\mathbf1_{(A')^c}|F(t)|\,dt
   \le C m\sqrt{z\cdot z m^{(1+b)/2-2}}
   = C z m^{(1+b)/4}.
$$

En $A'$ la cantidad de cambios de cada lista es $\le C q^{-17/8}=C m^{17/40}$ por orden y [235]. El conjunto $E$ tiene a lo sumo uno más que la suma de cambios de las dos listas verdaderas en número de componentes. Son intervalos de la malla de paso $1/n$ y las convenciones sobre sus extremos no afectan la integral. Fuera de $B_t$ en $A'$ cada lista tiene posición de corte constante para $x\le j\le x+n$. Si esa posición es $i$, la altura a cada $j$ es el valor en $(i,-s)$ más el premio de semilla desde allí. Se trata de una igualdad por composición para el elegido que efectivamente pasa por ese sitio. Los cortes temporales deterministas no llevan marcas casi seguramente.

Si ambas posiciones verdaderas son iguales, los perfiles tienen los mismos incrementos y $F(t)=0$. Si difieren, por (5) y la exclusión de tres posiciones distintas cada una coincide con la auxiliar de su propio signo. Los incrementos se copian en todos los nodos del bloque y al interpolar. Ambos pares usan entonces el mismo centrado $r$, la misma escala $D$ y el mismo coeficiente $c_l(f)$ en $F,\widehat F$. Esto justifica (8).

## 6. Marcas, exponente y selección firmada

Un cambio al pasar de $j-1$ a $j$ afecta sólo a los $x$ con $j-n\le x<j$, a lo sumo $n$ enteros. Su costo en longitud de $t$ es a lo sumo uno. En $A'$ esto da $C m^{17/40}$ para la unión de las cuatro listas. Para el otro tipo de marca fijo $x$ y centro [234, (1)] en $x-K$, con parámetro $q$ y destino común $x$. Todos los orígenes están en la ventana por §2. Si tres posiciones en $-s$ difieren dos a dos, cualquier contacto anterior de dos de sus caminos inferiores los obligaría a compartir el sufijo hasta $x$, incluso en las lecturas laterales. Son por tanto tres óptimos de semilla disjuntos hasta $-s$ y $K\ge q^{-10}$. El evento mayorante de [234] sólo usa los relojes frescos y es independiente de $U$. Se aplica únicamente a este $x$ determinista y luego se integra. Así para $\Pr(U)>0$,
$$
  m^{-1}\int_0^m\Pr(B_t\mid U)\,dt
      \le C(m^{-1+17/40}+q^{23/8})=O(m^{-23/40}).
$$
Si $\Pr(U)=0$, todo término con $A'$ se anula. La estimación no condiciona en $A'$.

El error en (8) sobre $B_t$ tiene módulo $\le C(1+\widehat Z_x)$ por (6). Bajo la ley dada $U$ y el promedio temporal la norma de orden cien de este mayorante es acotada. En efecto, sin restringir los auxiliares, [216, (2)](216_momentos_uniformes_del_equilibrio.md) en cada dirección y la traslación espacial dan para cada signo
$$
   \|\widehat X^\pm_x(1)\|_{100}\le
       C\sqrt{\widehat\ell_\pm n}/D+|\widehat r_\pm-r|n/D
       \le C'+l .
$$
Se usa la independencia de toda la salida auxiliar respecto de $U$. Hölder da como costo de las marcas
$$
 C\Pr(U)m^{1-(23/40)(99/100)}
       \le C z m^{0.93075+b/2}\le C z m^{0.94}.
$$

Poniendo $k=\lceil C m^{17/40}\rceil$, la restante integral firmada satisface puntualmente
$$
 \mathbf1_{A'}\left|\int_E\widehat F\right|
     \le \mathbf1_U\sup_{J\in\mathcal I(m,k)}
                         \left|\int_J\widehat F\right|.
$$
El supremo sólo usa el par auxiliar sin recortar y es independiente de $U$. Esto evita suponer independencia de $E$ o de $A'$. Por [236, (3)] su costo tras multiplicar por $\Pr(U)$ es a lo sumo
$$
 C z\left(m^{77/80+3b/2}\log(2m)+m^{(1+b)/2}n^{-\eta}\right)
          \le C z m^{0.98}.
$$
En efecto $(1+b)/2+(17/40-1/2+2b+1)/2=77/80+3b/2<0.964$ y por tanto cabe el logaritmo. El error absoluto de [236] recibe también el factor de rareza.

## 7. Normalización final y alcance

Por estacionariedad espacial del par verdadero, $\mathbb E F(t)=\mathbb E F(0)$ para cada $t$ fijo. Integrando y usando los tres costos de §§5–6 se obtiene $|\mathbb E F(0)|\le C z m^{-1/50}$. El término sustraído tiene esperanza $2z c_l(f)$. En el cociente el cambio de centro cuesta $\le z\Pr(V_0)/(2z)\le C z$ por [227]. Por [236, (2)], $|c_l(f)-c_z(f)|\le C(l+z)$, con $l=m^{-1/2+2b}$ y $z<1/m$. Queda $O(m^{-1/50})=O(n^{-\kappa/50})$ y cierra (1) también en este rango.

Con $f=1$, la integración en [236, (1)] y la escala browniana dan exactamente
$$
     2z c_z(1)=1-\mathbb E e^{-2zM_z(1)}
                         =1-S_*(z^2)
$$
por [215, (5)]. La continuidad de $c_z(1)$ hasta cero sigue por dominación por $M_1(1)$ y continuidad del máximo respecto de la deriva. Es estrictamente positivo en todo $[0,1]$. La expansión $c_z(1)=\sqrt{2/\pi}+O(z)$ da la segunda línea de (2). La primera conserva la comparación con la función completa incluso si $z$ no tiende a cero. Finalmente $p_n/(2z)$ está acotado inferiormente por [228, (2)] y el mismo resultado lo acota superiormente. Dividir los dos casos de (1), $f$ y $1$, prueba el control acotado Lipschitz de la ley condicionada. Para $n$ bajo un umbral fijo bastan esas dos cotas y aumentar la constante. Se mantiene el requisito de $\ell,N$ suficientemente grandes según el grado fijo.

## 8. Procedencia y dependencias

Consulté el 14 de diciembre de 2026 el [tomo IX de densidad fija, caps. 193 §§1–2 y 194 §§1–5](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y la [revisión de IX, §§4 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorable bajo sus hipótesis interiores. Se conservan el reanclaje, los cuatro elegidos, el intercambio y la selección de intervalos. El estimador interior de $U\cap G^c$ no se precisa. La intersección en (4) basta por el soporte de $F$. La separación de los flancos se obtiene por secantes en [208, (7)] y el conteo se realiza por [235] simultáneamente en las entradas, lo cual evita el término de exceso del número de intervalos del cap. 194 §5.

Se conservan los insumos indicados en [216, §5] para la cola de un único equilibrio de dirección interior fija y en [221, §§4–5](221_contacto_breve_del_paisaje.md) para el contacto del paisaje usado en [222]. [226] usa [217] antes de imponer rareza, [227] da la cota superior sin equivalente y [228] sólo requiere ese control y las medias. [234]–[235] trabajan en sucesos de relojes y [236] usa la tasa absoluta de [222]. No se requiere ninguna constante de curvatura interior uniforme cuando $c\downarrow0$, ni un equivalente relativo previo de la ley del bloque ocupado.
