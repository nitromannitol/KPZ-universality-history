# Revisión adversarial de [220] · Las dos leyes por unidad

**14 de diciembre de 2026. Dictamen favorable.** Revisé [220](220_dos_observaciones_por_unidad.md), SHA-256 de prefijo 89e888bc1db0595e. Se sostienen (2)–(8), incluido el acoplamiento de **ambas leyes de Palm con un único perfil de referencia**. El objeto común es el perfil visto desde una unidad. El argumento no impone que las dos muestras discretas procedan de los mismos relojes, ni que los dos cambios de medida conserven una misma realización ordinaria del horizonte antes de reanclar. No encontré una brecha en el alcance afirmado.

## 1. Orden, intensidad y convenio en la marca

En [212, §§1–2](212_horizonte_estacionario_en_ventanas_polinomicas.md), 56b885fad598cf51, los índices $-l,0$ representan $r+\delta,r$, en ese orden. Se tiene $\delta/\sqrt{\ell}=l\sqrt{2/n}$. La diferencia absoluta de pendientes puede ser grande. Basta la pequeña separación relativa con $l\le A$ fijo. Por [211, (1) y §2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, y [218, §3](218_transporte_en_la_escala_de_euler.md), 615beeae259766aa,
$$
 \omega_i=\eta_i^{r+\delta}-\eta_i^r\ge0,\qquad
 d(u)=f(\eta_0^{r+\delta}(u-))-f(\eta_0^r(u-))\ge0
$$
en las marcas de cero, con $f(z)=1+\max(z,0)$ y $d=0$ fuera de esas marcas. Por tanto $\mathbb E\omega_i=\delta$ y la media de la corriente de discrepancias en duración $T$ es $T\Delta v$. Esta última igualdad sale también por telescopado de las dos corrientes. Los dos apoyos de [218, (3)] dan
$$
 0\le\Delta v-c\delta\le(c_{-l}-c)\delta\le C_A c\,n^{-1/2}\delta .
$$
Quedan $\Delta v>0$ y (3) por $Hc=n$ y $n\delta=2lD$. Conservar el factor $\delta$ evita deteriorar el error relativo cuando $l$ baja a cero.

La estacionariedad conjunta alcanza a los gradientes, las marcas y los incrementos espacio-temporales. Las alturas ancladas en $(0,0)$ sólo intervienen por diferencias. Para una prueba acotada no negativa el valor esperado de la suma marcada define una medida invariante y finita en compactos, dominada por $\|\psi\|_\infty\Delta v$ veces Lebesgue. Así en (2) se puede variar la longitud **de muestreo** y su denominador, conservando $H$ dentro de $Y$. La marca se pesa según el estado previo y el ancla usa el estado posterior. El test puede consultar pasado y futuro, sin exigir que sea previsible.

## 2. Horizonte, reflexión y ocupación

Comprobé [Busani, Seppäläinen y Sorensen, definición D.1, (D.1) y observación D.2, p. 63](https://arxiv.org/pdf/2203.13242#page=63). Las entradas independientes son $f=B-W-2l\,\mathrm{id}$ y $g=B+W$, con varianza dos por unidad. La primera salida es $f$ y la segunda le añade el incremento del máximo pasado de $g-f=2(W+l\,\mathrm{id})$. La suma de $l\,\mathrm{id}$ en ambas componentes da las derivas $-l,l$ y exactamente el par $L,U$. Por [215, §4](215_igualdad_exacta_de_dos_equilibrios.md), 6aad5ec8b4fae4f6, el exceso $Q(s)$ tiene tasa exponencial $2l$. Depende sólo de incrementos anteriores al corte. Su estacionariedad da $\mathbb E[A_l(b)-A_l(a)]=l(b-a)$.

Para comprobar el núcleo de §2, a punto final libre $z>-a$ y sin deriva la densidad con mínimo por encima de $-a$ es
$$
             p_h(z-q)-p_h(z+q+2a).
$$
Se anula en la frontera móvil $z=-a$. Al derivar en $a$ a $z$ fijo y luego poner $z=y-a$ sale $2(q+y+a)p_h(q+y+a)/h$, con jacobiano uno. La inclinación de deriva usa $z-q=y-a-q$. Tras multiplicar por la densidad estacionaria, el factor común es $2l\exp(-l(q+y)+la-l^2h/2)$, también para el átomo en $a=0$. El resto es simétrico en $q,y$ en cada parte. A tiempo positivo fijo, la probabilidad de que el punto final coincida con el mínimo es nula. El balance conserva así cada marca de regulador en la inversión de una partición. La factorización de los núcleos a ambos lados del corte y la continuidad identifican las dos trayectorias condicionalmente independientes con sus reguladores para casi todo $q$.

En el argumento de Itô conviene explicitar una convención cuando $I$ empieza en $a<0$. Se usa como ruido $W(a+u)-W(a)$ y se incluyen al inicio los incrementos anteriores a $a$, que determinan $Q(a)$. El regulador relativo queda adaptado. No se exige independencia entre $W(a)$ y los incrementos futuros del browniano anclado en cero. Como $dA_l$ se concentra en $Q=0$, la derivada $-1$ en cero produce $-dA_l$ y el término de segundo orden lleva $1/(2\epsilon)$. Con $g_\epsilon(q)=(\epsilon-q)_+^2/(2\epsilon)$, las cotas de §2 para la deriva y la martingala se siguen de $|g_\epsilon'(Q)|^2\le\mathbf1_{\{Q<\epsilon\}}$ sobre el semieje.

La convergencia uniforme en probabilidad de primitivas al límite continuo permite probar la convergencia de las integrales con integrando aleatorio continuo por subsucesiones casi seguras. La segunda norma de las masas da integrabilidad uniforme. Condicionado en $Q(s)<\epsilon$, cada regulador $(M-q)^+$ difiere del correspondiente a inicio cero en a lo sumo $\epsilon$. El paso a cero deja independientes las dos mitades, pues se pueden usar dos ruidos independientes para las reflexiones desde cualquier $q$ y los incrementos de $B$ son independientes del sesgo. Hacia el pasado, el incremento de $Q$ es entonces $M_{-}-W_{-}-l\,\mathrm{id}$ y el de $A_l$ es $-M_-$. De ahí que $2M_-$ aparezca en la **primera** componente. Hacia adelante aparece $2M_+$ en la segunda. El factor $2$ de $d(U-L)$ y el límite $\Pr(Q<\epsilon)/(2\epsilon)\to l$ dan $2l|I|$. La identidad de probabilidades sobre perfiles continuos se obtiene por pruebas continuas en compactos y vale por tanto para pruebas borelianas acotadas. Todo este paso es exacto para cada $l>0$.

## 3. Transferencia a la ley ponderada

La resta entre $Y_{0,0}$ y las componentes de [218, (1)] es exactamente $l(i/n-t)$. El paso a $l(x-t)$ cuesta $\le A/n$. Para [218] sirven $B\ge\max(2,A,b+3)$ fijo y $\epsilon=1/12$, pues $5e<1/12$. En [212, (1)] la lista determinista de dos índices y los argumentos $|x-t|\le2b+6$ quedan en el dominio para $n$ grande. Se adjunta toda la evolución por su ley condicional dado el perfil del corte, conservando su ley bilateral. Esto da (7). En [216, (2) y §5](216_momentos_uniformes_del_equilibrio.md), 3cf4a1d695351cec, se puede usar grado $\nu+2$ para $O_b(n)$ sitios y $\ell_{-l}\asymp\ell$. El desplazamiento del centro espacial dividido por $D$ es $O_b(l)$. Junto con [218, (1)] se obtienen momentos ordinarios de todo orden para los supremos y las masas de §3.

En espacio, la masa en $j/n$, $1\le j\le n$, es $\omega_j(0)/D$. Promediar el test reanclado y dividir por $n\delta/D$ reproduce el sesgo espacial. En tiempo la masa en $u/H$ es $d(u)/D$, con media total $H\Delta v/D$. La medida de referencia temporal es la imagen por reflexión de $d(U-L)$ en $[-1,0)$, sin problema de extremos por continuidad. El ancla se traslada a $-s'$ y el perfil se sigue evaluando en $x-t$. En particular para $x=0$, $t>0$, la segunda componente menos la primera es no positiva, como $Z_0(u+Ht)-Z_0(u)$. La inversión se aplica una sola vez.

Sea $R$ el supremo de la diferencia de las primitivas en valor absoluto. Por (7) y la tercera norma en su fallo, $\mathbb E R\le C(n^{-5e}+n^{-6e})$. El lado izquierdo de (8) se acota por
$$
 \frac{2J\,\mathbb E R+|m_\alpha-m_\beta|}{m_\alpha}
       \le C\big(n^{e-5e+e}+n^{-1/2}\big)\le Cn^{-3e}.
$$
Se divide por las medias, incluso si la masa de una realización se anula. El producto de las restricciones normalizadas en cada celda de mínimo positivo da una elección medible. Tras integrar sobre la realización ordinaria, las dos masas residuales globales son iguales a la mitad del lado izquierdo de (8). Pueden acoplarse por producto normalizado aunque los restos por realización difieran. Esto da las marginales exactas.

## 4. Supremos y potencias

Para $P$ ordinario la malla gaussiana cuesta $O_b(n^e\exp(-c_b n^{e/3}))$ por reflexión, ya que las derivas están acotadas. Al ponderar la parte común basta dominarla por $\alpha((0,1])/m_\alpha$. Cauchy–Schwarz transforma el fallo de (7) y del módulo en $O_b(n^{e-9e/2})=O_b(n^{-7e/2})$. Sumados los restos, queda el fallo $O_b(n^{-3e})$.

Para $s=j/n$ se tiene $\lfloor n(x+s)\rfloor=i+j$ incluso con $x<0$. Para $s=u/H$ se resta el valor temporal en $s$ por la derecha. Las dos identidades de reanclaje son exactas. Como (7) es uniforme, incluye los valores a ambos lados del salto por límites laterales y controla la elección de la marca. En la interpolación espacial basta añadir $1/n$ a la distancia entre anclas, dentro de $2n^{-e}$. La codificación de [219, §2](219_soportes_y_cuatro_esperas.md), 60afbb69e4a05e5a, hace medibles las consultas y los supremos añadiendo los bordes del recuadro a las mallas numerables. Se entiende la medibilidad de los campos crudos en esa codificación.

El momento ponderado de orden $2p$ del error cuesta $O_{b,p}(n^e)$ por la segunda norma de la masa y el momento ordinario de orden $4p$ del campo ampliado, más los momentos uniformes de (4). En el fallo resulta un costo $O_{b,p}(n^{e/2-3e/2})$ al momento $p$. En el acierto cuesta $O_{b,p}(n^{-ep/3})$. Su suma da (5) para cada $1\le p<\infty$. Se puede desintegrar cada acoplamiento respecto del perfil continuo completo (4) y pegar ambos, sin elegir de nuevo el acoplamiento al variar $b,p$. Los mismos cuatro brownianos dan el cambio máximo $3l|x-t|\le6bl$ hacia $\mathcal P_0$.

## 5. Fuentes y límites del dictamen

Cotejé el [tomo IX de densidad fija](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, caps. 191 §1, 196 §§1–3 y 197 §§1–2, y los [dictámenes favorables §§5 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63. Consulta del 14 de diciembre. El cap. 196 usa $l>0$ y la identidad se verifica directamente incluso para $l>1$. Del cap. 197 basta la suma por traslación. Su estimación relativa bajo (CU) no entra, ni se traslada una tasa local interior al eje. No hay dependencia circular.

El acoplamiento vale para cada escala y cada par determinista en el rango indicado. El paso (8) pierde $1/l$. La prueba no cubre separaciones reducidas arbitrariamente pequeñas, un sesgo que cuente una vez cada evento o sitio, ni una selección posterior de las pendientes a partir de los relojes.
