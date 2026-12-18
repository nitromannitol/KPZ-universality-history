# Revisión independiente de [217] · Orígenes, corriente y varianzas

**14 de diciembre de 2026. Dictamen favorable a (1)–(5).** Revisé [217](217_origen_corriente_y_varianza_en_ventanas.md), primero con prefijo SHA-256 32da33626a616eb0 y luego 6fa2a83e64696512. La segunda versión precisa el centrado de la corriente y la referencia del tomo I. Tomé [216, (2)](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, como entrada bajo las hipótesis de su [dictamen](revision_216.md). Se utiliza la ley estacionaria ordinaria de esa nota. No encontré una brecha en las estimaciones. Preciso abajo el alcance de la comparación con la línea de densidad fija.

## 1. Semilla con piso y centro exacto

Por [208, (3)](208_forma_dual_y_curvatura_media.md), $A(c)=-r$ y $G(c)+rc=v$. En particular
$$
      T G(d/T)-Tv+rd=-T D(c,d/T)
$$
si $0<d/T<1$. Se aplica en $K/2\le d\le 2K$, donde $d$ es el número de avances, las columnas son $d+1$ y $\ell'=T/d\in[\ell/2,2\ell]$. A tamaño $K'=d$ en [60, §3](60_centro_fisico_y_topologia.md), con puntas de posición cero y tiempos cero y uno tras trasladar la columna de partida, el centro es exactamente $d g(\ell')=T G(d/T)$. La escala es $\sqrt{T}\,d^{-1/6}\asymp S$. Basta el grado $\nu+1$ para $d\le2\ell^\nu$ y $\ell$ grande. El control de momentos de [60] vale uniformemente en el rango con $d,\ell$ suficientemente grandes, pues una sucesión contradictoria con ambos tendiendo a infinito satisfaría sus hipótesis.

Para $d$ en el rango acotado restante también $K$ es acotado. Sólo en este caso se usa $T G(d/T)=T+O(\sqrt T)$, que se deduce de [208, (4)]. Si $\tau$ es la suma de $d$ exponenciales unitarias en la conexión más temprana, se tiene la minoración de $H^+$ por los cobros en la última columna posteriores a la llegada, de ley condicional $\operatorname{Pois}((T-\tau)_+)$. En efecto la marca de llegada es un tiempo de parada en los relojes conjuntos. La norma $L^q$ de la diferencia con $T$ se acota por $C_q(1+\sqrt T)+\|\tau\|_q$. Cuando $\tau>T$ la minoración vale cero. Para la otra dirección se usa el libre en $d+1$ filas y [113, (1)](113_colas_de_charlier_por_el_semigrupo.md). Esto da (3), pues $\sqrt T\asymp S$ en este caso.

El piso está en $H^+=\max(H,0)$ antes de restar el centro. Por [59, §2](59_transferencia_osbd.md), en acceso se tiene $H\ge0$ y por tanto $C=C^+$. Sin acceso $C=-\infty$ y $C^+=-Tv+rd$. Siempre $(C)_+\le (C^+)_+$. En ninguna comparación inferior de una semilla con el máximo estacionario se asigna el valor con piso a una pareja sin acceso.

## 2. Rangos exteriores de (4)

Para $d+1\le T$, el libre domina $H^+$ y su centro menos $Tv-rd$, dividido por $M$, es
$$
  -(\sqrt K-\sqrt d)^2
       +2\sqrt K(\sqrt{d+1}-\sqrt d)
       +O\big(\ell^{-3/2}(K+d)\big).
$$
En [208, (4)] basta tomar una pérdida menor que $1/2$ en los restos al desarrollar $v,r$. Fuera de $[K/2,2K]$ el primer cuadrado es $\ge(1-2\sqrt2/3)(K+d)$. El segundo término se acota por $2\sqrt K$. Resulta una pérdida $\Delta\ge c_0 M(K+d)$ para $K,\ell$ grandes, incluso si $d=0$. Con $K$ acotado se conserva una pérdida $\ge c_0 Md$ si $d$ es grande. Si ambos están acotados, el centro libre dista de $Tv-rd$ en $O(M)$ y su escala es $O(M)$.

En efecto, [113, (1)] da una cola superior $C\exp(-c u)$ en unidades $s=\sqrt T(d+1)^{-1/6}$ alrededor del centro libre. La corrección de una unidad al pasar de la partícula $X_1$ a la primera fila RSK se absorbe porque $s\ge1$. Tras la pérdida, integrar la cola sobre el exceso positivo da norma a lo sumo $C_qs\exp(-c\Delta/(qs))$. Para $K$ grande se usa $s\le M\sqrt K$ y $\Delta/s\ge c_0\sqrt K$, que absorbe la razón $K^{1/6}$ entre $M\sqrt K$ y $S$.

Si $d+1>T$, se prolonga el libre hasta duración $d+1$ en los mismos relojes. Entonces $d\ge1$ y, por $-r\ge3M/4$ para $\ell$ grande,
$$
          Tv-rd-3(d+1)\ge Md/2 .
$$
Su escala $(d+1)^{1/3}$ es $O(T^{1/3})=O(S)$ hasta $d\le4T$. Esto cubre también el cambio de régimen junto a $T=d+1$. El rango central queda resuelto por (3) y $D\ge0$.

## 3. Localización de todos los orígenes

Por [208, §1] el avance máximo accesible hacia $(k,T)$ es una variable de ley $\operatorname{Pois}(T)$ y siempre se puede permanecer en $k$. Existen ganadores y el máximo de sus radios es medible y finito. La comparación de [211, (5)](211_oscilacion_ordinaria_y_origen_estacionario.md) es determinista y sólo exige el entero $k$ como destino, sin requerir $k=K$. Si $i\ge a=b$ gana en $k$, o si $i\le a=-b$ gana allí, los pares $(i,k),(a,k+a)$ están cruzados o tienen origen común. Con acceso de ambos se obtiene por intercambio
$$
 H(i,k)+H(a,k+a)\le H(a,k)+H(i,k+a).
$$
Se garantiza así el acceso de los pares nuevos. Usando la misma entrada en el origen $i$ al comparar ambos destinos se obtiene exactamente el signo y el término $ra$ de §3. El único acceso que se pide por separado es el de $a$ a $k+a$, de avance $k\le T/\ell$, con fallo $\le C\exp(-c_0 T)$. No se une en los orígenes ganadores ni se condiciona en su elección.

Para $W\le b\le K/4$ se aplica [208, (6)] con $\delta=\max(c,d/T)$, $d=k-a$ o $d=k$. Las razones respecto de $c$ están entre $1/2$ y $2$. Se obtiene, para $\gamma=1/1000$ y $P>\nu+1$,
$$
 T D(c,d/T)=M(\sqrt d-\sqrt K)^2(1+O(c^\gamma))
                     +O(M K c^{\gamma+2P}).
$$
El error aditivo es $o(M/K)$ uniformemente por $K\le\ell^\nu$. Para $d=k$ el término principal es $O(M/K)$ y para $d=k-a$ es al menos una constante por $M(b-1)^2/K$. La separación es de orden $M b^2/K=4 S(b/W)^2$. Las fluctuaciones de las dos semillas tienen norma $O_q(S)$ por (3), y la diferencia espacial centrada a la salida tiene norma $O_q(M\sqrt b)=O_q(S\sqrt{b/W})$ por [216, (2)] y traslación. Markov da potencias $(b/W)^{-2q}$ y $(b/W)^{-3q/2}$, respectivamente. El fallo del acceso también satisface (5) en esta ventana.

Para $b<W$ basta ajustar la constante. Para $K/4<b\le C_* K$ se usa monotonía con $\lfloor K/4\rfloor\ge W$ para $K$ suficientemente grande. Los $K$ acotados en estos rangos dan $b/W$ acotado. Para $C_*K\le b\le2T$ sólo puede ganar lejos un origen negativo. Con $a=-b$, $d=k+b$ y $C_*$ grande, los dos casos exteriores anteriores dan una pérdida $\ge c_2 M b$ con escala $\le C M\sqrt b$. Así $\Pr\{C(a,k)>-c_2 M b/2\}\le C\exp(-c\sqrt b)$. La otra semilla tiene avance $k$ y $T D(c,k/T)\le C M$, usando para $K$ acotado [208, (4)]. Al comparar con $M b$, su fluctuación de escala $S$ y el incremento de salida de escala $M\sqrt b$ dan $O_q(b^{-q})$ por momentos de orden al menos $2q$, aumentando $C_*$ o ajustando las constantes para $b$ acotado. Basta grado $\nu+2$ en [216] para $b\le2T$. Si $b>2T$, el cono debe alcanzar avance $\ge k+b$, de probabilidad $\le e^{-c b}$. Se obtiene (5) y, al integrarla con $q>p$, la cota de $O$ en (1).

## 4. Momento del tránsito característico

En el acceso de cero a $k$ la parte negativa de $Y$ se domina usando (3) y $T D(c,k/T)\le C M$. En el fallo sirve $Y\ge X_k-Tv$. Los relojes futuros son independientes del perfil del corte cero y el costo en norma $p$ está acotado por $C_p(M\sqrt K+T)e^{-c T/p}$.

Para $d=k-i>4T$ la contribución positiva requiere que el cono alcance $d$, de probabilidad $\le e^{-c d}$. A toda distancia se puede sumar la norma de cada gradiente usando [216, (2)] sólo en longitud uno. El premio con piso está dominado por la cuenta de todas las marcas en esas $d+1$ columnas. En consecuencia el supremo positivo de las contribuciones de estos orígenes tiene norma $p$ a lo sumo
$$
 C_p\sum_{d>4T}\big(Md+(d+1)(1+T)\big)e^{-cd/(2p)}\le C_p S .
$$
Basta Hölder sin independencia. Es importante retener el indicador de acceso al sumar sobre $d$.

En $d\le4T$ se usa $I$ sólo si existe un ganador **global** en este rango. Entonces $|I|\le O$ y $Y=X_I+C(I,k)$. Para $|I|\le W$ la norma del máximo de $|X_i|$ es $O_p(M\sqrt W)=O_p(S)$. Para $2^{j-1}W<|I|\le2^jW$ se obtiene por Hölder y (5) una cota
$$
       C_{p,q}M\sqrt W\,2^{j/2}2^{-jq/(2p)} .
$$
Es sumable con $q>p$. Los radios no enteros se redondean hacia arriba en los máximos y se usa $\lfloor b\rfloor+1$ para $|I|>b$. Hasta el último anillo que corta $|I|\le5T$ basta el grado $\nu+2$ en [216].

Para el centro del premio, en $|i|\le WR/8$, $R=K^\epsilon$, la consulta $(i/W,0;0,1)$ de [209, (2)](209_campo_en_tiempos_fisicos.md) recupera exactamente $i,k$ con el mismo centro. Para $K$ grande $WR=o(K)$ y la cantidad de índices es $O(K)$. El supremo de $L(x,0;0,1)_+$ sobre la recta tiene todos los momentos por [183, (2)](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), ya que la parábola domina el término aleatorio de crecimiento logarítmico. Si $E$ es el fallo del acoplamiento, la cota de la contribución del máximo restringida a $E$ es, por (4),
$$
 C_m S K^{1/m}\Pr(E)^{1/p-1/m}
       \le C_m S K^{1/m-100\epsilon(1/p-1/m)} .
$$
Basta $m\ge\max\{2p,p(1+100\epsilon)/(100\epsilon)\}$. El control se aplica al máximo completo de los relojes, de modo que no hay requisito de independencia con el origen ganador.

Para los anillos restantes, $2^{j-1}WR/8<|I|\le2^jWR/8$, se usa (4) en los índices con $0\le d\le4T$. Multiplicando la norma $2p$ del máximo por la raíz de orden $2p$ de la probabilidad del anillo resulta la cota
$$
     C_{p,q}S\left(W R^{1-q}\right)^{1/(2p)}
                         2^{-j(q-1)/(2p)} .
$$
Sirve $q>1+2/(3\epsilon)$, fijando primero el exponente de [209] y después los momentos de los demás lemas. La serie converge sin factor dependiente de la cantidad de anillos, incluso para $\ell$ mucho mayor que cualquier potencia de $K$. Para $K$ acotado se usa $R=1$, queda $W$ acotado y (4) cubre el centro directamente. Se obtiene (1).

## 5. Dos varianzas en el régimen conjunto

En [212, (1)](212_horizonte_estacionario_en_ventanas_polinomicas.md) se pide sólo $\xi=0$, $x=1$. Allí $D=M\sqrt{n/2}$ y $G_0(1)$ tiene varianza dos, de modo que $A_n=X_n/(M\sqrt n)$ se compara con $Z=G_0(1)/\sqrt2$ de ley normal estándar. En el acierto,
$$
       |A_n^2-Z^2|\le C n^{-5e}(|A_n|+|Z|).
$$
El fallo cuesta $O(n^{-9e/2})$ en esperanza de la diferencia absoluta de cuadrados, por Cauchy–Schwarz y la cota de cuarto momento de [216]. De aquí sale en particular el exponente $4e$. Para el tránsito se usa exactamente
$$
 \frac{h_0(\ell n)-h_0(0)-\ell n v}{M\sqrt n}
       =-\frac{X_n(\ell n)}{M\sqrt n}+\frac{Y}{M\sqrt n}
                  \qquad(K=k=n).
$$
El primer término tiene ley $-A_n$ por estacionariedad. El segundo tiene norma $p$ de orden $n^{-1/6}$ por (1). La diferencia de segundos momentos cuesta $O(n^{-1/6})$ sin ninguna independencia entre ambos. Las medias son cero por [211, (1) y §2]. Las varianzas crudas de la corriente y la corriente centrada son iguales. Esto prueba (2) con $\alpha=\min(4e,1/6)$, ampliando la constante para $n$ acotado por (1) y [216].

Para los momentos absolutos de orden $p\ge1$ funciona la misma estimación con el factor $p(|u|+|w|)^{p-1}$ al comparar $|u|^p$ y $|w|^p$. Para $0<p<1$ basta la cota de la diferencia por $|u-w|^p$. La afirmación sobre momentos gaussianos se refiere a las dos variables centradas y normalizadas que ahora se detallan en §1. Se toma $n\to\infty$ con $n\le\ell^\nu$ y $\nu$ fijo. No se intercambian estos límites con el de la varianza por sitio a pendiente fija.

## 6. Procedencia

Consulté el 14 de diciembre de 2026 el [registro superior](../../REGISTRO.md), el [índice](../../avances/objetivo_2/README.md), el [tomo I, caps. 1 §5.2, 2 §1 y 26 §1](../../avances/objetivo_2/manuscrito_equilibrio.md), prefijo SHA-256 2e10e3e000ea06df, y su [revisión, §§1 y 18](../../avances/objetivo_2/revision.md), 4621712557d473e9, favorable bajo las hipótesis interiores. Allí se transporta el perfil de entrada y se usa (CU) en compactos interiores. En [217] se descompone por el perfil de salida. El argumento es algebraico y los costos se justifican con las notas del eje. Se conserva el insumo puntual de la ley auxiliar en [216, §5], con constantes para esa dirección fija. No hay extrapolación hacia $c\downarrow0$ de una tasa interior, dependencia de una estimación previa de $\chi(r)$ ni uso de una ley sesgada por masa o eventos.
