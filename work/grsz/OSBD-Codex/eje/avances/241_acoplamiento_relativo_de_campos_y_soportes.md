# Acoplamiento relativo de los campos y sus soportes en un dominio creciente

**14 de diciembre de 2026.** La comparación incluye los dos perfiles bajo presencia, todos los pagos de una unidad o más y la ubicación de los sitios ocupados en cada tiempo. Los errores se suman antes de condicionar. Se separa el costo de acoplar la masa de un bloque grande y el de reconocer el átomo en cada intervalo corto.

## 1. Resultado

Usamos la ley ordinaria bilateral de [219]. Sean $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$ para $\nu\ge1$ fijo, $\ell\to\infty$, $n\to\infty$ entero y
$$
      0<z=\sqrt{n/N}\le A,\qquad
      D=\sqrt{\ell n/2},\quad T=\ell n,\qquad
      \rho=r+\delta/2,\quad w=v(r)+\delta/(2\ell)
$$
con $A\ge1$ fijo y $r=r(1/\ell)$. Las dos alturas son las de [238], con anclas $h_0^\pm(0)=0$. Definimos
$$
 \begin{split}
   P_n(x,t)&=\left(\frac{h_i^\pm(Tt)+\rho i-w Tt}{D}\right)_{\pm},
                            \qquad i=\lfloor nx\rfloor,\\
   F_t^n&=\{i/n:Z_i(Tt)>Z_{i-1}(Tt)\},\\
   E_j^n&=\{u/T:Z_j(u-)>Z_j(u)\},\qquad Z_i=h_i^- -h_i^+.
 \end{split}
$$
Sea $P=(L,U)$ el par del horizonte de [220, §2] con $l=z$, derivas $-z,z$, y $F=\operatorname{supp} d(U-L)$. Para cerrados $C,C'$ escribimos $C\sim_{b,h} C'$ si todo punto de cualquiera de los dos en $[-b,b]$ dista a lo sumo $h$ del otro cerrado completo.

Hay $\theta>0$ según $\nu$ tal que para $b=\lceil n^\theta\rceil$ se pueden acoplar los dos ambientes con las siguientes propiedades. Escribamos
$$
       I=(-8b,8b],\qquad
       A_n=\{F_0^n\cap I\ne\varnothing\},\qquad
       A_*=\{(U-L)(8b)>(U-L)(-8b)\}.
$$
Fuera de un solo fallo de probabilidad $\le C_{A,\nu} z b^{-80}$,

* $A_n=A_*$ en el sentido de indicadores, y para cada celda de longitud $b^{-8}$ de la partición regular de $I$, abierta a izquierda y cerrada a derecha, coinciden los indicadores de presencia de $F_0^n$ y $F$.
* Simultáneamente en todos los cortes,
$$
       F_t^n\sim_{2b,\,4b^{-8}}t+F \quad (|t|\le 2b),\qquad
       E_j^n\sim_{2b,\,4b^{-8}} j/n-F\quad (|j|\le 2bn).           \tag{1}
$$
* Si ocurre $A_n$ o $A_*$,
$$
 \begin{split}
  \sup_{|x|,|t|\le 2b}|P_n(x,t)-P(x-t)|&\le b^{-100},\\
  \sup_{\substack{u,v\in[-6b,6b]\\ |u-v|\le 2b^{-8}}}
                                 |P(u)-P(v)|&\le b^{-3}.
 \end{split}                                                       \tag{2}
$$
Se admiten lecturas de $P_n$ a izquierda en tiempo e interpolación espacial. En (1) se puede tomar también $F_{t-}^n$. Los supremos de parejas usan la norma máxima. Fuera de la ventana de presencia común no se exige proximidad de las alturas. Más precisamente, en el acierto, si no ocurre ninguno de $A_n,A_*$, no hay discrepancia espacial ni pago en la caja de (1).

## 2. La ventana grande en el corte inicial

En $[-8b,8b]$ leemos primero la interpolación espacial de $P_n(\cdot,0)$, que denotamos $P_n^0$. Vamos a obtener un acoplamiento donde, salvo probabilidad $\le C z b^{-160}$, los dos indicadores grandes coinciden y en presencia común
$$
                \|P_n^0-P\|_{[-8b,8b]}\le b^{-200}.              \tag{3}
$$
Tomamos $\theta>0$ tal que
$$
       2000\theta<\min(e,\gamma,1/50),
$$
con $e$ de [237] y $\gamma$ de [222] para grado $\nu+2$. Así todos los exponentes que se usan abajo tienen margen fijo.

Sea $n'=16bn$, $z'=4\sqrt b\,z$. Si $n'\le N$, aplicamos [237] a la ventana de $n'$ sitios reanclada en su extremo izquierdo, con divisor $4\sqrt b\,D$. La diferencia entre probabilidades de presencia es $\le C z' (n')^{-e}$ y ambas son $\le C z'$. La ley de la referencia condicionada es la de [236, (1)] dividida por $c_{z'}(1)$ en las unidades grandes. En efecto la identidad se obtiene por estacionariedad de incrementos del par, $Q$ exponencial de tasa $2z$ en el extremo izquierdo y el cambio browniano $t\mapsto16bt$ con divisor $4\sqrt b$. Las pendientes y el centro discreto son exactamente los de [237] para $n'$. En estas unidades la distancia acotada Lipschitz de las dos leyes condicionadas es $\le C(n')^{-e}$.

Recordamos una conversión elemental del error de pruebas. Si dos probabilidades en el espacio separable de perfiles continuos difieren en distancia acotada Lipschitz a lo sumo $0<d<1$, para todo conjunto medible $S$ se tiene
$$
                  \mu(S)\le \nu(S^{2\sqrt d})+\sqrt d
$$
donde $S^h$ es el entorno abierto de radio $h$. Basta usar $(\sqrt d-\operatorname{dist}(\cdot,S))^+$. Cubrimos salvo masa $\sqrt d$ de cada ley por una misma unión finita de bolas de radio $\sqrt d/2$, disjuntándolas por orden. Unimos dos celdas si distan menos de $2\sqrt d$. Para toda subfamilia en el primer lado su masa excede la de su vecindad en el segundo en a lo sumo $2\sqrt d$. Se puede enviar por las aristas masa al menos $1-3\sqrt d$ con cada capacidad de celda dada por su propia masa. En efecto se maximiza el flujo en el grafo finito, con fuente de arcos a las primeras celdas, aristas de capacidad dos y arcos desde las segundas al sumidero. No hay camino residual de aumento. Las primeras celdas alcanzables desde la fuente tienen todos sus vecinos alcanzables, las demás reciben toda su capacidad y las segundas alcanzables la envían toda al sumidero. No hay flujo positivo desde una primera no alcanzable a una segunda alcanzable. El costo de masa faltante es por lo tanto el de fuera de las bolas del primer lado más el exceso de las primeras alcanzables sobre los vecinos. Acoplamos en cada arista las leyes condicionales y completamos por producto de restos normalizado. Fuera de masa $3\sqrt d$ la distancia es $\le4\sqrt d$.

Con esa construcción y $d=C(n')^{-e}$ acoplamos las leyes condicionadas, tras igualar en lo posible los indicadores $A_n,A_*$. En la parte de ausencia común y en los restos se usa cualquier acoplamiento con las marginales correctas. El costo de fallo para (3) es $O(z'\sqrt d)$ y la distancia en el acierto se multiplica a lo sumo por $8\sqrt b$ al reanclar en cero y restaurar las unidades de $n$. Esto basta con la elección de $\theta$.

Si $n'>N$, tenemos $z>1/(4\sqrt b)$. Aplicamos [222, (1)] con escala $n$, índices $-z,0$ y una consulta del átomo en $[-8b,8b]$. Se centra añadiendo $z\,\mathrm{id}$ a cada perfil, como en [237, §2]. El error $n^{-10\gamma}$ y fallo $C n^{-4\gamma}$ sirven para (3). En ambos casos se completa el acoplamiento con los ambientes por leyes condicionales regulares, pues las marcas y alturas se codifican en espacios borelianos estándar. El procedimiento sólo requiere acoplar una escala cada vez.

## 3. Átomos de las celdas y módulos del horizonte

Sea $J=b^8$, y $I_j=(j/J,(j+1)/J]$ una celda de la partición. Por [215, §4], un extremo determinista no pertenece a $F$ casi seguramente. La presencia equivale a un incremento positivo de $U-L$. El número de sitios de la celda es $k=n/J+O(1)$, entero, y para $n$ grande $1\le k\le N$. El costo marginal de desacuerdo entre las probabilidades de presencia es por [237, (2)]
$$
       C\big(\sqrt{k/N}\ k^{-e}+z\sqrt J/n\big).                 \tag{4}
$$
Para el término de redondeo se usa que $1-S_*(x)$ tiene derivada $\Pi(x)\le C/\sqrt x$ por [239, §2], con $x$ entre $k/N$ y $n/(JN)$. Las masas continuas positivas en una celda y menores que $h$ tienen probabilidad $\le z h$, por la representación como $2(M-Q)^+$ con $Q$ exponencial de tasa $2z$ independiente del máximo futuro $M$ medido desde la punta izquierda.

Para el paso de (3) a los indicadores necesitamos módulos en presencia. Para $0<\lambda\le1$ y $h>0$ escribimos $\mathcal M(\lambda,h)$ para el fallo de que todas las oscilaciones de $P$ en distancias $\le\lambda$ en $[-8b,8b]$ sean $\le h$. En la representación de [236, §2] iniciada en $-8b$ con $l=z$, para todo valor del exceso inicial $Q$ los módulos están dominados por una constante veces la suma de los módulos de dos brownianos estándar y $A\lambda$. En efecto el aumento de un máximo en un intervalo es a lo sumo la oscilación del proceso en ese intervalo. Además para $A_*$ es necesario que $Q$ esté bajo el máximo $M$ de uno de esos brownianos con deriva $z$ en duración $16b$. Por integración en $Q$, Cauchy–Schwarz y reflexión en una malla, para $h\ge C A\lambda$,
$$
      \Pr(A_*\cap\mathcal M(\lambda,h))
            \le C_A z b\big(1+b/\lambda\big)^{1/2}
                                            e^{-c h^2/\lambda}.  \tag{5}
$$
Usamos $\Pr(Q<M\mid M)\le 2z M$ y $\|M\|_2\le C_A b$. La representación vale para $0<z\le A$ por [220, §2]. Pedimos el módulo con $(\lambda,h)=(2b^{-8},b^{-3})$ y con $(n^{-1/4}, b^{-180})$. Los dos fallos en $A_*$ cuestan en conjunto $\le C_A z b^{-160}$ para $n$ grande.

En el acierto de (3) y de esos módulos, si una celda tiene presencia continua y no discreta, ocurre $A_*$. Hay presencia grande en ambos lados. En las dos puntas de la celda se puede comparar con los sitios enteros inferiores de la malla a distancia $\le1/n$, por lo que la masa continua en ella es $\le C b^{-180}$. Para estimar el desacuerdo contrario se usa (4) y la identidad de probabilidades de [236, (6)]. Sumando sobre $16bJ$ celdas, el fallo total es $\le C_A z b^{-150}$, ajustando la constante. La cota es sobre indicadores de masa estrictamente positiva, incluso para la mínima masa discreta.

## 4. Tiempo bilateral

Volvemos a $n'=16bn$ y tomamos
$$
       a'=(n')^{2/3+1/96},\qquad
        V'=\{ Z_{3bn}(-3bT)>Z_{-3bn}(3bT)\}.
$$
Por [238, (1)] con $\epsilon=1/24$ y caja de tamaño $n'$ con constante dos, pedimos los dos controles de ese resultado en $A_n\cup V'$. Cada evento es un testigo determinista en la caja. Para $n'\le N$ el costo es $C_p z\sqrt{16b}\,(n')^{-p}$ para cada $p$.

Justificamos el uso cuando $n'>N$ puede superar todo múltiplo fijo de $N$. En ese caso $n'\le N^{1+1/20}$ para $n$ suficientemente grande según $A$, y $z\sqrt{16b}\ge1$. Basta probar una excepción ordinaria de cualquier potencia en $n'$. En [238, §2] localizamos directamente por [217, (1)] en la malla y con el grado ampliado. El cambio de centro de los orígenes es $O(n'/\sqrt N)=O((n')^{1/2+1/40})$, que cabe en el radio pedido. En [238, §3] el costo de cambiar el centro en (4) es ahora $\le3\delta a'=O(M (n')^{1/6+1/96+1/40})$ con $M=\sqrt\ell$. Esto sigue siendo menor que el umbral $M(n')^{1/3+1/24}$. Los restantes ensayos de semilla y del Poisson compensado de [238, §§3–4] usan los relojes ordinarios sin condicionar. Al pasar entre tiempos sigue valiendo $\ell|w-1|\le C M$. Se obtiene el costo afirmado también aquí. No se necesita extender la afirmación de momentos de esa nota a la caja mayor.

Por orden de $Z$ en ambas variables, si hay un cambio en la caja central, los dos puntos de $V'$ lo detectan. Queda margen para una marca en un borde de la caja. En el acierto de transporte $V'$ implica $A_n$, pues ambos niveles están encerrados por los valores en $-8bn,8bn$ a tiempo cero por [238, (1)]. Ningún testigo se elige mirando la realización.

Si ocurre $A_n$, la segunda cota de [238, (1)] nos da, para $|t|\le 2b$ y $|i|\le 2bn+1$,
$$
 \left|\left(\frac{h_i^\pm(Tt)+\rho i-wTt}D\right)_{\pm}
                             -P_n^0(\lfloor i-nt\rfloor/n)\right|
                 \le C(n')^{1/3+1/24}/\sqrt n .
$$
El error es $o(b^{-100})$. Por (3), el segundo módulo de §3 y la distancia de a lo sumo $2/n$ por redondeo se sigue (2), también interpolando. En el acierto el evento $A_*$ coincide con $A_n$.

## 5. Todos los cortes

En el caso de $A_n$ se tiene la banda de [224, §3] con $n,T$ en lugar de $N,H$ y $d=\lceil2a'\rceil$,
$$
       Z_{\lfloor j-nt\rfloor-d}(0)\le Z_j(Tt)
                                  \le Z_{\lfloor j-nt\rfloor+d}(0)
                         \qquad (|t|\le3b,\ |j|\le3bn).
$$
Se sigue de la primera línea de [238, (1)] en la caja ampliada. El razonamiento es de orden y conserva ambas lecturas laterales. Un aumento en espacio entre $j-1,j$ obliga a uno en la unión de sus bandas en el corte inicial ampliada para incluir el intervalo entre ambas. Una caída en tiempo implica el mismo hecho usando las dos lecturas en ese tiempo. Recíprocamente, si hay aumento inicial en $k$, en el corte de tiempo $t$ lo detecta la diferencia entre los sitios $\lfloor k+nt\rfloor\pm(d+3)$. En la columna $j$ lo detecta la diferencia entre tiempos normalizados $(j-k\pm(d+3))/n$. En las aplicaciones inversas se exigen sólo posiciones o tiempos predichos dentro de $[-2b-1,2b+1]$, por lo que esos ensayos caben en la banda para $n$ grande.

Estos argumentos dan errores a lo sumo $(2d+6)/n=o(b^{-8})$ al identificar cualquiera de los cortes centrales con la imagen de $F_0^n$. Para comparar con $F$ se usan las celdas de §3 en el intervalo $I$. Las coordenadas de referencia que se consultan tienen módulo $\le4b+2$, lejos de los bordes de $I$. La coincidencia de los indicadores en cada celda cuesta en posición a lo sumo $b^{-8}$. Resulta (1). En ausencia de $A_n,A_*$, el control con $V'$ ya excluye todo cambio en la caja central y la definición de $A_*$ excluye el soporte continuo requerido, salvo extremos deterministas nulos. Sumando las excepciones se tiene el costo de §1.

## 6. Dependencias

Se retoma la idea de restringir la medida a una ventana mayor del [tomo IX, caps. 197 §2 y 199 §1](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7, [dictámenes §§5, 7 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. Aquí la ventana puede crecer como potencia. El error relativo de [237] y el transporte bilateral de [238] permiten mantener el factor $z$ en un acoplamiento ordinario y en los soportes de todos los cortes. El uso de [220] se restringe a su §2, identidad browniana a $z>0$ fijo en cada aplicación. No se aplica su comparación discreta para separaciones por debajo de su umbral.
