# Revisión adversarial de [400] · La pareja vecina en cada corte

**Dictamen favorable** para [400, §§1–3](400_pareja_del_corte_con_las_exigencias_exteriores.md) `d9c2b565480d93559c142cd79b18e8553896579c282fff982fb93170ffebbba6`. Se justifican (1)–(3) y la suficiencia de (4) para sumar el árbol en el marco de [392]. La versión final explicita que $S,S'$ son deterministas, permite inclusiones con igualdad y pide uniformidad en los padres deterministas. No encuentro una objeción pendiente. El nuevo orden de la forma para $\Gamma>7/15$ sigue condicionado al control completo de (4).

## 1. Dependencias y dominio de la comparación

Cotejé las siguientes versiones. Las huellas breves son prefijos SHA-256.

* Álgebra de diferencias y despiece en [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [259](259_grupos_por_envolvente_y_ambos_signos_a_toda_distancia.md) `91c48856a014aab1`. De [117] uso (1) y (2) de §1, sin el máximo en $S$ de (3) ni las restricciones de escala posteriores. De [129] interesa la identidad (3).
* Estimaciones en [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [265](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`. En particular [370, (1)] admite requisitos anteriores en posiciones intermedias y [370, (4)] da el error de una hoja. Su [revisión](revision_370.md) `f890fe63e96f1cbf` corresponde a la versión leída. Para la calibración en altura grande se usa [340, (3)].
* Árbol y signos en [380](380_tres_correcciones_hasta_orden_41_sobre_18.md) `0adaa42b9acc7300`, [392](392_tres_correcciones_hasta_orden_23_sobre_10.md) `46c01dac929dad18`, con la [revisión de 392](revision_392.md) `653df20d2204f92a`, y [143](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [160](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [161](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84` para las medias y el centro.

En §§1–2 se trabaja con una sola raíz determinista de $M$ filas independientes de Poisson de tasa uno, duración $M\lambda$, $\ell^{1+c}\le M\le\ell^P$ y $\lambda/\ell$ en un compacto positivo. El intervalo $Q$ tiene los márgenes proporcionales fijos y el límite $H\le\ell^{3/2-\zeta}$ de [370]. Los cortes de filas y los requisitos están fijados antes de observar los relojes. Todos los $D$ de las identidades pertenecen a esa misma raíz, y en inviabilidad se anulan conjuntamente. En particular no se introducen valores infinitos al restar. Las identidades algebraicas admiten también el convenio de [259] con pisos individuales si se aplica a todos sus términos. El cambio de un convenio al otro al comparar medias cuesta la excepción de inviabilidad. En esta raíz la probabilidad de dicha excepción es a lo sumo $M e^{-\lambda}$ usando una ventana sucesiva de duración $\lambda$ por fila. Los momentos polinómicos del número de marcas absorben también una cantidad polinómica de sumandos.

## 2. Simetría, distancia y orden de las exigencias

Para una función de conjuntos $D$, pongo $\nabla_i D(F)=D_{F\cup\{i\}}-D_F$. Por [117, (1)] se tiene $\delta(i,j\mid F)=-\nabla_i\nabla_j D(F)$. Ambos miembros de [400, (2)] son $-\nabla_i\nabla_j\nabla_k D(F)$, o sea, con la notación abreviada $Fi=F\cup\{i\}$,
$$
 D_F-D_{Fi}-D_{Fj}-D_{Fk}
       +D_{Fij}+D_{Fik}+D_{Fjk}-D_{Fijk}.
$$
Esto comprueba el signo también para pérdidas que no tengan un signo fijo de interacción.

Para $k<r$ se toma $i=r$, $j=r+1$ y para $k>r+1$ se toma $i=r+1$, $j=r$. En este segundo caso se pueden permutar los dos argumentos de $\delta$ para aplicar [370] en orden creciente. En ambos casos $F$ y $Fi$ excluyen a $k,j$, son deterministas y la distancia de la pareja ensayada es $h_k\ge2$. Justamente $i$ está entre $k$ y $j$, incluso cuando $h_k=2$. Aquí importa la versión con exigencias intermedias. Una estimación restringida a dos intervalos exteriores a $k,j$ no alcanzaría.

Paso de $S$ a $S'$ suprimiendo primero $S\setminus S'$ y añadiendo después $S'\setminus S$ en orden prefijado. La resta de una supresión usa (2) con signo contrario, con $F$ el conjunto más pequeño en ese paso. La desigualdad triangular y dos usos de [370, (1)] cuestan $2C_\epsilon\ell^{-5/2+\epsilon}h_k^{-1/3}$ por cambio. Para $n=|S\triangle S'|>0$ la suma de los pesos es a lo sumo $2\sum_{h=2}^{n+1}h^{-1/3}\le C n^{2/3}$ porque hay a lo sumo dos filas por distancia. Si $n=0$ la diferencia es idénticamente cero. Resultan (1) y su variante sin elegir el conjunto en función del signo o del tamaño de la diferencia.

## 3. La esquina con las otras filas ya impuestas

Escribo $F=A'\cup J'$. Al expandir la esquina desde el corte hacia ambos exteriores en [117, (2)] resulta exactamente
$$
 C_l=\sum_{a,b=0}^{l-1}
 \delta\big(r-a,r+1+b\mid F\cup\{r-a+1,\ldots,r+b\}\big).
$$
El intervalo intermedio es vacío para $a=b=0$. Sólo en ese sumando, de distancia uno, se necesita (1). Cuesta $C_\epsilon\ell^{-5/2+\epsilon}|F|^{2/3}$ restarle $Z_r$ y se tiene $|F|=H-2l$. Si $l=1$ el exterior puede ser todo $Q\setminus\{r,r+1\}$, permitido por la precisión de §1. Si $A'=J'=\varnothing$ el término vecino ya coincide con $Z_r$.

Para $h=1+a+b$ hay exactamente $\min(h,2l-h)$ sumandos a esa distancia cuando $1\le h\le2l-1$. Todos los prefijos son legítimos para [370, (1)]. De $h=2$ en adelante el costo, tras extraer el factor $C_\epsilon\ell^{-5/2+\epsilon}$, es a lo sumo $\sum_{h=2}^{2l-1}h^{2/3}\le C l^{5/3}$. Esto prueba (3) y conserva la variante con cualquier $F\subseteq A'\cup J'$ determinista. Para reconstruir la interacción del padre se precisa $F=A'\cup J'$. En efecto, con ese $F$ la expansión de cada interacción de [129, (3)] en sus cuatro pérdidas da
$$
 \delta(A,J)-Z_r=
 \delta(A',J)+\delta(A,J')-\delta(A',J')+(C_l-Z_r).
$$
Elegir para la esquina el orden desde la frontera no cambia esta identidad, que es anterior a la elección del orden de las dos listas.

## 4. Cómo entra la pareja en el árbol

Tomo la raíz de [392, §1] con $M=\lceil\ell^{120}\rceil$ y $\lambda=\ell$. Se fija el intervalo $U$ de [265, (1)], de $\lceil\ell^{60}\rceil$ filas y márgenes $\ge M/5$, y dentro de él el bloque centrado $U_*$ de $R_*=2^{\lfloor5\log_2\ell\rfloor}$ filas. Todos los nodos heredan esos márgenes. Escribo
$$
 a=1-3\Gamma/2\in(0,3/10],\qquad d=1+3\Gamma\in[12/5,3),\qquad
 q=11/6+\Gamma .
$$
Los redondeos dan $\ell^a/2<H_0\le\ell^a$ y $\ell^d/2<R_{\rm alto}\le\ell^d$. Las longitudes $H_0,R_{\rm alto},R_*$ son diádicas, con $H_0\mid R_{\rm alto}\mid R_*$. En particular $\ell^2\le R_{\rm alto}\le\ell^3$ para $\ell$ grande. Es aplicable [340, (3)] con $c_2=1$. Para los bloques $B$ de altura $R_{\rm alto}$ el paso desde $v(\ell)$ a $R_*^{-1}\sum_B\mathbb E_M D_B$ cuesta
$$
 O_\eta\big(\ell^\eta/(\ell\sqrt\ell\,R_{\rm alto}^{1/3})\big)
       =O_\eta(\ell^{-q+\eta}),\qquad 3/2+d/3=q.
$$
Esto no presupone que los sumandos tengan igual media.

Para un intervalo $P$ pongo
$$
 \mathcal R(P)=D_P-\sum_{i\in P}c_i+\sum_{i,i+1\in P} Z_i .
$$
Al dividir $P$ en $A,J$ con $\max A=r$ se tiene, en cada palabra,
$$
 \mathcal R(P)=\mathcal R(A)+\mathcal R(J)-(\delta(A,J)-Z_r).
$$
Por [370, (4)] el aporte de las hojas, tras dividir por $R_*$, está acotado por $C_\eta\ell^{-5/2+\eta}H_0^{2/3}\le C_\eta\ell^{-q+\eta}$ porque $5/2-2a/3=q$. En cada nivel hay $R_*/H$ padres. Bajo [400, (4)] su aporte en media por fila queda acotado por $C_\eta\ell^\eta P_H/H=C_\eta\ell^{-q+\eta}$. Basta el valor absoluto de la media, sin tomar valor absoluto dentro ni usar independencia. Para obtener la pérdida $\epsilon$ se toma $0<\eta<\epsilon$ y se absorben los $O(\log\ell)$ niveles.

En un bloque superior con $b=R_{\rm alto}/H_0$ hojas hay $b(H_0-1)$ parejas interiores a ellas y $b-1$ cortes de padres. Cada pareja que cruza un corte corresponde al primer nodo común de sus filas al subir desde las hojas. Son entonces $R_{\rm alto}-1$ parejas distintas por bloque. En $U_*$ faltan $R_*/R_{\rm alto}-1$ parejas entre bloques y una unidad para alcanzar una pareja por fila. Por [265, §2], uniformemente en las posiciones usadas,
$$
 \mathbb E_M c_i=\frac{\kappa_{\sqrt\ell}}{(1+\sqrt\ell)^2}
                       +O(\ell^{-30}),\qquad
 \mathbb E_M Z_i=\ell^{-2}j(\ell)+O_\eta(\ell^{-12+\eta}).
$$
Como $j$ está acotada por [160, (1)], completar el coeficiente de la media de las parejas cuesta $O(\ell^{-2}/R_{\rm alto})$. Su exponente relativo es $q-2-d=-7/6-2\Gamma$. Completarlo a la altura de las hojas habría dado $q-2-a=5\Gamma/2-7/6$, positivo desde que $\Gamma>7/15$. La recurrencia explica el cambio de escala.

## 5. Verificación de las potencias y alcance de la conclusión

En $2H_0\le H\le\ell$ se puede tomar $\zeta=1/2$ en [370]. Se tiene $x=\log_\ell H-1>-3\Gamma/2$ por el redondeo inferior estricto de $H_0$. Para $y=3(x-\Gamma)/5$,
$$
 y+3\Gamma/2=(3/5)(x+3\Gamma/2)>0,\qquad
 x-y=(2/5)(x+3\Gamma/2)>0 .
$$
Aunque $x-y$ pueda tender a cero, $1+y>a>0$ con $a$ fijo y el divisor $16$ asegura $1\le l\le H/16$ y $l\asymp\ell^{1+y}$ uniformemente. Las partes que quedan de cada hijo miden al menos $7H/16$. Al dividir los dos términos de (3) por $P_H$ se obtienen los exponentes, antes de pérdidas,
$$
\begin{aligned}
 -5/2+5(1+y)/3-(1+x)+q &=5y/3-x+\Gamma=0,\\
 -5/2+2(1+x)/3-(1+x)+q &=\Gamma-1-x/3<3\Gamma/2-1<0.
\end{aligned}
$$
Para $H>\ell$ basta para la pareja sola $|\mathbb E_M Z_r|/P_H\le C\ell^{q-2}/H\le C\ell^{\Gamma-7/6}$ por [265, §2]. No se ha extendido (3) a los padres altos fuera de su dominio. Tampoco se obtiene uniformidad al enviar $\Gamma$ a $2/3$, donde el control del redondeo de $l$ por esta prueba dejaría de ser suficiente.

Así, **bajo (4)** uniforme para todos los padres deterministas considerados,
$$
 v(\ell)=\frac{\kappa_{\sqrt\ell}}{(1+\sqrt\ell)^2}
                  -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon}).
$$
Como $q<5/2$, [143, (1)] y [160, (1)] dan el coeficiente $c_{\rm ind}-J_*$ en la pérdida y su opuesto en $g$. Por [161, §1] y [265, (3)–(4)] se obtiene entonces $|g-g_3|+|T(\ell,U)|=O_\epsilon(\ell^{-q+\epsilon})$, uniforme en los intervalos deterministas indicados. No se presupone ninguna mejora de [392] para deducir (1)–(3). Quedan por controlar los tres términos separados y la esquina alta para justificar la hipótesis en el intervalo ampliado, tal como aclara la nueva conclusión de §3.

Como comprobación adicional, expandí en memoria las combinaciones lineales con un símbolo independiente por cada pérdida de conjunto no vacío. Verifiqué 14 846 terceras diferencias para $3\le H\le10$, todas las 1 222 esquinas para $2\le H\le24$ y 35 árboles diádicos de una a dieciséis hojas, incluidas hojas unitarias. En cada árbol comprobé tanto los coeficientes de los costos como la multiplicidad de cada pareja. Estas verificaciones finitas complementan la demostración algebraica general.
