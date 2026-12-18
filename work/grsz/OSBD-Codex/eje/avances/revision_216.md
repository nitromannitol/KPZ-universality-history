# Revisión adversarial de [216] · Momentos de la oscilación en equilibrio

**14 de diciembre de 2026. Dictamen favorable.** Revisé [216](216_momentos_uniformes_del_equilibrio.md), versión 3cf4a1d695351cec. Se sostienen (1)–(6) en los alcances indicados. La recurrencia para (1) se cierra con primera media. Para (2) se usa una sola ley auxiliar fija con cola positiva y el orden entre pendientes. No encontré una dependencia circular ni una pérdida de potencia pendiente. Preciso abajo los grados necesarios y el uso de la ley auxiliar.

## 1. Desplazamientos, apoyos y momentos de semilla

El rango de (1) exige $n\ge64$. Con $\theta=uk-\lfloor uk\rfloor$, se tiene arriba $w=-u+(y-n+\theta)/k$ y abajo $w=u+(y-\theta)/k$. En ambos casos el error frente a $\mp u$ es $\le(Ln+1)/k\le u/32$. Así $31u/32\le |w|\le 33u/32\le 33/256$. Todos los avances $m=y-a$ son positivos y comparables con $k$.

Sea $n\le\ell^{\nu'}$ con grado fijado antes de las pruebas. Para $d=c(1+w)$ y $\delta=\max(c,d)$ las direcciones están en $[\delta/2,\delta]$ y
$$
       |d-c|\ge(31/32)c^{1+\nu'/2}\ge\delta^{1+P_0}
$$
para $\ell$ suficientemente grande, por ejemplo con $P_0=\nu'+2$. Por [208, (3) y (7)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, los apoyos de $P(a,\cdot)$ en $y$ son $r(c)-r(d)$. Se toman los apoyos de la función completa en $0<y-a<T$, evaluados en el tramo de prueba. Incluso en sus dos extremos son puntos interiores de ese dominio. La razón principal en módulo tras dividir por $uM$ es
$$
  \frac{|w|/u}{\sqrt{1+w}(1+\sqrt{1+w})}
      \ \in\ \left[\frac{248}{561},\frac{264}{223+16\sqrt{223}}\right].
$$
Un error relativo de módulo $\le1/8$ conserva la inclusión en $[3/8,3/4]$. El signo es el opuesto al de $w$. La concavidad encierra cada secante entre los apoyos de los extremos. Esto prueba (3) sin diferenciar el error de la forma.

Para cada par trasladado a origen cero, $K'=m$, $\ell'=T/m=\ell/(1+w)$. En [59, (1)](59_transferencia_osbd.md) las puntas $(0,0;0,1)$ representan las $m+1$ columnas de semilla, con centro $m g(\ell')=T G(m/T)$ y escala $\sqrt{\ell'}m^{1/3}\asymp M k^{1/3}$. El avance del centro es $m$. Sirve el grado $2\nu'+2$ en [60, (4)](60_centro_fisico_y_topologia.md) pues $m\le C_L n^{3/2}$ y $\ell'\asymp\ell$. La cota uniforme en cada momento del premio con piso cero antes de centrar se obtiene por sucesiones con $n,\ell\to\infty$. Para $n$ acotado se aumenta la constante de fallo, ya que $z\le\sqrt n/8$.

Se tiene $k^{1/3}/(un)\le C_L n^{-2/3}u^{-4/3}=C_L z^{-4/3}$. El momento de orden $q$ ya da fallo $O_{q,\nu'}(z^{-4q/3})$. La falta de acceso tiene probabilidad $\le2^m e^{-T/2}\le e^{-T/4}$ para $\ell$ grande. En acceso el piso coincide con el premio crudo. La unión sobre las seis parejas da (4) para cada $n,z$ determinista. La prueba no necesita un acierto común para todos los valores de $z$.

## 2. El signo de la recurrencia

Para $x<y$ y $a$ con acceso a ambos destinos, sea $\Delta X=X_y(T)-X_x(T)$ y $\Delta C=C(a,y)-C(a,x)$. La comparación de [211, §4](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, tiene dos lecturas.

* Si gana $i\le a$ en $y$, las parejas cruzadas $(i,y),(a,x)$ dan las conexiones ordenadas y $H(i,y)-H(i,x)\le H(a,y)-H(a,x)$. Reutilizando $i$ en $x$ resulta $\Delta X\le\Delta C$.
* Si gana $i\ge a$ en $x$, se cruzan $(a,y),(i,x)$ y se reutiliza $i$ en $y$. Resulta $\Delta X\ge\Delta C$.

El término $r(y-x)$ se suma en ambos lados. Para $i=a$ basta reutilizar el origen. Así se incluyen todos los empates y el origen elegido no introduce una prueba adicional de acceso.

En $[0,n]$ el exceso permitido para la primera comparación es a lo sumo $(3/4+1/16)unM=13unM/16$ arriba y la minoración es $-13unM/16$ abajo. Una desviación estricta fuerza por tanto la ubicación indicada de todos los ganadores de $n$ o de cero, respectivamente. En $[n,n+Ln]$ se obtiene el incremento positivo y en $[-Ln,0]$ el negativo, en ambos casos de módulo al menos $(3L/8-1/16)unM>(L/4)unM$. En particular $X_0(T)-X_{-Ln}(T)$ tiene la ley de $X_{Ln}$ por traslación, con la misma orientación. Como $L=256$, el nuevo umbral es $4zM\sqrt{Ln}$. Esto da (5) para cada signo, sin condicionar en (4).

Para $m=\lceil p\log_4 z\rceil$ se tiene $u_j=4^{-j}u$, $z_j\ge1$, $z_m\ge z^{p+1}$ y $n_m\le Lnz^{4p}\le L n^{1+2p}$. Se elige $\nu'>(1+2p)\nu+1$ para los bloques y después el grado de las semillas ya indicado. El residuo por [211, (2)] es $O_{\nu'}(z^{-1-p})$ y los fallos suman a lo sumo $C_{p,\nu'}z^{-p}/(1-4^{-p})$. También vale con cero pasos si $z=1$. Ninguna estimación de gradientes de orden superior al primero interviene en este cierre.

## 3. Orden y fuente de la cola positiva

Cotejé el [tomo III de densidad fija](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, caps. 55, 60 y 63 §§1–4, y sus [dictámenes §§3, 8, 11 y 37](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3, favorables. La forma $g$ de ese tomo es $G$ de [208, (2)–(3)]. El $r_*$ local de [216] es $-G'(1/2)$, estrictamente interior al intervalo del cap. 60. Se eligen un compacto con margen y $\delta$ fijo en el cap. 63. El cociente corregido en (LocalExp) es $T C_*^{-1/2}(C_*^{(3/2)^k-1})^{1/2}$. En (LateralesExp) a $n=1$, $S_1=h_0-h_1=\eta_1$ y $\min(z^2,z)=z$ para $z\ge1$. Con $B\ge r_0^+$ fijo se obtiene la cola superior de §5 por traslación. La medida es de sitio y tiempo ordinarios. El capítulo 63 usa los controles afines y de velocidades de 61–62 y el paso al equilibrio de [A]. Es anterior a la identificación de la varianza, al cierre de (CU) y a cualquier uso de [216].

La comparación de las tres pendientes requiere sólo un acoplamiento finito. Por [A, §§3.1–3.2](../../notas/A/OSBD_integrabilidad_bulk.md), 0ee03802ef56c913, con [revisión §83](../../avances/revision.md), 1714334f4b805f09, la desintegración de una ley minimizante por densidad da casi seguramente leyes minimizantes. Los caps. 55 y 60 identifican la densidad determinista y la ley entera integrable única para cada dirección. El orden con relojes comunes da, para cada comparación, $\eta_i^{r'}\le\eta_i^r\le\eta_i^{r_*}$. También sirve el promedio de [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md) aplicado a esa lista fija de pendientes. Lo que se extiende a $r_*$ es la construcción monótona de la ley, sin usar el rango de aproximación de perfiles de [212, (1)]. La cota positiva en $L^q$ usa la constante del único auxiliar fijo para todas las demás pendientes.

## 4. El cambio de escala y el máximo

Por [208, (4)], $r'=-M'+O(1/\ell')$ con $M'=\sqrt z M$ y $\ell'=z\ell$. Uniformemente para $z$ suficientemente grande se tiene $r'<r$ y $-r'\le2M'$. La orientación anterior y la igualdad $zM=\sqrt z M'$ dan (6). El orden se necesita por cada $z$ determinista.

Para $z\ge512^2$, $64\le N=\lfloor\sqrt z/8\rfloor\le\ell'$ y $N\asymp\sqrt z$. En la ley de $r'$ la exclusión de $\sum_{i=2}^N(\eta_i^{r'})^+>NM'$ cuesta $\le C_q(M')^{-q}$ por la desigualdad triangular, sin independencia espacial. En el resto del suceso de (6) se obtiene $X_N^{r'}>(\sqrt z-3N)M'\ge5NM'$. El umbral de (1) a parámetro $\sqrt N/8$ es apenas $NM'/8$. Por tanto
$$
        \Pr\{\eta_1^->zM\}
           \le C_q\big(z^{-q/2}+z^{-q/4}\big).
$$
Se elige $q>4p$ para integrar. La cota vale incluso si $z$ supera cualquier potencia de $\ell$, porque en (1) el grado es uno respecto de $\ell'$. Las constantes no dependen de $z$.

Para $V=|X_n|/(M\sqrt n)$, $n\ge64$, la parte hasta $\sqrt n/8$ se integra usando (1) con exponente mayor que $p$. La restante satisface
$$
 \mathbb E[V^p\mathbf1_{\{V>\sqrt n/8\}}]
       \le \|V\|_{2p}^p\Pr\{V>\sqrt n/8\}^{1/2}
       \le C_{p,q,\nu} n^{p/2-q/4}.
$$
Aquí ya se controlan los gradientes en orden $2p$ y basta $q>2p$ para el fallo del bloque. Para $n<64$ la suma directa es suficiente. Trasladando se obtienen todos los incrementos y se amplía el grado para las distancias hasta $4\ell^\nu$. En cada semieje los $2^j$ intervalos diádicos de nivel $j$ cuestan en norma del máximo de orden $q>\max(p,2)$ a lo sumo $C M\sqrt n\,2^{-j(1/2-1/q)}$. La descomposición binaria de cada prefijo utiliza a lo sumo un intervalo por nivel, incluido el nivel cero para el extremo completo. La suma geométrica y la unión de los dos semiejes prueban (2).
