# Equilibrio y discrepancias de OSBD cerca del eje

**Del horizonte estacionario a las brechas entre sitios y entre eventos**

**Manuscrito de investigación · Tomo V · 14 de diciembre de 2026**

## Resumen

Estudiamos dos pendientes estacionarias próximas en un mismo ambiente de Poisson. Al acercar al eje la dirección de observación, la duración característica de un avance de columna diverge. Obtenemos la aproximación de los perfiles por el horizonte estacionario en ventanas polinómicas y la evolución de esos perfiles con un directed landscape independiente del corte inicial. La comparación incluye los átomos de igualdad exacta de los gradientes en un intervalo.

Una discrepancia ocupa ciertos sitios y se transfiere a la columna siguiente en ciertos instantes. Las dos observaciones tienen escalas distintas. Desde un sitio y un tiempo ordinarios sus soportes, en las unidades correctas, convergen a dos imágenes de un mismo conjunto aleatorio de tiempos de récord. Damos estimaciones relativas para la presencia y los perfiles en ventanas cuya probabilidad de ocupación tiende a cero, aun si es menor que toda potencia inversa del ancho de la ventana.

En la ley vista desde un evento, la brecha siguiente se aproxima en tiempo microscópico por un primer paso de una caminata de Poisson seguido de una espera exponencial. Determinamos el aporte de cada intervalo de escalas al momento crítico de orden un medio. Al ponderar la media por la intensidad, una corrección de la velocidad que tiende a cero puede multiplicar un logaritmo divergente. La conservamos con un resto de orden uno.

## Modelo, pendientes y escalas

**Evolución.** La marca de un reloj unitario en la columna $i$ cambia la altura a $1+\max(h_i,h_{i-1})$. Los relojes son Poisson independientes. La pendiente es la media del gradiente $\eta_i=h_{i-1}-h_i$. En un tiempo ordinario el perfil de gradientes es independiente de los relojes futuros. En el mismo ambiente se usan las leyes estacionarias ordenadas de [211]–[212]. Para la pendiente $r$ la corriente media por unidad de tiempo es $v(r)=\mathbb E(1+\eta_i^+)$.

**Forma dual.** Para $0<c<1$ tomamos $\ell=1/c$, la forma física $g$ de [Vol] y un apoyo superior $b_\ell$ de $g$ en $\ell$. Por [208] tenemos
$$
  G(c)=c g(1/c),\qquad
  r=-g(\ell)+\ell b_\ell,\qquad
  v(r)=\sup_{0<d<1}\{G(d)+rd\}=b_\ell .
$$
La dirección caracteriza el avance por unidad de tiempo físico. Se toma $\ell\to\infty$ y en toda ventana polinómica el grado $\nu\ge1$ queda fijo. El capítulo [209] transfiere el campo del primer tomo a las columnas $\lfloor Ks+2K^{2/3}x\rfloor$ en el tiempo físico $\ell Ks$, con la reflexión espacial correspondiente del paisaje.

**La pareja.** Para $\delta>0$ escribimos $h^+,h^-$ en pendientes $r+\delta,r$, respectivamente, y
$$
 \begin{split}
       Z_i(t)&=h^-_i(t)-h^+_i(t),\\
       \omega_i(t)&=Z_i(t)-Z_{i-1}(t),\qquad
       d(t)=Z_0(t-)-Z_0(t).
 \end{split}
$$
Ambas diferencias son no negativas. Se ancla cada altura en el origen y se incluyen las marcas hasta el instante de lectura. En los resultados de dos escalas se exige
$$
             N=2\ell/\delta^2\longrightarrow\infty,\qquad
             N\le\ell^\nu,\qquad H=\ell N .
$$
El parámetro pequeño es $\delta/\sqrt\ell$. El propio $\delta$ puede incluso divergir. Las masas medias por sitio y por unidad de tiempo son $\delta$ y $\Delta v=v(r+\delta)-v(r)$.

## Tabla de alcances

| Observación | Resultado | Capítulos |
|---|---|---|
| Forma y campo | Curvatura media en separaciones polinómicas, comparación de caminos en tiempo físico y selección ordenada | [208]–[210] |
| Corte ordinario | Perfiles acoplados con el horizonte y evolución con un paisaje fresco | [211]–[214] |
| Dos pendientes | Átomo de coincidencia exacta, primero para listas finitas y después con tasa de potencia | [215], [221]–[222] |
| Momentos | Alturas, corriente y origen de óptimos. Varianzas en ventanas polinómicas | [216]–[217] |
| Transporte | Soportes, cuatro esperas ordinarias, observación sesgada por unidad de masa y colas lejanas | [218]–[220], [223]–[224] |
| Un punto | Inversión por longitud, momentos y retornos en cada observación | [225]–[230] |
| Un evento | Tiempo y masa de la transferencia siguiente e intensidad | [231]–[232] |
| Un bloque ocupado | Tres antepasados, cuenta de cambios y ley relativa de los perfiles | [233]–[237] |
| Escalas intermedias | Transporte relativo, colas por punto y raíz de la brecha con resto acotado | [238]–[240] |

**Muestreo.** En ley ordinaria se fija una posición y un instante. Bajo la ley por punto, cada sitio con $\omega_i>0$ o cada marca con $d(t)>0$ cuenta una vez. Bajo la ley por unidad, el peso adicional es proporcional a $\omega_i$ o $d(t)$ respectivamente. Todavía otra ley se obtiene al observar la longitud de la brecha que contiene un punto ordinario. Los cambios de medida están en [220] y [225].

Las etiquetas numéricas identifican capítulos de la colección del eje. Si la referencia corresponde a los tomos I a IV, el enlace remite a su ficha bibliográfica. Los capítulos citados junto con un tomo de densidad fija siguen la numeración de aquella colección.

## El horizonte y la igualdad exacta

Sea $n\to\infty$ entero, $n\le\ell^\nu$. Para $D=\sqrt{\ell n/2}$ definimos
$$
             r_\xi=r-2D\xi/n,\qquad
             F_\xi(j/n)=\big(h^{r_\xi}_j(0)-h^{r_\xi}_0(0)+rj\big)/D
$$
con interpolación lineal. Es común a todas las pendientes el término de centro $rj$. El horizonte estacionario de [BSS] se denota por $G_\xi$, con marginales brownianas bilaterales de varianza dos y deriva $2\xi$.

**Teorema A. Perfiles e indicadores.** Existe $\gamma>0$ según $\nu$ tal que para $B=n^\gamma$ y listas deterministas de hasta $B$ perfiles y hasta $B$ pruebas, con parámetros de módulo a lo sumo $B$, hay un acoplamiento que cumple lo siguiente salvo probabilidad $C B^{-4}$.

* Para todos los índices pedidos, incluidos los de las pruebas, $\|F_\xi-G_\xi\|_{[-B,B]}\le B^{-10}$.
* Para cada prueba $\xi\le\eta$, $a\le b$ de la lista, coinciden los indicadores de igualdad de los gradientes en $\lfloor na\rfloor<i\le\lfloor nb\rfloor$ y de constancia de $G_\eta-G_\xi$ en $[a,b]$.

El primer paso es [212]. Para la igualdad exacta, [213] descarta caminos disjuntos muy próximos con premio suficiente. En el paisaje, [221] acota la probabilidad de que un contacto relevante para un empate tenga duración demasiado corta. Con la comparación de [214] se obtiene el enunciado de [222]. El error en probabilidad es absoluto, aun cuando los dos índices se acercan.

**Teorema B. Ley relativa en un bloque.** Tomemos $1\le n\le N$, $z=\sqrt{n/N}$, $\rho=r+\delta/2$ y el par interpolado $X^\pm(j/n)=(h^\pm_j(0)-h^\pm_0(0)+\rho j)/D$ en $[0,1]$. Sea $E=\{Z_n(0)>Z_0(0)\}$. Para $f$ de módulo y constante Lipschitz a lo sumo uno,
$$
          \mathbb E[f(X^+,X^-)\mathbf1_E]
                   =2z\big(c_z(f)+O_\nu(n^{-e})\big)
$$
para un $e>0$ por [237]. La medida finita $c_z$ se expresa mediante dos brownianos independientes en [236, (1)]. En particular $c_0(1)=\sqrt{2/\pi}$. El costo de error conserva el factor $z$ sin exigir que $N$ sea polinómico en $n$.

## Transporte, soportes y cuatro esperas

En las escalas de la pareja tomemos $D_N=\sqrt{\ell N/2}$ y las dos medidas aleatorias
$$
      D_N^{-1}\sum_i \omega_i(0)\delta_{i/N},
           \qquad D_N^{-1}\sum_{t:\,d(t)>0} d(t)\delta_{t/H}.
$$
En estas expresiones el subíndice de $\delta$ indica una masa de Dirac. Para un browniano bilateral estándar $B$, sea $M(x)=\sup_{v\le x}(B(v)+v)$.

**Teorema C. Desde un origen ordinario.** Las medidas anteriores convergen conjuntamente a $2\,dM$ y a su reflexión espacial. Se tiene a la vez la convergencia de sus soportes en la topología de Fell. Además
$$
    (J^L/N,J^R/N,\mathcal T^+/H,\mathcal T^-/H)
       \ \Longrightarrow\ (UV^2,(1-U)V^2,UV^2,(1-U)V^2),
$$
con $U$ uniforme en $[0,1]$ y $V$ normal estándar independiente. El primer sitio ocupado a la izquierda contando el cero es $1-J^L$. El primer sitio ocupado estrictamente a la derecha es $J^R$. Las dos últimas componentes miden las distancias a las transferencias futura y pasada. Hay convergencia de momentos conjuntos de órdenes no negativos y tasas de potencia en [224].

**De presencia a presencia.** A duración $u\ge\ell$ escribimos $n=\lfloor u/\ell\rfloor$. La presencia en los sitios $1,\ldots,n$ al tiempo cero y la existencia de una transferencia en la columna $n$ durante $(0,u]$ difieren con probabilidad a lo sumo
$$
                  C_{A,\nu,\epsilon}\sqrt{n/N}\ n^{-1/3+\epsilon}
$$
si $1\le n\le A N$, por [239]. La prueba de [238] compara los ganadores con un mismo corte anterior y conserva el factor de presencia al controlar las excepciones.

**Por unidad.** En [220] las leyes vistas desde una unidad espacial y desde una unidad transferida se aproximan por un mismo par explícito de perfiles. Ese capítulo supone $n^{-e}\le\sqrt{n/N}\le A$ con el exponente allí indicado. El teorema B trata otra observación, la presencia en una ventana prefijada.

## Brechas bajo la ley por punto

Sean $G$ la distancia física al siguiente punto, $p$ la intensidad y $P^\circ$ la ley de Palm por punto. En espacio usamos $(p,R,d)=(p_s,N,1)$ y en tiempo $(p_t,H,\ell)$. Para la ley $Q$ ponderada por longitud,
$$
       Q(dg)=p g P^\circ(G\in dg),\qquad
             p\,\mathbb E^\circ G=1.
$$
Bajo $Q$ el cociente $G/R$ converge a $V^2$ con $V$ normal estándar. En la ley por punto la misma variable converge a cero en probabilidad. No se presupone independencia entre brechas.

**Teorema D. Dos rangos temporales y un exponente crítico.** Para $1\le m\le A N$ real, en ambas observaciones,
$$
       pR P^\circ(G>dm)=\Pi(m/N)+O_{A,\nu}(\sqrt{N/m}\ m^{-e}),
      \qquad \Pi(x)=\int_x^\infty\frac{e^{-v/2}}{\sqrt{2\pi}\,v^{3/2}}\,dv .
$$
Sea $P(u)=p\,\mathbb E^\circ\min(G,u)$ la probabilidad ordinaria de presencia, con interpolación lineal entre los enteros en espacio. La derivada por la derecha de $x\mapsto P(Rx)$ es $pR P^\circ(G>Rx)$, incluso en los átomos espaciales. En tiempo, para $1\le u\le\ell$, la referencia en [232] es la llegada al nivel dos de una caminata de saltos unitarios con tasa uno en cada sentido, seguida de la próxima marca de signo negativo. Si $L$ es ese tiempo,
$$
       |P_t^\circ(G>u)-\Pr(L>u)|\le C_\nu u^{-1/2}(u/\ell)^{1/8}.
$$
El control del primer rango proviene de [239] y el del segundo requiere [231]. Integrando en ambas escalas resulta [240],
$$
 \begin{split}
    p_s\sqrt N\,\mathbb E_s^\circ\sqrt G&=(\log N)/\sqrt{2\pi}+O_\nu(1),\\
    \mathbb E_t^\circ\sqrt G&=(\log H)/\sqrt\pi+O_\nu(1),\\
    p_t\sqrt H\,\mathbb E_t^\circ\sqrt G
      &=\big(\log N+(1-\sqrt{2/N})^{-1}\log\ell\big)/\sqrt{2\pi}+O_\nu(1).
 \end{split}
$$
En el último renglón omitir la corrección puede dar un error divergente. El mismo capítulo identifica la transición para pesos $G^{1/2+\theta/\log R}$ con $\theta$ acotado.

## Dependencias y preguntas de uniformidad

**Jerarquía.** La forma física y la comparación del campo provienen de [Vol] y [Forma]. Los cambios de origen y orientación están en [Obs] y en [209]. La geometría del paisaje de [Curvas] se usa para caminos y encuentros. El teorema de presencia emplea la estimación previa del átomo con error absoluto en un par de pendientes auxiliares. Los costos de elegir los intervalos se controlan en [234]–[236], antes de obtener la estimación relativa de [237].

**Qué se usa de densidad fija.** [211]–[212] especifican la construcción por promedio en el tiempo y su relación con [A]. El paso de [216, §5] para todos los momentos usa una instancia de la cola de un gradiente en una sola dirección interior y el orden de las pendientes. [221, §§4–5] utiliza una estimación de contacto del paisaje con una verificación separada de la localización. [223, §2] emplea la concentración y el piso de semilla indicados allí, con sus constantes y sus versiones. Estos insumos forman parte de las dependencias de las conclusiones que los usan. Los resultados que son sólo interpretaciones bajo regularidad interior se distinguen en [208, §4]. No se presupone una cota de curvatura uniforme en un compacto que se desplace hacia el eje.

**Fuentes de trabajo.** Las referencias de densidad fija se identifican en los capítulos correspondientes mediante nombres de archivo y prefijos de sus huellas SHA-256. Las rutas relativas que empiezan por dos puntos se leen desde la carpeta del eje. En [DFS] y [DFU] se indica el origen de las ideas para la localización, el conteo de antepasados, el centrado por masa y el paso al momento crítico. Ningún capítulo utiliza el resultado que se intenta obtener en la línea paralela como sustituto de las estimaciones a dirección variable.

**Hasta dónde llega el tomo.** La curvatura media a separaciones polinómicas de [208] y las varianzas a tamaños polinómicos de [217] dejan pendientes los equivalentes puntuales correspondientes al orden inverso de límites. La intensidad temporal se identifica en [232] y [240]. Para la espacial se obtiene $p_s\asymp N^{-1/2}$, sin determinar todavía el límite de $p_s\sqrt N$.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[BSS]** Ofer Busani, Timo Seppäläinen y Evan Sorensen. [*The stationary horizon and semi-infinite geodesics in the directed landscape*](https://arxiv.org/pdf/2203.13242), teorema 2.1 y definición D.1.

* **[DV]** Duncan Dauvergne y Bálint Virág. [*The scaling limit of the longest increasing subsequence*](https://arxiv.org/pdf/2104.08210#page=108), proposición 14.1.

* **[Dau]** Duncan Dauvergne. [*The 27 geodesic networks in the directed landscape*](https://arxiv.org/pdf/2302.07802), lemas 3.3 y 5.1.

* **[CH]** Ivan Corwin y Alan Hammond. [*Brownian Gibbs property for Airy line ensembles*](https://arxiv.org/pdf/1108.2291#page=20), proposición 4.1.

* **[A]** OSBD a densidad fija. *Equilibrio, curvatura y estructuras integrables*, nota A, versión de [211]. Véanse también la nota C y el tomo III sobre la forma en [216] y [223].

* **[DFS]** OSBD a densidad fija, tomo VIII y revisión, `manuscrito_saltos.md` y `saltos/revision.md`, versiones 9566b0e75bf78ac0 y c6c8b8635ce08111 en la carpeta `../avances/objetivo_2/`.

* **[DFU]** OSBD a densidad fija, tomo IX y revisión, `manuscrito_unidades.md` y `unidades/revision.md`, versiones cbb0d2d5999dbbb7 y e23b126057749b63 en la misma carpeta.
* **[M]** *Near-axis fluctuations in one-sided ballistic deposition*. Borrador revisado del 31 de octubre de 2026, lema 5.2. Modelo, reflexión y comparación estacionaria.

## Índice de la demostración

### I. Forma y coordenadas físicas

- [208 · Forma, velocidad afín y curvatura media al acercarse al eje](#capitulo-208)
- [209 · El campo a cortes de tiempo físico](#capitulo-209)
- [210 · Orden al mover las columnas y condición sobre los perfiles](#capitulo-210)

### II. Horizonte estacionario

- [211 · Oscilación del equilibrio ordinario y origen estacionario](#capitulo-211)
- [212 · Acoplamiento con el horizonte estacionario en ventanas polinómicas](#capitulo-212)
- [213 · Dos caminos sin cobros comunes en un tubo angosto](#capitulo-213)
- [214 · Evolución estacionaria y caminos desde el horizonte](#capitulo-214)
- [215 · Coincidencia exacta de dos equilibrios en un bloque](#capitulo-215)

### III. Momentos y transporte

- [216 · Momentos de todos los órdenes en el equilibrio cerca del eje](#capitulo-216)
- [217 · Momentos del origen y la corriente en la ventana del eje](#capitulo-217)
- [218 · Transporte en la escala de Euler](#capitulo-218)
- [219 · Soportes de las discrepancias y cuatro esperas ordinarias](#capitulo-219)
- [220 · El campo visto desde una unidad de discrepancia en el espacio o en el tiempo](#capitulo-220)

### IV. Contactos, soportes y esperas

- [221 · Contactos breves en un empate de cuatro consultas al paisaje](#capitulo-221)
- [222 · Tasa de potencia para el átomo de coincidencia de dos equilibrios](#capitulo-222)
- [223 · Desviaciones de tamaño lineal a distancias arbitrariamente grandes](#capitulo-223)
- [224 · Transporte de soportes y momentos de las esperas sin recorte](#capitulo-224)

### V. Presencia en bloques cortos

- [225 · Intensidades y brechas cuando cada sitio o evento cuenta una vez](#capitulo-225)
- [226 · Puentes en una losa y localización cuando aparece una discrepancia](#capitulo-226)
- [227 · Cota uniforme para la presencia de una discrepancia en un bloque corto](#capitulo-227)
- [228 · Momentos de alturas y masa sobre un suceso de discrepancia](#capitulo-228)
- [229 · Frecuencia de eventos y probabilidad de verlos antes de una unidad de avance](#capitulo-229)
- [230 · Retornos en espacio y en tiempo, hasta el exponente crítico de Palm](#capitulo-230)

### VI. Eventos microscópicos

- [231 · Dos columnas vecinas con actividad en una ventana corta](#capitulo-231)
- [232 · Un retorno temporal microscópico, la intensidad y la raíz de las brechas cortas](#capitulo-232)

### VII. Antepasados y bloques ocupados

- [233 · Tres caminos disjuntos hacia una ventana estrecha en una franja determinista](#capitulo-233)
- [234 · Tres ramas disjuntas hasta una escala variable](#capitulo-234)
- [235 · Cuántas veces cambia un antepasado en una lista de destinos](#capitulo-235)
- [236 · Centrado por la masa en intervalos escogidos con el equilibrio](#capitulo-236)
- [237 · Ley relativa de los perfiles en un bloque ocupado](#capitulo-237)

### VIII. Dos cortes y el exponente crítico

- [238 · Transporte en presencia de masa desde un único corte anterior](#capitulo-238)
- [239 · Una misma presencia y dos colas relativas](#capitulo-239)
- [240 · Coeficiente de la raíz de una brecha de Palm y transición entre exponentes](#capitulo-240)

---

<a id="capitulo-208"></a>

## [208] Forma, velocidad afín y curvatura media al acercarse al eje

Usamos las convenciones de la línea a densidad fija y deducimos estimaciones uniformes desde las visitas obligatorias. Es esencial distinguir una secante a distancia polinómica de un límite de secantes a dirección fija.

### 1. Dos descripciones de la forma

Denotamos por $g$ la forma por columna de [56]. En los relojes ordinarios de [59], sea $H_{s,t}(i,j)$ el premio de semilla, con valor $-\infty$ sin acceso. Escribimos $H(T,n)=H_{0,T}(0,n)$, $H^+=\max(H,0)$, con $n=k-1$ avances. Sean
$$
 \begin{split}
     G(c)&=c\,g(1/c),\qquad 0<c<1,\\
     W_T(r)&=\max_{n\ge0}\{H_{0,T}(-n,0)+rn\},\\
     v(r)&=\sup_{0<c<1}\{G(c)+rc\}.
 \end{split}                                                     \tag{1}
$$
Así el perfil inicial para $W$ es $h_i=-ri$, con gradiente $h_{i-1}-h_i=r$. Para cada $0<c<1$, cada sucesión determinista de enteros $n/T\to c$, y para cada $r\in\mathbb R$ fijo,
$$
            T^{-1}H^+(T,n)\longrightarrow G(c),\qquad
            T^{-1}W_T(r)\longrightarrow v(r)
                               \quad\text{en } L^1.              \tag{2}
$$
La primera convergencia es localmente uniforme en $c$ por continuidad y extracción y la segunda en $r$ por la cota de accesibilidad de abajo. Son identificaciones de funciones deterministas. No se requiere una tasa de aproximación a la velocidad para utilizarlas.

En efecto la semilla está entre el valor que exige visita a las $n+1$ columnas y el máximo entre ese valor y el de visitas sólo a las últimas $n$, por [59, §2]. Los tres se truncan por cero después de maximizar. Se aplica [56, (2)] en cada extremo. El mismo argumento sirve tras trasladar determinísticamente la caja. La concavidad de $G$ resulta de la de $g$ por la perspectiva, o de los apoyos de §2. Se extiende con límites laterales finitos en ambos extremos, con $G(0)=1$ por [161, (1)] y $G(1)$ finito por monotonía de $g$ y $g(\ell)\ge\ell$ para $\ell>1$.

Para probar la segunda afirmación, el mayor $n$ accesible en $W_T$ es $D_T$ con ley de Poisson de media $T$. Se lee desde el destino hacia atrás retrocediendo una columna en la primera marca disponible en cada paso. La decisión más temprana al recorrer en reversa siempre deja disponible el resto de cualquier recorrido más tardío. Las esperas son exponenciales independientes de media uno. En particular todos los máximos son finitos. La parte inferior del límite en probabilidad se obtiene con un $c$ interior fijo que aproxime el supremo, usando la primera convergencia de (2) y $G(c)>0$.

Para la parte superior sea $0<\delta<1/4$, y restrinjamos a $D_T\le (1+\delta)T$, con probabilidad tendiente a uno. Aproximamos cada $n$ por arriba mediante un $m$ de la lista $\lceil j\delta T\rceil$, $1\le j\le\lceil(1+\delta)/\delta\rceil$, a distancia $\le\delta T+1$. En la losa de tiempo $[-4\delta T,0]$ hay acceso desde $-m$ hasta $-n$ simultáneamente en todos esos casos con probabilidad tendiente a uno, por la suma de a lo sumo $\delta T+1$ exponenciales y unión. Por composición,
$$
       H_{0,T}(-n,0)+rn
              \le H_{-4\delta T,T}(-m,0)+rm+|r|(\delta T+1).
$$
Para la lista fija de índices $j$ las direcciones límite están estrictamente en $(0,1)$. Al dividir por $T$ la cota superior es a lo sumo $(1+4\delta)v(r)+|r|\delta+o_{\mathbb P}(1)$, por la primera parte. Se envía $\delta$ a cero.

Para la integrabilidad uniforme tomamos un entero $m\ge A T$ con $T\ge1$ y $A$ grande absoluto. Si $D_T\le m$, cualquier camino que cobró al menos $m$ marcas suministra una palabra de $m$ marcas en orden temporal con índices no decrecientes entre $-m$ y $0$. Su probabilidad de existencia es a lo sumo
$$
                       \binom{2m}m T^m/m!\le(4eT/m)^m
$$
por las medidas factoriales de los procesos, integrando en el simplex de tiempos estrictamente ordenados. El evento $D_T>m$ tiene también probabilidad exponencialmente pequeña en $m$. Esto controla $W_T(r)>(1+|r|)m$ y permite pasar a $L^1$. La constante de Lipschitz de $W_T/T$ en el parámetro está acotada por $D_T/T$, de media uno, y la de $v$ es a lo sumo uno.

### 2. Pendientes y expansión

Para cada $\ell=1/c>1$ y $b_\ell\in\partial^+g(\ell)$, pongamos
$$
              A(c)=g(\ell)-\ell b_\ell=c_\ell,\qquad
              r(c)=-A(c).
$$
Se permite cualquier elección del apoyo. De $g(1/d)\le g(\ell)+b_\ell(1/d-\ell)$ para $0<d<1$ resulta
$$
    G(d)\le b_\ell+A(c)d,\quad G(c)=b_\ell+A(c)c,\quad
    v(r(c))=b_\ell,\quad G(c)=\min_r\{v(r)-rc\}.                 \tag{3}
$$
Todo apoyo de $G$ se obtiene así invirtiendo la desigualdad por el mismo cambio de variables, y $c$ es subgradiente de $v$ en $r(c)$. Para $r$ negativo de módulo suficientemente grande, en (1) siempre maximiza algún $c$ interior. En efecto $G$ es acotada y por la expansión a continuación $G(c)+rc>1$ para $c$ suficientemente pequeño según $r$. Todo maximizador tiende a cero cuando $r\to-\infty$, uniformemente sobre las elecciones.

Con las constantes de [161, §1], en particular $c_{\rm fis}$ de [148, (1)], se tiene cuando $c\downarrow0$, para todo $\epsilon>0$,
$$
 \begin{split}
 G(c)&=1+2\sqrt c-\kappa c^2+b_P c^{5/2}-c_{\rm fis}c^3
                                     +O_\epsilon(c^{31/10-\epsilon}),\\
 v(r(c))&=1+\sqrt c+\kappa c^2+O_\epsilon(c^{5/2-\epsilon}),\\
 r(c)&=-c^{-1/2}+2\kappa c+O_\epsilon(c^{3/2-\epsilon}).
 \end{split}                                                      \tag{4}
$$
La primera línea es [161, (1)], la segunda usa [115, (2)] y la tercera se obtiene restando y dividiendo por $c$. En particular, para $r=-m$, $m\to\infty$, y cualquier dirección óptima $c_m$,
$$
 \begin{split}
      c_m&=m^{-2}-4\kappa m^{-5}+O_\epsilon(m^{-6+\epsilon}),\\
      v(-m)&=1+m^{-1}-\kappa m^{-4}+b_Pm^{-5}
                      -c_{\rm fis}m^{-6}+O_\epsilon(m^{-31/5+\epsilon}).
 \end{split}                                                      \tag{5}
$$
En efecto $m=-r(c_m)$ para un apoyo según (3). Primero $x=\sqrt{c_m}\sim1/m$, luego $mx=1-2\kappa x^3+O_\epsilon(x^{4-\epsilon})$ por (4), lo cual da $x=m^{-1}-2\kappa m^{-4}+O_\epsilon(m^{-5+\epsilon})$. Al evaluar $G(c_m)-mc_m$, usamos
$$
                2x-mx^2=m^{-1}-m(x-m^{-1})^2 .
$$
El cuadrado con su factor y el error de sustituir $x$ por $m^{-1}$ en los tres monomios de corrección son $O(m^{-7})$. En (4) se usa si hace falta una pérdida menor que $\epsilon/2$. Ningún paso diferencia un error asintótico.

### 3. Secantes de las velocidades características

Sean $0<\gamma<1/500$, $P>0$ fijos y $c,d\in[\delta/2,\delta]$ con $\delta\downarrow0$. Para
$$
             D(c,d)=G(c)+A(c)(d-c)-G(d)
$$
la desigualdad [64, (2)], multiplicada por $d$, da
$$
 \left|D(c,d)-\frac{(\sqrt d-\sqrt c)^2}{\sqrt c}\right|
   \le C_{\gamma,P}\delta^\gamma
    \left(\frac{(\sqrt d-\sqrt c)^2}{\sqrt c}+\delta^{1/2+2P}\right).
                                                                  \tag{6}
$$
En [64] se toman $\lambda=1/c,\mu=1/d,H=P$. Si $|d-c|\ge\delta^{1+P}$ el error es relativo de orden $O_{\gamma,P}(\delta^\gamma)$, y lo mismo vale para el par invertido. Como
$$
 \begin{split}
      (r(d)-r(c))(d-c)&=D(c,d)+D(d,c),\\
      v(r(d))-v(r(c))-c(r(d)-r(c))&=D(d,c),
 \end{split}
$$
se obtiene en esas separaciones
$$
 \begin{split}
  r(d)-r(c)&=(c^{-1/2}-d^{-1/2})(1+O_{\gamma,P}(\delta^\gamma)),\\
  \frac{d-c}{r(d)-r(c)}
     &=\sqrt{cd}(\sqrt c+\sqrt d)(1+O_{\gamma,P}(\delta^\gamma)).
 \end{split}                                                      \tag{7}
$$
La primera igualdad usa que el apoyo de $1+2\sqrt c$ tiene pendiente $c^{-1/2}$. En particular cuando $|d-c|=o(c)$ en ese rango, la segunda línea es $2c^{3/2}(1+o(1))$. Todas las estimaciones son uniformes en los apoyos.

### 4. Interpretación y límite de la transferencia

Las convenciones de §1 son las del tomo II de densidad fija, archivo `../avances/objetivo_2/manuscrito_paisaje.md`, preámbulo, líneas 34–60, SHA-256 abreviado `08402d919997f285`. Las identificaciones (1)–(7) tienen prueba propia y no dependen de los teoremas de la línea superior.

Para una interpretación adicional usamos los enunciados del tomo III, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`, caps. 55, 60, 102 y 103 §1. La versión leída el 14 de diciembre tiene dictámenes favorables en `../avances/objetivo_2/forma/revision.md`, `02cb90f8783215c3`, §§3, 8, 35–39. En ese tomo las menciones de [167] y [168] del eje en el cap. 76 explican una diferencia de métodos. La prueba allí emplea dos bandas estacionarias. Ninguno de los cuatro enunciados citados usa esta transferencia. Para las afirmaciones que siguen sobre derivadas tomamos como insumo el teorema interior de ese manuscrito. No se precisa su identificación de las leyes límite de semilla ni su aproximación con un paisaje.

Para los relojes unitarios en la recta entera y **cada** $0<c<1$ ese resultado da $r(c)=-G'(c)$, $v'(r(c))=c$, $v\in C^2((-\infty,r_*))$ con $v''>0$, donde $r_*=\lim_{c\uparrow1}r(c)$. Los apoyos en §2 son únicos y $g$ es $C^2$ por la función inversa. En efecto
$$
             -G''(c)=\frac1{v''(r(c))},\qquad
              g''(\ell)=c^3 G''(c).
$$
Entonces la segunda línea de (7) es **exactamente** la media de $v''$ en el intervalo entre $r(c)$ y $r(d)$ y su recíproco es la media de $-G''$ entre $c$ y $d$. Por ejemplo, si $0<c<d$ y $d-c$ está entre $c^{1+A}$ y $c^{1+B}$ con $A>B>0$ fijos, esas medias son respectivamente
$$
     2 c^{3/2}(1+O(c^\gamma+c^B)),\qquad
     \tfrac12 c^{-3/2}(1+O(c^\gamma+c^B)).
$$
Se toma $\delta=d$ y $P>A$ en (7). Esto cuantifica una degeneración de (CU). Una constante inferior para todas las secantes en un compacto que incluya esas dos pendientes debe ser a lo sumo la primera media. La positividad interior por sí sola no da una cota inferior uniforme de ese mismo orden.

El término $\delta^{1/2+2P}$ en (6) impide tomar $d\to c$ a $c$ fijo con error relativo controlado. La continuidad interior no excluye oscilaciones en ventanas más pequeñas que toda potencia. Por ello no inferimos $v''(r(c))\sim 2c^{3/2}$ en cada punto, ni el equivalente de la susceptibilidad $\chi$ del equilibrio. Tampoco reemplazamos en el campo los divisores físicos por los de densidad fija sin probar antes la equivalencia requerida.

---

<a id="capitulo-209"></a>

## [209] El campo a cortes de tiempo físico

Pasamos a la geometría de la línea a densidad fija. El cambio intercambia el reloj de la trayectoria con la coordenada de las filas y refleja la coordenada transversal. Las dos observaciones se comparan sobre los mismos relojes ordinarios.

### 1. Las dos unidades

Sean $\ell=1/c\to\infty$, $K=cT\to\infty$ y $K\le \ell^\nu$ con $\nu\ge1$ fijo. Tomamos $b_\ell\in\partial^+g(\ell)$ determinista y escribimos $r=r(c)=-c_\ell$ como en [208, §2], $v(r)=b_\ell$. Sean
$$
  \sigma_0(c)=c^{-1/6},\qquad
  \tau_0(c)=2c^{2/3},\qquad
  S=\sigma_0(c)T^{1/3}=s_K,\qquad W=\tau_0(c)T^{2/3}=2K^{2/3}.
$$
En particular $w$ de [184] es $\ell W$. En una punta $(x,s)$ observamos el tiempo $Ts$ y la columna $i=\lfloor Ks+W x\rfloor$. En la otra $(y,t)$ tomamos $Tt$ y $j=\lfloor Kt+W y\rfloor$. Para OSBD desde un perfil $P$ de [59, §1] en $[i,j]$ consideramos el campo
$$
    U^P(x,s;y,t)
      =\frac{B^{P,{\rm raw}}((Ts,i);(Tt,j))
                   -T(t-s)v(r)+r(j-i)}{S}.                       \tag{1}
$$
Se admiten los desplazamientos de los tiempos físicos de módulo $\le B_0\log(2+\ell)$ de [184], ambas inclusiones, e incluso errores de hasta $R$ columnas en cada índice entero, usando en el centro el avance de los **índices efectivamente elegidos** y conservando $Ts,Tt$ nominales. Se admiten elecciones según los relojes.

Sea $\mathcal L$ el paisaje de [87, (1)] y
$$
                     L(x,s;y,t)=\mathcal L(-x,s;-y,t).
$$
Por [Dauvergne–Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108), $L$ tiene la ley de un directed landscape como campo conjunto, con parábola $-(y-x)^2/(t-s)$. Para $R=K^\epsilon$ de [184], con fallo $\le C R^{-100}$,
$$
          \sup_{\substack{z\in\mathcal D_{R/2}\\ P,\ {\rm elecciones}}}
                    |U^P(z)-L(z)|\le 2 R^{-4}.                   \tag{2}
$$
Se puede usar el mismo $R$ en todos los enunciados de esta nota. Las constantes dependen sólo de $\nu,B_0$ y de los compactos y umbrales fijos que se indiquen. En particular $K=T^{a+o(1)}$ con $0<a<1$ fijo da tasas de potencia en $T$.

Para la prueba ponemos
$$
        s'=i/K,\qquad X=(Ts-\ell i)/w=(Ks-i)/W
$$
y de la misma manera $t'=j/K$, $Y=(Kt-j)/W$. Entonces
$$
         |X+x|\le (R+1)/W,\qquad
         |s'-s|\le (W|x|+R+1)/K .
$$
Con los márgenes de [87, (2)] las distancias en las dos puntas son menores que $R^{-2000}$ para $K$ grande. En particular $z'=(X,s';Y,t')\in\mathcal D_R$. En [59, (1)] con $\tau=w$ y $\sigma=S$ los tiempos nominales para $z'$ son precisamente $Ts,Tt$ y el centro es
$$
      K(t'-s')g(\ell)+b_\ell w(Y-X)
            =T(t-s)v(r)-r(j-i).
$$
Aplicamos [87, (1)] a $z'$ con las inclusiones y perturbaciones indicadas. Por [87, (8)] la diferencia entre $\mathcal L(z')$ y $L(z)$ es $o(R^{-5})$ salvo probabilidad $O(R^{-100})$, simultáneamente. Esto prueba (2). Si se sustituye $j-i$ por $K(t-s)+W(y-x)$ se añade un error a lo sumo $C(R+1)K^{-1/3}$, usando [208, (4)].

### 2. Cambio pequeño de las puntas de una curva

Fijemos $B\ge2$, $D\ge1$. En este apartado usamos $\mathcal L$ y los déficits de [183]. En un evento de probabilidad $\ge1-C R^{-100}$, para toda pareja de datos $z_0,z_1\in\mathcal D_{2B}$ a distancia $\le R^{-2000}$ y toda curva del primer par de déficit $d\le D+2$ hay una curva del segundo con déficit $\le d+R^{-6}$ y distancia uniforme a la primera $\le R^{-6}$, en las parametrizaciones afines sobre $[0,1]$. Vale en ambos sentidos.

En efecto imponemos $M\le R$ en [183, (2)] y el módulo de [87, (8)] con parámetro $R^{24}$, que proviene exclusivamente de las cotas del paisaje de [87, §6]. En esta aplicación la separación mínima es $1/(5R^{24})$ y las distancias entre consultas son a lo sumo $R^{-2000}$, menores que el paso de orden $R^{-480}$. La cota es $o(R^{-120})$ para cada diferencia. Las curvas de partida tienen posiciones acotadas por $C_{B,D}R$ por [183, (4)].

Cortamos la primera curva a distancia $R^{-24}$ de cada punta en tiempo, mantenemos intacto el tramo intermedio y completamos los dos tramos faltantes hacia las nuevas puntas mediante geodésicas. Por [188, §2] la acción es aditiva. Reemplazar dos tramos por geodésicas entre sus mismas puntas no la disminuiría, y por el módulo la alteración adicional al mover esas puntas y la del máximo global suman a lo sumo $R^{-6}$. Esto controla el déficit. Las dos curvas satisfacen ahora [183, (6)] con déficit $\le D+3$, y oscilan en tiempos a distancia $\le 3 R^{-24}$ en $o(R^{-6})$. Los parámetros afines envían un mismo punto de $[0,1]$ a tiempos que difieren a lo sumo en $R^{-2000}$. Dentro del tramo común basta su módulo, y si una consulta cae fuera se usa la junta cercana. Se obtiene la distancia afirmada. Por reflexión vale lo mismo para $L$.

### 3. Trayectorias en las dos parametrizaciones

Sean $z\in\mathcal D_B$ y $u,v_*$ los tiempos físicos efectivos de sus dos puntas, $v_*>u$. Para $0\le b\le1$ escribimos
$$
       \theta_b=(1-b)s+bt,\qquad
       T_b=(1-b)u+bv_* .
$$
Se lee una cadena hacia adelante. La columna $\pi$ empieza en la del dato inicial y se actualiza al tomar cada marca, pasando a la de esa marca. En el instante de una marca se permite cualquiera de las dos versiones. Sea
$$
                 Z(b)=\frac{\pi(T_b)-K\theta_b}{W}.               \tag{3}
$$
Se puede conservar la función escalonada de la columna en (3) o interpolar el resultado en una partición de $[0,1]$ de paso $\le1/K$. Denotemos por $d$ el déficit de la cadena en unidades $S$ respecto del premio de OSBD para esa caja y perfil. Para una curva continua $\gamma$ entre las puntas de $z$ llamamos $a$ a su déficit en $L$, siempre con parametrización en $[0,1]$.

Salvo probabilidad $\le C R^{-100}$ valen simultáneamente, con $E_R$ de [185], las afirmaciones siguientes.

* Para toda cadena con $d\le D$ hay una curva con $a\le d+C R^{-3}$ y $\|Z-\gamma\|\le C E_R(d)$.
* Para toda curva con $a\le D$ hay una cadena con $d\le a+C R^{-3}$ y $\|Z-\gamma\|\le C E_R(a)$. Se pueden exigir visitas completas, partiendo de la primera columna.

Para probarlo trabajamos en el acierto de §§1–2 y de [184]–[185] para $2B,D+3$. Primero consideremos una cadena de déficit $\le D+1$. Por [184, §1] es no vacía. Sea $f$ la interpolación sobre $[0,1]$ de [185, §1], para $z'$ de §1, y $e_n=(v_n-n\ell)/w$ las posiciones de sus cortes físicos. En el sufijo $(l,j]$ visitado se tiene $v_l=u$ y $v_j=v_*$. Para cada $T_b$ se puede elegir $l\le n<j$ con
$$
          v_n\le T_b\le v_{n+1},\qquad |\pi(T_b)-n|\le1 .
$$
Para verlo tómese el mayor $n<j$ entre los índices desde $l$ con $v_n\le T_b$. Ya se visitó hasta $n$ inclusive, con la posible excepción de la propia marca en $T_b$ si se lee a izquierda, y no se ha avanzado más allá de $n+1$ pues $v_{n+1}>T_b$ o $n+1=j$. Si $n=l$ se usa que la cadena comienza en $l$ o $l+1$. Las marcas de filas distintas no coinciden. En particular esta prueba admite cualquier elección de los cortes admisibles para la cadena.

La función $f$ toma los valores $e_n$ salvo errores $\le R^{-40}$ en los parámetros
$$
                 b_n=\frac{n-i+1}{j-i+1}.
$$
Por [185, (1)] está a distancia $\le C E_R(d)$ de una curva de $\mathcal L$ con déficit $\le d+C R^{-3}$. Por [183, (4), (6)] en el evento de §2 esto implica $\|f\|\le C_{B,D}R$ y
$$
               |f(b)-f(b')|\le C E_R(d)
                  \quad\text{si } |b-b'|\le R^{-30}.             \tag{4}
$$
En particular $|e_{n+1}-e_n|\le C E_R(d)$, pues $j-i+1\asymp_B K$.

Se tiene $v_n/T=n/K+(W/K)e_n$ y lo mismo para $n+1$. Por tanto
$$
       |\theta_b-n/K|\le C_{B,D,B_0}R K^{-1/3},
       \qquad |\theta_{b_n}-n/K|\le C_B R K^{-1/3}
$$
por las cotas de §1 y $|T_b-T\theta_b|\le B_0\log(2+\ell)$. Luego $|b-b_n|\le R^{-31}$ para $K$ grande. Además
$$
 \begin{split}
   |Z(b)+e_n|
     &\le W^{-1}+(v_{n+1}-v_n)/w+B_0\log(2+\ell)/w\\
     &\le 2W^{-1}+|e_{n+1}-e_n|+B_0\log(2+\ell)/w .
 \end{split}
$$
Así, por (4), $\|Z+f\|\le C E_R(d)$, también al interpolar $Z$ en la malla indicada.

Para la primera afirmación aplicamos [185, (1)] y después §2 desde $z'$ a $(-x,s;-y,t)$, reflejando finalmente la curva. Para la recíproca se refleja la curva de partida, se usa §2 en sentido inverso y [185, (2)] con esas nuevas puntas. El déficit resultante está acotado por $a+C R^{-3}$, de modo que $E_R(d)\le C E_R(a)$ para la comparación de $Z$ y $-f$. Esto prueba ambas afirmaciones.

En particular vale la conclusión de [206, (3)] para el campo (1), sus cadenas y sus trayectorias interpoladas en una partición común fija por escala, con $L$ en lugar de $\mathcal L$, moviendo una punta espacial y fijando todos los demás parámetros del paisaje. La prueba usa [206, (1)–(2)] directamente en $L$ y la primera afirmación de este apartado. Análogamente valen [190, (3)–(4)] sobre los subniveles a umbral y puntas deterministas y, para un umbral determinista de déficit discreto, la cota puntual que resulta de [186, (5)] con tolerancia $d+C R^{-3}$. En efecto la prueba de [190, §3] sólo emplea la comparación bilateral con tolerancia y, para $q$ muy chico, la existencia de un óptimo discreto y la cota de diámetro en puntas deterministas. Con la versión escalonada se usa la norma uniforme en funciones acotadas, sin exigir continuidad de la representación.

### 4. Las normalizaciones de densidad fija

Consulté el tomo II de la línea superior, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, preámbulo y caps. 31 y 32 §4, y el tomo III, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`, cap. 103 §3. En la consulta del 14 de diciembre constaban las revisiones de `../avances/objetivo_2/paisaje/revision.md` §§3–4, 14, `fd6cfdfdbc8191df`, y `../avances/objetivo_2/forma/revision.md` §§36, 39, `02cb90f8783215c3`. Son favorables para esta geometría y las hipótesis internas. De allí se retienen las coordenadas físicas y el centrado. No se usa la convergencia del campo ni de caminos a densidad fija. Las pruebas de §§1–3 son anteriores lógicamente a cualquier control de la susceptibilidad estacionaria. La inversión de las coordenadas en §3 requiere un módulo en las dos parametrizaciones, y no se basa en una cota de regularidad de las trayectorias discretas en un compacto interior de pendientes.

Para medir exactamente lo que falta para los factores del tomo III, si se toman como insumo sus teoremas interiores en cada $c$, escribimos
$$
       A_c=c\,\chi(r(c)),\qquad B_c=\frac{v''(r(c))}{2c^{3/2}},
       \qquad
       \sigma^3=\tfrac12\chi^2 v'',\qquad \tau=2\sigma^2/\chi .
$$
Las dos razones son
$$
          \frac{\sigma}{\sigma_0}=(A_c^2 B_c)^{1/3},\qquad
          \frac{\tau}{\tau_0}=A_c^{1/3}B_c^{2/3}.                 \tag{5}
$$
Por tanto las dos equivalencias simultáneas son equivalentes a $A_c,B_c\to1$, despejando los dos logaritmos. Bajo esas equivalencias, (2) da la convergencia en compactos con $\sigma,\tau$, simplemente evaluando en $((\tau/\tau_0)x,s;(\tau/\tau_0)y,t)$ y multiplicando por $\sigma_0/\sigma$. El centro conserva el avance entero efectivo. Las unidades de (2) están justificadas sin esa hipótesis. Una media de $v''$ como en [208, (7)] no permite dar por verificada (5) con razones tendiendo a uno.

---

<a id="capitulo-210"></a>

## [210] Orden al mover las columnas y condición sobre los perfiles

En la orientación de [209] los reinicios de semilla y plano admiten ambos una alineación de los saltos al variar la columna de origen. Damos una condición más general y un ejemplo de su límite a tamaño finito.

### 1. Perfiles compatibles

Consideremos a tiempos físicos comunes $u<v$ los reinicios de [59] para pares de índices $i\le j$. Para la caja $(i,j)$ escribimos $P_{i,j}(n)$ para la altura inicial en $n$, extendida por $-\infty$ fuera de $[i,j]$. Se tiene $P_{i,j}(i)=0$ y $P_{i,j}\le0$. Para $i\le p\le j$ sea el premio de la primera marca
$$
            A_{i,j}(p)=\max(P_{i,j}(p),P_{i,j}(p-1)).
$$
Tomamos una familia ordenada de pares, con $i_1\le i_2,j_1\le j_2$ al comparar dos de ellos en orden. Escribimos $A_1,A_2$ para los correspondientes premios. Pedimos para todos los índices de primera marca posibles $p_1>p_2$ con $A_1(p_1),A_2(p_2)$ finitos,
$$
                A_1(p_2)+A_2(p_1)\ \ge\ A_1(p_1)+A_2(p_2).       \tag{1}
$$
En el lado izquierdo los índices están dentro de los dos dominios por el orden de los pares. Se requiere por tanto también su viabilidad.

En particular (1) vale para un origen $i$ fijo y un solo perfil que se restringe a las ventanas $[i,j]$. Si se traslada un perfil $P_{i,j}(n)=P(n-i)$ y se lo restringe al intervalo, basta que
$$
           a(k)=\max(P(k),P(k-1)),\qquad k\ge0,\quad P(-1)=-\infty
$$
sea cóncava en los enteros, finita en un segmento inicial y $-\infty$ fuera. Los dos argumentos del lado izquierdo están entre los de la derecha y se conserva su suma. Por incrementos no crecientes resulta (1). Esto cubre la semilla, el plano, los perfiles $P(k)=-\alpha k$ para $\alpha\ge0$ y sus restricciones por un corte seguido de $-\infty$.

### 2. Orden en cajas finitas

Primero tomamos tiempos comunes sin marcas en los bordes y relojes sin coincidencias. Suponemos que en cada caja hay un óptimo no vacío. Elegimos los óptimos no vacíos con los cortes normales lexicográficamente mínimos de [207, §2]. Extendemos el vector de cada caja con valores $u$ a la izquierda de $i$ y $v$ a la derecha de $j$, en todo el rango común en que comparamos. En particular el valor en $j$ es $v$. Escribimos $V_1,V_2$ para los vectores. Entonces
$$
                   V_2(n)\le V_1(n)\qquad\text{en cada }n.        \tag{2}
$$

En efecto asignamos el mínimo de $V_1,V_2$ a la **segunda** caja y el máximo a la primera. Se conserva por fila la suma de las cantidades de marcas en los intervalos abiertos a izquierda y cerrados a derecha por el argumento de [207]. Antes de $p_-=\min(p_1,p_2)$ ambos permanecen en $u$. Entre $p_-$ inclusive y $p_+=\max(p_1,p_2)$ exclusive, hasta $j_1$ inclusive, el máximo conserva los cortes de la única que empezó a visitar y el mínimo sigue en $u$. Entre $p_+$ y $j_1$ ambas visitas se conservan, mirando para el mínimo el intervalo que termina antes y para el máximo el que comienza después. Pasado $j_1$ el máximo sigue en $v$ y el mínimo reproduce la segunda cadena, incluso si ésta recién comienza a visitar después de $j_1$. Así el máximo visita desde $p_-$ hasta $j_1$ y el mínimo desde $p_+$ hasta $j_2$. La suma de premios iniciales no disminuye por (1) si hay intercambio y se conserva en el otro caso. Por optimalidad no puede crecer y las dos cadenas nuevas son óptimas. Al normalizar el mínimo sólo pueden disminuir los cortes, de modo que por minimalidad para la segunda caja su vector es $V_2$. Se obtiene (2).

Para $u<q\le v$ definimos
$$
               N(q)=\min\{n: V(n)\ge q\}.
$$
Con $V$ limitado en la comparación a una lista finita que incluye ambas cajas, la columna ocupada $\pi(q)$ vale $N(q)$ o $N(q)-1$. De hecho las visitas hasta la columna anterior a $N(q)$ ya terminaron, salvo si estamos en la primera visitada, en cuyo caso el dato estaba allí o en la anterior. No se ha cobrado después de $N(q)$, pues si no es la última su postrera marca tiene tiempo al menos $q$. Se admiten las dos versiones en las marcas. En $u$ usamos el límite por la derecha. Por (2) tenemos
$$
                        \pi_1(q)\le\pi_2(q)+1 .                   \tag{3}
$$
En particular la tolerancia no crece con el número de columnas omitidas al inicio.

### 3. Saltos en las coordenadas físicas

Tomamos un marco determinista como en [207, §1] y las escalas de [209, §1]. Se varía una coordenada espacial $\xi$ en un intervalo determinista $I$. La columna móvil es $\lfloor Kb+W\xi\rfloor$ en el tiempo $Tb$ correspondiente, $b=s$ o $b=t$. Las demás coordenadas se fijan de antemano y se usa el mismo redondeo para la columna fija. Los tiempos físicos se dejan exactos. En los relojes ordinarios no hay marcas en los dos bordes casi seguramente. Elegimos un perfil por par de columnas cumpliendo (1). Se admite selección medible a la vista de los relojes, pero a un mismo par debe corresponder el mismo perfil en toda la familia.

Sea $F_K(\xi)$ la trayectoria de §2 según (3) de [209], interpolada sobre una partición determinista común de $[0,1]$ de paso $\le1/K$, con representación por las rectas de toda la familia si falta un óptimo no vacío en alguna caja. Se toma el mismo desempate en un mismo par. Denotamos por $\Gamma^+$ la versión continua por la derecha de las geodésicas de $L$ de [209], sobre $[0,1]$ por la parametrización afín. Con la distancia de [207] se tiene
$$
       \Pr\{d_J(\Gamma^+,F_K)>C R^{-3/8}\}
                          \le C R^{-3/8}\log^C(2+R).              \tag{4}
$$
Hay un acierto común para las familias de perfiles, con un cambio de parámetro por familia. El enunciado vale conjuntamente con [209, (2)] y con listas fijas de estas observaciones.

En efecto en presencia de óptimos no vacíos para todos los parámetros, $F_K$ es escalonada y continua por la derecha por el piso (en la compleción por las rectas nominales sería continua), y (3) da el orden de [207, (2)] con error $1/W$ al centrar, normalizar e interpolar. Se ha usado que la recta física central $K\theta_b$ es la misma para todas las consultas. La existencia se asegura por [184] en las coordenadas de [209], pues una cadena vacía óptima violaría la cota de omisiones. Usamos [206, §§1–2] para $L$, con la variante al mover el destino descrita en [207, §4]. Aplicamos [209, §3] a cada óptimo y conservamos un evento común en los datos. Así se verifican las hipótesis de [207, §3] con los mismos $d,r$ y $b_0=r+C E_R(0)$ de su §4, pues $1/W\le b_0$. El costo de la última celda se estima de igual forma por [196]. Resulta (4).

### 4. Una inversión a perfil fijo trasladado

Sin una hipótesis sobre los perfiles no se puede utilizar (3) en general. En $[0,10]$ tómense $i_1=0,i_2=1$, $j_1=j_2=4$ y $P(0)=P(3)=0$, con todo otro dato $-\infty$. No hay marcas en las columnas cero y uno. Hay dos en la columna dos en tiempos $5,6$, seis en la tres en tiempos $1,2,3,4,7,8$ y una en la cuatro en tiempo $9$. Basta el orden indicado con cada marca en un entorno disjunto pequeño y ninguna otra, suceso de probabilidad positiva.

Para $i_1$ es óptimo empezar en la tres y tomar sus seis marcas y la de la cuatro. La semilla en cero no puede alcanzar la cuatro. Para $i_2$ es óptimo empezar en la uno, saltar a la dos en $5$ y tomar todas las marcas desde ese momento. La alternativa que empieza en la cuatro sólo cobra una. En el tiempo $3.5$ las columnas son por tanto tres y uno respectivamente, contradiciendo (3) sin importar el desempate. Aquí $p_1=3,p_2=2$ y no es viable la asignación inversa. Este ejemplo descarta un orden determinista general. No prueba el fracaso de un límite $J_1$ para esos datos.

---

<a id="capitulo-211"></a>

## [211] Oscilación del equilibrio ordinario y origen estacionario

El control de primera media necesita sólo el flujo exacto del equilibrio y los premios a escala característica. No presupone una cota sobre la susceptibilidad ni una tasa uniforme de mezcla.

### 1. Ley y resultados

Se toman $\ell=c^{-1}\to\infty$, $M=\sqrt\ell$, $r=r(c)=-c_\ell$ de [208, §2], $v=v(r)=b_\ell$. Sean $h_i(t)$ las alturas de la recta, ancladas en $h_0(0)=0$, con gradientes $\eta_i=h_{i-1}-h_i$ en una ley estacionaria en espacio y tiempo que satisface
$$
                \mathbb E\eta_i=r,\qquad
                \mathbb E(1+\eta_i^+)=v .                       \tag{1}
$$
La lectura es en sitio y tiempo ordinarios. En cada corte determinista el perfil de gradientes es independiente de los relojes futuros. Es la evolución de [59, §1] en la recta, de modo que en tiempo finito sólo se consulta un cono finito hacia la izquierda, como en [208, §1]. Basta suponer (1) e integrabilidad de cada gradiente. Indicamos abajo por qué existen tales leyes.

Sea
$$
       X_i(t)=h_i(t)-h_0(t)+ri .
$$
Para $\nu\ge1$ fijo, todo $1\le n\le\ell^\nu$ entero y todo tiempo determinista $t$,
$$
              \mathbb E\max_{|i|\le n}|X_i(t)|
                                          \le C_\nu M\sqrt n .   \tag{2}
$$
También para $K$ entero, $1\le K\le\ell^\nu$, $T=\ell K$, $S=M K^{1/3}$ se tiene
$$
       \mathbb E|h_K(T)-h_0(0)-Tv+rK|\le C_\nu S.               \tag{3}
$$
Los índices o tiempos de anclaje se pueden trasladar determinísticamente.

Para el destino $(K,T)$, denotemos por $\mathcal O$ el conjunto de todos los sitios del corte cero que realizan el máximo estacionario, incluidas todas las posibilidades de empate. Sea $R=K^\epsilon$ de [209] para un grado polinómico suficiente. Si $K\to\infty$, para $1\le A\le R/10$ se tiene
$$
          \Pr\{\exists i\in\mathcal O:\ |i|>2 A K^{2/3}+1\}
                                                   \le C_\nu A^{-3/2}. \tag{4}
$$
El control en (4) es para un destino determinista. En los tres enunciados las constantes valen para cualquier ley como en (1).

### 2. Existencia y fuentes

Se puede usar directamente el argumento del equilibrio de la línea superior con la identificación de [208]. Detallamos esta parte para fijar las hipótesis. En la recta completa se usa $\eta$ en los enteros. En una marca de $i$ se trasladan $f(\eta_i)=1+\eta_i^+$ unidades de $i$ a $i+1$, quedando $\min(\eta_i,0)-1$ en $i$. Por compensación en equilibrio la corriente temporal en cada columna tiene media $v t$ en duración $t$. La regla es Feller en la topología producto. Para cada lista finita de consultas la dependencia del estado inicial se restringe a una lista finita aleatoria de columnas en cada tiempo fijo, con independencia de los valores iniciales. Se aplica convergencia dominada a funciones continuas acotadas, usando el mismo reloj en datos que convergen coordenada a coordenada.

Arrancamos de $h_i(0)=\lfloor-ri+U\rfloor$ con fase uniforme en $[0,1)$ independiente. Las leyes de gradientes son invariantes por traslaciones, de media $r$ en cada tiempo por conservación y finitud de las medias de las corrientes. Esto último se sigue del cono y el conteo de palabras de [208, §1], usando que al cambiar la entrada real por su piso las alturas cambian en a lo sumo uno. La corriente esperada dividida por el tiempo tiende a $v$ por [208, (2)]. Para $\nu_t$ el promedio temporal de las leyes hasta $t$, resulta
$$
 \int [1+(1-c)\eta_0^++c\eta_0^-]\,d\nu_t
         = t^{-1}\mathbb E[h_0(t)-h_0(0)]-cr\longrightarrow G(c).
$$
A $c$ fijo los dos coeficientes son positivos. Hay ajuste en el producto por el control de cada coordenada y la elección de umbrales con probabilidades sumables. Todo límite subsecuencial es invariante por el promedio y la propiedad Feller, e integrable por Fatou.

En toda ley invariante integrable con media $r'$ y corriente media $v'$ (en este párrafo $v'$ es un número), Jensen condicional a los relojes futuros da $tv'\ge\mathbb E W_t(r')$. En efecto, anclada la entrada en el sitio de observación, la media condicional del máximo domina el máximo para la entrada afín media. Por [208] su costo $v'-cr'$ es al menos $v(r')-cr'\ge G(c)$. Por lo tanto en el límite anterior hay igualdad y convergencia de las medias del integrando no negativo. Truncando, se obtiene integrabilidad uniforme del costo por la subsucesión y se conserva la media $r$. El flujo es $v$ y se cumple (1). La construcción bilateral se obtiene por consistencia iniciando en la ley invariante al borde izquierdo de cualquier intervalo de tiempo y usando relojes independientes hacia adelante.

Esta es la adaptación de [A] de la carpeta superior, `../notas/A/OSBD_integrabilidad_bulk.md` §3.1, SHA-256 abreviado `0ee03802ef56c913`. La consulta del 14 de diciembre incluye `../avances/revision.md`, `1714334f4b805f09`, §83, favorable a esos insumos. El tomo III `../avances/objetivo_2/manuscrito_forma.md` caps. 55 y 60 con la revisión citada en [208, §4] permite además hablar del único equilibrio de densidad determinista $r$ para cada $c$, sin exigir uniformidad en su construcción. Para (2)–(4) no se necesita esa identificación. No hay dependencia de una estimación de oscilación en la prueba anterior. En particular el límite temporal se tomó a $c$ fijo y no se ha pasado un error dependiente de un compacto al régimen $c\to0$.

### 3. Un corte y una semilla

Trabajamos primero con $K$ entero grande, $K\le\ell^{2\nu+2}$, con $T,S$ de §1. Para $a,b$ enteros pongamos
$$
              C(a,b)=H_{0,T}(a,b)-Tv+r(b-a)
$$
y $C^+(a,b)$ con el piso cero en $H$ antes de centrar. Para $|i|\le K^{2/3}$, las familias de $C^+(i,K)$ y $C^+(-K,i)$ tienen la primera media del supremo de los módulos acotada por $C_\nu S$. Esto vale en realidad en cada orden fijo con la norma correspondiente, por [60, §3]. En la segunda familia trasladamos conjuntamente todas las columnas en $K$ unidades, de modo que $(-K,i)$ se convierte en $(0,K+i)$. Se conserva la ley del supremo de esa familia y el centro por avance. Ahora, por separado en cada familia, el cambio exacto de [209, §1] lleva esas puntas a un compacto fijo en las coordenadas de [59], con el mismo centro y altura. El control uniforme para $K$ y $\ell$ suficientemente grandes se sigue por sucesiones. La falta de acceso para cualquiera de esos pares tiene probabilidad $\le C e^{-c_0 T}$ por [208, §1], pues el avance es $\le 2K$ y $\ell$ grande.

Escribamos $Y=h_K(T)-h_0(0)-Tv+rK$, de media cero por (1). Por la composición de la evolución,
$$
         Y\ge X_i(0)+C(i,K)
$$
para cada $i$ de la ventana. En el evento de acceso simultáneo tomamos el máximo de $X_i(0)$ y acotamos la pérdida por el supremo de $|C^+(i,K)|$. Ese evento depende sólo de los relojes futuros y es independiente de todo el perfil de entrada. En el complemento usamos $Y\ge X_K(0)-Tv$ por monotonía temporal, con $X_K(0)$ de media cero independiente del evento. Así
$$
   \Pr\{\text{acceso simultáneo}\}\,
     \mathbb E \max_{|i|\le K^{2/3}} X_i(0)
                         \le C_\nu S+ C T e^{-c_0 T}.
$$
La misma comparación con $i=0$, usando en el complemento $\mathbb E|X_K(0)|\le C MK$ por (1) y [208, (4)], da $\mathbb E Y^-\le C_\nu S$. Como $\mathbb E Y=0$ se obtiene (3).

Para el otro signo de la oscilación usamos el mismo origen $-K$ y todos los destinos $i$ de la ventana. Escribamos
$$
           Z_i=h_i(T)-h_{-K}(0)-Tv+r(i+K).
$$
Se tiene $\mathbb E Z_0=0$, $Z_i-Z_0=X_i(T)$. En acceso simultáneo $\min_i Z_i\ge-\max_i|C^+(-K,i)|$. En el complemento
$$
       \min_i Z_i\ge -X_{-K}(0)+\min_i X_i(0)-Tv .
$$
La esperanza del costo en el complemento está acotada en módulo para esta cota inferior por $C(T+MK)e^{-c_0 T}$, usando independencia y
$\mathbb E|\eta_i|=2(v-1)-r\le C M$ para sumar sobre toda la ventana. En consecuencia
$$
         \mathbb E\max_{|i|\le K^{2/3}}(-X_i(T))\le C_\nu S .
$$
Por estacionariedad esta desigualdad vale también en tiempo cero. Tomando $K=\lceil n^{3/2}\rceil$ resulta (2). Para tamaños acotados basta en (2) el primer momento de cada gradiente. En (3) se usa $Y\ge X_K(0)+N_K(0,T]-Tv$, pues siempre se pueden cobrar todas las marcas de la columna $K$. Aquí $N_K$ es el conteo de un reloj de tasa uno y, para $K$ acotado, $\sqrt T+T(v-1)+MK=O(M)$.

### 4. Un comparador determinista para cada lado

Para $a=\lceil 2 A K^{2/3}\rceil$ y $j=K$, supongamos que gana en $j$ algún origen $i\ge a$. Compárese con un camino de $a$ a $j+a$. Se tocan por orden de los extremos, ya que las trayectorias avanzan de una en una y no hay marcas simultáneas. Se pueden intercambiar sus partes finales en un contacto, asignando a los prefijos los cobros hasta el contacto inclusive. Así
$$
 H(i,j)+H(a,j+a)\le H(a,j)+H(i,j+a),
$$
donde se sobreentienden los tiempos. La misma desigualdad con la misma orientación vale si $i\le a$ y $a$ es negativo, usando ahora $j+a<j$. Si las parejas de comparación tienen acceso se sigue, para uno u otro signo con su correspondiente hipótesis,
$$
       h_{j+a}(T)-h_j(T)+ra\ \ge\ C(a,j+a)-C(a,j).               \tag{5}
$$
No hace falta usar las probabilidades de las parejas con origen $i$ elegido.

En [209, (2)] las dos parejas del lado derecho de (5) tienen posiciones reescaladas $a/W,a/W$ y $a/W,0$ en tiempos cero y uno, con $W=2K^{2/3}$. Para el signo negativo se usa $a=-\lceil A W\rceil$. En ambos casos, con fallo $\le C R^{-100}+C e^{-d_0 A^3}$, el lado derecho es al menos $A^2 S/2$ por la parábola y las colas puntuales de [87, §6]. En efecto cada residuo parabólico tiene cola en nivel $u$ acotada por $C\exp(-d u^{3/2})$ uniformemente en las posiciones a duración uno. La primera media del módulo del lado izquierdo es $\le C_\nu M\sqrt{|a|}\le C'_\nu S\sqrt A$ por (2) y traslación, ampliando el grado polinómico si hace falta. Markov y la unión en los dos signos dan (4).

Esta prueba sólo consulta el paisaje a duración uno en cuatro puntos deterministas y la oscilación a la salida. El intercambio controla la existencia de **cualquier** ganador lejano, sin elegir una ley sesgada de orígenes.

---

<a id="capitulo-212"></a>

## [212] Acoplamiento con el horizonte estacionario en ventanas polinómicas

En una losa suficientemente larga se pueden comparar dos perfiles de salida usando sólo la localización de sus orígenes en los dos bordes de la ventana de observación. El costo esperado de separar los dos comparadores se calcula exactamente en el paisaje.

### 1. Resultado en ley ordinaria

Sean $\ell=1/c\to\infty$, $M=\sqrt\ell$, $r=r(c)$ de [208], $n\to\infty$ entero con $n\le\ell^\nu$ para $\nu\ge1$ fijo. Tomemos las escalas y pendientes
$$
               D=M\sqrt{n/2},\qquad
               r_\xi=r-\frac{2D}{n}\xi .
$$
En la ley estacionaria ordinaria de [211] acoplamos las pendientes por los mismos relojes, con ley conjunta invariante en espacio y tiempo. En el corte cero sean
$$
             F_\xi(j/n)=
                  \frac{h_j^{r_\xi}(0)-h_0^{r_\xi}(0)+rj}{D},
                              \qquad j\in\mathbb Z,
$$
con interpolación lineal. Se mantiene $r$, y no la pendiente desplazada, en el centrado.

Sea $G=(G_\xi)_{\xi\in\mathbb R}$ el horizonte estacionario de [Busani, Seppäläinen y Sorensen, §2.4](https://arxiv.org/pdf/2203.13242#page=6), anclado en cero. Cada marginal es un browniano bilateral con varianza dos por unidad y deriva $2\xi$. Hay $e>0$ según $\nu$ tal que para $B=n^e$ y cualquier lista determinista $\Xi\subset[-B,B]$ con cardinal $\le 10 n^{5e}$ existe un acoplamiento que cumple
$$
    \Pr\left\{\max_{\xi\in\Xi}
           \sup_{|x|\le B}|F_\xi(x)-G_\xi(x)|> C n^{-5e}\right\}
                                                    \le C n^{-9e}.   \tag{1}
$$
Se puede además incluir toda la familia sobre $[-B,B]$, continua por la derecha en $\xi$ con límites a izquierda en $C_{\rm loc}(\mathbb R)$, con
$$
    \Pr\left\{\int_{-B}^B \sup_{|x|\le B}
                    |F_\xi(x)-G_\xi(x)|\,d\xi>C n^{-2e}\right\}
                                                   \le C n^{-9e}.   \tag{2}
$$
Se puede tomar la pareja independiente de todos los relojes futuros al corte. Las probabilidades en (1)–(2) son para una escala $n$ por vez. En particular $D$ se elige sin conocer el coeficiente de varianza en el límite $n\to\infty$ a $\ell$ fija.

### 2. La familia en los mismos relojes

Para $|\xi|\le 2B$ se tiene $r_\xi/M\to-1$ uniformemente. Existe $c_\xi$ interior con $r_\xi$ entre los apoyos en el sentido de [208, (3)], por maximización de (1) de esa nota. Para cada pendiente podemos usar (1) de [211]. Damos los detalles para tener el orden simultáneo.

Tomemos una lista numerable densa que incluya todos los índices deterministas que se usarán en la prueba. Para cada sitio $i$ usemos una uniforme independiente $U_i$ y los gradientes iniciales $\lfloor r_\xi+U_i\rfloor$ para todos los índices de la lista. Son no crecientes en $\xi$ y la evolución común conserva el orden por la regla de transferencia de [211, §2]. Para cada pendiente, la corriente media hasta tiempo $t$ dividida por $t$ converge a $v(r_\xi)$. En efecto respecto de la entrada afín el error de la altura en el sitio cero está acotado por el máximo en valor absoluto de las sumas parciales de los errores de redondeo hasta el extremo del cono $D_t$ de [208, §1]. Condicional a los relojes su primera media es a lo sumo $2\sqrt{D_t}$ por la desigualdad maximal de segundo momento. Al promediar en tiempo, [211, §2] se aplica sin más cambio. Se extrae un límite común en el producto numerable por ajuste coordenada a coordenada, preservando (1) de esa nota en cada marginal y el orden conjunto casi seguro. La evolución en el producto sigue siendo Feller por dependencia finita de cada prueba cilíndrica en los relojes. Se obtiene la ley bilateral estacionaria con relojes comunes.

En un corte fijo se completa a derecha en $\xi$ por monotonía de cada gradiente entero y acotación local entre dos índices de la lista. En un bloque espacial finito sólo hay finitos cambios en un compacto interior de índices. Para cada índice determinista fijado de antemano, casi seguramente no hay salto en ese índice, pues la esperanza de la diferencia en valor absoluto de dos gradientes ordenados es la diferencia de sus medias, $2D|\xi-\eta|/n$. Esto justifica las marginales al completar, con la misma corriente por Lipschitz de $f$ y continuidad de $v$. Se puede incluir un margen exterior antes de completar. Las evaluaciones en cualquier lista finita y su evolución en un intervalo fijo coinciden con los límites laterales por el cono finito. Estas observaciones permiten realizar la familia con los lados indicados. Si se usa la unicidad de [208, §4] y [A, §3.2] para las densidades deterministas, la construcción coincide con la ordinaria de la línea superior. La prueba de (1) sólo necesita la estacionariedad conjunta y (1) de [211] en cada marginal. La de (2) usa además el orden.

### 3. Elección de una losa más larga

Usamos una losa de $K=\lceil n^{3/2+90e}\rceil$ avances nominales y tiempo $T=K\ell$. Para simplificar los índices la tomamos de $0$ a $T$ y leemos las salidas ancladas en $K$. Por estacionariedad conjunta tienen la ley requerida, con los relojes posteriores independientes. Ponemos
$$
        S=M K^{1/3},\quad W=2K^{2/3},\quad
        h=n/W\asymp n^{-60e},\quad D=S\sqrt h,\quad
        A=n^{10e},\quad z_\xi=\xi/\sqrt h .
$$

Fijamos $\gamma=1/1000$ en [208]. Elegimos $e<1/1000$ suficientemente pequeño según $\nu$ para que $\ell^\gamma\ge n^{100e}$ y los parámetros $R$ de [209] y de [211, (4)] sean $\ge n^{100e}$ a los tamaños en prueba. Esto es posible usando de antemano el grado $4\nu+4$ para $K$ y para todo $K'\in[K/2,2K]$, con $\ell'\in[\ell/2,2\ell]$. Todas las condiciones se imponen para $n,\ell$ suficientemente grandes.

Se tiene
$$
     c_\xi/c\longrightarrow1,\qquad
                   \frac{K-c_\xi T}{W}=z_\xi+o(1)               \tag{3}
$$
uniformemente para $|\xi|\le 2B$. La primera afirmación se deduce de [208, (4)–(5)]. En efecto $r_\xi\sim-M$ y $c_\xi$ maximiza la fórmula de $v$. Para la segunda se usa [208, (7)] con $P>2\nu+2$ y $\delta=\max(c,c_\xi)$. Si $|c-c_\xi|\ge\delta^{1+P}$, con $u=(c_\xi-c)/c$,
$$
       -\sqrt{2/n}\,\xi
              =\big(1-(1+u)^{-1/2}\big)(1+O(c^\gamma)).
$$
Por tanto $u=-2\sqrt{2/n}\,\xi+O(\xi^2/n+c^\gamma|\xi|/\sqrt n)$. Al multiplicar por $-K/W$ el error es $o(1)$ y el término principal es $z_\xi$. Si la separación es menor, $|u|\le C c^P$ y también $|r_\xi-r|/M\le C c^P$ por monotonía de los apoyos y la estimación anterior de secantes en $c(1\pm C_0 c^P)$ con $C_0$ fijo suficientemente grande. Así los dos miembros de la segunda aproximación de (3) son $o(1)$.

Tomamos el acoplamiento de los relojes de la losa con el paisaje $L$ de [209] y la entrada estacionaria independiente de esa pareja. Cuando se usan relojes anteriores o posteriores para construir las demás variables, se puede restringir primero la ley conjunta a los relojes de la losa y al paisaje, y completar el pasado y el futuro sin introducir dependencia con ese futuro. Los bordes de tiempo fijo no tienen marcas casi seguramente.

### 4. Las dos entradas y la localización

Sea $\widetilde G$ un horizonte estacionario independiente de esa construcción. En el paisaje de la losa pongamos
$$
     Y_\xi(y)=\sup_{x\in\mathbb R}
        \{\sqrt h\,\widetilde G_\xi(x/h)+L(x,0;y,1)\},\qquad
     G_\xi(u)=\frac{Y_\xi(hu)-Y_\xi(0)}{\sqrt h}.
$$
El proceso $G$ tiene la ley del horizonte estacionario por [BSS, teorema 2.1, invariancia](https://arxiv.org/pdf/2203.13242#page=7). En efecto $h^{-1/2}L(hx,0;hy,1)$ tiene la ley de la sección a duración $h^{-3/2}$, por la escala del paisaje, independientemente de $\widetilde G$. La entrada de $Y_\xi$ es marginalmente un browniano de varianza dos con deriva $2z_\xi$.

Sea $N=\lceil n B\rceil$ y $b=N/W\le 2Bh$. Consideremos las dos semillas deterministas por índice
$$
      a_-=\lfloor W(z_\xi-4A)\rfloor,\qquad
      a_+=\lceil W(z_\xi+4A)\rceil,\qquad x_\pm=a_\pm/W .
$$
Con fallo $\le C n^{-15e}$ por índice fijo se cumplen las dos afirmaciones siguientes.

* En la salida estacionaria de pendiente $r_\xi$ hacia $K-N,K+N$ todos los orígenes del tiempo cero están entre $a_-$ y $a_+$.
* Para $Y_\xi$ hacia $-b,b$ todos los orígenes están en $[x_-,x_+]$.

En la primera usamos [211, (4)] con $\ell_\xi=1/c_\xi$ y $K_\xi=c_\xi T\sim K$, trasladando el origen nominal hasta cada destino menos $\lfloor K_\xi\rfloor$. Si $K_\xi$ no es entero la prueba de [211, §4] vale con $j=\lfloor K_\xi\rfloor$ en vez del entero exacto. En [209, (2)] se toman los índices de destino $\lfloor K_\xi\rfloor$ y $\lfloor K_\xi\rfloor+a$, con las mismas posiciones nominales $0,a/(2K_\xi^{2/3})$. El avance en el centrado es el real de la pareja de índices. No se cambia la ley de equilibrio. Como $b=o(1)$ y se tiene (3), basta el radio $2 A K_\xi^{2/3}+1$ en cada caso.

En la segunda, el máximo de la parábola más la deriva en cada destino $y$ se da en $z_\xi+y$, y la pérdida determinista es $(x-z_\xi-y)^2$. Restamos allí el valor browniano y el residuo parabólico. Los dos destinos son deterministas. En cada anillo diádico $d\le |x-z_\xi-y|\le 2d$ a partir de $d=A$, la probabilidad de que el incremento browniano exceda $d^2/3$ es $\le C e^{-c_0 d^3}$ por reflexión. El módulo del residuo parabólico en el anillo y en el centro queda por debajo de $d^2/4$ salvo probabilidad $O_p(d^{-p})$ para todo $p$ fijo. En efecto en [183, (2)] a duración uno el logaritmo es $O(\log(2+d))$ porque $|z_\xi|\le C n^{31e}$ y $d\ge n^{10e}$. La variable aleatoria de esa cota tiene cola de potencia exponencial. La suma da la afirmación, incluyendo la existencia del máximo por continuidad y caída en el infinito.

### 5. Comparación de incrementos

Escribimos $U(x,y)$ para el núcleo de semilla de [209, (1)] a tiempos $0,1$. A posiciones $x=i/W$, $y=j/W$ sus columnas son $i,K+j$. Se toma siempre el entero exacto en esta notación. El núcleo sin piso tiene la desigualdad de Monge de [211, §4] para todos los orígenes y destinos en orden, y el paisaje la misma por intercambio de geodésicas en un contacto. En ambas leyes el valor con dos parejas cruzadas finitas garantiza que las dos parejas ordenadas tienen valores finitos.

Si en los extremos de un intervalo todos los orígenes óptimos están entre dos bordes, ocurre lo mismo para los destinos intermedios. En efecto, un origen exterior de un destino intermedio se podría intercambiar con el del extremo correspondiente por Monge. Al sumar las alturas de entrada se conserva la suma y por optimalidad el extremo también admitiría el origen exterior. Esta afirmación vale para los destinos enteros del problema discreto. Para el paisaje basta aplicarla en la lista finita de interés.

Para un máximo $Y$ con entrada arbitraria y núcleo $Q$, con los orígenes entre $x_-,x_+$, por la misma comparación para $y_1<y_2$,
$$
 Q(x_-,y_2)-Q(x_-,y_1)\le Y(y_2)-Y(y_1)
                       \le Q(x_+,y_2)-Q(x_+,y_1).              \tag{4}
$$
Se usa en la izquierda el origen ganador de $y_1$ y en la derecha el de $y_2$. Los dos bordes tienen acceso en los destinos comparados. En el caso discreto la entrada efectiva es $(h_i^{r_\xi}(0)+ri)/S$, de modo que el incremento de salida de $0$ a $j/W$ es $\sqrt h F_\xi(j/n)$ tras trasladar el marco de observación de §3. En el continuo es $\sqrt h G_\xi(j/n)$.

Por [209, (2)] los valores discretos en las dos semillas difieren de los continuos en $\le 2 R^{-4}$ simultáneamente. Las puntas están en el dominio pues $|x_\pm|\le C n^{31e}$. Para
$$
                 V(y)=L(x_+,0;y,1)-L(x_-,0;y,1)
$$
la diferencia $V(b)-V(-b)$ es no negativa por Monge. De (4) con el ancla en cero y el incremento en el orden correspondiente a cada signo de $j$ se deduce
$$
     \max_{|j|\le N}|F_\xi(j/n)-G_\xi(j/n)|
             \le h^{-1/2}\{V(b)-V(-b)+4R^{-4}\}.                 \tag{5}
$$
La media del primer término de la derecha se calcula sin condicionar en los aciertos. Como la media del residuo parabólico es la misma en cada pareja a duración uno,
$$
       h^{-1/2}\mathbb E[V(b)-V(-b)]
         =4 b(x_+-x_-)/\sqrt h\le C B A\sqrt h\le C n^{-19e}.
$$
Así el costo de un error superior a $C n^{-5e}$ en (5) por índice es $\le C n^{-14e}$ más los fallos de §4 y [209]. El término determinista es $O(n^{-370e})$. La interpolación añade a lo sumo la oscilación del browniano con deriva en cada paso $1/n$, de orden $\le n^{-5e}$ salvo probabilidad menor que toda potencia prescrita de $n^{-1}$, por reflexión y unión sobre las celdas. Se obtiene (1).

### 6. Integración en la pendiente

Se puede añadir a la lista una malla de paso $\le n^{-4e}$ en $[-B,B]$ con ambos extremos, aumentando sólo por una constante la cuenta que se acaba de hacer. Los incrementos espaciales de $F_\xi$ son no decrecientes en $\xi$. Lo mismo vale casi seguramente para $G_\xi$. Una justificación independiente de esta última propiedad es aplicar (1) a cualquier lista racional fija, con los perfiles de §2 en una sucesión de escalas crecientes. Las desigualdades de incrementos en posiciones racionales son cerradas y pasan al límite en ley. La continuidad espacial y la continuidad a derecha del horizonte en su índice las extienden simultáneamente.

En cada celda de la malla de pendientes, el cambio en norma uniforme en $[-B,B]$ respecto del perfil izquierdo queda acotado por el aumento del incremento espacial total en $[-B,B]$ entre los dos extremos de la celda, tanto para $F$ como para $G$. Se usan el ancla en cero y la monotonía de los incrementos. Al sumar las integrales, la contribución de esos cambios está acotada por el paso máximo por la suma de los dos aumentos totales de $-B$ a $B$. En el acierto de la lista basta acotar el de $G$, más $O(n^{-5e})$ por (1). Los dos perfiles $G_{\pm B}$ son marginalmente brownianos de varianza dos y derivas $\pm2B$, luego el aumento es $\le C B^2$ salvo probabilidad $\le C\exp(-c_0 B^3)$. El error integrado de los perfiles izquierdos es $\le C B n^{-5e}$. Esto da (2).

### 7. Comparación con las notas de la otra línea

La fuente para la normalización y la pregunta es el cap. 33 §1 del tomo II de densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, con dictámenes positivos en `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§5 y 14. También se consultó el tomo VII `../avances/objetivo_2/manuscrito_campo.md`, `ea8937ae2dd7e102`, cap. 159 §1, y la revisión `../avances/objetivo_2/campo/revision.md`, `548dcfc40482d334`, §§5 y 13. La construcción del orden del §2 usa la regla de [A] §§3.1–3.2, en la versión y revisión de [211, §2]. Consultas del 14 de diciembre. En el cap. 33 se parte de un principio de invariancia de los perfiles y se usa la atracción del horizonte. En el cap. 159 hay una aproximación con un movimiento browniano a todos los tamaños, con constantes en compactos interiores. Ninguno de los dos controles se introduce como hipótesis. Para el capítulo de equilibrio conjunto bastan aquí el resultado externo de invariancia de BSS, [209] y la localización de primera media [211]. En particular (1) da directamente el principio de invariancia a una escala al tomar $\xi=0$.

En las unidades de [209], a tamaño de observación $K_0=(n/2)^{3/2}$ se tiene $n=W_0$, $D=S_0$ y $r_\xi=r-M K_0^{-1/3}\xi$. En la losa auxiliar de §3 se usó en cambio $n/W\to0$. Todas las constantes de (1)–(2) son uniformes en la ventana polinómica indicada. No se invierte el orden de los límites para inferir $\chi(r)\sim M^2$, ni se concluye aún convergencia de las probabilidades de coincidencia exacta a partir de la proximidad de las funciones.

---

<a id="capitulo-213"></a>

## [213] Dos caminos sin cobros comunes en un tubo angosto

Adaptación del argumento de condicionamiento de la línea de densidad fija. El costo de mirar muchos extremos se paga con una potencia en la escala de las columnas. Se recortan los premios para que un fallo de aproximación del campo no cueste el número de esos extremos.

### 1. Enunciado

Usamos las unidades de [209] con $K=cT\to\infty$, $\ell=1/c\to\infty$, $K\le\ell^\nu$, $\nu\ge1$ fijo. Denotamos $S=\sqrt\ell K^{1/3}$, $W=2K^{2/3}$, $r=r(c)$, $v=v(r)$. En la losa $[0,T]$ de los relojes ordinarios, para cada pareja de columnas de origen y destino en $[-K^2,K^2]$, se elige un óptimo de semilla si hay acceso. El desempate usa un orden determinista y boreliano de las listas finitas de marcas cobradas que se conserva al añadir o quitar marcas no listadas. Por ejemplo, tras maximizar el número de cobros se puede minimizar lexicográficamente la lista de tiempos. Se permite omitir cobros como en [59, §2]. La elección es una sola por pareja.

Existen $\delta,\lambda_0,d_0>0$ según $\nu$ con la siguiente propiedad. Sean $[a,b]\subset[0,1]$ determinista de longitud $l\ge K^{-\delta}$ y $J$ entero, $\log^2 K\le J\le K^\delta$. Pongamos
$$
    q=l/J,\qquad t_i=a+iq\ (0\le i\le J),\qquad
    W_q=Wq^{2/3},\qquad S_q=S q^{1/3}.
$$
Con fallo $\le C K^{-20\delta}$ vale lo siguiente para **todas** las parejas a la vez. Sea $\pi$ la columna de un óptimo elegido con
$$
         |\pi(Tt_i)-Kt_i|\le K^\delta W\qquad(0\le i\le J).
$$
Toda otra cadena que recorra $[Ta,Tb]$, que no cobre ninguna de las marcas elegidas de $\pi$ allí y que satisfaga
$$
                |\pi'(Tt_i)-\pi(Tt_i)|\le\lambda_0 W_q
                                      \qquad(0\le i\le J)
$$
tiene premio centrado en ese tramo
$$
         \#\pi'-Tlv+r(\pi'(Tb)-\pi'(Ta))<-d_0 J S_q .            \tag{1}
$$
El símbolo $\#\pi'$ cuenta sólo las marcas que cobra en el tramo. Se admite cualquier cadena del modelo de [59], con columna inicial libre y sin sumarle datos de entrada. Las posiciones se leen en el tiempo físico. Los tiempos de la lista no llevan marcas casi seguramente.

No se ha elegido $\pi$ con un perfil aleatorio a priori. En particular se puede optimizar, después de ver la losa, sobre los extremos y sus premios de entrada, usando siempre para cada pareja la elección indicada. No se exige que la segunda cadena sea óptima. La prueba también admite una cantidad polinómica fija de listas de pares con distintos desempates de esa clase.

### 2. Un paso de premio negativo

En un paisaje dirigido $L$ escribimos $Z(x,y)=L(x,0;y,1)+(x-y)^2$. Su ley conjunta es estacionaria por traslaciones independientes en los dos argumentos por [166, (1), §4]. Su media en cero es estrictamente negativa. En efecto, por composición a tiempo dos, si la media a duración uno es $\mu$, entonces $2^{1/3}\mu\ge2\mu$. En igualdad la suma de los dos tramos con corte cero daría el máximo casi seguramente, pues la diferencia es no negativa e integrable. Por independencia la varianza de la suma sería el doble de la de una sección en cero, incompatible con el factor $2^{2/3}$ por escala. Se usaron las marginales Tracy–Widom no degeneradas y los momentos de [87, §6].

Por continuidad y los momentos del supremo en compactos, existen $\lambda_0>0$, $D_0>1$ y $d_0>0$ tales que
$$
            \mathbb E\max\left(-D_0,
               \sup_{|x|,|y|\le\lambda_0} Z(x,y)\right)\le-5d_0.
$$
Primero se reduce el lado y luego se aumenta $D_0$. En cualquier traslación de ese cuadrado, con $L$ en vez de $Z$ la misma expresión satisface la cota superior, pues se resta la parábola no negativa.

Para cada paso de duración $qT$, consideremos el máximo de semilla entre dos ventanas deterministas de radio $\lambda_0 W_q$ en sus cortes extremos, centrando **cada pareja** por $v qT-r(j-i)$ y dividiendo por $S_q$. Los centros en los tiempos $Tt_{k-1},Tt_k$ se suponen a distancia $\le K^\delta W$ de $Kt_{k-1},Kt_k$. Permitimos valor $-\infty$. Sea $U$ este máximo y
$$
              \widehat U=\max(-D_0,\min(U,J^{2/5})).
$$
Con $\delta$ suficientemente pequeño se tiene uniformemente en las ventanas
$$
              \mathbb E\widehat U\le -3d_0,\qquad
              \mathbb E\widehat U^2\le C.                          \tag{2}
$$

En efecto aplicamos [209, (2)] a tamaño $K'=qK$ y la misma $\ell$ trasladando el comienzo del paso a cero y el origen de columnas a $\lfloor K t_{k-1}\rfloor$. En las unidades del paso las posiciones tienen módulo a lo sumo $2+K^\delta q^{-2/3}+\lambda_0$. Se eligen los argumentos espaciales de modo que la columna inicial relativa sea $W_q x$ y la final $K'+W_q y$, enteras exactas. Como $q\ge K^{-2\delta}$, fijamos $\delta$ tan pequeño que $R'=(K')^\epsilon\ge K^{100\delta}$, con el exponente de [209]. Los argumentos caen en $\mathcal D_{R'/2}$. En el acierto, $U$ se acota por el supremo de $L$ en el cuadrado correspondiente más $2(R')^{-4}$. Para el segundo momento se acota la parte positiva por la del supremo de $Z$ más ese error, y la negativa de $\widehat U$ por $D_0$. En el fallo basta $C(D_0^2+J^{4/5})(R')^{-100}=o(1)$ para las dos estimaciones. Esto prueba (2).

A la vez, en la ley de los relojes originales, con fallo $\le C K^{-30\delta}$, **ningún** paso ni pareja de las ventanas admitidas en §2 da un premio centrado en esas unidades superior a $J^{2/5}$. En efecto por paso se usa una sola vez [209, (2)] simultáneamente para todas las columnas del dominio y se suman sus fallos. Para cada pareja determinista, por [87, §6], la probabilidad de que el paisaje supere $J^{2/5}/2$ es $\le C\exp(-c_0 J^{3/5})$. En cada paso hay sólo una cantidad polinómica en $K$ de parejas enteras, y $J^{3/5}\ge(\log K)^{6/5}$. Esto justifica la unión.

### 3. Comparación en una lista fija de ventanas

Fijemos los $J+1$ centros en las bandas indicadas. En relojes frescos las variables recortadas $\widehat U_i$ por paso son independientes por los tiempos deterministas. Con $\theta=J^{-2/5}$, usando el desarrollo de la exponencial en (2), cuyo argumento está acotado superiormente por uno, resulta para $K$ grande
$$
         \mathbb E e^{\theta\widehat U_i}
                 \le 1-3d_0\theta+C\theta^2
                 \le e^{-2d_0\theta}.
$$
Luego
$$
          \Pr\left\{\sum_{i=1}^J\widehat U_i\ge-d_0 J\right\}
                                     \le e^{-d_0 J^{3/5}}.        \tag{3}
$$
Este evento es creciente en los relojes, aun con ambos recortes. Imponer una cadena que sólo use las marcas del fondo y que contradiga (1) implica la prueba de (3) en ese fondo si cada paso de la cadena tiene premio centrado en unidades de paso a lo sumo el tope superior. La suma de los centros es el centro total por telescopado y el recorte inferior sólo aumenta el premio.

### 4. La lista elegida en la muestra

Para una pareja determinista de inicio y fin integramos por la fórmula multivariante de Mecke sobre la lista completa de marcas cobradas por $\pi$, en orden cronológico, incluyendo la opción de longitud cero. Todo ocurre en un volumen determinista finito para $K,T$ fijos, pues los recorridos desde índices de $[-K^2,K^2]$ hacia el mismo rango quedan dentro de esos límites y las ventanas de §2 requieren sólo una ampliación finita. Dada la lista, la trayectoria de columnas está fijada, y se ensaya que la lista sea exactamente la elegida al insertarla en el fondo ordinario de Poisson. Se pueden omitir desde el comienzo las listas que no son factibles por sí mismas o no satisfacen la condición de banda de §1.

El evento de elección exacta es decreciente en el fondo. Quitar marcas de éste mantiene viable la lista y sólo elimina competidores, sin cambiar el orden de desempate de los sobrevivientes. La prueba de (3) con centros en las posiciones de la lista es creciente en el fondo **sin las inserciones**. Por asociación, la probabilidad de ambos eventos es a lo sumo la de elegir la lista por $e^{-d_0 J^{3/5}}$. Para justificar la asociación en esta forma, condicionamos en las cuentas de una partición finita de cada columna en intervalos. Las probabilidades condicionales de los dos sucesos tienen monotonías opuestas en las cuentas, por el acoplamiento que añade posiciones uniformes independientes. La desigualdad para su producto sigue por independencia de las cuentas e inducción en su número, usando dos copias en una coordenada. Al refinar por bisección, las esperanzas condicionales convergen a los indicadores por convergencia de martingalas, pues las cuentas determinan los procesos en ese volumen.

Al reintegrar, la masa de elección es a lo sumo uno por pareja, pues cada configuración con acceso tiene una sola lista elegida y se enumeró en orden. Un rival sin cobros comunes con esa lista usa sólo el fondo. Si contradijera (1) en el acierto simultáneo del final de §2, cada paso del rival cumpliría el tope incluso en el fondo, por la cota en la muestra original. Por tanto se verificaría la prueba de (3) en el fondo. No condicionamos la asociación en el acierto de §2. La cota de fallo final es
$$
              C K^{-30\delta}+C K^4 e^{-d_0 J^{3/5}},
$$
lo que da el enunciado. Se puede multiplicar el segundo sumando por cualquier potencia fija adicional de $K$.

### 5. Una alternativa de dos límites

Hay una variante útil para convergencia cualitativa. Fijemos $l>0$, $C_0<\infty$, un destino determinista y una entrada en una lista finita determinista de columnas, posiblemente aleatoria e independiente de la losa. Tomamos un solo óptimo de esa entrada hacia el destino, con el mismo convenio sobre el orden de desempate incluyendo el índice de partida en el certificado y con comparaciones conjuntamente medibles en la entrada. Se condiciona sólo en la entrada. En la condición de banda reemplazamos $K^\delta$ por $C_0$. Para $J$ fijo grande, haciendo tender primero $K$ a infinito, el límite superior del fallo de (1) es a lo sumo
$$
                            C e^{-d_1 J^{1/2}}                    \tag{4}
$$
con constantes que pueden depender de $l,C_0$.

En efecto §4 se aplica con la lista marcada por el índice inicial. La condición de que sea elegida sobre todas las partidas sigue siendo decreciente y la masa integrada es a lo sumo uno para todo el destino. Para imponer simultáneamente el tope superior de §2 se usa ahora un dominio espacial de radio $C(l,C_0)J^{2/3}+2$ en las unidades de paso. En cada paso el máximo de $Z$ en ese dominio está acotado por $C(l,C_0) M_L \log^{2/3}(2+J)$ por [183, (2)], con $\Pr(M_L>u)\le C e^{-d u^{3/2}}$. La unión de los $J$ fallos en el nivel $J^{2/5}/2$ da la cota de (4) para $J$ grande. El costo de las aproximaciones de campo desaparece a $J$ fijo, y en (2) basta tomar $K$ suficientemente grande según $J$. Esto prueba (4), sin una hipótesis sobre el número de orígenes posibles del destino.

En particular, con las hipótesis de esta variante y para cualquier $C_1$ fijo, la probabilidad de que haya un rival sin cobros comunes en el tramo, con premio centrado $\ge-C_1 S$ allí y a distancia uniforme $\le \zeta W$ de la elegida en todo el tramo, cumpliendo ésta la condición de banda en todo el tramo, tiende a cero al hacer primero $K\to\infty$ en límite superior y luego $\zeta\downarrow0$. En efecto imponemos $\zeta\le\lambda_0(l/J)^{2/3}$ y elegimos $J$ con $d_0 J^{2/3}l^{1/3}>C_1$. Se usa (4) y se hace crecer $J$. El intervalo y la banda se fijan antes de estos límites.

### 6. Fuente y diferencias

La prueba adapta el cap. 10 §§1–3 del tomo I de la carpeta superior, `../avances/objetivo_2/manuscrito_equilibrio.md`, `2e10e3e000ea06df`, en particular (SinParCercano) y la comparación decreciente en la lista de Mecke. Se consultó el 14 de diciembre junto a `../avances/objetivo_2/revision.md`, `4621712557d473e9`, §§6 y 16, favorables al argumento. Allí se controlan muchas salidas para una entrada fija mediante el número de prefijos y el primer o último destino por clase, bajo (CU) interior. Aquí en §4 el número de extremos se paga explícitamente y en §5 hay una única elección. No usamos los precios de un paso ni el número de ramas de esa línea, ni sus cotas sobre los datos elegidos. Los premios negativos se han probado de nuevo mediante [209] y la simetría del paisaje, que no dependen de este lema. De esta forma se conservan escalas y probabilidades uniformes para $K\le\ell^\nu$, aun cuando $c\downarrow0$.

---

<a id="capitulo-214"></a>

## [214] Evolución estacionaria y caminos desde el horizonte

Se acopla la evolución ordinaria a partir de un corte con la del horizonte estacionario. Se obtiene un error de potencia uniforme para las alturas. Para trayectorias se fija la lista de destinos antes de ver el ambiente.

### 1. Enunciado

Tomamos $n\to\infty$ entero, $n\le\ell^\nu$ con $\nu\ge1$, $\ell\to\infty$. Sean $K=(n/2)^{3/2}$, $T=K\ell$, $W=n$, $S=\sqrt\ell K^{1/3}$ y $r=r(1/\ell)$, $v=v(r)$. Usamos las pendientes $r_\xi=r-2S\xi/n$ y la ley conjunta ordinaria de [212]. Escribimos
$$
 \begin{split}
     j(t,y)&=\lfloor Kt+ny\rfloor,\\
     U_\xi(t,y)&=\frac{h_{j(t,y)}^{r_\xi}(Tt)-h_0^{r_\xi}(0)
                              -Ttv+rj(t,y)}{S},\\
     Y_\xi(t,y)&=\sup_{x\in\mathbb R}\{G_\xi(x)+L(x,0;y,t)\},
                    \qquad Y_\xi(0,y)=G_\xi(y),
 \end{split}
$$
con $G$ el horizonte de [212] y $L$ un paisaje independiente de $G$. Se usa $H=-\infty$ sin acceso en las composiciones. A tiempo físico $Tt$ se incluyen las marcas hasta entonces.

Hay $\rho>0$ según $\nu$ tal que con $Q=n^\rho$ vale lo siguiente. Para una lista determinista de a lo sumo $Q$ índices $|\xi|\le Q$ se puede realizar un acoplamiento en que, salvo probabilidad $\le C Q^{-2}$,
$$
          \max_{\xi}\ \sup_{\substack{|y|\le Q\\t=0\ \text{o}\
                            Q^{-20}\le t\le Q}}
                 |U_\xi(t,y)-Y_\xi(t,y)|\le Q^{-50}.             \tag{1}
$$
Se puede sustituir la ventana $|y|\le Q$ por $|y|\le Q^{10}$. Conjuntamente se conserva la comparación de [209, (2)] con el mismo $L$ en tiempos físicos efectivos no negativos.

Para una lista determinista de a lo sumo $Q$ ternas $(\xi,t,y)$ con esos índices, $|y|\le Q$ y $Q^{-1}\le t\le Q$, casi seguramente existe para cada una una única geodésica $\gamma_{\xi,t,y}$ desde la entrada $G_\xi$ hasta $(y,t)$, incluyendo la maximización en el origen. En la misma estimación de fallo, simultáneamente para la lista y para **todo** camino óptimo estacionario desde el corte cero en OSBD hacia $j(t,y)$,
$$
          \sup_{0\le u\le t}
            \left|\frac{\pi(Tu)-Ku}{n}-\gamma_{\xi,t,y}(u)\right|
                           \le C Q^{-1}.                          \tag{2}
$$
La posición $\pi$ permite las dos lecturas en las marcas. En (1)–(2) el horizonte y el paisaje son conjuntos para toda la lista. Se admite que los datos deterministas varíen con la escala.

### 2. Barreras de semilla

Elegimos $\rho$ suficientemente pequeño. Se puede exigir $n^e\ge Q^{200}$ para el $e$ de [212], $n\ge Q^{5000}$ y parámetros de comparación $R\ge Q^{1000}$ en [209] y [211] para todos los tamaños de avances entre $K Q^{-21}$ y $4QK$, con las pendientes de duración entre $\ell/2$ y $2\ell$. En efecto todos están en un mismo grado polinómico fijo, por ejemplo $4\nu+4$, y los tamaños crecen al menos como $n$ para $\rho$ chico. Exigimos además $\ell^{1/1000}\ge Q^{1000}$. Usamos (1) de [212] para la entrada, independientemente del acoplamiento de [209] para los relojes posteriores y el paisaje $L$. Se puede conservar sólo la parte futura de esta segunda pareja. Todas las cotas auxiliares para los relojes de subintervalos se usan marginalmente, sin exigir compatibilidad de sus acoplamientos con otros paisajes.

En la escala $(K,T,n)$ la posición transversal de un sitio $i$ a tiempo $Tu$ es $(i-Ku)/n$. Usaremos la siguiente observación para un intervalo determinista $[u,u+d]$ de longitud $Q^{-21}\le d\le 3Q$ y una posición transversal determinista $z$ en ambos extremos. Con fallo $O(Q^{-100})$ hay acceso y **todos** los óptimos entre las correspondientes columnas redondeadas permanecen en la banda
$$
        \left|\frac{\pi(Tw)-Kw}{n}-z\right|\le C Q d^{2/3},
                        \qquad u\le w\le u+d .                   \tag{3}
$$
De hecho se traslada por la columna inicial y por el tiempo $Tu$, y se aplica [209, §3] a tamaño $Kd$, entre posiciones nominales cero a duración uno. El redondeo final puede diferir en una unidad. En unidades de ese tamaño la banda tiene radio $C Q$. La comparación de curvas para déficit cero y [183, (4)] con constante aleatoria a lo sumo $Q$ dan (3), absorbiendo los errores de redondeo.

Cuando un óptimo entre otras columnas comienza y termina estrictamente debajo de los extremos de (3), no puede superar el borde superior de (3). De hacerlo, cruzaría a un óptimo de esa pareja y volvería a cruzarlo. Se intercambia el tramo entre contactos. Los premios se conservan en suma y, como los dos eran óptimos entre sus extremos, se obtiene otro óptimo de (3) que viola la banda. Lo mismo vale hacia abajo. Los contactos se leen en el orden de las marcas, con la posición antes y después de cada una, de modo que cada cobro se asigna una sola vez. Esta comparación también vale para cualquier porción de un óptimo desde una entrada, pues esa porción maximiza entre sus propias puntas.

### 3. Recorte de todos los orígenes

Tomemos alternativamente
$$
     (B,A)=(Q,Q^8),\qquad (B,A)=(Q^{10},Q^{14}).
$$
Para todos los índices de §1, $0\le t\le Q$, $|y|\le B$, podemos exigir que **todo** origen estacionario a tiempo cero hacia $j(t,y)$ tenga valor absoluto $\le A n$ y que los caminos tengan posiciones transversales en $[-2A,2A]$, con fallo $\le C Q^{-4}$.

En efecto para $c_\xi$ de [212] se tiene $|(c_\xi T-K)/n|\le C Q$ por [208, (7)] con el mismo argumento que en [212, (3)] (aquí $W=n$). Consideremos dos destinos en tiempo $2QT$, en posiciones transversales nominales $\pm A/2$. Usamos [211, (4)] para la dirección $c_\xi$ y $K_\xi=2QTc_\xi$ con el redondeo de [212, §4]. El origen central de cada uno de estos destinos difiere de $\pm n A/2$ en a lo sumo $C n Q^2+2$. Salvo probabilidad $\le C(Q^{2/3}/A)^{3/2}$ por destino e índice, todos los orígenes hacia esos dos destinos tienen posiciones en
$$
                 [-3A/4,-A/4]\qquad\text{y}\qquad[A/4,3A/4],
$$
respectivamente. Se ha aplicado la cota con radio en columnas de orden $n A/8$, dentro del margen de §2. El costo se puede sumar sobre los $Q$ índices.

Por (3) con $z=\pm A/8$ en $[0,2Q]$ ambas familias de caminos se mantienen respectivamente por debajo de $-A/16$ y por encima de $A/16$ en todo ese intervalo, por la comparación tras (3). Si un camino óptimo estacionario hacia la ventana de interés comenzara más allá de $A$ o de $-A$ en posición transversal, debería cruzar a un camino de la familia correspondiente antes de alcanzar su destino. Al intercambiar prefijos en el contacto ambas entradas son del mismo perfil, por lo que también se conserva la suma total con entradas. Se obtendría un origen prohibido para uno de los dos destinos en tiempo $2QT$. Además por (3) con $z=\pm A$ todos los óptimos estacionarios hacia esos dos destinos permanecen dentro de $[-2A,2A]$. Si un camino de la ventana saliera de esa banda, después de la salida tendría un contacto con uno de dichos óptimos para volver a la ventana. El intercambio de prefijos daría un óptimo hacia ese destino que también sale de la banda, contradicción. A tiempo cero las afirmaciones son inmediatas. Estas pruebas son deterministas en el acierto, inclusive para un corte intermedio que coincida con una marca, leyendo el destino después de ella.

Para el límite podemos imponer el recorte de los orígenes a $[-A,A]$ en las mismas dos ventanas. En efecto, salvo probabilidad menor que toda potencia de $Q^{-1}$, en la lista
$$
                  |G_\xi(x)|\le C Q(1+|x|)\quad (x\in\mathbb R).
$$
Esto sigue por reflexión del browniano en los intervalos $[-j,j]$ y unión. Imponemos a la vez [183, (2)] para $L$ con constante $\le Q$. Para $0<t\le Q$ el valor en $x=y$ está acotado inferiormente por $-C Q(1+B)-C Q^{4/3}\log^{2/3}(2+Q+B)$. El valor en $|x|\ge A$ está acotado superiormente por
$$
       C Q(1+|x|)+C Q^{4/3}\log^{2/3}(2+Q+|x|)-(|x|-B)^2/Q.
$$
En ambas cotas se usó que $t^{1/3}\log^{2/3}(2+1/t)$ queda acotado cerca de cero. Con los exponentes elegidos el valor exterior es estrictamente menor para $Q$ grande. Los máximos se alcanzan por continuidad.

### 4. Alturas y unicidad de las curvas del límite

A $t\ge Q^{-20}$ en las ventanas de §3, la fórmula discreta para $U_\xi$ es el máximo sobre $|i|\le nA$ de
$$
            F_\xi(i/n)+U^{\rm semilla}(i/n,0;y,t),
$$
con el segundo término de [209, (1)]. Los centros y los índices se suman exactamente. El campo de semilla difiere del paisaje $L$ en $\le 2R^{-4}$ y la entrada de $G_\xi$ en $\le C n^{-5e}$. Al aproximar un origen continuo por un punto de la malla dentro de $[-A,A]$, la pérdida es a lo sumo $Q^{-60}$ con el margen de fallo requerido. Para el paisaje se usa [87, (8)] con parámetro $Q^{30}$ a distancia $\le 2/n$. Para el browniano basta reflexión y unión sobre intervalos de paso $2/n$ en la ventana, incluyendo la deriva acotada por $2Q$ en módulo. El mismo control de entrada sirve en $t=0$. Esto prueba (1).

Para una consulta determinista $(\xi,t,y)$ existe una geodésica desde la entrada porque el máximo se alcanza y hay geodésicas para todas las puntas en [183]. En cualquier corte determinista $0\le u<t$, las posiciones de todas estas curvas maximizan
$$
                  Y_\xi(u,x)+L(x,u;y,t).                         \tag{4}
$$
Se usa composición y la optimalidad global. El primer sumando, anclado en cero, es un browniano bilateral de varianza dos y deriva $2\xi$ por [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7), y es independiente de la segunda sección por incrementos independientes del paisaje y la independencia inicial. Para $u=0$ es la entrada misma. La dependencia de un ancla aleatoria no importa al restarla en todo el máximo.

En un intervalo $[-D,D]$ con $D\ge1$ la probabilidad de dos puntos a distancia $\ge b$ y a pérdida $\le p$ respecto del máximo global de (4) es, para $0<b\le1$,
$$
                        \le C D p\, b^{-3/2}.                    \tag{5}
$$
En efecto se coloca entre ellos un hueco de malla de longitud $b/4$ de una lista de $O(D/b)$ posibilidades. Los máximos restringidos en las dos partes restantes del intervalo deben diferir en $\le p$. Tras restar del perfil su valor en el borde izquierdo del hueco, esa diferencia con signo es un incremento gaussiano sobre el hueco más una variable independiente. Se condiciona en la segunda sección y en los incrementos del browniano fuera del hueco. La densidad del incremento está acotada por $C b^{-1/2}$. Esto prueba (5). Tomando $p=0$ y agotando da unicidad del maximizador en cada corte determinista y por una lista densa, unicidad de la geodésica desde la entrada. No se usa unicidad del paisaje entre dos extremos que puedan depender de él.

### 5. Trayectorias

Para cada terna de (2) partimos $[0,t]$ en $\lceil tQ^{16}\rceil$ intervalos de igual duración $d$, con $Q^{-16}/2\le d\le Q^{-16}$. En cada nodo $u<t$ la posición transversal $x$ de todo óptimo discreto está en $[-2Q^8,2Q^8]$ por §3. Por composición tenemos igualdad en el máximo discreto con ese sitio en el corte $u$. La diferencia respecto del máximo global de (4) en $x$ es $\le 3Q^{-50}$ por (1) en $u,t$ y [209, (2)] en $[u,t]$. En el sitio de corte se evalúa exactamente en $(i-Ku)/n$. El mismo radio ampliado $D=Q^{10}$ de (1) contiene la curva límite en esos nodos por la cota que sigue.

En efecto las puntas de la curva límite tienen módulo $\le Q^8$. En el acierto de §3, cada posición $z$ a tiempo $u$ dista de la interpolación lineal $p(u)$ en una cantidad que cumple
$$
       \frac{|z-p(u)|^2}{t}
         \le C Q^{4/3}\log^{2/3}(2+Q+|z|).
$$
Se restan las tres parábolas en $0,u,t$ usando [183, (2)], como en §3. Esto da $|z|\le 2Q^8$. Además en todo intervalo diádico relativo de longitud $v_0$, la diferencia entre la posición en el punto medio y la interpolación en los bordes es
$$
                \le C Q^{1/2} v_0^{2/3}
                                      \log^{1/3}(C Q^{16}/v_0)
$$
por la identidad de las tres parábolas aplicada a esa geodésica restringida, con dos factores de orden $Q^8$ dentro del logaritmo. La pendiente del interpolante inicial es a lo sumo $2Q^9$. Sumando las contribuciones por escala como en [183, (6)] y usando $\log(CQ^{16}/d)\le 16\log(CQ/d)$ una vez que $d\le1$, la oscilación en cada intervalo de paso $d$ es a lo sumo
$$
             2Q^9d+C Q^{1/2}d^{2/3}\log^{1/3}(C Q/d)=o(Q^{-1}).
$$
Aplicamos (5) con $b=Q^{-1}$, $p=3Q^{-50}$ y $D=Q^{10}$. Hay a lo sumo $C Q^{18}$ consultas y el fallo total es $O(Q^{-10})$. En el acierto, en todos los nodos las dos posiciones difieren en a lo sumo $Q^{-1}$, también al final por el redondeo.

Para controlar lo que pasa entre nodos, imponemos (3) en cada uno de esos intervalos para la malla $Q^{-1}\mathbb Z\cap[-Q^{10},Q^{10}]$. La cantidad de consultas es $O(Q^{29})$, y $C Q d^{2/3}=o(Q^{-1})$. Elegimos dos de esas posiciones, una a cada lado de las posiciones discretas de los dos nodos, con margen por lo menos $2 Q^{-1}$ y a distancia $\le 10 Q^{-1}$ de la posición de la geodésica límite al inicio del intervalo. Esto es posible por el control en ambos nodos y la oscilación ya obtenida. El argumento de intercambio tras (3) encierra todo óptimo discreto entre las dos bandas exteriores, incluyendo las posiciones antes y después de una marca. Se prueba así (2) con el fallo total afirmado.

### 6. Dependencias

La formulación procede de los caps. 32 §2 y 33 §§1–2 del tomo II de densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, en la consulta del 14 de diciembre, con revisión `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§4, 5 y 14. Se retiene la prueba de unicidad mediante incrementos en un hueco y se cuantifica en (5). Se respeta la corrección del cap. 32 sobre la independencia respecto del **futuro** del corte. No se afirma independencia del paisaje bilateral si el perfil se construye a partir del pasado. El recorte estacionario se dedujo aquí de [211] y de semillas trasladadas de [209]. La tasa de [212] reemplaza el uso de un principio de invariancia interior. El orden lógico de esas pruebas no requiere la evolución conjunta que se acaba de demostrar.

---

<a id="capitulo-215"></a>

## [215] Coincidencia exacta de dos equilibrios en un bloque

El horizonte aparece incluso si se observa si cambió algún gradiente, sin umbral de masa. La prueba mantiene el tiempo de observación ordinario y usa una consecuencia simultánea del teorema de redes geodésicas.

### 1. El átomo en cero

Sean $\ell,n\to\infty$, $n\le\ell^\nu$, $n$ entero, y $M=\sqrt\ell$, $D=M\sqrt{n/2}$, $r=r(1/\ell)$, $r_\xi=r-2D\xi/n$ de [212]. Trabajamos con el equilibrio ordinario en los mismos relojes y el horizonte $G$ de esa nota. Para índices deterministas $\xi<\eta$ y posiciones $a<b$, definimos
$$
 \begin{split}
   I_n(\xi,\eta;a,b)
       &={\bf1}\{\eta_i^{r_\xi}=\eta_i^{r_\eta}
                    \ \text{para todo }\lfloor na\rfloor<i\le\lfloor nb\rfloor\},\\
   I(\xi,\eta;a,b)
       &={\bf1}\{(G_\eta-G_\xi)(b)=(G_\eta-G_\xi)(a)\}.
 \end{split}
$$
El símbolo $\eta_i$ con subíndice denota siempre el gradiente. Entonces
$$
            \big((F_\xi)_\xi,(I_n)_{{\xi,\eta;a,b}}\big)
                  \ \Longrightarrow\
            \big((G_\xi)_\xi,(I)_{{\xi,\eta;a,b}}\big)             \tag{1}
$$
para listas finitas deterministas de perfiles e indicadores, con la topología uniforme en compactos para cada perfil. Se permite sustituir cualquiera de los parámetros por sucesiones deterministas convergentes, incluso cuando las dos posiciones o los dos índices tienden a coincidir, manteniendo el orden débil y poniendo el indicador límite igual a uno en esos casos.

### 2. Dos geodésicas exteriores

Tomamos primero todos los datos fijos y las desigualdades estrictas. Se escriben $K=(n/2)^{3/2},T=K\ell$ como en [214]. Observamos la salida en tiempo $Ts$ y anclamos en $\lfloor Ks\rfloor$, para $s>0$ fijo. Los sitios de los dos extremos se toman sumando $\lfloor na\rfloor,\lfloor nb\rfloor$ al ancla. Por estacionariedad se conserva exactamente la ley conjunta de §1 en el lado discreto. Usamos [214] para las cuatro trayectorias de los dos perfiles hacia los dos destinos.

En el continuo escribimos $Y_\zeta(s,y)$ para la salida desde $G_\zeta$ y $p_{\zeta,y}$ para su única geodésica hasta $(y,s)$ en esta lista. La ley de los perfiles de salida reanclados es la del horizonte por [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7). Se usa $I_s$ para el indicador de coincidencia de incrementos a la salida. Cada origen tiene ley
$$
                 p_{\zeta,y}(0)\ \stackrel{\rm ley}=\
                      y+\zeta s+s^{2/3}\mathcal Z                 \tag{2}
$$
con $\mathcal Z$ el origen hacia $(0,1)$ desde un browniano bilateral anclado de varianza dos independiente del paisaje. En efecto el término determinista $2\zeta x-(x-y)^2/s$ tiene vértice en $y+\zeta s$ y la diferencia de valores respecto de éste es $-(x-y-\zeta s)^2/s$. Al reanclar en el vértice los incrementos brownianos tienen la misma ley y la sección del paisaje corregida por la parábola conserva su ley por traslación e inclinación [166, (1), §4]. Se usa la escala $s^{2/3}$ y la unicidad de [214]. La fórmula es marginal.

En el evento $p_{\xi,b}(0)<p_{\eta,a}(0)$ estas dos curvas se encuentran en el interior por continuidad y $b>a$. Si además $I_s=1$, sus sufijos intercambiados tienen, junto con las entradas y los prefijos respectivos, suma de premios
$$
             Y_\xi(s,b)+Y_\eta(s,a)=Y_\xi(s,a)+Y_\eta(s,b).
$$
Ambas concatenaciones son óptimas en los nuevos problemas, pues ninguna puede sobrepasar su máximo. En particular son geodésicas entre sus propias puntas por aditividad de la acción. Por unicidad, las dos geodésicas exteriores $p_{\xi,a}$ y $p_{\eta,b}$ se encuentran en un tiempo interior.

Ahora se aplica [Dauvergne, *The 27 geodesic networks in the directed landscape*, lema 3.3(2)](https://arxiv.org/pdf/2302.07802#page=25) y [lema 5.1](https://arxiv.org/pdf/2302.07802#page=46). El cierre de los tiempos de contacto interior de dos geodésicas es un intervalo si es no vacío y nunca se reduce a un punto. Los enunciados valen simultáneamente para las geodésicas, con lo que se aplican a los orígenes aleatorios de esta prueba. Por continuidad, en el evento indicado las dos curvas exteriores coinciden en un intervalo $[\alpha s,\beta s]$, para alguna pareja racional $0<\alpha<\beta<1$.

### 3. Prohibición de una discrepancia oculta

En el acoplamiento de [214] las cuatro trayectorias discretas normalizadas convergen en probabilidad a las cuatro geodésicas de §2 en norma uniforme. Para precisar el redondeo, se pueden usar los destinos nominales $(\lfloor Ks\rfloor+\lfloor ny\rfloor-Ks)/n$ en (2) de [214]. Las geodésicas del límite con esos destinos aproximan a las de destino $y$. En efecto en un mismo paisaje y entrada, sobre un compacto de destinos, los orígenes de los maximizadores están acotados casi seguramente por la caída parabólica de [183, (2)] y el crecimiento del browniano con deriva. Las curvas tienen módulo común por [183, (6)] y las sumas en cada partición pasan al límite. Los valores del máximo con entrada también son continuos en el destino por el recorte compacto. Por unicidad para $y$ todo límite de esas curvas es $p_{\zeta,y}$. Esto se aplica en probabilidad aunque los paisajes acoplados cambien, porque su ley conjunta con la entrada es fija. Análogamente las diferencias de alturas de salida ancladas convergen en compactos en ese acoplamiento, por [214, (1)] y la continuidad del límite. Para los perfiles interpolados se evalúa en la malla y se usa el módulo de la salida continua.

El evento $I_n=1,I_s=0$ tiene probabilidad que tiende a cero. El incremento límite de la diferencia es entonces estrictamente positivo por orden. Se puede excluir primero que esté en $(0,\varepsilon]$ con costo que desaparece al hacer $\varepsilon\downarrow0$, y usar convergencia en probabilidad en el resto. Aquí $I_n$ se lee en el corte final trasladado.

En la dirección inversa, si $I_n=0$, cualesquiera dos óptimos discretos exteriores, desde el perfil de índice $\xi$ al destino izquierdo y desde el de índice $\eta$ al derecho, no pueden tocarse. De haber contacto, intercambiando sufijos se acotaría su suma por la de las dos alturas cruzadas. La desigualdad opuesta vale estrictamente cuando $I_n=0$ por la monotonía de los gradientes, pues al menos una unidad de masa separa las dos sumas. También se puede cortar justo antes o después de una marca asignando el pago de un solo lado. En particular esos dos óptimos no cobran ninguna marca común.

Para cada intervalo racional relativo de §2, la probabilidad de que $I_n=0$ y coincidan en ese intervalo las dos curvas límite exteriores tiende a cero. Para verlo fijamos en cada pareja discreta de columnas el desempate boreliano de [213]. Entre los orígenes estacionarios ganadores para cada destino se puede elegir el menor y después usar la cadena fijada para esa pareja. Reescalamos la losa completa a $K'=sK$ avances nominales con tiempo $sT$, $W'=s^{2/3}n$, $S'=s^{1/3}D$. Los orígenes y caminos discretos normalizados son ajustados por la aproximación anterior, también en esas unidades porque $s$ es fijo. Por ello se pueden exigir orígenes y destinos en $[-(K')^2,(K')^2]$ y posiciones transversales acotadas por una constante grande en todo el intervalo, con costo arbitrariamente chico para $n$ grande.

El premio centrado de la segunda trayectoria en el intervalo es $\ge-C S'$ con el mismo sentido de recorte. En efecto su restricción maximiza entre sus propias puntas, que están en un compacto con duración fija positiva, y se aplica [209, (2)] simultáneamente a esas puntas. Los centros se calculan con el avance efectivo. Esta afirmación usa sólo la ley marginal de los relojes.

En los extremos discretos originales, [214, (2)] da error $C n^{-\rho}$ frente a las curvas con puntas redondeadas. Para evitar exigir una tasa en la continuidad al cambiar el destino límite, podemos usar directamente [213, §5] como sigue. Restringimos la entrada de la **primera** trayectoria a la lista determinista de todos los orígenes en $[-(K')^2,(K')^2]$. En el evento de localización no se cambia su elección, con el mismo desempate, pues el ganador elegido está en la lista. La entrada restringida es independiente de la losa. Se toma como segundo camino el tramo de la otra trayectoria, sin restricciones de elección. Si coinciden las geodésicas exteriores en el intervalo fijado, para cada $\zeta>0$ la distancia uniforme de las dos trayectorias es $\le\zeta W'$ allí salvo probabilidad tendiente a cero, por la aproximación en probabilidad de §3. La conclusión final de [213, §5] excluye tal rival sin cobros comunes al tomar primero el límite superior en $n$, después $\zeta\downarrow0$ y al final retirar las restricciones de ajuste. No hay condicionamiento en el éxito de la restricción.

Por una unión finita seguida de agotamiento de la lista de intervalos racionales se concluye que
$$
       \limsup\Pr\{I_n\ne I_s\}
                   \le\Pr\{p_{\xi,b}(0)\ge p_{\eta,a}(0)\}.       \tag{3}
$$
En el agotamiento se usa que la ley límite en el acoplamiento es la misma para cada $n$, inclusive el evento de coincidencia en alguno de esos intervalos. La derecha tiende a cero al enviar $s$ a infinito por (2), porque $(\eta-\xi)s-(b-a)$ crece más rápido que $s^{2/3}$. Para una lista finita se suman las cotas. Para cada $s$ las dos marginales de perfiles reanclados con sus respectivos indicadores tienen las leyes de los dos lados de (1), independientes de la elección de $s$ como leyes. Probando contra funciones acotadas Lipschitz, primero con $s$ fijo y luego haciéndolo crecer, resulta (1) para datos fijos. Esta prueba no da una potencia en (3).

### 4. Parámetros variables

Sea $\Delta=\eta-\xi>0$. Por [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242#page=63), como proceso en $x$,
$$
    (G_\eta-G_\xi)(x)\ \stackrel{\rm ley}=\
            2(M_\Delta(x)-M_\Delta(0)),\qquad
    M_\Delta(x)=\sup_{z\le x}\{B(z)+\Delta z\},                  \tag{4}
$$
con $B$ browniano bilateral estándar. En efecto se resta el primer perfil a la transformación de dos brownianos independientes de varianza dos y derivas $2\xi,2\eta$. El exceso del máximo pasado sobre el valor presente en $a$ es independiente de los incrementos futuros y exponencial de tasa $2\Delta$. Esto se obtiene para el supremo en tiempo positivo de un browniano de deriva $-\Delta$ por el martingala exponencial de parámetro $2\Delta$ parado al golpear un nivel positivo o uno negativo, enviando el segundo a $-\infty$. Por escala browniana,
$$
       \mathbb E I(\xi,\eta;a,b)=S_*(\Delta^2(b-a)),\qquad
        S_*(x)=\mathbb E \exp\{-2\sup_{0\le z\le x}(B(z)+z)\}.    \tag{5}
$$
La función es continua en $[0,\infty)$ y $S_*(0)=1$.

En el modelo discreto el indicador sólo puede disminuir al ampliar el intervalo espacial o el de índices. Ésta es la razón para usar el acoplamiento ordenado de las pendientes. Para parámetros convergentes se rodean los dos intervalos límite por ampliaciones y reducciones deterministas de radio $\epsilon$. En caso de degeneración se usa como indicador superior la constante uno. Por (1) a datos fijos y (5), la probabilidad límite superior de que difieran los dos indicadores extremos tiende a cero con $\epsilon$. Se concluye por encaje, incluyendo los casos degenerados. Para los perfiles se usa también el orden. En cualquier compacto $[-A,A]$, la distancia uniforme de $F_\xi,F_{\xi'}$ está acotada por el módulo de la diferencia de sus incrementos de $-A$ a $A$, cuya esperanza es $4A|\xi-\xi'|$ por la interpolación y la media exacta. Esto justifica (1) en todo el alcance afirmado.

### 5. Dependencias

Se ha seguido y adaptado el argumento de los caps. 32 §4 y 33 §§2–4 del tomo II a densidad fija, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, con los dos dictámenes de `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §5 y el control global de §14, favorables en la consulta del 14 de diciembre. Se conservaron el intercambio interior y el argumento de redes para el límite, verificando las referencias primarias y la normalización. Las partes discretas que en la fuente requieren (CU) uniforme en un compacto interior, (IB), (Origen) y (SinParCercano) se reemplazan aquí por [211]–[214] y (2). Estas pruebas no usan la coincidencia exacta. La aproximación continua de los perfiles por sí sola sólo justifica una de las dos exclusiones del §3. Todos los límites de esta nota se toman sobre secuencias con $n\le\ell^\nu$ para grado fijo, sin pasar por un límite a $c$ fijo.

---

<a id="capitulo-216"></a>

## [216] Momentos de todos los órdenes en el equilibrio cerca del eje

La prueba comienza por desviaciones entre la escala difusiva y una fracción de la escala lineal. Para las muy grandes se traslada una de las leyes de comparación hacia el eje. Sólo se usa una estimación de momentos de la línea superior para un equilibrio auxiliar fijo.

### 1. Resultados y separación de insumos

Usamos las convenciones de [211], $\ell=1/c$, $M=\sqrt\ell$, $r=r(c)$, $v=v(r)$ y $X_n=h_n(0)-h_0(0)+rn$. La ley en toda la nota es la ordinaria en un corte determinista. Sean $\nu\ge1$ y $p\ge1$ fijos. Para $\ell$ grande y $1\le n\le\ell^\nu$,
$$
          \Pr\{|X_n|> z M\sqrt n\}\le C_{p,\nu} z^{-p}
                         \qquad (1\le z\le\sqrt n/8).             \tag{1}
$$
Aquí sólo suponemos las propiedades de [211, §1], sin una cota a priori de momentos superiores para el gradiente.

Tomamos ahora las leyes ordenadas en las pendientes, incluyendo un equilibrio auxiliar fijo de pendiente $r_*$ mayor que todas las que se usan cerca del eje, en el que $\eta_0^+$ tiene momentos de todo orden. La notación $r_*$ es local a la prueba, distinta del extremo del intervalo de pendientes de densidad fija. Precisamos este insumo y su alcance en §5. Entonces
$$
  \|\eta_0^-\|_{L^p}\le C_p M,\qquad
  \|\eta_0^+\|_{L^p}\le C_p,\qquad
  \left\|\max_{|i|\le n}|X_i|\right\|_{L^p}\le C_{p,\nu} M\sqrt n . \tag{2}
$$
En particular la probabilidad de (1) se acota del mismo modo para todo $z\ge1$. Estas conclusiones se refieren a los equilibrios de [212] con el acoplamiento ordinario. La nota no usa convergencia de la varianza a pendiente fija.

### 2. Precios desde una columna desplazada

Fijamos un entero $L=256$. Escribimos $u=z/\sqrt n\in[n^{-1/2},1/8]$, y
$$
                k=\lceil 128 L n/u\rceil,\qquad T=k\ell.
$$
En las dos comparaciones se toma una columna $a$ de origen y tres destinos $y$ del modo siguiente,
$$
 \begin{array}{c|c|c}
          &a&y\\ \hline
   \text{arriba}& n-k+\lfloor uk\rfloor &0,\ n,\ n+Ln\\
   \text{abajo}& -k-\lfloor uk\rfloor &-Ln,\ 0,\ n .
 \end{array}
$$
Sean
$$
 \begin{split}
       C(a,y)&=H_{0,T}(a,y)-Tv+r(y-a),\\
       P(a,y)&=T G((y-a)/T)-Tv+r(y-a),
 \end{split}
$$
con $G$ de [208], la forma de semilla por tiempo.

Entre el menor y el mayor de cada lista de destinos, sea $w=(y-a)/k-1$. En la primera $|w+u|\le u/32$, en la segunda $|w-u|\le u/32$. En efecto $Ln/k\le u/128$ y $1/k\le u/(128 L n)$. En ambos casos $|w|\ge (31/32)n^{-1/2}$ y $|w|\le 33/256$. Para cualquier pendiente de apoyo de la función cóncava $P(a,\cdot)$ en ese tramo se tiene, por [208, (7)],
$$
        r(c)-r(c(1+w))
           =M\big((1+w)^{-1/2}-1\big)(1+O_{\nu'}(c^\gamma)),
$$
con $\gamma=1/1000$ y cualquier grado fijo $\nu'$ que cubra $n$. Para usar (7) se toma $P$ de esa nota mayor que $\nu'+1$, con el máximo de las dos direcciones como parámetro pequeño. Por la fórmula exacta con denominador $\sqrt{1+w}(1+\sqrt{1+w})$, todas las secantes entre nuestros destinos están en
$$
      [3uM/8,\,3uM/4]\quad\text{arriba},\qquad
      [-3uM/4,\,-3uM/8]\quad\text{abajo}.                        \tag{3}
$$
Se ha usado sólo el encierro de las secantes entre los apoyos de sus extremos.

Para cada $q\ge1$ fijo, salvo probabilidad $\le C_{q,\nu'}z^{-q}$, simultáneamente en las seis pruebas hay acceso y
$$
                  |C(a,y)-P(a,y)|\le u n M/32 .                  \tag{4}
$$
En efecto con $m=y-a\asymp k$ se aplica [60, §3] a $K'=m$, $\ell'=T/m\asymp\ell$ con posiciones cero y tiempos cero y uno, trasladando el origen. El premio con piso cero tiene, tras restar $T G(m/T)=m g(T/m)$, norma de cualquier orden fijo a lo sumo $C M k^{1/3}$. El grado polinómico necesario es fijo pues $k\le C_L n^{3/2}$. El cociente de la escala de error sobre $u n M$ es a lo sumo $C_L z^{-4/3}$. La falta de acceso cuesta $\le C e^{-c_0T}$ por el cono de [208]. Basta Markov con momento suficiente y unión. Los argumentos se aplican para $n$ grande según las constantes fijas. Para los demás $n$ en un intervalo acotado se puede tomar la cota de fallo mayor que uno.

### 3. Una recurrencia hacia intervalos mayores

Trabajamos a la salida de la losa $[0,T]$ con entrada del equilibrio. Escribimos $X_y(T)=h_y(T)-h_0(T)+ry$. Con (4) se verifican estas implicaciones.

* Si $X_n(T)>u nM$, todo origen ganador de $n$ está estrictamente a la derecha del $a$ de arriba. En efecto uno a su izquierda o en él daría por Monge
$$
               X_n(T)\le C(a,n)-C(a,0)<unM
$$
por (3)–(4). Con un origen a la derecha, el mismo intercambio hacia el destino $n+Ln$ da
$$
       X_{n+Ln}(T)-X_n(T)\ge C(a,n+Ln)-C(a,n)> u L n M/4 .
$$

* Si $X_n(T)<-u n M$, todo origen ganador de cero está estrictamente a la izquierda del $a$ de abajo. De lo contrario $X_n(T)\ge C(a,n)-C(a,0)>-u n M$. Con un origen a la izquierda,
$$
         X_0(T)-X_{-Ln}(T)\le C(a,0)-C(a,-Ln)<-u L n M/4 .
$$

Estas comparaciones incluyen los empates por la misma razón que [211, (5)]. Usan los dos premios cruzados con acceso para obtener los ordenados y luego la desigualdad de máximos en la entrada. Por estacionariedad en espacio y tiempo, para cada signo por separado, poniendo $p_\pm(n,z)=\Pr\{\pm X_n> z M\sqrt n\}$,
$$
          p_\pm(n,z)\le C_{q,\nu'}z^{-q}+p_\pm(Ln,4z),           \tag{5}
$$
pues $\sqrt L/4=4$. La recurrencia no requiere independencia entre errores de sucesivos pasos.

Para el $p$ deseado hacemos $m=\lceil p\log_4 z\rceil$ iteraciones. Los parámetros $z_j=4^j z$, $n_j=L^j n$ satisfacen $z_j/\sqrt{n_j}=4^{-j}u$. Además $n_m\le L n z^{4p}\le L n^{1+2p}$. Así se puede elegir de antemano $\nu'>(1+2p)\nu+1$ para todas las pruebas. Por [211, (2)] la última probabilidad es a lo sumo $C_{\nu'}/z_m\le C_{\nu'} z^{-1-p}$. Sumando la serie de los errores con $q=p$ se obtiene (1).

### 4. De las desviaciones moderadas a un gradiente arbitrario

Por el orden con $r_*$ se tiene $\|\eta_i^+\|_{L^p}\le C_p$ para toda pendiente suficientemente negativa. Sea $z$ suficientemente grande, sin cota superior. Tomamos una segunda escala
$$
                  \ell'=z\ell,\qquad M'=\sqrt z\,M
$$
y una pendiente $r'=r(1/\ell')$ que cumple $r'<r$ y $0<-r'\le2M'$ por [208, (4)]. Por orden
$$
                    \Pr\{\eta_1^->z M\}
                       \le \Pr\{-\eta^{r'}_1>\sqrt z\,M'\}.      \tag{6}
$$
En esa ley tomamos $N=\lfloor\sqrt z/8\rfloor$. Se cumple $N\le\ell'$ sin importar cuánto supere $z$ a una potencia de la escala inicial. Si ocurre el evento de la derecha de (6) y además
$\sum_{i=2}^N(\eta_i^{r'})^+\le N M'$, entonces
$$
   X_N^{r'}=-\sum_{i=1}^N\eta_i^{r'}+r'N
                    > (\sqrt z-3N)M'\ge 5 N M'.
$$

La suma excluida tiene probabilidad de exceso $\le C_q(M')^{-q}\le C_q z^{-q/2}$ por la desigualdad triangular en $L^q$. El otro suceso se acota por $C_q N^{-q/2}$ mediante (1) a escala $\ell'$, grado uno y parámetro $\sqrt N/8$, para $N\ge64$. Con $q$ arbitrariamente grande se deduce la primera estimación de (2) integrando en $z$. Esta comparación sólo usa distribuciones marginales ordenadas, por lo que no es necesario realizar todos los $z$ en un espacio común.

Para volver al bloque de longitud $n$, (1) integrado hasta el umbral superior con exponente mayor que $p$ controla el momento $p$ de $X_n/(M\sqrt n)$ en ese rango. Por encima de ese umbral usamos Cauchy–Schwarz y
$$
         \|X_n/(M\sqrt n)\|_{2p}\le C_p\sqrt n,
$$
que se sigue de la suma de las normas de los gradientes. Para $n\ge64$ la probabilidad de la parte restante es a lo sumo $C_q n^{-q/2}$ por (1) al final del rango, suficiente con $q>2p$. Para $n<64$ sirve la suma directa de normas. Por traslación resulta
$$
           \|X_i-X_j\|_p\le C_{p,\nu} M\sqrt{|i-j|}
$$
para distancias hasta $4\ell^\nu$ aumentando el grado fijo. Para el máximo se cubre $[0,n]$ por el intervalo diádico $[0,2^m]$, $n\le 2^m<2n$. La norma de orden $q>\max(p,2)$ del mayor incremento en módulo a nivel $j$ es a lo sumo $C M\sqrt n\,2^{-j(1/2-1/q)}$ por la suma de momentos sobre $2^j$ intervalos. Se suman esos máximos hasta $j=m$ para construir cada suma parcial. Se procede igual en $[-n,0]$. Queda probado (2).

### 5. El único insumo de colas a densidad fija

Para (2) usamos como resultado externo una instancia puntual de (LateralesExp) del cap. 63 §4, tomo III de la línea a densidad fija, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`. En la consulta del 14 de diciembre se revisaron los dictámenes de `../avances/objetivo_2/forma/revision.md`, `02cb90f8783215c3`, §§3, 8, 11 y 37. Los dictámenes son favorables con la corrección incorporada en (LocalExp), donde el primer exponente lleva el factor $C_*^{-1/2}$. El resultado es anterior al cierre de curvatura y al uso de un límite de fluctuaciones. No necesita la línea del eje. Los caps. 55 y 60 de la misma fuente identifican el intervalo de pendientes interiores y el equilibrio a densidad determinista. Se usa [A] §3.2 en la versión de [211] para el orden entre tales equilibrios.

En concreto fijamos de una vez una dirección interior, por ejemplo $1/2$, y $r_*=-G'(1/2)$. Las hipótesis son relojes unitarios independientes en la recta, ley estacionaria ordinaria de esa pendiente y un intervalo compacto interior que la contiene con margen. Para $n=1$ se concluye que $\Pr\{\eta_0^{r_*}>B+z\}\le C e^{-b z}$ para $z\ge1$ con $B,C,b$ fijos. No se aplica esa estimación en $r$ ni en $r'$. El orden en [212, §2] se puede realizar incluyendo $r_*$ y las dos pendientes que se comparan por el mismo promedio temporal con redondeo monótono. Por las identificaciones interiores, para cada una de esas pendientes el minimizador es único, luego la densidad espacial del equilibrio obtenido es determinista. En efecto en la desintegración por densidad de [A, §3.1] todas las componentes minimizan el mismo costo de [211, §2]. La unicidad a densidad determinista da las leyes requeridas. En ese sentido el control superior de $\eta^+$ empleado en §4 tiene exactamente las constantes para el único $r_*$ elegido, sin evaluar una constante local en un compacto que crezca con $\ell$.

La recurrencia (5) difiere de un paso al equilibrio mediante infinitos horizontes. En una iteración hacia tamaños no acotados por potencias de $\ell$, las secantes de (3) quedarían fuera del alcance de [208]. Se corta tras un número de pasos suficiente para el orden de momento pedido y se usa [211] en la misma ley. El corrimiento adicional de §4 se efectúa después de ese cierre finito. Si se prescinde del insumo externo para el lado positivo de un gradiente, se mantienen (1) y la implicación de §4 bajo la cota de ese lado.

---

<a id="capitulo-217"></a>

## [217] Momentos del origen y la corriente en la ventana del eje

Se amplía la estimación de primera media aprovechando la recurrencia espacial. Esto da además una aproximación cuantitativa de la varianza en ventanas finitas.

### 1. Enunciado

Tomamos la ley ordinaria de [216, (2)]. Escribimos $\ell=1/c$, $M=\sqrt\ell$, $r=r(c)$, $v=v(r)$ y $X_i=h_i(0)-h_0(0)+ri$. Sean $1\le K\le\ell^\nu$ real, $k=\lfloor K\rfloor$, $T=\ell K$, $S=M K^{1/3}$ y $W=2 K^{2/3}$, con $\nu\ge1$ fijo. Definimos
$$
       Y=h_k(T)-h_0(0)-Tv+rk,
$$
$$
       O=\max\{|i|:\ i\text{ es origen de un óptimo hacia }(k,T)
                         \text{ en el corte cero}\}.
$$
Entonces para todo $p\ge1$ fijo, con $\ell$ grande,
$$
                      \|O\|_p\le C_{p,\nu}W,\qquad
                      \|Y\|_p\le C_{p,\nu}S .                    \tag{1}
$$
Los cortes fijos de lectura son ordinarios y se admite trasladarlos junto con las columnas.

Para $n$ entero con $1\le n\le\ell^\nu$ existe $\alpha>0$ según $\nu$ tal que
$$
    \left|\frac{\operatorname{Var}(X_n)}{\ell n}-1\right|
       +\left|\frac{\operatorname{Var}(h_0(\ell n)-h_0(0))}
                            {\ell n}-1\right|\le C_\nu n^{-\alpha}.
                                                                    \tag{2}
$$
También se obtienen los momentos absolutos de $X_n/(M\sqrt n)$ y de $(h_0(\ell n)-h_0(0)-\ell n v)/(M\sqrt n)$ de cualquier orden fijo con sus límites gaussianos cuando $n\to\infty$. La primera varianza no se ha sustituido por $n\chi(r)$ en (2). El límite de la varianza por sitio a $\ell$ fija queda fuera de estos cuantificadores.

### 2. Momentos de la semilla usados en la prueba

Denotemos
$$
           C(i,j)=H_{0,T}(i,j)-Tv+r(j-i)
$$
y por $C^+(i,j)$ el resultado con $H^+$ en vez de $H$. Si $d=j-i\in[K/2,2K]$ es entero, se tiene
$$
      C^+(i,j)= -T D(c,d/T)+S B_{ij},\qquad
            \|B_{ij}\|_q\le C_{q,\nu}\quad(q\ge1),               \tag{3}
$$
con $D$ de [208, §3]. En efecto se toma el tamaño $d$ y pendiente de duración $T/d\asymp\ell$ en [60, §3]. El centro es $T G(d/T)$. Para $d$ acotado se puede verificar directamente la cota.

Para esos $d$ se tiene $T G(d/T)=T+O(\sqrt T)$ por [208, (4)]. Para la cota inferior se parte de $i$, se avanza hasta $j$ en las primeras marcas posibles y se cobra allí todo el tiempo restante. La duración de la conexión es de ley gamma de parámetro entero $d$ y tasa uno, y tiene todos sus momentos acotados. Por la propiedad de Markov en la columna final, el número ulterior es Poisson de parámetro el tiempo sobrante positivo, con cero si no hay acceso. Su diferencia respecto de $T$ tiene norma $L^q$ de orden $O_q(\sqrt T)$ para $T\ge1$. Para arriba se usa el libre en $d+1$ columnas con [113, (1)]. Esto justifica (3) en todo el intervalo.

Usaremos asimismo para $0\le d=j-i\le 4T$,
$$
           \big\|(C^+(i,j))_+\big\|_q\le C_{q,\nu}S.             \tag{4}
$$
En el rango de (3) basta $D\ge0$. En el exterior con $d+1\le T$, el libre tiene centro $T+2\sqrt{T(d+1)}$ y cola superior de [113, (1)] en la escala $\sqrt T(d+1)^{-1/6}$. Para $K$ grande, el centro libre menos $Tv-rd$ es
$$
        M\{2\sqrt{K(d+1)}-K-d+O(\ell^{-3/2}(K+d))\}.
$$
Aquí se usó [208, (4)]. Si $d\notin[K/2,2K]$ la expresión entre llaves es $\le-c_0(K+d)$ para $K,\ell$ grandes por el cuadrado de la diferencia de raíces y la corrección $\le2\sqrt K$. La escala de cola es $\le M\sqrt K$. Integrando la cola exponencial tras esa pérdida se obtiene (4). Para $K$ acotado se aumenta la constante mientras $d$ es acotado y se conserva una pérdida $\ge c_0 M d$ para $d$ grande. Si $d+1>T$ se aumenta la duración del libre a $d+1$. El centro $3(d+1)$ queda por debajo de $Tv-rd$ en al menos $M d/2$ para $\ell$ grande y la escala de cola es $(d+1)^{1/3}$. Esto concluye (4).

### 3. Todos los orígenes

Afirmamos que para todo $q\ge1$ fijo
$$
            \Pr\{O\ge b\}\le C_{q,\nu}(1+b/W)^{-q}
                                       \qquad(b\in\mathbb N).    \tag{5}
$$
En $W\le b\le K/4$ consideramos $a=b,-b$. Si gana algún origen al menos $b$ o a lo sumo $-b$ respectivamente, se tiene por [211, (5)]
$$
           h_{k+a}(T)-h_k(T)+ra\ge C(a,k+a)-C(a,k)
$$
cuando la semilla de $a$ hacia $k+a$ tiene acceso, con fallo $\le C e^{-c_0T}$. En esa comparación también se tiene acceso de $a$ a $k$ por el intercambio. Por (3) y [208, (6)] la diferencia de los términos deterministas de la derecha es
$$
             T D(c,(k-a)/T)-T D(c,k/T)
                                  \ge c_1 M b^2/K
$$
para $K$ grande. En efecto para la primera dirección se separan las raíces en [208, (6)] en orden $(b/K)\sqrt c$. Para la segunda $|K-k|\le1$ da un término principal $O(M/K)$ una vez multiplicado por $T$. Se escoge el exponente $P>\nu+1$ en [208, (6)] con parámetro pequeño comparable con $c$ para que el resto aditivo sea menor. El orden del límite inferior es $S (b/W)^2$. Los errores de (3) tienen norma de cada orden $O(S)$ y el lado izquierdo de la comparación tiene norma de cada orden $O(M\sqrt b)$ por (2) de [216]. Se deduce (5) tomando momentos suficientes. Para $K/4<b\le C_* K$, $C_*$ fijo grande, basta usar el resultado en $\lfloor K/4\rfloor$ y para $K$ acotado basta ajustar la constante.

Para $C_* K\le b\le 2T$ sólo es posible el lado negativo. Tomamos $a=-b$ en la misma comparación. Ahora $d=k+b$, y en la prueba de (4) el centro del libre con duración $\max(T,d+1)$ queda bajo $Tv-rd$ en al menos $c_2 M b$, tomando $C_*$ suficientemente grande. La probabilidad de superar el umbral $-c_2 M b/2$ en $C(a,k)$ es $O_q(b^{-q})$ pues la escala de cola es $\le C M\sqrt b$. En $C(a,k+a)$ usamos (3) y $T D(c,k/T)\le C M$ (para $K$ acotado también por [208, (4)]). Por (2) de [216] con grado ampliado la oscilación a la salida tiene norma de cualquier orden $\le C M\sqrt b$. Así el costo total es $O_q(b^{-q})$, de nuevo aumentando los momentos utilizados. Para $b>2T$ basta la cota del cono $\Pr\{\operatorname{Pois}(T)\ge b\}$. Esto prueba (5) y la primera parte de (1).

### 4. Centrado de la corriente

Para la parte negativa de $Y$ se usa $Y\ge C(0,k)$ cuando hay acceso. Se aplica (3) con $T D(c,k/T)\le C M$, y en el fallo la cota $Y\ge X_k-Tv$. El perfil de entrada es independiente del fallo y su norma se controla por [216]. Así $\|Y^-\|_p\le C S$.

Para la parte superior, la contribución de los orígenes con $d=k-i>4T$ se puede retirar con costo $O(S)$ en cualquier norma fija. En efecto en cada $d$ se requiere acceso, de probabilidad $\le e^{-c_0d}$. Por [216] y la desigualdad triangular $\|X_i\|_{2p}\le C_p M |i|$ aun sin restricción de tamaño. Para el premio con piso basta sumar las cuentas de $d+1$ columnas en duración $T$ y el centro, con norma $\le C_p((d+1)(1+T)+Md)$. Hölder y la suma en $d$ prueban la afirmación.

En $d\le4T$ elegimos un origen ganador $I$ si lo hay, y lo dejamos fuera de las pruebas si no. Se tiene $Y=X_I+C(I,k)$ allí. Para $X_I$ dividimos en $|I|\le W$ y anillos hasta $|I|\le 5T$ de radios $2^j W$. En cada anillo con $j\ge1$ la norma $2p$ del máximo espacial es a lo sumo $C_p M\sqrt{2^j W}$ por [216] en grado ampliado. Multiplicar por la raíz de orden $2p$ de la cota de (5) en el radio anterior permite sumar las normas $p$ con total $\le C S$. El primer trozo se controla directamente.

Para el premio positivo podemos suponer $K$ grande y tomar $R=K^\epsilon$ de [209] con exponente fijo. En los índices $|i|\le W R/8$, el máximo de las partes positivas de $C(i,k)$ es, en el acierto de esa nota, a lo sumo
$$
            S\left(2R^{-4}+\sup_{x\in\mathbb R} L(x,0;0,1)_+\right)
$$
por elegir $x=i/W$, con $k=\lfloor K\rfloor$. Esta cota tiene norma $p$ de orden $S$ por [183, (2)] y la parábola. En el fallo, la norma $m$ del máximo se acota por $C_m S K^{1/m}$ por (4) y la cantidad de índices. Con $m\ge 2p$ suficientemente grande según $\epsilon,p$, Hölder con $O(R^{-100})$ da $O_p(S)$ en norma de orden $p$ restringida al fallo.

Para los índices restantes en $d\le4T$ agrupamos en anillos de radios $2^j W R/8$, $j\ge1$. Por (4) la norma $2p$ del máximo de las partes positivas de los premios en cada anillo es a lo sumo $C_p S(1+2^j W R)^{1/(2p)}$. Se multiplica por $C_{p,q}(2^j R)^{-q/(2p)}$ por (5) y Hölder. Eligiendo $q$ grande según $\epsilon$ se absorbe $W$ y se suma la serie. Cuando $K$ es acotado el mismo argumento sirve con $R=1$ y (4) directamente en el primer trozo. Queda probada (1).

### 5. Varianza observada

Por (1) de [212] para $\xi=0$ se acoplan $X_n/(M\sqrt n)$ y un normal estándar de modo que su diferencia es $O(n^{-5e})$ salvo probabilidad $O(n^{-9e})$. Por [216, (2)] sus normas de cada orden fijo son uniformemente acotadas. Hölder da diferencia de segundo momento $O(n^{-4e})$ y convergencia de todos los momentos absolutos, también con potencia según el orden. Para la corriente se escribe con $K=n$,
$$
              h_0(\ell n)-h_0(0)-\ell n v=Y-X_n(\ell n).
$$
El segundo sumando tiene la misma ley que $-X_n$ con el signo de resta incluido. El primero tiene norma de orden $p$ a lo sumo $C M n^{1/3}$ por (1). Al dividir por $M\sqrt n$ la diferencia en norma es $O_p(n^{-1/6})$. Las medias son cero por estacionariedad del gradiente y el flujo. Se obtiene (2), por ejemplo con $\alpha=\min(4e,1/6)$.

La descomposición por el perfil de salida es análoga al transporte por el perfil de entrada del tomo I, caps. 2 §1 y 26 §1 de `../avances/objetivo_2/manuscrito_equilibrio.md`, `2e10e3e000ea06df`, con revisión favorable `../avances/objetivo_2/revision.md` §§1 y 18, `4621712557d473e9`, consultadas el 14 de diciembre. Allí se emplean (CU) y coeficientes en compactos interiores. La identidad anterior es algebraica. Se obtuvo aquí la aproximación uniforme usando [212], [216] y (1), sin la varianza límite ni la estimación de respuesta del cap. 26. La normalización corresponde a los tiempos $\ell n$ y a la amplitud $M$, no a un tiempo $n$ con una velocidad separada de cero.

---

<a id="capitulo-218"></a>

## [218] Transporte en la escala de Euler

En tiempo $\ell n$ las alturas tienen un error uniforme de transporte del orden de la escala característica, salvo pérdidas de potencia arbitrariamente pequeñas. Para dos equilibrios ordenados obtenemos además un encierro sin error vertical para las discrepancias.

### 1. Enunciado

Mantenemos $n,\ell\to\infty$, $n\le\ell^\nu$, $M=\sqrt\ell$, $D=M\sqrt{n/2}$, $r=r(1/\ell)$, $v=v(r)$ y $r_\xi=r-2D\xi/n$ de [212]. Las alturas en ley estacionaria ordinaria usan el ancla $h_0^{r_\xi}(0)=0$ y la versión continua a derecha. Para $i=\lfloor nx\rfloor$ y $u=\ell n t$ ponemos
$$
      E_\xi(x,t)=
          \frac{h_i^{r_\xi}(u)+ri-vu}{D}.
$$
Los tiempos pueden ser negativos. Fijamos $B\ge2$, $0<\epsilon<1/6$ y una lista determinista de índices $|\xi|\le B$ de cardinal $\le n^B$. Para todo $p\ge1$, salvo probabilidad $\le C_{p,B,\nu,\epsilon} n^{-p}$, simultáneamente en la lista y $|x|,|t|\le B$,
$$
           |E_\xi(x,t)-F_\xi(x-t)|\le C n^{-1/6+\epsilon}.        \tag{1}
$$
Incluso la norma de orden $p$ del supremo del error es a lo sumo $C_{p,B,\nu,\epsilon} n^{-1/6+\epsilon}$. En particular para listas fijas hay acoplamiento con $G_\xi(x-t)$ con error de potencia en probabilidad en cada compacto por [212]. No se requiere independencia de ese horizonte respecto de las evoluciones temporales del propio campo de Euler.

Para cada pareja $\xi<\eta$ de la lista escribimos
$$
        Z_i(u)=h_i^{r_\eta}(u)-h_i^{r_\xi}(u),\qquad
        \omega_i=\eta_i^{r_\xi}-\eta_i^{r_\eta}\ge0.
$$
Con el mismo tipo de fallo, para $a_n=\lceil n^{2/3+\epsilon}\rceil$ se tiene
$$
 Z_{\lfloor n(x-t)\rfloor-a_n}(0)
          \ \le\ Z_{\lfloor nx\rfloor}(\ell n t)\
          \le\ Z_{\lfloor n(x-t)\rfloor+a_n}(0) .                \tag{2}
$$
No se divide (2) por $D$. La desigualdad retiene información sobre un solo cambio en un gradiente.

### 2. Alturas en la malla

Para cada $r_\xi$ sea $c_\xi$ como en [212] y $v_\xi=v(r_\xi)$, $\ell_\xi=1/c_\xi$. Por [208, (7)] y la prueba de [212, (3)] se tiene uniformemente
$$
       |c_\xi/c-1|\le C_B n^{-1/2},\qquad
       |v_\xi-v-c(r_\xi-r)|
          \le |c_\xi-c|\,|r_\xi-r|\le C_B/(M n).                \tag{3}
$$
La segunda desigualdad usa los dos apoyos en la función convexa. Aquí $c=1/\ell$ y se invoca [208, (7)] sólo para las separaciones polinómicas. Para las más pequeñas se usa el encierro por apoyos vecinos como en [212].

En cada $|m|,|j|\le (B+2)n$ enteros,
$$
  \| h_j^{r_\xi}(\ell m)-h_{j-m}^{r_\xi}(0)-v\ell m+rm\|_q
                                              \le C_{B,\nu,q} M n^{1/3}
                                                \qquad(q\ge1).    \tag{4}
$$
Para $m\ne0$ leemos el incremento desde el tiempo más temprano al más tardío, cambiándole el signo si hace falta. En el sentido positivo el avance es $|m|$. Tomamos $K'=c_\xi\ell |m|$ y $\ell_\xi$ en [217, (1)]. Cuando $K'\ge1$, el término centrado en la característica de esa pendiente tiene norma $\le C M |m|^{1/3}$. El avance adicional respecto de $\lfloor K'\rfloor$ es de módulo $\le C_B(1+\sqrt n)$ por (3), con costo centrado de norma $\le C M(1+n^{1/4})$ por [216, (2)]. El centro se convierte de $v_\xi,r_\xi$ a $v,r$ con error $\le C_B M$ por (3). Los grados polinómicos para estas aplicaciones se amplían a una misma constante fija. Si $K'<1$ sólo queda $|m|=1$ para $n$ grande. En ese caso el máximo de una altura a duración $\ell$ se acota en momentos como se precisa a continuación.

Para todo $\xi$ de la lista, la corriente a un sitio en duración $\ell_\xi$ centrada por $v_\xi\ell_\xi$ tiene norma $\le C_q M$ por [217, (1)] con un avance, restando la oscilación espacial de ese avance en la salida. En duración $2\ell_\xi$ se suman dos incrementos con la misma ley. En un intervalo que comienza a tiempo fijo, la corriente en la columna se escribe como su conteo de Poisson de tasa uno más una suma no decreciente de los excesos $\eta_i^+$ en las marcas. Hasta duración $2\ell_\xi$ el exceso total tiene norma $\le C_q M$, restando el conteo y usando $2\ell_\xi |v_\xi-1|\le C_B M$ por [208, (4)]. Por la desigualdad maximal para el Poisson compensado (tomando un orden mayor que uno) resulta, para cualquier $a$ determinista,
$$
  \left\|\sup_{0\le s\le\ell}
       |h_j^{r_\xi}(a+s)-h_j^{r_\xi}(a)-vs|\right\|_q
                                                   \le C_q M .   \tag{5}
$$
Se usó $\ell\le 2\ell_\xi$ y $\ell |v-1|\le C M$. Junto con el costo de un gradiente esto cubre el paso restante de (4). No se pagó el tamaño de la ventana en unidades de tiempo uno, que puede ser mayor que cualquier potencia de $n$.

Al pasar de la malla $(j/n,m/n)$ a cualquier $(x,t)$ se usa (5) desde $a=\ell m$, $m=\lfloor nt\rfloor$, y se mueve la consulta de $F_\xi$ a lo sumo dos sitios. Cada desplazamiento de un sitio cuesta a lo sumo la magnitud de un gradiente más $|r|$ antes de dividir por $D$. Sus normas son $O_q(M)$ por [216]. Para (4) y (5) y los gradientes usados hay $O_B(n^{B+2})$ pruebas. Dividiendo por $D$, sumando sus momentos de orden $q$ y tomando $q$ suficientemente grande según $p,B,\epsilon$ se obtienen la cota de probabilidad y la de norma en (1).

### 3. Orden exacto en tiempo y espacio

Por la evolución y el acoplamiento ordenado de [212], $Z_i(u)-Z_{i-1}(u)=\omega_i(u)\ge0$. En una marca en $i$, $Z_i$ disminuye en
$$
          f(\eta_i^{r_\xi}(u-))-f(\eta_i^{r_\eta}(u-))\ge0,
                           \qquad f(z)=1+z^+ .
$$
En particular $Z$ es no decreciente en espacio y no creciente en tiempo. El orden se puede tomar simultáneo, primero en todos los tiempos racionales y después por continuidad a derecha.

Fijemos un intervalo de tiempos físicos $[\alpha,\beta]$ y un destino $j$ a tiempo $\beta$. Si $i_\xi,i_\eta$ son orígenes de los dos ganadores en el corte $\alpha$,
$$
                  Z_{i_\xi}(\alpha)\le Z_j(\beta)
                                             \le Z_{i_\eta}(\alpha). \tag{6}
$$
Basta evaluar la otra altura en el mismo camino en cada desigualdad. Para los tiempos $\alpha=\ell\min(0,m)$, $\beta=\ell\max(0,m)$ con $m$ entero en el rango de §2, cada uno de estos orígenes está a distancia $\le a_n/8$ de $j-|m|$ simultáneamente en todas las pendientes y $|j|\le (4B+8)n$, con el costo de fallo de §1. Para $K'\ge1$ aplicamos [217, (1)] a $K'$ de §2 con la traslación correspondiente, centrándonos primero en $j-\lfloor K'\rfloor$. La diferencia al centro requerido es $O_B(1+\sqrt n)$ y las normas de cualquier orden del radio son $\le C_q n^{2/3}$. Para $|m|=1$ y $K'<1$ usamos un argumento que no necesita extender [217] por debajo de uno.

En efecto, hacia un sitio fijo $j$ y desde un mismo corte inicial, el origen ganador mínimo sólo puede desplazarse a la izquierda al prolongar la duración. Si un origen anterior en la lista espacial gana en el destino más temprano pero todo ganador del más tardío arranca a su derecha, las dos trayectorias se encuentran a más tardar en el primer destino, pues la que continúa nunca avanza más allá de $j$. El intercambio de prefijos con la misma entrada da una contradicción. Se puede por tanto acotar el retroceso máximo a duración $\ell$ por el de duración $2\ell$, ya cubierto por [217]. En el otro sentido ningún origen está a la derecha de $j$. El caso $m=0$ es inmediato. Markov con orden grande y unión sobre la lista polinómica justifican el costo indicado.

Cuando $m\ge0$ aplicamos (6) directamente. Cuando $m<0$ tomamos destinos en tiempo cero
$$
                    j-m\ \pm\ \lfloor a_n/3\rfloor.
$$
Todos los orígenes desde tiempo $\ell m$ para el destino con signo menos están a la izquierda de $j$ y para el de signo más, a la derecha de $j$. Usamos en (6) la cota superior para el primero y la inferior para el segundo. De ambas maneras se obtiene en la malla el encierro por las posiciones $j-m\pm\lfloor a_n/2\rfloor$ del corte cero. Para pasar a todos los tiempos, $Z_j(\ell n t)$ se encierra entre las consultas en los dos tiempos vecinos de malla por monotonía temporal. La diferencia de las posiciones centrales respecto de $\lfloor n(x-t)\rfloor$ es a lo sumo dos. Aumentando el radio a $a_n$ se prueba (2).

### 4. Fuentes y alcance

Consultas del 14 de diciembre en la línea superior.

* El tomo I `../avances/objetivo_2/manuscrito_equilibrio.md`, `2e10e3e000ea06df`, cap. 26 §1, da el transporte ordinario por el perfil de entrada a tiempos de Euler. Dictamen favorable `../avances/objetivo_2/revision.md` §18, `4621712557d473e9`.
* El tomo VIII `../avances/objetivo_2/manuscrito_saltos.md`, `9566b0e75bf78ac0`, cap. 186 §§1–2, relaciona los signos espaciales y temporales por los caminos de las dos alturas. Dictámenes favorables `../avances/objetivo_2/saltos/revision.md` §§13–14, `c6c8b8635ce08111`.

Los resultados de esos capítulos usan constantes locales en compactos de pendientes y direcciones. En (1)–(2) usamos la lógica del transporte y los índices enteros efectivos, sustituyendo las estimaciones por [216]–[217]. En especial (5) permite una malla con sólo $O(n)$ tiempos a pesar del factor $\ell$ y (6) conserva la masa sin interpolarla. No se ha usado una ley límite de primeras discrepancias para justificar el encierro.

---

<a id="capitulo-219"></a>

## [219] Soportes de las discrepancias y cuatro esperas ordinarias

La masa y la presencia de alguna discrepancia tienen límites conjuntos en espacio y tiempo. Se explicita la escala de las esperas al acercarse al eje y se distingue el alcance para momentos.

### 1. Observaciones a sitio y tiempo ordinarios

Tomemos el equilibrio bilateral de [212] a pendientes $r=r(1/\ell)$ y $r+\delta$, con $\ell\to\infty$ y
$$
           N=2\ell/\delta^2\to\infty,\qquad
           N\le\ell^\nu,\qquad \delta>0,\quad
           H=\ell N,\qquad D=\sqrt{\ell N/2}.                    \tag{1}
$$
Se fija $\nu\ge1$. Sólo se pide que la separación de pendientes dividida por $\sqrt\ell$ sea pequeña con el rango indicado. No es preciso que $\delta$ misma tienda a cero.

Anclamos en $(0,0)$ y escribimos
$$
    Z_i(t)=h_i^r(t)-h_i^{r+\delta}(t),\qquad
    \omega_i(t)=Z_i(t)-Z_{i-1}(t),\qquad
    d(t)=Z_0(t-)-Z_0(t).
$$
Las dos masas son no negativas, la segunda sólo puede ser positiva en marcas de la columna cero. Para $x\in\mathbb R$ escribimos $\delta_x$ para la masa de Dirac. Consideremos las medidas
$$
      \mu_N=\frac1D\sum_{i\in\mathbb Z}\omega_i(0)\delta_{i/N},
       \qquad
      \lambda_N=\frac1D\sum_{t:\,d(t)>0}d(t)\delta_{t/H}.
$$
En esta nota se lee desde un punto ordinario e independiente de una selección por masa o evento. Las medidas se observan bajo esa ley sin ponderarla. Sea
$$
      B\text{ un browniano bilateral estándar},\qquad
      M(x)=\sup_{z\le x}\{B(z)+z\},\qquad \mu=2\,dM.
$$
Denotamos por $\check\mu$ la imagen por $x\mapsto -x$. Entonces hay convergencia conjunta
$$
   (\mu_N,\operatorname{supp}\mu_N,\lambda_N,\operatorname{supp}\lambda_N)
          \ \Longrightarrow\
         (\mu,\operatorname{supp}\mu,\check\mu,\operatorname{supp}\check\mu)
                                                                    \tag{2}
$$
en la topología vaga de las medidas y la de Fell de los cerrados de $\mathbb R$. Se conserva la ley conjunta con los dos perfiles del corte cero, tomando para $\mu$ la medida de incrementos de $G_0-G_{-1}$.

Para las observaciones a ambos lados de cero sean
$$
 \begin{split}
  J^L&=\inf\{j\ge1:Z_{-j}(0)<0\},\qquad
  J^R=\inf\{j\ge1:Z_j(0)>0\},\\
  \mathcal T^+&=\inf\{s>0:Z_0(s)<0\},\qquad
  \mathcal T^-=\inf\{s>0:Z_0(-s)>0\}.
 \end{split}
$$
Se admite el ínfimo infinito. En particular el primer sitio ocupado a la izquierda, incluyendo cero, es $1-J^L$. Con $U$ uniforme en $[0,1]$ y $V$ normal estándar independiente de $U$,
$$
 \left(\frac{J^L}{N},\frac{J^R}{N},
           \frac{\mathcal T^+}{H},\frac{\mathcal T^-}{H}\right)
       \Longrightarrow \big(U V^2,(1-U)V^2,U V^2,(1-U)V^2\big).
                                                                    \tag{3}
$$

### 2. Medidas y coincidencia de los soportes

Tomamos $n=\lfloor N\rfloor$ y los índices $\xi=-\sqrt{n/N}$ y $\eta=0$ en [212]. Se obtienen exactamente $r+\delta,r$. Así [215, (1)] da convergencia de los perfiles y de las indicadoras de igualdad en todos los intervalos racionales a tiempo cero, con posiciones redondeadas por $\lfloor Nx\rfloor$, por convergencia de cada proyección finita. En efecto los perfiles en $j/N$ y divisor $D$ se obtienen de los de [212] multiplicando el argumento por $N/n$ y el valor por $\sqrt{n/N}$. Los extremos efectivos usados en [215] son convergentes. La familia numerable de indicadores toma valores en un producto compacto metrizable.

Se tiene además, en cada recuadro compacto, la convergencia conjunta en distribución de
$$
        D^{-1}Z_{\lfloor Nx\rfloor}(Ht)
                     \quad\text{a}\quad 2(M(x-t)-M(0))             \tag{4}
$$
en el sentido de aproximación uniforme por los perfiles continuos del corte inicial, conservando éstos en la convergencia. En efecto aplicamos (2) de [218] en el recuadro ampliado, sustituyendo $(x,t)$ por $(Nx/n,Nt/n)$. Los extremos en ese encierro se separan de $N(x-t)$ en $o(N)$, y el módulo del perfil inicial normalizado en tales distancias tiende a cero en probabilidad por ajuste en continuas. Se usa (4) de [215] para la ley del límite. En particular las dos medidas, que se obtienen por incrementos en espacio y por disminuciones en tiempo, convergen vagamente. Para ver el sentido temporal basta observar que la masa de $(a,b]$ es $D^{-1}(Z_0(Ha)-Z_0(Hb))$, que converge a $2(M(-a)-M(-b))$. Los límites no tienen átomos.

Precisamos el paso a los cerrados. Se puede realizar la convergencia casi segura de los perfiles interpolados e indicadores racionales y a la vez exigir eventualmente el encierro de [218] en cada compacto a lo largo de una subsucesión adicional. Esto basta por el principio de subsucesiones. Por ejemplo desde cualquier subsucesión se elige una más con fallos sumables, se usa representación de Skorokhod en el producto separable de los perfiles e indicadores y se adjuntan las demás variables por leyes condicionales. El campo de los relojes y el proceso de alturas se pueden codificar en espacios estándar mediante las marcas y las alturas ancladas en los cortes racionales. La probabilidad de los fallos medibles no cambia al hacer eso.

Todo intervalo abierto con masa límite positiva recibe masa discreta eventualmente. Así se aproxima cada punto de cada soporte límite. Para el otro sentido, en el interior de un intervalo racional donde la medida espacial límite es nula, las indicadoras de [215] fuerzan constancia exacta del perfil de diferencias de la malla espacial, entre los dos pisos, para todos los índices grandes. Esto excluye sitios en cada compacto interior del intervalo y, por [218, (2)], excluye también eventos en cada compacto interior de su reflejo temporal, pues $Z_0$ es constante en el tramo ampliado correspondiente. Todo punto exterior al soporte se recubre así con margen. Estos dos criterios dan (2). El argumento de constancia requiere el control de los ceros exactos de [215].

### 3. Ley de la brecha ordinaria

Para cualquier punto determinista $x$, la diferencia $M(x)-B(x)-x$ es exponencial de tasa dos por [215, §4]. Por continuidad, casi seguramente en un entorno de ese punto el máximo no cambia. En particular cero no pertenece al soporte y la probabilidad de que sí lo haga en las aproximaciones tiende a cero. El soporte tiene puntos a ambos lados casi seguramente, pues $M$ tiende a $\pm\infty$ en las dos direcciones correspondientes por la ley de grandes números del browniano. Por tanto las distancias a los primeros puntos de ambos lados convergen conjuntamente por (2), ya que los intervalos compactos estrictamente dentro de la brecha quedan libres y todo entorno de cada extremo recibe puntos. En el lado izquierdo espacial la diferencia de una unidad en la convención de $J^L$ desaparece al dividir por $N$. La espera temporal futura corresponde al lado espacial izquierdo por la reflexión del soporte.

Para $x,y\ge0$ la probabilidad límite de distancias espaciales izquierda y derecha mayores que $x,y$ es la probabilidad de constancia de $M$ entre $-x$ e $y$, que vale $S_*(x+y)$ por [215, (5)]. Para identificar la ley, $S_*(z)$ es la probabilidad de que el tiempo de llegada del browniano con deriva uno a un nivel exponencial independiente de tasa dos exceda $z$. Para un nivel fijo $a>0$ el tiempo de llegada $\tau_a$ satisface, si $q>0$,
$$
          \mathbb E e^{-q\tau_a}
                      = e^{-a(\sqrt{1+2q}-1)} .
$$
En efecto paramos el martingala $\exp\{\lambda(B(t)+t)-qt\}$ en $\tau_a\wedge t$ con $\lambda=\sqrt{1+2q}-1$ y pasamos al límite por la cota $e^{\lambda a}$. En el nivel exponencial la transformada se vuelve
$$
           \frac{2}{1+\sqrt{1+2q}}
                  =\int_0^1 (1+2qu)^{-1/2}\,du
                  =\mathbb E e^{-q U V^2}.
$$
Por unicidad $S_*(z)=\Pr(UV^2>z)$. Condicionando en $V^2$, la supervivencia conjunta de $UV^2,(1-U)V^2$ en $x,y$ es $\mathbb E(1-(x+y)/V^2)^+=S_*(x+y)$. Se sigue (3).

### 4. Precisión relativa y alcance de los momentos

Escribimos $A_N$ para el vector de la izquierda de (3). Para todo $P>0$ y $q\ge1$ fijos,
$$
       \Pr\{\|A_N\|_\infty>x\}\le C_{q,P,\nu}x^{-q}
                               \qquad (1\le x\le\ell^P).          \tag{5}
$$
En espacio, si no hay discrepancias en un bloque de $m=\lfloor Nx\rfloor$ sitios, coinciden las dos sumas de gradientes. Una de ellas difiere de su media en al menos $\delta m/2$. Por [216] sus normas centradas de orden $p$ son $\le C M_0\sqrt m$ con $M_0=\sqrt\ell$, pues $1/c_\xi\sim\ell$ para la otra pendiente y $m$ está dentro de un grado polinómico fijo ampliado. El cociente del umbral sobre esa escala es al menos $c_0\sqrt x$. Esta prueba admite ambas convenciones espaciales de §1. En tiempo, si no hay eventos en un intervalo de duración $Hx$, las corrientes coinciden y sus medias difieren en
$$
        Hx (v(r+\delta)-v(r))\ge Hx c\delta=Nx\delta
$$
por el apoyo $c$ de $v$. Por [217, §5] la norma $p$ de cada corriente centrada es $\le C M_0\sqrt{Nx}$, usando los avances reales $Hx c$ y $Hx c_\xi$ y [216] para la parte espacial. Por estacionariedad vale en ambas direcciones del tiempo. Se toma $p$ suficientemente grande para (5).

Sea $a^{[P]}=\min(a,\ell^P)$, aplicando el recorte a cada entrada de un vector. Convergen todos los momentos conjuntos de potencias no negativas fijas de $A_N^{[P]}$ a los de (3), por integrabilidad uniforme a orden mayor usando (5). Se obtiene además para $p\ge1$ y $0<\epsilon<1/6$,
$$
 \left\|\left|\left(\frac{J^L}N\right)^{[P]}
        -\left(\frac{\mathcal T^+}H\right)^{[P]}\right|
     +\left|\left(\frac{J^R}N\right)^{[P]}
        -\left(\frac{\mathcal T^-}H\right)^{[P]}\right|\right\|_p
                              \le C_{p,P,\nu,\epsilon} N^{-1/3+\epsilon}.
                                                                    \tag{6}
$$

En efecto el encierro (2) de [218] en la columna cero vale en los tiempos físicos de módulo $\le 3H N^\epsilon$ con radio $b_N=\lceil N^{2/3+\epsilon}\rceil$ en el corte cero y fallo $O_q(N^{-q})$ para todo $q$ fijo. En esa prueba basta usar los tiempos de malla $\ell m$ con $|m|\le 4N^{1+\epsilon}$ y los sitios requeridos para leer hacia atrás. El error de posición central es $O(N^{1/2+\epsilon})$ por [218, (3)] y los radios de origen tienen norma de cualquier orden fijo $\le C_q N^{(2/3)(1+\epsilon)}$. Ambas potencias son estrictamente menores que $2/3+\epsilon$. El número de pruebas sigue siendo polinómico y el paso entre tiempos usa la misma monotonía. En concreto
$$
       Z_{\lfloor -Nt\rfloor-b_N}(0)\le Z_0(Ht)
                              \le Z_{\lfloor -Nt\rfloor+b_N}(0)
                              \qquad(|t|\le 3N^\epsilon).
$$
Cuando $J^L,J^R\le N^{1+\epsilon}$ esto da
$$
     \left|\mathcal T^+/H-J^L/N\right|+
     \left|\mathcal T^-/H-J^R/N\right|\le 2(b_N+2)/N .
$$
Por ejemplo antes de $(J^L-b_N-2)/N$ el comparador inferior para tiempo positivo es no negativo y después de $(J^L+b_N+2)/N$ el superior es negativo dentro del intervalo de control. Para tiempos negativos se intercambian los signos y los comparadores. El recorte conserva la desigualdad. Por (5) con grado ampliado para cubrir $N^\epsilon$, el caso excluido cuesta $O_q(N^{-q})$ a orden arbitrario. En los fallos aplicamos Hölder con las normas de orden $2p$ de los cuatro tiempos **recortados**, uniformes por (5). Se obtiene (6).

### 5. Comparación y limitación

La prueba de (2) en espacio y la transformada retoman el cap. 33 §§4–5 del tomo II de la carpeta superior en la versión y con las revisiones de [215, §5]. Para el orden de las cuatro esperas y la comparación se usaron los caps. 186 y 187 §1 del tomo VIII de esa línea, archivo `../avances/objetivo_2/manuscrito_saltos.md`, `9566b0e75bf78ac0`, dictámenes favorables en `../avances/objetivo_2/saltos/revision.md` §§13–14, `c6c8b8635ce08111`, consultados el 14 de diciembre. El paso de `../avances/prueba_objetivo.md`, `7aee037f6303ef62`, §84 de dos sumas centradas a una cola del primer desacuerdo tiene dictamen favorable en `../avances/revision.md` §§83–84, `1714334f4b805f09`. Se hizo en (5) con las cotas de momentos de esta línea, independientes de ese resultado y de [215]. En lugar de $2\chi(r)/\delta^2$ usamos $2\ell/\delta^2$ demostrado directamente por (1) de [212] y la recuperación del átomo. Las potencias de $\ell$ y las constantes están cuantificadas para cada $\nu,P$ fijo.

La cota exponencial interior del §84 de la otra prueba tiene constantes dependientes del compacto. No da con ese enunciado una cola integrable uniforme en todas las distancias para $c\downarrow0$. El recorte de §4 se exige solamente para los enunciados de momentos que se prueban aquí. Las convergencias (2) y (3) son para las observaciones completas.

---

<a id="capitulo-220"></a>

## [220] El campo visto desde una unidad de discrepancia en el espacio o en el tiempo

Se elige una unidad de masa en un sitio o una unidad que acaba de cruzar una arista. Obtenemos un mismo campo de referencia para ambas observaciones, incluso en tiempos anteriores al muestreo. La separación reducida puede tender a cero con una potencia pequeña.

### 1. Enunciado y dos leyes de Palm

Usamos la familia estacionaria bilateral de [212]. Sean $\ell,n\to\infty$, $n\in\mathbb N$, $n\le\ell^\nu$ para $\nu\ge1$ fijo, $c=1/\ell$, $r=r(c)$, $v=v(r)$. Para un $A>0$ fijo tomamos
$$
     D=\sqrt{\ell n/2},\qquad H=\ell n,\qquad
     l=\frac{\delta n}{2D}\in[n^{-e},A],
               \qquad \rho=r+\delta/2,\qquad w=v+c\delta/2 .       \tag{1}
$$
El exponente $e$ es el de [212, (1)] para ese $\nu$, disminuido de ser necesario a un número menor que $1/100$. Los signos $+,-$ de los perfiles designan en ese orden las pendientes $r+\delta,r$. Tomamos $Z_i=h_i^- -h_i^+$, $\omega_i=Z_i-Z_{i-1}$, $d(u)=Z_0(u-)-Z_0(u)$ y $\Delta v=v(r+\delta)-v$. En un origen $(j,a)$ definimos el campo de dos componentes, con alturas continuas a derecha en tiempo,
$$
   Y^\pm_{j,a}(x,t)=
     \frac{h_{j+i}^\pm(a+Ht)-h_j^\pm(a)+\rho i-wHt}{D},
                        \qquad i=\lfloor nx\rfloor .
$$
Tomamos las siguientes dos leyes de $Y$.

* **Espacial por unidad.** Se usa $Y_{0,0}$ con densidad $\omega_0(0)/\delta$ respecto de la ley ordinaria.
* **Temporal por unidad.** Para todo funcional medible acotado $\psi$, se toma
$$
       \mathbb E^{\rm t}\psi(Y)
          =\frac{1}{H\Delta v}\mathbb E
             \sum_{0<u\le H:\,d(u)>0}d(u)\psi(Y_{0,u}).
                                                                    \tag{2}
$$
Por estacionariedad la longitud $H$ en la suma y su normalización se puede reemplazar por cualquier otra longitud positiva. En efecto la media del funcional marcado por unidad define para $\psi\ge0$ una medida invariante por traslaciones, localmente finita por la media de la corriente. Para $\psi=1$ la media del numerador es $H\Delta v$ y
$$
        \Delta v=c\delta(1+O_A(n^{-1/2})),\qquad
        H\Delta v=2lD(1+O_A(n^{-1/2})),                            \tag{3}
$$
por [218, (3)] con $\xi=-l$, usando la cota con el factor $|r_\xi-r|$. Estas dos leyes ponderan por el **número de unidades** y no sólo por la presencia de masa.

Usamos cuatro brownianos estándar independientes $B_\pm,W_\pm$ en $[0,\infty)$. Sean, para $s\ge0$,
$$
 \begin{split}
      C_\pm(s)&=B_\pm(s)-W_\pm(s)-ls,\qquad
      M_\pm(s)=\max_{0\le z\le s}(W_\pm(z)+lz),\\
      \mathcal P_l(s)&=(C_+(s),C_+(s)+2M_+(s)),\\
      \mathcal P_l(-s)&=(C_-(s)+2M_-(s),C_-(s)).
 \end{split}                                                       \tag{4}
$$
Se pueden acoplar las dos observaciones con una misma copia de (4). Para cada recuadro $|x|,|t|\le b$ fijo y ambas leyes,
$$
 \begin{split}
     E_b&=\sup_{|x|,|t|\le b}|Y(x,t)-\mathcal P_l(x-t)|,\\
     \Pr\{E_b>C_b n^{-e/3}\}&\le C_b n^{-3e},\qquad
     \|E_b\|_p\le C_{b,p}n^{-e/(3p)}\qquad (p\ge1).               
 \end{split} \tag{5}
$$
Las constantes pueden depender de $\nu,A$. El valor absoluto en una pareja es el máximo de los módulos. El acoplamiento se puede tomar independiente de $b,p$ en el sentido de usar una misma construcción para todos los recuadros fijos. También vale (5) con interpolación lineal en espacio, ajustando la constante. En particular para $l\to0$ en (1) la ley de referencia se puede cambiar a $\mathcal P_0$ con error adicional $6bl$ en el recuadro. Las dos mitades de esa ley son independientes. El salto de la corriente en el instante de muestreo queda incluido en la comparación temporal.

### 2. Referencia browniana vista desde un aumento

Con los parámetros $-l,0$ de [212] escribimos
$$
            P(s)=\big(G_{-l}(s)+ls,G_0(s)+ls\big)=(L(s),U(s)).
$$
Por la transformación de dos entradas de [BSS, definición D.1](https://arxiv.org/pdf/2203.13242#page=63) usada en [215, §4] se representa con dos brownianos bilaterales estándar independientes $B,W$ como
$$
  L(s)=B(s)-W(s)-ls,\qquad
  U(s)-L(s)=2(A_l(s)-A_l(0)),\qquad A_l(s)=\sup_{z\le s}(W(z)+lz).
$$
Aquí $B-W,B+W$ son precisamente las partes centradas de los dos datos independientes. Sea $\theta_sP=P(s+\cdot)-P(s)$. La ley definida por
$$
            \frac1{2l|I|}\mathbb E
                 \int_I \psi(\theta_sP)\,d(U-L)(s)                \tag{6}
$$
en cualquier intervalo acotado $I$ de longitud positiva es la de (4). Reproducimos y verificamos la identidad por su papel en el cambio de ley.

Sea $Q=A_l-W-l\,\mathrm{id}$. En cada tiempo fijo $s$, $Q(s)$ es exponencial de tasa $2l$ por [215, §4] e independiente de los incrementos futuros de $W$. Hacia adelante el proceso es la reflexión del browniano de deriva $-l$ partiendo de $q=Q(s)$, con aumento del regulador $(M_+-q)^+$. La distribución conjunta del punto final $y$ y del aumento $a$ en duración $h>0$ tiene, con $p_h$ la densidad centrada de varianza $h$, las partes siguientes para $y>0$,
$$
 \begin{array}{ll}
  e^{-l(y-q)-l^2h/2}\big(p_h(y-q)-p_h(y+q)\big)\,dy,
       &a=0,\\[2mm]
  e^{-l(y-a-q)-l^2h/2}\dfrac{2(q+y+a)}{h}p_h(q+y+a)\,dy\,da,
       &a>0 .
 \end{array}
$$
La primera se obtiene matando en cero por reflexión. Para la segunda se deriva la función de distribución del mínimo a punto final libre fijo y se sustituye ese punto por $y-a$. El factor exponencial en ambos casos es el cambio de deriva según el desplazamiento libre. No hay átomo al terminar en cero, pues un browniano con deriva no termina en su mínimo a tiempo positivo fijo. Multiplicadas por $2le^{-2lq}$ ambas expresiones son simétricas en $q,y$. Por la propiedad de Markov, multiplicando esos núcleos sobre particiones y usando continuidad se obtienen, condicionalmente en $Q(s)=q$ para casi todo $q$, dos copias independientes de la reflexión desde $q$ con sus reguladores. En la mitad pasada se lee el regulador como $A_l(s)-A_l(s-u)$ para $u\ge0$.

La medida $(2\epsilon)^{-1}\mathbf1_{\{Q(s)<\epsilon\}}\,ds$ tiene primitivas en $I$ convergentes a las de $dA_l$ en segunda norma del supremo. En efecto apliquemos Itô a $(\epsilon-Q)^2_+/(2\epsilon)$ con $dQ=-dW-l\,ds+dA_l$. La derivada en cero es $-1$, y la segunda derivada en el semieje es $\epsilon^{-1}\mathbf1_{\{Q<\epsilon\}}$ casi en todas partes. Se puede extender la parábola a la izquierda y suavizar, pues $Q$ no pasa tiempo de Lebesgue positivo en el nivel $\epsilon$ por estacionariedad. El término de borde es $O(\epsilon)$, la deriva regular y el máximo de la martingala tienen segunda norma $O_{I,l}(\Pr\{Q(0)<\epsilon\}^{1/2})$ por Cauchy–Schwarz y Doob.

En consecuencia para $\psi$ acotado continuo se puede integrar contra esta aproximación en (6), sustituyendo $d(U-L)$ por dos veces la medida anterior y tomando límite en esperanza por continuidad del integrando y acotación de las masas en segunda norma. Al condicionar en $Q(s)<\epsilon$ se usan las dos reflexiones desde $q<\epsilon$. Se las puede reemplazar por las de inicio cero con cambio $O(\epsilon)$ en norma uniforme de las posiciones y reguladores por sus fórmulas explícitas. Como
$$
              dL=dB+dQ-dA_l,\qquad dU=dB+dQ+dA_l,
$$
hacia atrás cambia el signo del incremento de $A_l$ y hacia adelante se suma el regulador en $U$. Los incrementos de $B$ son independientes de todo lo usado para la reflexión. Resulta la ley de (4) ya que $\Pr\{Q(s)<\epsilon\}/(2\epsilon)\to l$. Esto identifica (6) en el espacio de perfiles continuos por pruebas en compactos. El límite $\epsilon\downarrow0$ sólo se usa para una identidad a $l$ fijo positivo.

### 3. Cambio de medida por celdas

Acoplamos $Y_{0,0}$ en ley ordinaria con $P$ por [212] y [218]. En cualquier recuadro fijo ampliado, salvo probabilidad $O_b(n^{-9e})$,
$$
           \sup_{|x|,|t|\le b+3}
           |Y_{0,0}(x,t)-P(x-t)|\le C_b n^{-5e}.                 \tag{7}
$$
En efecto el centrado añadido vale $l(i/n-t)$ exactamente, y se absorbe el redondeo. El error antes de imponer el éxito tiene normas de todos los órdenes $O_{b,p}(1)$ por [218, (1)], [216, (2)] y la ley browniana. El mismo control vale para cada campo por separado. Tal acoplamiento se realiza primero para las entradas de tiempo cero y luego por leyes condicionales para toda la evolución. No necesita independencia del pasado respecto del horizonte.

En $(0,1]$ sean $\alpha$ la medida aleatoria de muestreo discreto y $\beta$ la de referencia **sin normalizar**, con las convenciones siguientes.
$$
 \begin{array}{c|cc}
          & \alpha((0,s]) & \beta((0,s])\\ \hline
  \text{espacio} &
       (Z_{\lfloor ns\rfloor}(0)-Z_0(0))/D &
       (U-L)(s)\\[1mm]
  \text{tiempo} &
       (Z_0(0)-Z_0(Hs))/D &
       -(U-L)(-s)
 \end{array}
$$
En cada caso ambas son positivas y sus masas totales tienen normas acotadas de todo orden. Denotemos por $m_\alpha,m_\beta$ las **medias** de las masas totales. Siempre $m_\beta=2l$ y $m_\alpha=2l$ o $2l(1+O_A(n^{-1/2}))$ por (3). La medida de probabilidad de muestreo es la ley acoplada ponderada por $\alpha(ds)/m_\alpha$ en el espacio ampliado con la coordenada $s$. Al observar $Y_{j,0}$ en $s=j/n$ o $Y_{0,Hs}$ en el caso temporal se obtiene exactamente la ley pedida en §1, por traslación o por (2). Del lado de $\beta(ds')/m_\beta$ se observa $\theta_{\varsigma s'}P$ con $\varsigma=1$ en espacio y $\varsigma=-1$ en tiempo, que tiene ley (4) por (6).

Partimos $(0,1]$ en $J=\lceil n^e\rceil$ intervalos iguales $I_k$, abiertos a izquierda. Por (7) y Hölder en su fallo, la esperanza de la máxima diferencia entre las dos primitivas es $O(n^{-5e})$ usando, por ejemplo, la tercera norma. Luego
$$
  \mathbb E\sum_{k=1}^J
         \left|\frac{\alpha(I_k)}{m_\alpha}
                    -\frac{\beta(I_k)}{m_\beta}\right|
               \le C \left(J n^{-5e}/l+n^{-1/2}\right)
               \le C n^{-3e}.                                    \tag{8}
$$
Para cada realización del acoplamiento ordinario y celda se retiene el mínimo de las dos masas normalizadas. Dentro de cada celda con mínimo positivo se toman $s,s'$ según las respectivas restricciones divididas por su masa, con cualquier acoplamiento. Se integran esas medidas respecto de la ley ordinaria y se acoplan los restos de las dos probabilidades por producto normalizado si son no nulos. El costo de los restos es a lo sumo (8). Esta construcción asegura que en la parte común se usa una misma realización de (7) y $|s-s'|\le n^{-e}$.

### 4. Control de las traslaciones

En la parte común imponemos (7) y, en el intervalo $[-2b-6,2b+6]$, un módulo para $P$ de a lo sumo $C_b n^{-e/3}$ a distancias $\le 2 n^{-e}$. Este último acierto cuesta en ley ordinaria $O_{b,q}(n^{-q})$ de fallo para cualquier $q$ por la cota gaussiana maximal en una malla de paso $2n^{-e}$ y las dos marginales brownianas de derivas acotadas. El costo conjunto de los fallos en la parte común es $\le C_b n^e n^{-9e/2}$ por Cauchy–Schwarz con la masa de $\alpha$.

Para un evento temporal la lectura reanclada es exactamente la diferencia entre $Y_{0,0}(x,t+s)$ e $Y_{0,0}(0,s)$. Para el sitio de la malla se usa $Y_{0,0}(x+s,t)-Y_{0,0}(s,0)$, pues $ns$ es entero. Por (7) satisfecho para ambos términos y por el módulo, el costo uniforme respecto de $(\theta_{\varsigma s'}P)(x-t)$ es $\le C_b n^{-e/3}$. Se usa el mismo módulo si se interpola en espacio. Esto prueba la primera cota de (5) con los dos tipos de muestreo, y la construcción se puede pegar por leyes condicionales sobre el perfil (4) para tener las dos a la vez. Las variables discretas se codifican por sus marcas y alturas en cortes racionales como en [219, §2]. Los supremos son medibles por continuidad lateral o interpolación, incluyendo los bordes fijos.

Por las cotas de momentos ordinarias, el momento de orden $2p$ del supremo de $Y$ en la ley ponderada es a lo sumo $C_{b,p}n^e$, aplicando Cauchy–Schwarz con la masa antes de dividir por $m_\alpha$. El supremo de (4) tiene momentos uniformes. En el fallo de (5) la esperanza del error a potencia $p$ cuesta así $O_{b,p}(n^{-e})$. Esto implica la segunda cota. La comparación con $l=0$ se hace en (4) usando los mismos brownianos.

### 5. Insumos y limitación de esta prueba

La fórmula de referencia y el promedio espacial por masa provienen del tomo IX de la línea superior, archivo `../avances/objetivo_2/manuscrito_unidades.md`, SHA-256 abreviado `cbb0d2d5999dbbb7`, caps. 196 §§1–3 y 197 §§1–2, consulta del 14 de diciembre. Los dictámenes de `../avances/objetivo_2/unidades/revision.md`, `e23b126057749b63`, §§5 y 10 son favorables. El cap. 196 sólo usa movimiento browniano con reflexión y $l>0$. Se dio su prueba en §2 incluyendo el cambio de signo temporal. La suma de 197 es una identidad de estacionariedad. Ni una ni otra utilizan las estimaciones discretas del eje. Aquí se verifica la escala por [212] y se obtiene el transporte con los dos tiempos y la ley de la marca por [218], sin suponer (CU) uniforme ni conocer $\chi(r)$.

La pérdida $1/l$ de (8) impide extrapolar (5) por este argumento a intervalos arbitrarios de pendientes. En el cap. 197 la supresión de esa pérdida descansa en una estimación relativa de bloques ocupados, obtenida a densidad fija. Habría que justificar su dependencia en la dirección o buscar otra cota relativa. Tampoco basta la convergencia bajo ponderación por masa para sustituir las dos leyes por las que cuentan una vez cada sitio o cada marca.

---

<a id="capitulo-221"></a>

## [221] Contactos breves en un empate de cuatro consultas al paisaje

Se obtiene una cota de potencia por celda temporal para la probabilidad de que las curvas exteriores de un empate se toquen sin compartir un segmento largo. Se usa como insumo una estimación para el paisaje límite del tomo VIII de la línea superior. Toda la prueba se desarrolla en el continuo.

### 1. Cuatro consultas

Sea $0<q<1/2$, $d=q^3$, $1+\log(1/q)\le A\le1/q$. Escribimos $K$ para cantidades de la forma $C A^C$ que pueden cambiar en cada uso. Tomemos $A^{-1}\le t\le A$, dos posiciones $-A\le a<b\le A$ y dos entradas semicontinuas superiores $f,g$ a tiempo cero, cada una con máximo finito alcanzado y con todos los puntos de valor finito en $[-A,A]$. Fuera del soporte se admite $-\infty$. Se dan antes de consultar el paisaje en $[0,t]$. Para $i=f,g$ y $y=a,b$ sean
$$
           M_{i,y}=\sup_x(i(x)+\mathcal L(x,0;y,t)).
$$
El evento a estimar exige que cada una de las cuatro consultas tenga una única curva óptima, incluyendo la elección de origen. Sean $p$ la de $g,a$ y $w$ la de $f,b$. Exigimos
$$
       M_{g,a}+M_{f,b}=M_{g,b}+M_{f,a}.
$$
Fijemos $0<\lambda\le t/2$ con $\lambda^{-1}\le A$. Uniformemente en los datos,
$$
 \Pr\left\{\begin{array}{l}
      \text{se cumplen unicidad y empate como arriba},\\
      p,w\text{ se encuentran en }[\lambda,t-\lambda],\\
      \text{no coinciden en ningún intervalo de longitud }d
             \end{array}\right\}
              \le C A^C q^2 .                                   \tag{1}
$$
No se exige separación mínima de los datos en espacio ni del valor de las dos entradas. Pueden usarse datos aleatorios independientes por condicionamiento. Se admite en toda la afirmación ampliar los radios y las duraciones o sus inversos hasta cualquier potencia prefijada de $A$, modificando $C$. En particular basta que $\lambda^{-1}$ sea polinómico en $A$. Las consultas con más de un óptimo no se incluyen en el evento al que se da la cota.

### 2. Dos cortes alrededor de un encuentro

Si hay dos encuentros, las dos curvas coinciden entre ellos. En efecto se intercambian los tramos comprendidos entre esas posiciones comunes. La aditividad de la acción y la optimalidad de cada tramo implican de nuevo optimalidad en ambas consultas y se usa su unicidad. Asimismo al intercambiar los dos sufijos en cualquier encuentro se obtienen los óptimos de $g,b$ y $f,a$. Se conserva la suma de los valores y coincide con la suma de los dos nuevos máximos. Se usan aquí [188, §2] y la caracterización por particiones de [183].

En lo que sigue se puede suponer que $10d<\lambda$ y que $K q^2<1/4$ para las cotas polinómicas fijas que se van indicando. En el complemento (1) es trivial tras aumentar la potencia. Tomemos $u$ de encuentro en el intervalo indicado y $j$ tal que $jd\le u<(j+1)d$. Sean
$$
             L=(j-2)d,\qquad R=(j+3)d .
$$
Entonces $p(L)\ne w(L)$ y $p(R)\ne w(R)$. A esos tiempos escribimos
$$
 F(v)=\sup_x\{f(x)+\mathcal L(x,0;v,L)\},\quad
 G(v)=\sup_x\{g(x)+\mathcal L(x,0;v,L)\},\quad
 B_y(v)=\mathcal L(v,R;y,t).
$$
Se cumple
$$
 \begin{split}
        (F-G)(p(L))&\ne (F-G)(w(L)),\\
        (B_b-B_a)(p(R))&\ne(B_b-B_a)(w(R)).                     
 \end{split} \tag{2}
$$
Para la primera desigualdad supongamos igualdad y mantengamos los sufijos de $p,w$ desde $L$. Intercambiamos las entradas dando a cada sufijo el prefijo óptimo para su nuevo dato. No se cambia la suma y por el empate se alcanzan los dos máximos interiores. En particular la curva óptima de $g,b$ pasaría por $w(L)$ además de tener que pasar por $p(L)$ por el intercambio en $u$. Es imposible. Para la segunda igualdad supuesta se mantienen los prefijos hasta $R$ y se cambian las puntas finales, optimizando los sufijos. El óptimo de $g,b$ pasaría por $p(R)$ pero el intercambio en $u$ lo obliga a pasar por $w(R)$. Queda demostrado (2).

### 3. Una celda espacial y un máximo

Con fallo $O(q^{10})$ se cumplen simultáneamente las cotas siguientes con $K$ polinómicos, para todos los tiempos de la lista y las curvas consideradas.

1. Las posiciones están en $[-K,K]$ y a distancia temporal $\le 5d$ tienen desplazamiento $\le K q^2$.
2. Con $P(v;v')=\mathcal L(v,L;v',R)$ se tiene $P(v;v')\le Kq$ y $P(v;v)\ge-Kq$ en el radio de posiciones ampliado en tres.
3. En ese radio, $B_b$ tiene oscilación de módulo $\le Kq$ a distancias $\le K_1 q^2$ para cualquier $K_1$ polinómico prefijado.

En efecto exigimos que la variable en [183, (2)] sea $\le C A$, con $C$ suficientemente grande por su cola. En [183, (3)] con déficit cero, la izquierda domina $4|w-l|^2/t$ para una posición intermedia $w$ e interpolante $l$. La derecha es $\le K(1+\log(2+|w|))^{2/3}$, lo que da radio polinómico. El argumento de [183, (5)–(6)] tiene ahora pendiente inicial $\le K$, y las diferencias de punto medio a paso $h$ se acotan por $K h^{2/3}\log^{1/3}(K/h)$ ajustando $K\ge 2t$. La suma en las escalas hasta $5d$ y por encima da 1, absorbiendo $\log(1/q)$ en $A$. La misma cota parabólica para la duración $5d$ da 2.

Para 3 se puede trabajar en cada corte fijo con la cota espacial de [87, §6, párrafo anterior a (11)] para el residuo parabólico. En la malla diádica de paso $2^{-m}$, $m\ge0$, se acotan todos los incrementos adyacentes de ese residuo en el radio de trabajo ampliado en dos por $C 2^{-m/2}(A+m)$, salvo fallo $O(q^{10})$ tras unir las $K q^{-3}$ posibilidades de corte y $O(K2^m)$ pares a nivel $m$ y sumar en $m$. En efecto la cola de cada prueba es a lo sumo $C'\exp(-c'C^2(A+m)^2)$ por la cota espacial a tiempos iguales. Sumando desde el paso diádico comparable con $K_1 q^2$, usando continuidad y $K_1\ge1$ por ampliación, se obtiene 3 para el residuo. La parábola tiene derivada polinómicamente acotada en ese radio porque $t-R\ge\lambda/2$.

Por 1 las cuatro posiciones de (2) caben en un intervalo $I=[z,z+K_1q^2]$ de una lista determinista de $K q^{-2}$ posibilidades, eligiendo $K_1$ suficientemente grande y usando paso de media longitud. Sea $E(v)=\mathcal L(-A,0;v,L)$, con el extremo izquierdo ampliado si se ampliaron los soportes. Por (2), alguna de $F-E,G-E$ es no constante en $I$, y también $B_b-B_a$. Para **cada** $J=F,G$ se cumple además
$$
       \sup_I (J+B_b)\ge\sup_{[z-1,z+1]}(J+B_b)-K q .             \tag{3}
$$
En efecto la curva hacia $b$ para esa entrada pasa por puntos del intervalo tanto en $L$ como en $R$. Para $G$ esto se deduce del intercambio en $u$. Las cotas 2 y 3 dan como mayorante del máximo $M_{i,b}$ la izquierda de (3) más $Kq$. A su vez para cada $v\in[z-1,z+1]$ se puede cruzar diagonalmente el tramo central en $v$, logrando $J(v)+B_b(v)-Kq$ como mínimo.

### 4. Aplicación del contacto doble y revisión de dependencias

Usamos (ContactoDoble) del tomo VIII de la línea de densidad fija, `../avances/objetivo_2/manuscrito_saltos.md`, cap. 175 §§1–3, SHA-256 abreviado `9566b0e75bf78ac0`. Para cada $j,z$ determinista usamos las hojas de $[0,L]$ y $[R,t]$, independientes, la segunda traspuesta como en ese enunciado. La transposición sin signo usa [Dauvergne y Virág, prop. 14.1](https://arxiv.org/pdf/2104.08210#page=108). La primera entrada es $f$ o $g$ con referencia en el extremo izquierdo y la segunda es la puntual de $b$ con referencia en $a$. Las dos entradas de cada prueba se sitúan a la derecha, en sentido amplio, de sus respectivas referencias. Las duraciones, sus inversas, los soportes, las referencias, el centro y las constantes de (3) y de longitud son polinómicos en $A$. En (ContactoDoble) el parámetro pequeño es $q$. No se condiciona en un encuentro, en un corte elegido ni en los controles de §3. Para cada opción, la probabilidad de las dos no constancias y (3) es $\le K q^7$. La unión sobre $2K q^{-3} K q^{-2}$ opciones y el fallo previo prueban (1). Las únicas uniones de posibilidades no deterministas se hicieron cubriéndolas con las dos listas deterministas. La unicidad y los encuentros se pueden leer en las curvas en el evento de unicidad mediante proyecciones analíticas con probabilidades completadas y la caracterización por particiones. Para datos fijados, cada máximo es medible por continuidad uniforme del núcleo en el compacto. Se proyecta la existencia de dos curvas óptimas distintas para excluir la no unicidad, y por separado la existencia de las cuatro curvas con las demás propiedades. Se usan predicados borelianos en el espacio de curvas continuas, pues una familia numerable densa de particiones basta y la entrada es semicontinua superior.

El argumento tiene como antecedente el cap. 177 §§3–5 de esa fuente. La igualdad exacta de la suma en el paisaje permite hacer los dos intercambios enteramente allí. Para el insumo 175, los caps. 173–174 y la comparación en 177 constan dictámenes independientes favorables en `../avances/objetivo_2/saltos/revision.md`, `c6c8b8635ce08111`, §§4–5 y 14, consulta del 14 de diciembre. En la cadena de 175 se usan el cap. 137 de `../avances/objetivo_2/manuscrito_transiciones.md`, `a0da8684f2b35614`, y los caps. 147–149 de `../avances/objetivo_2/manuscrito_campo.md`, `ea8937ae2dd7e102`, con los controles de `transiciones/revision.md` (`db08b4504da6a6e4`, §§5 y 11) y `campo/revision.md` (`548dcfc40482d334`, §§1 y 13) bajo el mismo directorio. Se usan de allí resultados sobre hojas de Airy, horizontes y líneas brownianas ordenadas, sustituyendo la localización en el cap. 147 §3 como se detalla a continuación. El cap. 175 combina un costo de orden $K q^3$ visto hacia la izquierda con un costo condicional de orden $K q^4$ mediante dos tiempos de primer aumento. La estimación (1) depende del lema de paisaje 175 como resultado de ese manuscrito.

### 5. Sustitución de la localización en el cap. 147

En la revisión se señaló que (TechoRecta) y (CajaAiry) del cap. 118, usados en el cap. 147 §3, se obtienen allí pasando desde OSBD a densidad fija. Para cortar esa dependencia, volvamos a duración uno por escala del paisaje. Con los datos y los destinos en $[-K_0,K_0]$ en esas unidades, se requiere que los dos perfiles de horizonte de derivas $\pm D$ tengan orígenes exteriores a ese intervalo en las dos salidas extremas indicadas en 147. Por marginalidad del horizonte y [215, (2)] en duración uno, el origen de signo positivo en la salida izquierda $y$ tiene ley
$$
                         y+D/2+\mathcal Z
$$
y para el otro en la salida derecha se cambia el signo de $D$. Esa fórmula sólo usa las invariancias de la hoja y el perfil browniano independiente. La unicidad para la lista fija es [214, §4], cuya prueba en el límite usa estacionariedad del horizonte y el incremento gaussiano en un hueco.

En la definición de $\mathcal Z$ se maximiza un browniano bilateral de varianza dos más $\mathcal L(x,0;0,1)$. Para $u\ge1$ exigimos que la variable en [183, (2)] sea $\le u$ y que el módulo del browniano sea $\le C u(1+|x|^{3/4})$ para todo $x$. La segunda excepción cuesta $C e^{-c_0 u^2}$ por reflexión en $[-1,1]$ y en los intervalos de radios $2^j$, sumando los costos $C\exp(-c_0 u^2 2^{j/2})$. Para $|x|\ge u$ con $u$ grande el valor es estrictamente menor que el de cero por el término $-x^2$. Así $\Pr(|\mathcal Z|\ge u)\le C e^{-c_0 u^{3/2}}$. Eligiendo $D=C_p(A+K_0)$ suficientemente grande obtenemos los dos orígenes exigidos salvo costo $O(q^p)$, sin independencia entre ellos. La desigualdad cuadrangular se obtiene cruzando geodésicas continuas e intercambiando sus sufijos en el contacto por [183] y [188]. Con esos orígenes y esa desigualdad se sigue la comparación de incrementos del cap. 147 §3. En §2 de ese capítulo la referencia a [30, §2] concierne a reversibilidad browniana, independiente del contacto de esta nota.

Con esta sustitución no se invoca (CU), la aproximación del reloj a densidad fija ni un resultado de coalescencia del eje. No se requiere pasar un límite en $c$.

---

<a id="capitulo-222"></a>

## [222] Tasa de potencia para el átomo de coincidencia de dos equilibrios

Se cuantifica [215], usando la cota de contacto breve de [221] en el límite y la exclusión de caminos sin cobros comunes de [213] en los relojes. No se supone una cota sobre la probabilidad de discrepancias pequeñas.

### 1. Resultado

Sean $\ell,n\to\infty$, $n$ entero, $n\le\ell^\nu$ con $\nu\ge1$ fijo. Usamos $F_\xi,G_\xi$ de [212] y $I_n,I$ de [215, §1]. Existe $\gamma>0$ según $\nu$ tal que para $B=n^\gamma$ y cualquier lista determinista de hasta $B$ perfiles y hasta $B$ indicadores, con parámetros en $[-B,B]$, hay un acoplamiento en que salvo probabilidad $\le C B^{-4}$,
$$
       \max_{\xi}\sup_{|x|\le B}|F_\xi(x)-G_\xi(x)|\le B^{-10},
           \qquad I_n(\xi,\eta;a,b)=I(\xi,\eta;a,b)               \tag{1}
$$
simultáneamente en la lista. Se incluyen también los perfiles de los índices de los indicadores. Se permite el orden débil $\xi\le\eta$, $a\le b$. La cota de error de (1) es absoluta. La construcción puede tomarse independiente de todos los relojes posteriores al corte de observación.

Como consecuencia para una pareja y un bloque deterministas en el rango,
$$
  \left|\Pr(I_n=1)-S_*((\eta-\xi)^2(b-a))\right|\le C n^{-4\gamma}
                                                                   \tag{2}
$$
con $S_*$ de [215, (5)]. Esto controla también el caso de que uno de los bloques contenga una sola columna. En ese caso la cota absoluta puede exceder la probabilidad estimada de no coincidencia.

### 2. Una misma salida para todas las consultas

Sean $\rho$ de [214] y $\delta_0$ el exponente $\delta$ de [213] para el grado $4\nu+10$. Tomamos
$$
   K=(n/2)^{3/2},\quad T=K\ell,\quad D=\sqrt{\ell n/2},\quad
   Q=n^\rho,\quad q=n^{-\kappa},\quad h=q^{-\alpha},\quad
   t=\lceil K h^{12}\rceil/K .                                    \tag{3}
$$
Usaremos $\kappa>0$ suficientemente pequeño según $\nu$ y $\alpha>0$ suficientemente pequeño, independiente de $n$. En particular
$$
   q^{-100}\le \min(Q,R,K^{\delta_0}),\qquad 0<\alpha<1/100,
$$
con $R$ de [209] para $K$. Las demás restricciones de pequeñez para $\alpha$ serán de la forma $\alpha C<1$ para un número finito de constantes fijas. Tomamos $B=h^{1/32}$ o sea $\gamma=\kappa\alpha/32$.

Observamos las dos familias de [214] en tiempo $t$, con la notación $U_\xi$ y $Y_\xi$ de esa nota. Al reanclar en la columna $Kt$ a tiempo físico $Tt$ se recobra exactamente la ley de $F_\xi$ e $I_n$ por estacionariedad de los gradientes y porque $Kt$ es entero. La ley de las salidas continuas reancladas es la de $G_\xi$ por [BSS, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7). Con fallo $O(Q^{-2})$ el error de los valores sin reanclar es $\le Q^{-50}$, por [214, (1)], simultáneamente en las consultas de la lista más las ampliaciones de §5, que serán $O(B)$ con parámetros de módulo $\le 2h$. Al interpolar linealmente los valores discretos reanclados basta la misma comparación en los nodos y el módulo browniano de la salida a distancia $1/n$ para obtener la cota de perfiles de (1). En efecto por reflexión y unión sobre las celdas ese módulo es $\le n^{-1/3}+4h/n$ salvo fallo de cualquier potencia de $n^{-1}$, para la lista.

Si $I_n=1$ pero $I=0$, el incremento en $[a,b]$ de $Y_\eta(t,\cdot)-Y_\xi(t,\cdot)$ es positivo y a lo sumo $4Q^{-50}$ en el acierto. Por [215, (4)] tiene ley $2(M-X)^+$, con $M$ el máximo de un browniano estándar con deriva $\eta-\xi$ en $[0,b-a]$ y $X$ exponencial independiente de tasa $2(\eta-\xi)$ si $\eta>\xi$. Condicionando en $M$, la probabilidad del intervalo positivo indicado es $O(h Q^{-50})$. Para parámetros coincidentes no hay error en los indicadores.

### 3. De la igualdad en el paisaje a un intervalo común

Consideremos una consulta con $\eta-\xi\ge h^{-1}$ y $b-a\ge h^{-1}$ y parámetros de módulo $\le2h$. Sean $p_{\zeta,y}$ las geodésicas del paisaje desde el horizonte inicial hasta $(y,t)$, para $\zeta=\xi,\eta$ e $y=a,b$. Son únicas en la lista por [214, §4]. En un corte determinista a distancia $v$ hacia atrás, $0<v\le t$, la posición tiene ley
$$
                 y+\zeta v+v^{2/3}\mathcal Z                      \tag{4}
$$
con $\mathcal Z$ de [215, (2)]. En efecto en ese corte el perfil reanclado es un browniano bilateral de deriva $2\zeta$ y varianza dos independiente del incremento posterior del paisaje, como en [214, (4)]. Se aplica [215, §2] en la duración restante. La variable $\mathcal Z$ tiene momentos de todo orden. Para verlo se compara en el máximo a duración uno la posición cero con $|x|\ge u$ usando [183, (2)] con constante $\le u$ y la cota $|B_2(x)|\le C u(1+|x|^{3/4})$ para el browniano de varianza dos. Esta última falla con costo $\le C e^{-c_0 u^2}$ por reflexión en intervalos diádicos. Para $u$ grande domina $x^2$ y la otra excepción también tiene cola de potencia arbitraria.

Por (4), con fallo $O_m(h^{-m})$ para cada $m$ fijo, se cumplen los tres controles siguientes.

* Los cuatro orígenes tienen módulo $\le h^{16}$.
* En el corte $t/2$ se tiene $p_{\xi,b}(t/2)<p_{\eta,a}(t/2)$. La diferencia entre centros en ese orden es al menos $t/(2h)-4h$, que es al menos $c_0h^{11}$ para $n$ grande, frente a la fluctuación de orden $h^8$.
* A distancia $v=h^{-12}$ hacia atrás se tiene $p_{\xi,b}(t-v)>p_{\eta,a}(t-v)$. La separación de destinos es $\ge h^{-1}$ mientras que la corrección determinista es $\le4h^{-11}$ y la escala de fluctuaciones es $h^{-8}$.

Si $I=1$ hay empate de las sumas de las cuatro consultas. Los dos caminos de las últimas dos condiciones se encuentran entre esos cortes. Intercambiando sus sufijos por el empate y la unicidad, también los exteriores $p=p_{\xi,a}$ y $w=p_{\eta,b}$ se encuentran allí. Recortamos las dos entradas a $[-h^{16},h^{16}]$. En el acierto esto preserva las cuatro consultas y la unicidad. Para aplicar [221, (1)] condicionamos sólo en los datos iniciales, independientes del paisaje, y usamos $\lambda=h^{-12}$, $A=h^{17}$ y los datos recortados. La restricción de los orígenes se ha usado para una inclusión y no para condicionar. El costo es a lo sumo $C h^{C}q^2\le C q$ al disminuir $\alpha$. Por tanto en $I=1$, salvo los fallos mencionados, $p,w$ coinciden en algún intervalo de longitud $d=q^3$.

### 4. El tramo común prohíbe masa discreta

Requerimos [214, (2)] para las cuatro consultas de cada prueba. El costo puede incluirse en $O(Q^{-2})$. Si $I_n=0$, dos óptimos exteriores en el modelo discreto no pueden tener ningún cobro en común por [215, §3]. Entre los orígenes ganadores tomamos uno cualquiera y para cada pareja de columnas usamos el óptimo de semilla elegido como en [213]. Estas elecciones son óptimas para el dato de entrada respectivo por aditividad. La aproximación de [214] vale para todas ellas. Las columnas de ambas puntas están en $[-(Kt)^2,(Kt)^2]$ por el recorte del §3 y dicha aproximación.

Partimos el tiempo normalizado en una malla de paso $d/4$ desde cero. Cada intervalo común del §3 contiene uno de longitud $d/2$ con puntas en esa malla. Para cada uno de esos tramos prefijados aplicamos [213, (1)] con
$$
        K'=Kt,\qquad W'=nt^{2/3},\qquad S'=Dt^{1/3},\qquad
        l=d/(2t),\qquad J=\lceil q^{-4}\rceil .
$$
Aquí $K'\le\ell^{4\nu+10}$ y $\log^2 K'\le J\le(K')^{\delta_0}$, $l\ge(K')^{-\delta_0}$. La unión cuesta $O(t q^{-3}(K')^{-20\delta_0})=O(q^2)$. Las mallas y sus subdivisiones de cada ensayo son deterministas.

Con fallo de potencia arbitraria en $h^{-1}$ se tienen para todas las curvas límite consideradas las cotas
$$
      \sup |p|+\sup |w|\le C h^C,\qquad
      |p(u)-p(u')|+|w(u)-w(u')|\le C h^C q^2
                                      \quad (|u-u'|\le d).
$$
En efecto se imponen la cota de orígenes del §3 y la de [183, (2)] con constante $\le h$, y se usa la prueba del primer control en [221, §3]. El logaritmo $\log(1/q)$ se absorbe en $h$ para $n$ grande.

En el tramo elegido de longitud $d/2$, al normalizar los dos caminos discretos por $n$ y restar el avance nominal, los dos están a distancia mutua $\le C Q^{-1}$ en todos los tiempos. Así se cumple la condición de banda de [213] por $n h^C=o(W'(K')^{\delta_0})$ y se cumple la de separación porque
$$
             W'(l/J)^{2/3}\asymp n q^{14/3}\gg n Q^{-1}.
$$
El premio centrado del rival (el segundo camino) en el tramo es por lo menos $-C D h^C q$. En efecto maximiza entre sus propias puntas. En las unidades de [209, (2)] la duración es $d/2$, el desplazamiento es $\le C h^C q^2+C Q^{-1}$, y el radio de posiciones es $\le C h^C$. Tomamos como coordenada exacta del sitio $i$ a tiempo normalizado $u$ el valor $(i-Ku)/n$. La malla de prueba no contiene marcas casi seguramente. El valor centrado se acota con [209] simultáneamente para todas esas posiciones, usando [183, (2)] y la parábola, pues las consultas caen en $\mathcal D_{R/2}$ y $R^{-4}\le q$. El fallo de comparación queda incluido en el de [214] o en $O(R^{-100})$.

Pero (1) de [213] obliga, por la disjunción de los cobros, a que dicho premio sea estrictamente menor que
$$
                -d_0 S' l^{1/3} J^{2/3}\le -c_0 D q^{-5/3}.
$$
Es incompatible con la cota inferior al tomar $\alpha$ suficientemente pequeño. Se ha usado un número fijo de restricciones $h^C q\to0$, con exponentes que se fijan en las cotas polinómicas antes de elegir $\alpha$. Las constantes en $O_m(h^{-m})$ se fijan después. Así queda excluido $I=1,I_n=0$ para las consultas separadas, con costo $O(h^{-10})$ por consulta además de los fallos conjuntos de §§2 y 4.

### 5. Intervalos arbitrariamente pequeños

Para cada consulta original, si alguna de las dos longitudes es menor que $h^{-1}$ se la aumenta hasta $h^{-1}$ dejando fijo el extremo izquierdo. Se incluye la consulta ampliada en las listas iniciales. Todos los índices y posiciones quedan en $[-2h,2h]$. En el modelo discreto y en el horizonte el indicador de igualdad sólo puede disminuir al ampliar los dos intervalos. Para el horizonte se usa el orden de incrementos simultáneo de la familia en la lista finita, que resulta también de [215, (4)]. Así, si para la consulta ampliada coinciden los indicadores y el continuo vale uno, coinciden en la original.

La probabilidad de valor cero en el continuo ampliado es $\le C h^{-3/8}$ para una consulta que necesitó ampliación. En efecto por [215, (5)]
$$
           1-S_*(z^2)\le C z\qquad (z\ge0),
$$
por reflexión y $1-e^{-u}\le u$ para $z\le1$, y por la cota trivial para $z>1$. Se aplica con $z$ igual a la separación ampliada de índices por la raíz de la longitud espacial ampliada. Como los parámetros originales eran de módulo $\le h^{1/32}$, ese producto es $\le C h^{-3/8}$ si una de las dos longitudes ampliadas es $h^{-1}$. Sumando los costos en $O(B)$ consultas se obtiene un error $O(B^{-4})$ en (1). La evolución usada aquí termina en el corte de observación y el acoplamiento de ese corte admite relojes nuevos independientes hacia adelante. La fórmula (2) se sigue por la ley del horizonte.

Esta prueba sustituye el agotamiento cualitativo de intervalos de contacto en [215, §3] por [221]. Su dependencia en el cap. 175 de la línea superior es la indicada en [221, §4]. Ninguna estimación de encuentros o saltos en los relojes de densidad fija se usa en el paso discreto. En particular el factor $q^{-5/3}$ compara dos premios de los relojes de este modelo, en la escala $D=\sqrt{\ell n/2}$.

---

<a id="capitulo-223"></a>

## [223] Desviaciones de tamaño lineal a distancias arbitrariamente grandes

Para separaciones de pendiente de orden al menos una potencia fija de $\ell^{-1}$, se elimina la limitación en el tamaño máximo de los bloques. La idea es hacer un número finito de comparaciones con bloques de longitud elevada a $3/2$. No se necesitan estimaciones de curvatura a separaciones menores que toda potencia.

### 1. Enunciados

Usamos $M=\sqrt\ell$, $c=1/\ell$, $r=r(c)$, $v=v(r)$ y $X_m=h_m(0)-h_0(0)+rm$ en el equilibrio ordinario de [211]. Para $A\ge1$ fijo definimos
$$
                   B_A=200(A+2).
$$
Para todo $p>0$ fijo, $\ell$ suficientemente grande y sin cota superior en $m$, se cumplen
$$
 \begin{aligned}
   \Pr\{|X_m|>u M m\}&\le C_{A,p}m^{-p}
   &&(m\in\mathbb N,\ m\ge\ell^{B_A}),\\
   \Pr\{|h_0(\ell m)-h_0(0)-v\ell m|>u M m\}
                       &\le C_{A,p}m^{-p}
   &&(m\in\mathbb R,\ m\ge\ell^{3B_{A+3}}),
 \end{aligned}                                                     \tag{1}
$$
para $u\ge\ell^{-A}$. La segunda cota usa [216, (2)] para el momento de un gradiente. En la primera basta la estacionariedad ordinaria de [211, (1)]. Las constantes y el inicio del rango de $\ell$ pueden depender de $p,A$. No se concluye una estimación en escala $\sqrt m$ para $m$ mayor que todas las potencias.

### 2. Insumos uniformes y conversión del error de semilla

Usamos dos estimaciones previas de la línea superior. Denotamos
$$
 \mathcal G(T,j)=\inf_s\{T v(s)-sj\},\qquad J(s)=v(s)-s/2 .
$$
La primera función coincide con $T G(j/T)$ para $0<j<T$ por [208, (3)]. La segunda es positiva y de orden $1+|s|$ por las cotas de $v$ de la fuente. Para pendiente arbitraria $s$, $T\ge1$ e $y\ge0$, el máximo afín de [208, (1)] satisface
$$
    \Pr\{|W_T(s)-T v(s)|>(1+|s|)y\}
                 \le C(1+T)\exp(-b\min(y^2/T,y)).                \tag{2}
$$
Además, sea $T$ grande, $0\le z\le b_0 T$ y $a=C_0\sqrt{T(\log(\mathrm e+T)+z)}$. Con fallo $\le C e^{-z}$, para todos los avances enteros $0\le j\le T$ desde cero se cumple
$$
                       H(T,j)\ge\mathcal G(T-a,j-a/2).             \tag{3}
$$
Las constantes de (2)–(3) son absolutas. En (3) un miembro derecho $-\infty$ da la cota vacía.

La fuente de (2) es `../notas/C/OSBD_covarianzas_KPZ.md`, §2 (Gauss), SHA-256 abreviado `980be04acc11db79`. Para (3) usamos la etapa (Erosion) del cap. 61 §2 del tomo III, `../avances/objetivo_2/manuscrito_forma.md`, `1c082de9ff1a19bb`, anterior al uso de una constante Lipschitz en un compacto. En este archivo se verifica también (2) en el §1 del mismo capítulo. Las versiones consultadas el 14 de diciembre cuentan con dictámenes independientes favorables en `../avances/objetivo_2/forma/revision.md`, `02cb90f8783215c3`, §§9 y 37. El paso uniforme en (2) es la concentración del máximo dividido por $1+|s|$ en ambos signos. La recursión para (3) compara máximos afines a todas las pendientes mediante esa escala. El compacto en la base de la inducción es siempre $[1/20,19/20]$ con tolerancia fija por el desplazamiento de $a/2$, usando (PuenteForma) del cap. 53, independiente de equilibrios. Ninguna de esas estimaciones usa curvatura ni una cola de las sumas del equilibrio, y sus coordenadas concuerdan por [208, §1]. No usamos el paso final a (Pto) con constantes interiores.

Sean $m\ge\ell^{B_A}$ y $m\le T\le m^{8/5}$ con $c/2\le j/T\le 2c$. Para cada $p>0$ fijamos $z=(p+4)\log m$ en (3). Entonces $a/T=o(c)$ uniformemente, pues $\ell\le m^{1/B_A}$. La dirección $(j-a/2)/(T-a)$ queda en $[c/3,3c]$. Un minimizador $s'$ en ese punto tiene módulo $O(M)$ por [208, (3)–(4)], por lo que
$$
        \mathcal G(T,j)-\mathcal G(T-a,j-a/2)\le a J(s')
                                                   \le C M a .
$$
Por arriba usamos $H(T,j)\le W_T^{(j)}(s)-sj$ con el máximo afín hacia $j$, de la misma ley que $W_T(s)$, y un apoyo $s$ en $j/T$, también $O(M)$. De (2) y (3) resulta
$$
  \Pr\{|H(T,j)-T G(j/T)|>M m^{9/10}\}
                         \le C_{A,p}m^{-p}.                       \tag{4}
$$
Se usa $a\le C_p m^{4/5}\sqrt{\log m}$ y se incluye la falta de acceso como error. Vale por traslación para todo par de columnas deterministas con ese avance. No se han condicionado los relojes en los estados de la entrada.

### 3. Una cota terminal de primera media

Basta inicialmente $\ell^{-A}\le u\le1/8$. Dado $m$ entero del rango de (1), usemos $k=\lceil128m/u\rceil$ y $T=k\ell$. Se cumple $m\le T\le m^{8/5}$ para $\ell$ grande. Definamos
$$
       Y=h_k(T)-h_0(0)-vT+rk,\qquad
       C(a,k)=H_{0,T}(a,k)-vT+r(k-a).
$$
La media de $Y$ es cero por [211, (1)] y $Y\ge C(0,k)$. Por (4) salvo probabilidad de potencia arbitraria, $Y\ge -M m^{9/10}$. Aun en el fallo, $Y\ge X_k-vT$ por monotonía temporal. Se usa el fallo de (4) para el par de semilla, independiente de la entrada estacionaria, y $\mathbb E|X_k|\le C M k$ por [211, (1)], pues $\mathbb E\eta_0^+=v-1$ y $\mathbb E\eta_0=r$. Por tanto
$$
              \mathbb E|Y|=2\mathbb E Y^-\le C M m^{9/10}.
$$

Se tienen también $Y\ge X_a+C(a,k)$ para $a=\pm m$. El centro determinista de $C(a,k)$ es $-T D(c,c(1-a/k))$ en la notación de [208, (6)]. Por esa estimación con $P>A+2$,
$$
             T D(c,c(1-a/k))\le 2 M m^2/k\le u M m/64 .
$$
En efecto $m/k\ge u/129$ y el término principal es $M k(1-\sqrt{1-a/k})^2$. El parámetro pequeño en [208] es el máximo de las dos direcciones. Por (4) y $m^{9/10}=o(um)$, los dos $C(a,k)$ son $\ge-uMm/4$ salvo probabilidad de potencia arbitraria. Como $X_{-m}$ tiene ley de $-X_m$ por estacionariedad, Markov da
$$
           \Pr\{|X_m|>u M m\}\le C_A m^{-1/12}.                  \tag{5}
$$
Aquí $u^{-1}\le m^{A/B_A}$ y $1/10-A/B_A>1/12$. Esta cota vale sin límite superior para $m$ y sin exigir una tasa previa de convergencia del promedio de gradientes.

### 4. Comparadores de longitud creciente

Para pasar de (5) a todo orden fijo ponemos
$$
                m'=\lceil m^{3/2}\rceil,\qquad
                k=\lceil128 m'/u\rceil,\qquad T=k\ell .
$$
Se mantiene $T\le m^{8/5}$ porque $(A+1)/B_A<1/100$. Usamos las dos listas
$$
 \begin{array}{c|c|c}
       &a&y\\ \hline
   +&m-k+\lfloor uk\rfloor &0,\ m,\ m+m'\\
   -&-k-\lfloor uk\rfloor &-m',\ 0,\ m .
 \end{array}
$$
En ambas se tiene $c/2\le(y-a)/T\le2c$. Como en [216, §2], todas las secantes en la variable $y$ del centro $T G((y-a)/T)-Tv+r(y-a)$ tienen pendientes en $[3uM/8,3uM/4]$ en la primera lista y $[-3uM/4,-3uM/8]$ en la segunda. En detalle $w=(y-a)/k-1$ está a distancia $\le u/32$ de $-u$ o $u$, respectivamente, y los apoyos del centro tienen valor
$$
             M((1+w)^{-1/2}-1)(1+O(c^{1/1000}))
$$
por [208, (7)] con $P>A+2$. Sólo se usan separaciones relativas de orden $u$, por muy grande que sea $m$. Los redondeos se absorben con $m'/k\le u/128$ y $1/k\le u/128$.

Con fallo $O_{p,A}(m^{-p})$ las seis semillas tienen acceso y errores $\le uMm/32$ por (4). En el acierto, $X_m(T)=h_m(T)-h_0(T)+rm>u M m$ obliga por el intercambio de [216, §3] a que todo origen ganador hacia $m$ caiga a la derecha del primer $a$. En caso contrario la diferencia quedaría acotada por $C(a,m)-C(a,0)$, estrictamente menor que el umbral. El origen a la derecha implica
$$
 h_{m+m'}(T)-h_m(T)+rm'\ge C(a,m+m')-C(a,m)>u M m'/4.
$$
Análogamente, $X_m(T)<-u M m$ obliga a que todo origen ganador hacia cero caiga a la izquierda del segundo $a$, y entonces
$$
 h_0(T)-h_{-m'}(T)+rm'\le C(a,0)-C(a,-m')<-u M m'/4.
$$
La primera prueba de cada signo se hace con error sobre la escala $u M m$, la segunda con la misma cota de error sobre una distancia mayor. Por estacionariedad las dos probabilidades $p_\pm(m,u)=\Pr\{\pm X_m>u M m\}$ satisfacen por separado
$$
         p_\pm(m,u)\le C_{A,p}m^{-p}+p_\pm(m',u/4).               \tag{6}
$$
Para $u\ge\ell^{-A}$ basta usar $\min(u,1/8)$ en la primera aplicación. Iteramos un número **fijo** $s$ de veces hasta que $(3/2)^s/12\ge p$. Cada umbral intermedio es al menos $\ell^{-(A+1)}$ para $\ell$ suficientemente grande según $p$. Para justificar el uso de (6) con el parámetro $A+1$ desde el segundo tamaño observamos que $(3/2) B_A\ge B_{A+1}$. Lo mismo vale para (5) en el último tamaño, tomando $s\ge1$. El error terminal es $\le C_{A}m^{-(3/2)^s/12}$ y la suma de los $s$ fallos es $\le C_{A,p}m^{-p}$. Se obtiene la primera cota de (1).

### 5. Duraciones reales

Para la segunda cota de (1) sea $T=\ell m$. El cono de influencia de la columna cero desde el tiempo inicial tiene alcance a lo sumo $2T$ salvo fallo exponencial por [208, §1]. En el acierto
$$
       |h_0(T)-h_0(0)-W_T(r)|
                 \le \max_{0\le j\le2T}|X_{-j}|.
$$
Por (2) se tiene $|W_T(r)-vT|\le u M m/2$ salvo fallo de potencia arbitraria en $m$, puesto que $1+|r|\le C M$ y $u^2 m/\ell\ge m^{1-(2A+1)/(3B_{A+3})}$ si $u\ge\ell^{-A}$. En la aplicación de (2) se puede reducir $u$ a $\min(u,1/8)$.

Para $j\ge m^{1/2}$ en el máximo, $j\ge\ell^{B_{A+3}}$ y $um/(2j)\ge u/(4\ell)\ge\ell^{-A-3}$. Usamos la primera cota ya probada con orden mayor que $2p+6$ y estacionariedad espacial. Para $1\le j<m^{1/2}$ usamos $\|X_{-j}\|_q\le C_q M j$ por [216, (2)] y la desigualdad triangular, de modo que el cociente de esa norma sobre el umbral cuesta a lo sumo $C_q \ell^A m^{-1/2}$. Tomando $q$ grande y sumando se obtiene la segunda línea de (1).

La comparación con un horizonte de longitud $m^{3/2}$ es el cambio respecto de la iteración de [216]. Una iteración a razón fija hasta convertir (5) en una potencia arbitraria pediría un número creciente de cambios de umbral y cruzaría el límite de resolución de [208, (7)] si $m$ creciera demasiado rápido. La cota de error del precio de semilla en (4) permite los aumentos de longitud usados aquí y mantiene el control necesario incluso en la comparación más corta.

---

<a id="capitulo-224"></a>

## [224] Transporte de soportes y momentos de las esperas sin recorte

Se retira el recorte de [219, §4]. Además del acoplamiento de las distancias a la primera discrepancia, se transportan los soportes de todos los cortes en una ventana creciente de la escala de Euler.

### 1. Notación y resultados

Usamos las dos pendientes $r,r+\delta$, las variables $Z,\omega,J^L,J^R,\mathcal T^\pm$ y las escalas $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$, $H=\ell N$, $D=\sqrt{\ell N/2}$ de [219]. Sean
$$
   A_N=(J^L/N,J^R/N,\mathcal T^+/H,\mathcal T^-/H),\qquad
   A_*=(UV^2,(1-U)V^2,UV^2,(1-U)V^2)
$$
con $U$ uniforme en $[0,1]$ y $V$ normal estándar independiente. La ley es la ordinaria en el equilibrio bilateral. Para $p\ge1$, $0<\epsilon<1/6$,
$$
 \begin{split}
     \Pr\{\|A_N\|_\infty>x\}&\le C_{p,\nu} x^{-p}\quad(x\ge1),\\
     \left\|\left|\frac{J^L}N-\frac{\mathcal T^+}H\right|
          +\left|\frac{J^R}N-\frac{\mathcal T^-}H\right|\right\|_p
                             &\le C_{p,\nu,\epsilon}N^{-1/3+\epsilon}.
 \end{split}                                                       \tag{1}
$$
En particular para $\ell,N$ suficientemente grandes las cuatro esperas son finitas casi seguramente. Existe un acoplamiento con $A_*$ en que, para algún $e_p>0$,
$$
    \left\|\|A_N-A_*\|_\infty\right\|_p
        +\sup_{z\in\mathbb R^4}
             |\Pr(A_N\le z)-\Pr(A_*\le z)|\le C_{p,\nu} N^{-e_p}.
                                                                    \tag{2}
$$
Se obtiene tasa de potencia para todo momento conjunto de potencias reales no negativas fijas.

Para cerrados de la recta escribimos $E\sim_{L,h}F$ cuando cada punto de cualquiera de ellos en $[-L,L]$ tiene distancia $\le h$ al otro cerrado completo. En el mismo acoplamiento tomamos
$$
   F=\operatorname{supp}(dM),\qquad
   M(x)=\sup_{z\le x}(B(z)+z)
$$
con $B$ browniano bilateral estándar y con $A_*$ dado por las distancias desde cero a ese cerrado como en [219, §3]. Sea
$$
 \begin{split}
     F_s^N&=\{i/N:\omega_i(Hs)>0\},\\
     E_j^N&=\{u/H:Z_j(u-) > Z_j(u)\}.
 \end{split}
$$
Hay $e>0$ que depende sólo de $\nu$ tal que para $L=N^e$, con fallo $\le C N^{-e}$, simultáneamente
$$
 \begin{split}
       F_s^N&\sim_{L,N^{-e}}s+F\qquad (|s|\le L),\\
       E_j^N&\sim_{L,N^{-e}}j/N-F\qquad (|j|\le LN),\\
       \left|D^{-1}Z_j(Hs)-2(M(j/N-s)-M(0))\right|
           &\le N^{-e}\qquad (|s|\le L,\ |j|\le LN).
 \end{split}                                                       \tag{3}
$$
Las medidas discretas se obtienen de la tercera línea por diferencias, con disminuciones en tiempo. En las dos primeras se incluyen masas de una sola unidad.

### 2. Todas las distancias

Para $1\le x\le\ell^P$ y cualquier $P$ fijo vale la primera línea de (1) por [219, (5)]. Elijamos $A=\nu+3$ y luego $P>4B_{A+3}+10$ en la notación de [223]. Para $x>\ell^P$ se usa la misma implicación de desacuerdo de las medias que en [219]. Para las dos direcciones espaciales, la falta de masa en un bloque de $m=\lfloor Nx\rfloor$ implica que una de las sumas de gradientes se aparta de su media en $\ge m\delta/2$. Sea $c'$ una dirección para $r+\delta$ y $c''$ cualquiera de $c,c'$. Entonces $\ell''=1/c''\sim\ell$ por [218, (3)] con $\xi=-\sqrt{\lfloor N\rfloor/N}$, y
$$
          \delta/\sqrt{\ell''}\asymp N^{-1/2}
                                      \ge\ell^{-\nu/2}.
$$
La primera cota de [223, (1)] se aplica con umbral $\delta/(3\sqrt{\ell''})\ge(\ell'')^{-A}$ y $m\ge(\ell'')^{B_A}$, dando el costo $\le C_p(Nx)^{-p}$. Para los dos tiempos, si no hay evento en duración $Hx$, una corriente se aparta de su media en al menos $Hx c\delta/2=Nx\delta/2$. En la segunda cota de [223] usamos $m''=Hx/\ell''\sim Nx$ y umbral $\delta/(4\sqrt{\ell''})$. Es admisible por la elección de $P$. Así se cubre el resto de las distancias en (1).

Para la segunda línea seguimos [219, §4]. Si los dos $J$ no superan $N^{1+\epsilon}$ y se cumple el encierro de esa sección, el error dentro de la norma es $\le 2(\lceil N^{2/3+\epsilon}\rceil+2)/N$. El fallo es de probabilidad menor que cualquier potencia de $N^{-1}$. Ahora la primera línea ya probada da las normas de orden $2p$ de todas las variables sin recorte para usar Hölder en el fallo. Se sigue (1).

### 3. Comparaciones deterministas de soportes en una realización

Fijamos $0<\epsilon_0<1/6$, $b_N=\lceil N^{2/3+\epsilon_0}\rceil$. Con fallo $O_m(N^{-m})$ para cualquier $m$ fijo se tiene la banda
$$
      Z_{\lfloor j-Ns\rfloor-b_N}(0)\le Z_j(Hs)
                              \le Z_{\lfloor j-Ns\rfloor+b_N}(0)
               \quad (|j|\le 4N^{1+\epsilon_0},\
                            |s|\le4N^{\epsilon_0}).                \tag{4}
$$
En efecto la extensión en [219, §4] usa la columna cero, pero la prueba por [218, (6)] sirve para cualquier índice $j$, con centro $j-Ns$ en vez de $-Ns$. Los controles de los orígenes se trasladan por estacionariedad. Hay $O(N^{1+\epsilon_0})$ columnas y $O(N^{1+\epsilon_0})$ tiempos de malla, lo que se absorbe en el orden de los momentos de [217]. El factor fijo cuatro no altera las desigualdades estrictas de exponentes de [219]. Entre mallas se usa monotonía temporal.

La banda (4) vale incluso para todos los pares de pendientes en $[r-C\delta,r+C\delta]$ a la vez, a $C$ fijo. Para ello se acoplan también esas dos extremas y se aplican sólo a ellas las cotas de orígenes, con los índices acotados correspondientes de [218]. En cada destino y corte, los menores y los mayores orígenes ganadores son no crecientes al aumentar la pendiente, ya que la diferencia de las entradas en el sentido pendiente menor menos pendiente mayor es no decreciente con el sitio y los precios de tránsito son comunes. Así los orígenes se encierran por los extremos. El argumento vale para las lecturas laterales de la familia de [212]. Sólo el par original se usa para (1)–(3).

Dentro de la mitad de la ventana de (4), todo punto de $F_s^N$ está a distancia $\le (2b_N+4)/N$ de $s+F_0^N$ y recíprocamente. Para verlo, un aumento de $Z$ entre $j-1,j$ a tiempo $Hs$ obliga a un aumento entre las posiciones extremas de sus dos bandas. Inversamente, si $Z_k(0)>Z_{k-1}(0)$, se eligen los dos sitios $\lfloor k+Ns\rfloor\pm(b_N+2)$, cuyas bandas dan valores ordenados estrictamente a tiempo $Hs$. Hay un aumento entre esos dos sitios.

También $E_j^N$ y $j/N-F_0^N$ cumplen esa comparación. En una disminución estricta en tiempo se leen (4) en ese tiempo y en un tiempo anterior a distancia menor que $1/N$ en las coordenadas normalizadas, para deducir un aumento a tiempo cero. Para el recíproco, un aumento en $k$ obliga a una disminución en la columna $j$ entre los dos tiempos normalizados $(j-k\pm(b_N+2))/N$. En estas pruebas sólo el punto de partida de cada comparación debe estar en la mitad de la ventana, para admitir los desplazamientos auxiliares. No se usa independencia entre la posición consultada y las marcas.

### 4. Aproximación en el corte cero

Sea $\gamma$ de [222] y $0<a<\min(\gamma/4,\epsilon_0/4,1/100)$. Usamos $n=\lfloor N\rfloor$ e índices $-\sqrt{n/N},0$. En el acoplamiento de [222] usamos para el horizonte la nueva variable horizontal $x$ evaluando en $Nx/n$ y multiplicando por $\sqrt{n/N}$. El par así obtenido tiene ley del horizonte de índices $-1,0$ por escala browniana en [220, §2], quitando el centrado en el punto medio. Su diferencia tiene así representación $2(M(x)-M(0))$ que puede completarse con el browniano por desintegración.

Tomamos los intervalos de la malla de paso $N^{-a}$ que cubren $[-8N^a,8N^a]$, con cero nodo. Para [222] se multiplican sus extremos por $N/n$. La lista tiene tamaño $O(N^{2a})$ y parámetros de módulo $O(N^a)$, en el rango permitido. Con fallo $O(n^{-4\gamma})$ hay coincidencia exacta de visibilidad en cada uno de esos intervalos, abiertos a izquierda y cerrados a derecha. Casi seguramente ningún nodo determinista pertenece a $F$, por [219, §3], así la positividad de la masa límite es equivalente a que el soporte corte la celda. La presencia de un sitio discreto se lee exactamente con los pisos. Se sigue
$$
       F_0^N\sim_{7N^a,N^{-a}}F .
$$
El control de perfiles de [222] da además, en cada nodo espacial $j/N$ de la red discreta dentro de ese radio, error $\le C n^{-10\gamma}$ entre $D^{-1} Z_j(0)$ y $2(M(j/N)-M(0))$.

Se completa el acoplamiento con los relojes y la evolución bilateral mediante sus leyes condicionales dada la pareja a tiempo cero, como en [219]. Se imponen (4) y las comparaciones de §3. Para la masa en (4) basta además un módulo $\le N^{-1/10}$ del máximo $M$ a distancias $\le (b_N+2)/N$ en $[-7N^a,7N^a]$. Para fijar los exponentes tomamos aquí $\epsilon_0=1/12$, de modo que la distancia es $O(N^{-1/4})$. El costo de fallo es de potencia arbitraria por reflexión browniana en los intervalos superpuestos de esa escala y unión, pues todo aumento del máximo se acota por la oscilación local del browniano con su deriva. Se obtiene (3) con $e=a/2$ disminuyendo $a$ si hace falta.

### 5. Cuatro observaciones a la vez

La malla de §4 incluye cero. Si las distancias a ambos lados en $F$ son $\le N^a$, la primera celda ocupada de cada lado coincide con la primera del campo discreto en el acierto. La convención sobre el extremo derecho de cada celda incluye cero en la última celda izquierda, como exige $J^L$. Luego los dos errores espaciales son $\le N^{-a}+1/N$. Las distancias límite superan $N^a$ con costo de potencia arbitraria por [219, (3)]. Su ley conjunta permite usar esas dos distancias como las dos primeras coordenadas de $A_*$. Para las dos temporales se usa (1) o el encierro del §2 en el mismo acoplamiento. Así
$$
          \Pr\{\|A_N-A_*\|_\infty>3N^{-a}\}\le C N^{-a}.
$$
La primera línea de (1) y Hölder dan error $\le C_p N^{-a/(2p)}$ en norma de orden $p$, donde la constante depende de $p,\nu$. Para los rectángulos se usa que $UV^2$ asigna a cualquier intervalo de longitud $s\in(0,1)$ masa $\le C\sqrt s$, pues $\mathbb E\min(1,s/V^2)\le C\sqrt s$ separando $|V|$ en $\sqrt s$. Se aplica a las cuatro coordenadas, sin exigir densidad conjunta. Esto da (2). Para momentos conjuntos se escriben diferencias telescópicas de productos y se aplica Hölder. Para exponentes menores que uno se usa la continuidad Hölder de la potencia y para mayores la cota por su derivada entre los dos valores.

El marco de comparación de cerrados y el paso a los rectángulos se retomaron de los caps. 185 §1, 186 §§1–2 y 187 §1 del tomo VIII de la carpeta superior en la versión y con los dictámenes de [219, §5], incluidos los controles de los §§12–14 de su revisión. Las pruebas aquí usan [218], [222] y [223]. No se presupone un acoplamiento a la vez en todos los tamaños ni la convergencia bajo un cambio aleatorio del parámetro de pendiente. La simultaneidad en (3) es sobre posiciones y tiempos para el par prefijado. La banda (4) entre discrepancias del propio modelo tiene el alcance más amplio de §3.

---

<a id="capitulo-225"></a>

## [225] Intensidades y brechas cuando cada sitio o evento cuenta una vez

Se comparan tres observaciones. Elegir un origen ordinario y retroceder hasta el punto anterior pondera la brecha por longitud. La ley de Palm por punto cuenta una vez cada sitio ocupado o cada marca de transferencia positiva. La ley por unidad pondera cada uno de ellos por su masa.

### 1. Dos escalas de intensidad

En las condiciones de [224], sea $p_s=\Pr\{\omega_0(0)>0\}$ y sea $p_t$ el número medio de eventos con $d(u)>0$ por unidad de tiempo en la columna cero. Las leyes $P_s^\circ,P_t^\circ$ son las de Palm **por punto**. En espacio se condiciona en $\omega_0(0)>0$, en tiempo se usa (2) de [220] con cada $d(u)$ reemplazado por uno en la suma sobre las marcas de discrepancia positiva y con $p_t$ en vez de $\Delta v$. Se traslada el evento observado al origen. Son diferentes operaciones de las del §1 de [220], donde se pondera por masa. En particular los cambios desde estas leyes por punto a las de [220] tienen densidades
$$
              \frac{p_s \omega_0}{\delta},\qquad
              \frac{p_t d(0)}{\Delta v},                         \tag{1}
$$
respectivamente, al tomar también las marcas y los estados previos a la actualización en la observación temporal.

Para cada $\epsilon>0$ y algún $b>0$ según $\nu$,
$$
 \begin{split}
     c_\epsilon N^{-1/2-\epsilon}&\le p_s\le C N^{-b},\\
     c_\epsilon H^{-1/2-\epsilon}&\le p_t
       \le \sqrt{2/H}\,(1+C N^{-1/2}),\qquad H=\ell N .
 \end{split}                                                      \tag{2}
$$
En particular $p_t=H^{-1/2+o(1)}$. La cota superior espacial se precisará por separado. Las constantes pueden depender de $\nu$.

En efecto en una marca del reloj cero la masa transferida es
$$
         D_0=(\eta_0^{r+\delta})^+-(\eta_0^r)^+
$$
evaluada justo antes de la marca. Por compensación del reloj unitario con integrando predecible y estacionariedad,
$$
    p_t=\Pr(D_0>0),\qquad
    \mathbb E D_0=\Delta v=\sqrt{2/H}\,(1+O(N^{-1/2})),
$$
con el par del lado derecho en ley ordinaria a tiempo determinista. La última igualdad se sigue de [218, (3)] como en [220, (3)]. La primera identidad vale asimismo con un test del estado previo en ambos lados, ponderando por $\mathbf1_{\{D_0>0\}}$ bajo la ley ordinaria. Las fórmulas (1) se siguen de las definiciones. Por integralidad $p_t\le\mathbb E D_0$ y por [216, (2)] todos los momentos de $D_0$ son acotados. En espacio $\mathbb E(\omega_0/\sqrt\ell)=\sqrt{2/N}$ y sus momentos son acotados por la misma nota. Por Hölder, para una variable $X$ de cualquiera de esos dos tipos,
$$
      \Pr(X>0)\ge\left(\mathbb E X/\|X\|_q\right)^{q/(q-1)}\quad (q>1).
$$
Se obtienen los minorantes tomando $q$ grande. La cota superior espacial inicial se deduce de [222, (2)] a $n=\lfloor N\rfloor$ con índices $-\sqrt{n/N},0$ y longitud $1/n$, usando $1-S_*(z)\le C\sqrt z$. En tiempo (2) implica por ejemplo que la multiplicidad media por evento es $\le C_\epsilon H^\epsilon$ para todo $\epsilon>0$.

### 2. Inversión de la ley de Palm

Escribimos $(p,R,P^\circ)=(p_s,N,P_s^\circ)$ o $(p_t,H,P_t^\circ)$. Sea $G$ la distancia hasta el siguiente punto bajo $P^\circ$ en unidades físicas, y sea $Q$ la ley de esa brecha ponderada por longitud. Se tiene
$$
      p\mathbb E^\circ G=1,\qquad dQ=pG\,dP^\circ .
                                                                    \tag{3}
$$
En la ley ordinaria la longitud de la brecha que contiene al origen tiene esa distribución $Q$ y se escribe, en espacio y tiempo respectivamente,
$$
               J^L+J^R-1,\qquad \mathcal T^++\mathcal T^-.
$$

Para justificar (3), con probabilidad uno los conjuntos tienen puntos arbitrariamente lejanos a ambos lados por (1) de [224], estacionariedad y una lista numerable de traslaciones enteras. Son localmente finitos. En espacio asignamos cada entero al anterior punto incluyendo el propio. Para una función $f\ge0$ de la longitud de la brecha que contiene al origen, su media ordinaria es
$$
    \sum_{j\ge0} p\,\mathbb E^\circ
                     \big[\mathbf1_{\{G>j\}} f(G)\big]
                         =p\,\mathbb E^\circ[G f(G)] .
$$
En tiempo se asigna cada intervalo semiabierto desde un evento hasta el siguiente al extremo inicial. Por estacionariedad la medida media de los pares formados por un punto y la longitud de su brecha siguiente es $p\,dt\,P^\circ(G\in dg)$. Se verifica en rectángulos usando la definición por suma de puntos y la invariancia por traslación de la primera coordenada. Integrando allí $\mathbf1_{\{-g<t\le0\}}f(g)$ se obtiene la misma identidad. Se ha usado que la propiedad de tener brechas finitas en todos los puntos se conserva al promediar sobre los puntos de una ventana. Ahora basta tomar $f=1$ y luego cualquier $f$.

### 3. El extremo macroscópico de las dos leyes

Sea $V$ normal estándar y
$$
      \Pi(x)=\int_x^\infty\frac{e^{-v/2}}{\sqrt{2\pi}\,v^{3/2}}\,dv
                     \qquad (x>0).
$$
Hay $\alpha>0$ según $\nu$ tal que simultáneamente para todo $x>0$ y en ambos casos
$$
 \begin{split}
   |Q(G/R>x)-\Pr(V^2>x)|&\le C N^{-\alpha},\\
   |p R\,P^\circ(G/R>x)-\Pi(x)|&\le C N^{-\alpha}/x .
 \end{split}                                                       \tag{4}
$$
Para $a\ge1$ fijo y para $a$ en cierto intervalo abierto a la izquierda de uno en el caso espacial, existe $\alpha_a>0$ con
$$
        p R^{1-a}\mathbb E^\circ G^a
           =\mathbb E |V|^{2a-2}+O_{a,\nu}(N^{-\alpha_a}).         \tag{5}
$$
Se tiene también, para $0<x\le1$,
$$
       \sqrt x\,p R\,P^\circ(G>Rx)
              =\sqrt{2/\pi}+O\!\left(\sqrt x+N^{-\alpha}/\sqrt x\right).
                                                                    \tag{6}
$$
En particular $G/R\to0$ en probabilidad bajo la ley por punto por (2) y (4). La ley no degenerada de $V^2$ corresponde al sesgo por longitud, que da más peso a las brechas largas.

Por [224, (2)] y (3) de esta nota se acopla $G/R$ bajo $Q$ con $V^2$ con error en norma de cualquier orden fijo acotado por una potencia negativa de $N$. El redondeo espacial contribuye $1/N$. El módulo $C\sqrt h$ para intervalos de longitud $h$ bajo la ley de $V^2$ da por Markov la primera línea de (4). Para la segunda se integra $y^{-1}\mathbf1_{\{y>x\}}$ bajo las dos leyes. La variación total de esa función es $2/x$, y la integral para $Q$ es $p R P^\circ(G>Rx)$. La densidad de $V^2$ produce $\Pi$. La diferencia entre $\Pi(x)$ y $\sqrt{2/\pi}\,x^{-1/2}$ es acotada, por integración de $|1-e^{-v/2}| v^{-3/2}$ entre cero e infinito, lo que da (6).

Por (3) el lado izquierdo de (5) es $\mathbb E_Q (G/R)^{a-1}$. Si $a\ge1$, se obtiene (5) por el acoplamiento y los momentos, con igualdad exacta para $a=1$. Supongamos $0<\alpha<1/2$ disminuyéndolo si hace falta. Para $1-\alpha<a<1$ en espacio, se cambia $y^{a-1}$ por $\max(y,1/N)^{a-1}$. No se cambia el valor en la red, la variación cuesta $N^{1-a}$ al aplicar (4) y al reponer la función original en $V^2$ el costo es $O_a(N^{1/2-a})$. Esto prueba el alcance afirmado.

En ambas observaciones se obtiene ya la parte del momento crítico que proviene de distancias macroscópicas e intermedias hasta cierta potencia. Para $N^{-\alpha}\le x\le1$,
$$
       p\sqrt R\,\mathbb E^\circ
          [\sqrt G\,\mathbf1_{\{Rx<G\le R\}}]
                   =\frac{\log(1/x)}{\sqrt{2\pi}}+O(1).           \tag{7}
$$
En efecto se integra $y^{-1/2}\mathbf1_{\{x<y\le1\}}$ bajo $Q$, con error frente a la normal al cuadrado $\le C N^{-\alpha}/\sqrt x$. En esta última ley se integra $e^{-y/2}/(\sqrt{2\pi} y)$. En particular (7) da un minorante de orden $\log N$ para el momento normalizado sin recorte.

Para $a<1$ el uso aislado de (4) resulta insuficiente si el extremo inferior de las brechas está demasiado cerca de cero. En tiempo sólo tenemos directamente $Q(G/H\le x)\le p_t H x\le C\sqrt H x$ por (2). El factor $\sqrt H$ no está acotado por una potencia fija de $N$ en todas las sucesiones admisibles. Por eso no usamos ese argumento para extender (5) en tiempo.

### 4. Dependencias

Se comparó con el cap. 216 §1 del tomo X, archivo `../avances/objetivo_2/manuscrito_microscopico.md`, `c5bb61e3e006d257`, controlado en `../avances/objetivo_2/microscopico/revision.md`, `b68d26607ab163f3`, §§9–10. Usamos allí la distinción de los dos sesgos y la compensación en la ley ordinaria. No se usó la construcción para pendiente única. Para (3)–(7) se siguieron las identidades del tomo II caps. 33 §5, 34 §4 y 36 y del tomo VIII cap. 187 §§2–3. Los archivos y versiones corresponden a [215, §5] y [219, §5], consulta del 14 de diciembre, con dictámenes favorables para esos pasos en §§5–6, 8 y 14 de la revisión del tomo II y §§13–14 de la del VIII. Las identidades de Palm se han demostrado aquí, incluida la inexistencia de una componente vacía. La tasa se basa en [224]. La cota de bloque corto interior, que en la demostración del cap. 187 permite cubrir todo $a>1/2$, no se trasladó como hipótesis uniforme.

---

<a id="capitulo-226"></a>

## [226] Puentes en una losa y localización cuando aparece una discrepancia

Usamos dos equilibrios auxiliares para acotar las posiciones de todos los puentes entre ventanas deterministas. Con ello se conserva el factor de rareza de una discrepancia al señalar excepciones de los relojes recientes. La construcción no usa las colas de orígenes a densidad fija.

### 1. Todas las semillas entre dos ventanas

Sean $K=j_0-i_0$ real, $8\le K\le\ell^{P}$ para $P\ge1$ fijo, $T=\ell K$, $W=2K^{2/3}$. En los relojes ordinarios de una losa de longitud $T$, tomemos ventanas de radio $b_0,b_1\ge0$ en las dos caras, centradas en $i_0,j_0$ respectivamente. Se supone $|b_0-b_1|\le K/2$. Sea $u\in[1/4,3/4]$ fijo, $D\ge1$. Salvo probabilidad $\le C_{p,P}D^{-p}$ para todo $p>0$ fijo, **todos** los óptimos de semilla con acceso entre esas ventanas tienen a tiempo $uT$ posiciones $i$ tales que
$$
      |i-i_0-uK|\le (1-u)b_0+u b_1+ C D W.                       \tag{1}
$$
El fallo se define sólo mediante los relojes de la losa y los parámetros deterministas.

En efecto para la barrera superior usemos $K'=K+b_1-b_0$, dirección $K'/T$ en $[1/(2\ell),3/(2\ell)]$ y destino $j'=\lceil j_0+b_1+10 D W\rceil$. Ponemos una entrada de equilibrio de esa dirección independiente de los relojes de la losa. Por [217, (1)] aplicado al horizonte entero y al último tramo, en el orden temporal, todos los óptimos de esta entrada a $j'$ tienen orígenes y posiciones a tiempo $uT$ a distancias respectivas $\le 2 D W$ de
$$
                       j'-K',\qquad j'-(1-u)K'
$$
salvo fallo $\le C_{p,P}D^{-p}$. Para el último tramo se usa la estacionariedad y el hecho de que cada sufijo de un óptimo es ganador desde la entrada evolucionada. El grado polinómico se amplía para la nueva dirección, y los avances efectivos $K'$ y $(1-u)K'$ son al menos uno.

En el acierto los dos extremos de cualquier óptimo de semilla considerado están a la izquierda de los de un óptimo auxiliar. Si en el corte aquel camino pasara por encima de la cota superior de (1) con $C=14$, tendría un contacto antes del corte y otro posterior con el camino auxiliar por el orden, los saltos de uno y la ausencia de marcas simultáneas. El intercambio de tramos entre esos contactos daría un óptimo auxiliar que viola la cota de $2 D W$ en el corte. Se intercambian tramos óptimos de igual premio, leyendo los cobros a un solo lado del corte en caso de marca. Para la barrera inferior se usa $K'=K-b_1+b_0$ y $j'=\lfloor j_0-b_1-10 D W\rfloor$. Esto prueba (1), integrando las entradas auxiliares. La existencia de un infractor de (1) sólo consulta los relojes de la losa, por lo que su cota sigue valiendo dado el pasado hasta su inicio. No se reutiliza una ley sesgada de los equilibrios auxiliares.

### 2. Pruebas de los relojes en presencia de una discrepancia

Usamos la ley ordinaria de [219], con $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$. Sea $c=1/\ell$, $c'$ una dirección para $r+\delta$. Tenemos $|c'/c-1|\le C N^{-1/2}$ por [218, (3)]. Para $m_0\ge1$ entero ponemos
$$
      p_m=\Pr\{Z_m(0)>Z_0(0)\},\qquad
      A_0=\max\left(1,\sup_{m\ge m_0} p_m\sqrt{N/m}\right).
$$
Esta constante es finita para cada pareja, pues $p_m\le1$. No presuponemos un control uniforme de $A_0$.

Tomemos $K,T,W$ de §1, $D\ge1$ con $D W\le K/8$, $W\ge m_0$. Sean $s,t\in[0,T/10]$ físicos y $x,y$ sitios deterministas. Consideremos el suceso
$$
             V=\{Z_y(t)>Z_x(s)\}.
$$
En el corte $-T$ pedimos la localización de todos los orígenes de $h^{r+\delta}$ hacia $(x,s)$ y todos los de $h^r$ hacia $(y,t)$ en sendos radios $DW$ alrededor de
$$
                x-c'(T+s),\qquad y-c(T+t).
$$
Llamamos $G$ al éxito de esta localización. Sea $E$ un suceso de probabilidad condicional $\le b\le1$ dado el pasado estacionario hasta $-T$, incluidos los gradientes en ese instante. Entonces, con
$$
             L=|y-x-c(t-s)|+D W+K/\sqrt N,
$$
se tiene
$$
 \begin{split}
   \Pr(V)&\le C A_0\sqrt{L/N},\\
   \Pr(V\cap G^c)&\le C_{q,P,\nu}D^{-q} A_0\sqrt{L/N}
                            \qquad(q>0),\\
   \Pr(V\cap E)&\le C_{q,P,\nu}(\sqrt b+N^{-q}D^{-q})
                                               A_0\sqrt{L/N}.     
 \end{split} \tag{2}
$$
Las constantes pueden depender de los grados polinómicos fijos de la nota, y son independientes de $m_0$.

Para $\ell,N$ grandes y $D W\le K/8$ se tienen $K\ge8$ y $D\le C K^{1/3}$. Sea $T_j=2^j T$, $a_j=D W\,2^{3j/4}$. Denotemos por $G_j$ la misma localización en $-T_j$ con tiempos totales $T_j+s,T_j+t$ y radio $a_j$. Así $G_0=G$. En cualquier corte $-T_j$, si $i,k$ son sendos orígenes en el orden indicado, la comparación [218, (6)] da
$$
        Z_i(-T_j)\le Z_x(s)<Z_y(t)\le Z_k(-T_j)
                                     \qquad\text{en } V.          \tag{3}
$$
Se conservan las mismas anclas en los dos tiempos. Por tanto $V\cap G_j$ implica que hay masa positiva en un intervalo determinista en $-T_j$ que contiene los dos radios. Basta cubrirlos por un intervalo de sitios de longitud $\ge m_0$ y $\le C 2^j L$ contando las diferencias entre extremos, por la separación de las velocidades y el redondeo. Sea $U_j$ esa presencia de masa. Es un evento del pasado hasta $-T_j$, de probabilidad
$$
                   \Pr(U_j)\le C A_0\,2^{j/2}\sqrt{L/N}.         \tag{4}
$$

### 3. Cuánto cuesta retroceder una vez

Detenemos los ensayos en $J=\lceil\log_2 N\rceil$. Las direcciones $c,c'$ se corresponden con duraciones por avance comparables con $\ell$ y todos los avances nominales están acotados por $C K N$, de grado fijo ampliado. Para $1\le j\le J$, $G_j\cap G_{j-1}^c$ exige el fallo de una prueba de **sólo los relojes** desde $-T_j$ hasta los destinos, de probabilidad
$$
                    \le C_{p,P,\nu}(D2^{j/12})^{-p}              \tag{5}
$$
para todo $p>0$ fijo. En efecto prolongamos un infractor de la localización en el corte más reciente hasta $-T_j$ por un prefijo estacionario óptimo, posible por composición y el cono finito. Por $G_j$ el origen está en el radio $a_j$. Desde allí es un óptimo de semilla hasta su destino. En (1) se toman como centros el nominal inicial y el destino, con radios $a_j,0$, y duración $T_j+v$ con $v=s$ o $t$. La condición en los radios se sigue de $a_j/K\le 2^{3j/4}/8$ y $c'/c\to1$. El corte a tiempo $-T_{j-1}$ tiene fracción transcurrida $u=(T_j/2)/(T_j+v)\in[1/4,3/4]$. Además
$$
            (1-u)a_j\le(11/21)2^{3/4} a_{j-1}<0.89 a_{j-1}.
$$
La recta nominal pasa por el centro del radio siguiente. El ancho característico de esa duración es $\asymp 2^{2j/3}W$, mientras que $a_{j-1}$ dividido por ese ancho es $\asymp D2^{j/12}$. Tomando en (1) un múltiplo fijo suficientemente pequeño de esa razón obtenemos (5), usando la cota trivial cuando el parámetro resultante es menor que uno. Finalmente [217, (1)] aplicado directamente en $-T_J$ da
$$
                 \Pr(G_J^c)\le C_{p,P,\nu}(D2^{J/12})^{-p}.
$$

Para $V$ consideramos el primer éxito $G_j$ de la lista. En $j=0$ usamos (4) sin factor adicional, o con $b$ al imponer $E$. En $j\ge1$ usamos (4) y el factor de (5) por independencia de la prueba fresca respecto de $U_j$. Si se impone $E$, su probabilidad condicional dado el pasado en $-T_j$ es $\le b$ por la torre. Así se puede usar el mínimo de $b$ y (5), acotado por la media geométrica. No se condiciona en que $j$ sea el primer éxito. Sumando y tomando $p$ suficientemente grande se obtienen (2), pues la última excepción $\Pr(G_J^c)$ se absorbe en $C_q D^{-q}N^{-q} A_0\sqrt{L/N}$ por $2^J\ge N$, $L\ge1$ y $A_0\ge1$.

### 4. Relación con el esquema de la otra línea

La comparación (3) y la sucesión de radios proceden del tomo II cap. 35 §1 de la línea superior, `../avances/objetivo_2/manuscrito_paisaje.md`, `08402d919997f285`, con el dictamen global favorable de `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §14 para la estimación de bloque corto, consulta del 14 de diciembre. Para las dos duraciones se comparó asimismo con el cap. 198 del tomo IX, versión de [220, §5], dictamen favorable en §6 de la revisión de ese tomo. Aquí se usa (1) en vez de una estimación de tubo uniforme en un compacto interior. La prueba sólo utiliza gradientes ordinarios y [217], anterior a las estimaciones de rareza. Al cortar tras $\lceil\log_2 N\rceil$ pasos queda un error explícito en la última línea de (2). El supuesto $N\le\ell^\nu$ mantiene todos los tamaños usados en el régimen de [217].

---

<a id="capitulo-227"></a>

## [227] Cota uniforme para la presencia de una discrepancia en un bloque corto

El costo de ver algún sitio con masa en un bloque de $m$ gradientes es a lo sumo del orden de $\sqrt{m/N}$ incluso si $m$ permanece acotado. Se usa un promedio de distancias en un número fijo de cortes. No se precisa una cota uniforme del número de ramas discretas.

### 1. Enunciado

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

### 2. Comparación de dos datos próximos en una losa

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

### 3. Posiciones en un destino y un corte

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

### 4. Promedio sobre los destinos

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

### 5. Absorción del supremo de presencia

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

### 6. Paso al tiempo y alcance

En [226, (2)] podemos tomar ahora $m_0=1$ y $A_0\le C_\nu$. Si $u\le\ell N$, usamos $x=y=0$, $s=u$, $t=0$, de modo que $V$ es la existencia de una disminución estricta en $(0,u]$ salvo el evento nulo de marca en cero. Tomamos
$$
              K=C_3(1+u/\ell),\qquad D=1
$$
en [226], con $C_3$ fijo suficientemente grande para tener $DW\le K/8$ y $u\le T/10$. Se tiene $W\le C(1+u/\ell)^{2/3}$ y la longitud $L$ de esa nota se acota por $C(1+u/\ell)$. Su primera desigualdad da (2). Para $u>\ell N$ se usa la cota trivial. El mismo resultado vale para el tiempo anterior por estacionariedad.

El argumento de absorción se inspira en [226, §4], misma fuente de la línea superior, tomo II cap. 35 §§2–3. Se usa allí una estimación de la cantidad de ramas y una prueba de ausencia de rivales disjuntos para precios fijados. Aquí se promedian distancias en $J+1$ cortes con $J$ fijo después de determinar $D$, y las pruebas de los relojes son [209], [213] y [226]. La única comparación browniana adicional es la cita de Corwin y Hammond en §3, consultada el 14 de diciembre. Todo el argumento anterior a (5) es uniforme en el dato anterior permitido. Las pruebas de [212]–[215] y [217] no usan (1), y no se ha invocado la ley de Palm ni el control de [224] en esta absorción.

---

<a id="capitulo-228"></a>

## [228] Momentos de alturas y masa sobre un suceso de discrepancia

Se conserva el factor de presencia de una discrepancia al integrar las oscilaciones de las alturas ordinarias. Se usan dos semillas por comparación, también en tiempo físico.

### 1. Enunciado

Trabajamos bajo [227] y escribimos $M=\sqrt\ell$. Tomamos $1\le m\le N$ real, $C_0\ge2$ fijo, dos puntos deterministas $(x,s),(y,t)$ en la ventana de sitios $|j|\le C_0m$ y tiempos $0\le a\le C_0\ell m$, y el evento
$$
                        V=\{Z_y(t)>Z_x(s)\}.
$$
Si $\rho$ es $r$ o $r+\delta$, definimos
$$
        R^\rho(j,a)=h_j^\rho(a)-h_0^\rho(0)-a v(\rho)+\rho j .
$$
Para todo punto determinista de la ventana, $p\ge1$ fijo y $z\ge1$,
$$
 \begin{split}
      \Pr(V,\ |R^\rho(j,a)|>z M\sqrt m)&\le C_p z^{-p}\sqrt{m/N},\\
      \mathbb E\big[\mathbf1_V |R^\rho(j,a)|^p\big]
                         &\le C_p (M\sqrt m)^p\sqrt{m/N}.         
 \end{split} \tag{1}
$$
Las constantes dependen también de $\nu,C_0$. El evento $V$ se exige sólo sobre los dos puntos prefijados. No se afirma en (1) una cota para el supremo del campo.

En particular tomemos el par $(B_m,L_m)$ en cualquiera de las dos formas siguientes,
$$
  (B_m,L_m)=
     \begin{cases}
     (Z_m(0)-Z_0(0),\ m) &\text{en espacio, }m\text{ entero},\\
     (Z_0(0)-Z_0(\ell m),\ \ell m) &\text{en tiempo}.
     \end{cases}
$$
Entonces para cualquier $a>0$ fijo,
$$
       \Pr\{B_m>0\}\asymp\sqrt{m/N},\qquad
       \mathbb E B_m^a\asymp_a (M\sqrt m)^a\sqrt{m/N}.             \tag{2}
$$
Aquí $L_m$ denota la longitud física de la observación. El único sitio $m=1$ está incluido en espacio, de modo que $p_s\asymp N^{-1/2}$ en [225]. Se requieren $N,\ell$ suficientemente grandes, sin otro límite en $m$.

### 2. Localización adicional

Usamos [226, (2)] con $m_0=1$ y $A_0\le C_\nu$ por [227]. En la localización $G$ se puede pedir además la de todos los orígenes hacia una lista fija de puntos en esa ventana para cualquiera de las dos pendientes, con la dirección de cada una y su propia duración desde $-T$. El número de puntos debe estar acotado por una constante prefijada. En efecto en [226, §3] se agrega esa misma lista en cada corte $-T_j$. Para la implicación de masa previa se siguen usando sólo los dos puntos de $V$. El costo de (5) y el del último fracaso allí se suman también sobre los nuevos destinos. Así, si $C_0\ell m\le T/10$, los dos primeros renglones de [226, (2)] se mantienen con el mismo factor $\sqrt{L/N}$ y con la ventana de localización aumentada en esa forma.

Para $1\le z\le\ell^{\nu+1}$ tomamos
$$
       B=B_0 z^{1/2},\qquad W=B m,\qquad K=(W/2)^{3/2},\qquad
       T=\ell K,\qquad D=B^{1/8},
$$
con $B_0$ fijo suficientemente grande según $C_0$ para tener $D W\le K/8$, $C_0\ell m\le T/10$. Se cumple $K\le\ell^{P}$ para un grado fijo ampliado. Además
$$
          L\le C(m+D W+K/\sqrt N)\le C B^{3/2}m
$$
en la notación de [226], pues $m\le N$. En consecuencia $\Pr(V)\le C\sqrt{m/N}$ al usar $z=1$. Para cada $z$ el costo de $V$ y fallo de las localizaciones pedidas es
$$
                      \le C_q D^{-q}B^{3/4}\sqrt{m/N} .          \tag{3}
$$
Por otra parte, en $V\cap G$ debe haber masa en el intervalo del pasado de [226, (4)] con $j=0$. Llamemos $U$ a este suceso, que se mide a tiempo $-T$ y tiene probabilidad $\le C B^{3/4}\sqrt{m/N}$.

### 3. Semillas para un incremento

Escribimos $c_\rho$ para la dirección de $\rho$. Se usa $c_\rho/c\to1$. Descomponemos $R^\rho(j,a)$ en el incremento espacial centrado entre cero y $j$ a tiempo cero, y la corriente centrada de $j$ durante $[0,a]$. Incluimos los tres destinos en $G$ para la pendiente $\rho$.

Elijamos dos columnas deterministas $i_L,i_R$ en torno a $-c_\rho T$ a distancia $2 D W$ a cada lado, redondeando hacia afuera. Al aumentar $B_0$, en $G$ todos los orígenes de esas tres consultas están entre ellas. En efecto los centros se desplazan en $\le C m$ y el radio pedido es $D W$. Para los incrementos de altura consideremos las diferencias análogas de los premios de semilla desde $i_L,i_R$ a tiempo $-T$.

* En espacio tomemos el incremento desde el menor sitio al mayor, reponiendo luego el signo. Es a lo sumo el de la semilla derecha, por intercambio entre el elegido hacia el mayor y el camino de esa semilla al menor. Es al menos el de la semilla izquierda, usando el elegido hacia el menor.
* En tiempo el incremento de altura es a lo sumo el de la semilla **izquierda** y al menos el de la derecha. Para la primera comparación, el camino de $i_L$ al sitio $j$ a tiempo cero y el elegido hacia $j$ a tiempo $a$ deben encontrarse a más tardar a tiempo cero, pues el segundo empieza débilmente a la derecha y a tiempo cero está a lo sumo en $j$. Se intercambian los sufijos conservando las puntas respectivas de éstos. Para la otra desigualdad se usan el elegido hacia $j$ a tiempo cero y la semilla de $i_R$ a tiempo $a$. Se incluyen los posibles inicios comunes.

Estas comparaciones se hacen con acceso de las semillas y se conservan al centrar. En cada diferencia con origen común se restan los premios
$$
       H_{-T,a'}(i,j')-(T+a')v(\rho)+\rho(j'-i)
$$
hacia las dos puntas. Para cada una, sea $k'=c_\rho(T+a')\asymp K$ y $d=j'-i$. Se tiene $|d-k'|\le C D W$ y $d\in[k'/2,2k']$ por elección de $B_0$. Por [217, (3)] y [208, (6)], el premio centrado con $H^+$ tiene norma de cada orden $q\ge1$ a lo sumo
$$
      C_q M\big(K^{1/3}+(D W)^2/K\big)
                       \le C_q M\sqrt m\, B^{3/4}.                \tag{4}
$$
Para la parte determinista de [217, (3)] tomamos en [208, (6)] un exponente mayor que $P+2$ para absorber el residuo aditivo por $M K^{1/3}$. La falta de acceso cuesta a lo sumo $C e^{-c_1 T}$ por el cono, ya que el cociente entre avance y duración es pequeño.

La excepción de acceso y la de una diferencia que exceda $z M\sqrt m/2$ son pruebas de sólo los relojes posteriores a $-T$. El costo en la intersección con $U$ es a lo sumo
$$
       C_q B^{3/4}\sqrt{m/N}
                   \left((B^{3/4}/z)^q+ e^{-c_1 T}\right).
$$
Esto usa que se ensayan columnas **deterministas**, con las marcas de los mismos relojes. Se suma (3) y se elige $q$ suficientemente grande según $p$, usando $D=B^{1/8}$, $B=B_0 z^{1/2}$. Para el exponencial basta $T\ge\ell$ y $z\le\ell^{\nu+1}$. Resulta la primera cota de (1) en el rango probado.

Si $z>\ell^{\nu+1}$ se pueden usar los momentos de orden arbitrario bajo la ley ordinaria. Por [216, (2)] el incremento espacial centrado tiene normas $\le C_q M\sqrt m$. Para la corriente se usan [217, (1)] y la resta de la fluctuación espacial como en [219, §4] a avance nominal $c_\rho a\le C m$, o la cota maximal de [218, (5)] si $c_\rho a<1$, con las unidades de esa pendiente. Por tanto $|R^\rho(j,a)|$ tiene las mismas cotas. Con $q=p+1$ la estimación de Markov basta porque $z^{-1}\le N^{-1/2}$. Esto prueba la primera línea de (1) en general. Para la segunda se integra la primera a orden mayor que $p$ y se usa $\Pr(V)\le C\sqrt{m/N}$ por debajo de la unidad.

### 4. Masa de un bloque

Tomamos en $V$ los dos extremos en el orden en que $V=\{B_m>0\}$. Las medias son
$$
     \mathbb E B_m=m\delta\quad\text{en espacio},\qquad
     \mathbb E B_m=\ell m\Delta v
                   =m\delta(1+O(N^{-1/2}))\quad\text{en tiempo}
$$
por [225, §1]. Son del orden de $M\sqrt m\sqrt{m/N}$. En el evento de presencia, $B_m$ es la suma de su media y una diferencia de dos incrementos centrados de (1). Se deduce para $a\ge1$ el mayorante de momento de (2). Para $0<a<1$ se interpola con la probabilidad de presencia.

Por Cauchy–Schwarz y la cota del segundo momento se obtiene el minorante de la probabilidad de presencia. Para los demás minorantes sea $Y=B_m/(M\sqrt m)$. Hasta un nivel pequeño $b>0$, el aporte a su media es $\le b\Pr(Y>0)$ y después de un nivel $d>b$ es $\le d^{-1}\mathbb E Y^2$. Eligiendo $b$ pequeño y $d$ grande resulta $\Pr(b<Y\le d)\ge c_2\sqrt{m/N}$. Esto basta para todos los órdenes de (2).

Se comparó con el tomo II cap. 35 §4 de la línea superior, en la versión revisada de [226, §4]. Allí la cota de la oscilación alrededor de la discrepancia usa pruebas simultáneas desde una sucesión de tiempos. Para (1) se hizo la comparación directa de semillas deterministas en dos direcciones a la escala variable $W$. No se trasladaron cotas de oscilación con constantes dependientes de un compacto interior. El uso de [225, §1] en §4 sólo es la identidad de las medias por compensación y [218, (3)]. No se requiere ninguna de las estimaciones de intensidad que se mejoran con esta nota.

---

<a id="capitulo-229"></a>

## [229] Frecuencia de eventos y probabilidad de verlos antes de una unidad de avance

Se obtiene la potencia $1/2$ hasta una unidad de tiempo físico y el orden de la intensidad temporal sin pérdida de potencia. El argumento usa el reinicio del gradiente en una marca y una comparación con dos relojes de Poisson.

### 1. Enunciado

Usamos [219], [225] y [228] con $\ell,N\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$, $H=\ell N$, $M=\sqrt\ell$. En la ley estacionaria ordinaria sea $q(u)=\Pr\{\mathcal T^+\le u\}$, probabilidad de al menos una transferencia de discrepancia en la columna cero en $(0,u]$. Uniformemente en ese rango,
$$
           \boxed{\quad p_t\asymp H^{-1/2},\qquad
       q(u)\asymp
        \begin{cases}
             u/\sqrt H &0\le u\le1,\\
             \sqrt{u/H}&1\le u\le H,\\
             1&u\ge H .
        \end{cases}\quad}                                        \tag{1}
$$
Las constantes pueden depender de $\nu$. Para $\ell\le u\le H$ esto es [228, (2)] con $m=u/\ell$. Para $u\ge H$ basta la monotonía y aquella cota en $H$. Nos ocupamos de $u\le\ell$.

Denotamos por $P_i(a,b]$ la cuenta del reloj de $i$ y por
$$
       R_i(a,b]=h_i^{r+\delta}(b)-h_i^{r+\delta}(a)-P_i(a,b]
$$
el exceso sobre los pagos de una unidad en la pendiente **mayor**. Es aditivo y no negativo. Escribimos $\eta_i$ para el gradiente de esa pendiente. En una marca de $i$ se paga el exceso $\eta_i^+$ del estado previo. Si era positivo, $\eta_i$ queda exactamente en $-1$. La transferencia $d$ de discrepancia en cero exige precisamente $\omega_0>0$ y $\eta_0>0$ justo antes de la marca. Esta última equivalencia usa la integralidad y el orden de las dos pendientes.

### 2. Dos costos en una ventana fija

Para $V=\{Z_y(t)>Z_x(s)\}$ con $|x|,|y|\le2$, $0\le s,t\le 2\ell$, tenemos para $i=-1,0$
$$
           \mathbb E[\mathbf1_V R_i(0,2\ell]]\le C M/\sqrt N.   \tag{2}
$$
En efecto, la corriente de esa columna centrada en $2\ell v(r+\delta)$ es una diferencia de dos consultas de [228, (1)] con $m=1$. Además $2\ell |v(r+\delta)-1|\le C M$ por [208, (4)] y $c'/c\to1$. Para el conteo centrado, el suceso $|P_i(0,2\ell]-2\ell|>z M$ con $z\ge1$ depende de relojes futuros y tiene probabilidad $\le C_p z^{-p}$ a cada orden $p$. Aplicamos [226, (2)] con $D=1$, $K$ fijo suficientemente grande, $A_0\le C$ por [227], a la intersección con $V$. Para $1\le z\le N$ obtenemos costo $\le C z^{-2}/\sqrt N$ eligiendo los órdenes grandes. Para $z>N$ basta la cola ordinaria a orden cuatro. Al integrar y usar $\Pr(V)\le C/\sqrt N$ queda (2).

Sea $E=\{\omega_0(0)>0\}$. Para $0<\theta\le1$,
$$
           \mathbb E[\mathbf1_E R_{-1}(0,\theta\ell]]
                               \le C\theta M/\sqrt N .             \tag{3}
$$
Por estacionariedad, la esperanza es la de la media sobre $a\in[0,\ell]$ de $\mathbf1_{\{\omega_0(a)>0\}} R_{-1}(a,a+\theta\ell]$. La existencia de algún $a$ con esa presencia implica $Z_0(0)>Z_{-1}(\ell)$ por monotonía en tiempo. Cada pago se cuenta sobre un conjunto de $a$ de longitud $\le\theta\ell$. Aplicamos (2) con ese par de extremos. Así (3) no necesita independencia de la presencia y los gradientes vecinos.

### 3. Cota superior por reinicio

Supongamos $1\le u\le\ell$. En una parada finita $\sigma$ en la que se transfirió masa, el gradiente superior en cero ha quedado en $-1$. Condicionalmente al pasado hasta esa parada,
$$
                    \mathbb E[R_0(\sigma,\sigma+u]\mid
                                  \mathcal F_\sigma]\ge c_1\sqrt u .
                                                                    \tag{4}
$$
De hecho, en la primera marca de cero posterior a $\sigma+u/2$, si está antes de $\sigma+u$ o en ese instante, el gradiente vuelve a estar a lo sumo en $-1$. Hasta esa marca el exceso total tiene que ser al menos
$$
         \big(P_{-1}(\sigma,\sigma+u/2]-P_0(\sigma,\sigma+u/2]-1\big)^+
$$
por conservación y no negatividad del exceso de entrada. El requisito de una marca de cero en la segunda mitad tiene probabilidad $\ge1-e^{-1/2}$ independiente de las cuentas en la primera mitad. Por la propiedad de Markov fuerte de los relojes la diferencia de esas cuentas es la de dos Poisson independientes de media $u/2$. La esperanza de la parte positiva indicada es $\ge c_2\sqrt u$ por el límite normal para $u$ grande, y por positividad y continuidad en el resto de $[1,\infty)$. Esto prueba (4).

Tomemos $\lfloor\ell/u\rfloor$ intervalos consecutivos de longitud $u$ desde cero y la primera transferencia en cada uno, si existe. Son paradas con la indicación de éxito conocida en la parada, y se puede usar (4) multiplicando por esa indicación. Cada instante está en a lo sumo dos de los intervalos de duración $u$ posteriores a esas paradas. Además todos esos pagos están dentro de $(0,2\ell]$ y sólo se cuentan si $Z_0(0)>Z_0(\ell)$. Así (2) da
$$
       c_1\lfloor\ell/u\rfloor q(u)\sqrt u
                             \le 2 C M/\sqrt N .
$$
Esto da el mayorante de (1). Para $u\le1$ y para la intensidad misma usamos $q(u)\le u p_t$ y $p_t\le C/\sqrt H$ de [225].

### 4. Un estado inicial y una inclinación de un reloj

Hay constantes $0<b\le1$, $C_0\ge1$ con
$$
   E_0=\{\omega_0(0)\ge bM,\ -C_0 M\le\eta_0(0)\le0\},\qquad
                       \Pr(E_0)\ge c_3/\sqrt N .                  \tag{5}
$$
Por [228, §4] a tamaño uno se tiene el minorante para la sola condición de masa eligiendo $b$ pequeño. En ese evento el caso $\eta_0(0)>0$ tiene probabilidad $\le p_t$ por la compensación de [225, §1], despreciable por el mayorante de (1). La otra cola se acota por [228, (1)] para el incremento espacial de un sitio sobre $\{\omega_0(0)>0\}$, recordando $|r+\delta|\le C M$, y eligiendo $C_0$ grande.

Condicionamos en $E_0$ y ponemos $a=-\eta_0(0)$, $0\le a\le C_0M$. Sea $T=\theta\ell$ con $\theta>0$ fijo pequeño a elegir. Sólo en $(0,T]$ cambiamos la tasa del reloj cero a
$$
          \lambda=1-\frac{a+b M/3}{T}.
$$
Condicionalmente al estado inicial esta tasa es determinista y está entre $1/2$ y $1$ para $\ell$ suficientemente grande. Los demás relojes conservan su ley y la independencia condicional. En particular $R_{-1}(0,T]$ conserva su distribución porque los gradientes de filas $\le-1$ evolucionan sin mirar la fila cero. Denotemos por $\widehat P$ la ley condicionada e inclinada y por $\widehat{\mathbb E}$ su esperanza. Respecto de la ley sólo condicionada en $E_0$, el cociente de probabilidades es
$$
   L=\lambda^{P_0(0,T]}e^{(1-\lambda)T},\qquad
     \mathbb E[L^2\mid E_0]\le
            \exp\big((C_0+b/3)^2/\theta\big),                    \tag{6}
$$
integrando primero dado el estado inicial.

Para $t\in[0,T]$ definimos $P(t)=P_{-1}(0,t]$, $Q(t)=P_0(0,t]$. Fijemos $\zeta=b/(100(C_0+1))$. Con $\widehat P$-probabilidad $\ge 3/4$ podemos imponer
$$
 \begin{split}
        \sup_{t\le T}|P(t)-t|+\sup_{t\le T}|Q(t)-\lambda t|
                    &\le bM/100,\\
        R_{-1}(0,T]&\le bM/100,\qquad Q(T)>Q((1-\zeta)T).
 \end{split}                                                       \tag{7}
$$
Para los dos máximos se usa Doob con segundos momentos $\le4T$ para cada máximo al cuadrado, luego (3) y (5) para los pagos de entrada, y para la última condición un fallo $\le e^{-\zeta T/2}$. Se elige $\theta$ suficientemente pequeño en función de las constantes anteriores y después $\ell$ grande.

Consideremos el exceso $A(t)$ que pagaría el sitio con la misma entrada inicial $\eta_0(0)=-a$, los mismos $P,Q$ y sin pagos adicionales procedentes de su vecino. Por la actualización,
$$
 \begin{split}
    A(t)&=\max\left(0,\max_{s\le t:\,\Delta Q(s)=1}
                           (-a+P(s)-Q(s-))\right),\\
    R_0(0,t]&=\max\left(0,\max_{s\le t:\,\Delta Q(s)=1}
                  (-a+P(s)+R_{-1}(0,s]-Q(s-))\right) .
 \end{split}                                                       \tag{8}
$$
En efecto en cada marca se suma la parte positiva del gradiente previo, que ya tiene restado el exceso acumulado hasta ese instante. Las cuentas no tienen marcas simultáneas casi seguramente. Por ser $R_{-1}$ no decreciente, todo incremento positivo de $A$ produce al menos el mismo incremento en $R_0$ en esa misma marca.

En (7), todo valor en el segundo máximo de (8) está acotado por $b M/3+2b M/100+1<bM/2$ para $M$ grande. En el primer máximo, una marca en el último tramo de longitud $\zeta T$ da al menos
$$
       bM/3-\zeta(a+bM/3)-b M/100\ge bM/4 .
$$
Como $\omega_0$ empieza con al menos $bM$, recibe cantidades no negativas y sólo puede disminuir con los pagos de $R_0$, permanece positiva en todo el intervalo. En consecuencia en (7) cada incremento de $A$ está en una marca de transferencia discrepante y $A(T)\ge bM/4$.

### 5. Número de intervalos con un pago

Fijemos $1\le u\le T$ y partamos $(0,T]$ en intervalos de longitud $u$ y un último de longitud a lo sumo $u$, sin intervalo vacío. Denotemos por $Y_i$ el incremento de $A$ en el intervalo $i$. Afirmamos
$$
                  \widehat{\mathbb E}\sum_i Y_i^2
                                      \le C M\sqrt u .            \tag{9}
$$
El parámetro $a$ y la tasa se pueden fijar por condicionamiento. Primero,
$$
  \widehat{\mathbb E} A(T)
         \le 1+(1-\lambda)T+C\sqrt T\le C M
$$
por (8) y las máximas de Poisson. En cada marca con salto positivo de $A$ el gradiente de este sistema sin exceso de entrada se reinicia en $-1$. Por la misma fórmula (8), en el resto del intervalo el aumento medio adicional dado el pasado es $\le C(1+(1-\lambda)u+\sqrt u)\le C'\sqrt u$. Para la última desigualdad usamos $(1-\lambda)\sqrt u\le(C_0+b/3)/\sqrt\theta$. Sumando con el peso del salto ya observado se acota por $C M\sqrt u$ la contribución de los pares de saltos distintos a (9).

Para la diagonal, prolonguemos los dos Poisson con las mismas tasas hasta la primera marca de $Q$ posterior a $T$. Después de una marca de $Q$, o al inicio, el gradiente es $-k$ con $k$ entero no negativo. El número $J$ de llegadas de $P$ hasta la siguiente marca de $Q$ tiene cola $\Pr(J\ge j)=(1+\lambda)^{-j}$ para $j\ge0$. El pago es $(J-k)^+$. Su segundo momento es a lo sumo una constante absoluta por el primero, por la propiedad sin memoria y $\lambda\ge1/2$. La decisión de incluir la **siguiente** marca en la lista prolongada sólo requiere que la precedente esté antes de $T$, con inclusión automática en el primer paso. Se pueden sumar esas comparaciones condicionales por Tonelli. El pago extra incluido tras $T$ tiene media acotada por una constante, pues es a lo sumo el número de llegadas desde la última marca anterior a $T$ (o cero inicial) hasta la primera posterior. El intervalo tiene duración media $\le 2/\lambda$ y lo define sólo $Q$, independiente de $P$ dada la entrada inicial. Esto prueba (9).

Por Markov con (9) y por (7), con $\widehat P$-probabilidad al menos $1/2$, ocurren (7) y $\sum_iY_i^2\le C M\sqrt u$ con constante ampliada. Por Cauchy–Schwarz la cantidad de intervalos con $Y_i>0$ es en ese evento al menos
$$
                         \frac{(bM/4)^2}{C M\sqrt u}
                                    \ge c_4 M/\sqrt u .
$$
Todos esos intervalos contienen un evento real de discrepancia de los dos perfiles con los relojes observados. Usando (6) y Cauchy–Schwarz en el cambio de ley, la probabilidad de tener al menos esa cantidad de intervalos con eventos, bajo la ley original condicionada en $E_0$, está acotada inferiormente por una constante positiva independiente de $u,\ell,N$.

Volvemos a la ley ordinaria por (5). La esperanza del número de intervalos con un evento real es $\ge c_5 M/\sqrt{u N}$. Por estacionariedad es a lo sumo $\lceil T/u\rceil q(u)$, luego $q(u)\ge c_6\sqrt{u/H}$. Para $T\le u\le\ell$ basta usar $q(T)$ y que $\theta$ es fija. Para $0<u<1$, una cobertura de $(0,1]$ por $\lceil1/u\rceil$ intervalos da $q(u)\ge u q(1)/2$. También $p_t\ge q(1)$. Concluye (1).

### 6. Por qué hace falta la escala de un reloj

La cota por el cono total de Poisson en el tomo VIII cap. 187 §3 de la línea superior, en la versión revisada de [225, §4], por sí sola usa un número de sitios de orden $u$ para un tiempo físico $u$. Si se combina con (1) de [227] sólo se obtiene $C\sqrt{u/N}$, perdiendo $\sqrt\ell$. En el cap. 216 §1 del tomo X, misma versión y control de [225], la secante de $v$ para el minorante de intensidad se mantiene separada de cero en un compacto interior. Aquí la secante es del orden $1/\ell$. Las pruebas de §§2–5 usan en cambio [228] a tamaño uno, la positividad de la transferencia, los dos Poisson y el costo explícito (6). Los relojes de tasa modificada sólo se usan para un minorante de probabilidad de un evento de duración acotada por $\ell$, y se restablece la ley original antes de utilizar la estacionariedad.

---

<a id="capitulo-230"></a>

## [230] Retornos en espacio y en tiempo, hasta el exponente crítico de Palm

En ambos cortes se obtienen los órdenes de todos los momentos positivos de las brechas y la constante con error de potencia por encima del exponente crítico. En tiempo la unidad microscópica es una unidad de tiempo físico.

### 1. Enunciados

Usamos la ley de Palm **por punto** de [225] para las pendientes de [219]. Conservamos $\ell,N\to\infty$, $N\le\ell^\nu$ y $H=\ell N$. En espacio tomamos $(p,R,P^\circ)=(p_s,N,P_s^\circ)$ y en tiempo $(p_t,H,P_t^\circ)$. Si $G$ es la distancia bajo esa ley hasta el siguiente punto, existen $c_0,c_1>0$ tales que
$$
 \begin{aligned}
            c_0 R^{-1/2}&\le p\le c_0^{-1} R^{-1/2},\\
            P^\circ(G>u)&\asymp u^{-1/2}
                                      &&(1\le u\le c_1 R),\\
            P^\circ(G>u)&\le C_b u^{-1/2}(1+u/R)^{-b}
                                      &&(u\ge1,\ b>0).
 \end{aligned}                                                       \tag{1}
$$
Para cada $a>0$ fijo,
$$
            \mathbb E^\circ G^a\asymp_a
                \begin{cases}
                      1&a<1/2,\\
                      \log R&a=1/2,\\
                      R^{a-1/2}&a>1/2 .
                \end{cases}                                      \tag{2}
$$
Y para cada $a>1/2$ fijo existe $d_a>0$ tal que
$$
             p R^{1-a}\mathbb E^\circ G^a
                   =\mathbb E|V|^{2a-2}+O_{a,\nu}(N^{-d_a})        \tag{3}
$$
con $V$ normal estándar. Las constantes de la nota pueden depender de $\nu$. Ningún enunciado supone que las brechas sucesivas sean independientes.

### 2. Diferencias de probabilidades de presencia

La intensidad tiene el orden indicado por [228, (2)] a $m=1$ y [229, (1)]. Sea
$$
            F(u)=p\mathbb E^\circ \min(G,u)
               =p\int_0^u P^\circ(G>s)\,ds,\qquad u\ge0 .
$$
Para tiempos físicos esta cantidad es $\Pr(\mathcal T^+\le u)$, y en espacio, a $u$ entero, es $\Pr(J^R\le u)$. En efecto la cuenta de [225, §2] al asignar el punto ordinario al inicio de su brecha da longitud $\min(G,u)$ para los orígenes que ven el siguiente punto a distancia $\le u$. En espacio hay exactamente esa cantidad de sitios, incluido el de inicio si $G\le u$. A valores intermedios $F$ interpola linealmente. Para $0<u<1$ en espacio vale $F(u)=pu$. Por [228]–[229],
$$
        F(u)\asymp
                   \min(1,\sqrt{u/R})\quad (u\ge1),\qquad
        F(u)\asymp u/\sqrt R\quad (0\le u\le1).                    \tag{4}
$$
En espacio se usa monotonía cuando $u$ supera la parte entera de $N$.

De $pu P^\circ(G>u)\le F(u)$ se obtiene el mayorante de (1) para $u\le R$. Escogiendo $L$ fijo grande, (4) implica para $1\le u\le R/L$
$$
         (L-1)u p P^\circ(G>u)\ge F(Lu)-F(u)\ge c\sqrt{u/R}.
$$
Esto da el minorante. Para $u\ge R$, bajo $dQ=pG\,dP^\circ$ de [225, (3)], $G/R$ tiene momentos acotados de cada orden por [224, (1)]. Así
$$
           P^\circ(G>u)\le (pu)^{-1} Q(G>u)
                                \le C_b\frac{\sqrt R}{u}(u/R)^{-b}.
$$
Se obtiene (1). Integrando contra $a u^{a-1}$ y usando sólo la cota uno en $(0,1)$ para el mayorante se sigue (2).

### 3. Eliminación del extremo cercano a cero

Para $0<x\le1$, (4) da
$$
             Q(G/R\le x)\le F(Rx)\le C\sqrt x .                  \tag{5}
$$
Lo mismo vale para $V^2$. Para $a\ge1$, (3) ya es [225, (5)]. Sea $1/2<a<1$, y escribamos $r_0=N^{-\alpha}$ con $\alpha$ de [225, (4)]. La diferencia de las medias de $\max(y,r_0)^{a-1}$ para $y=G/R$ bajo $Q$ e $y=V^2$ se acota por $C N^{-\alpha}r_0^{a-1}$ por variación total de la función y la primera línea de [225, (4)]. El error de retirar el corte es en ambas leyes $\le C_a r_0^{a-1/2}$ por (5), sumando sobre $(r_0/2^{j+1},r_0/2^j]$, $j\ge0$. Dado que $\mathbb E_Q(G/R)^{a-1}$ es el lado izquierdo de (3), concluimos con $d_a=\alpha(a-1/2)$ en ese intervalo.

En el borde $a=1/2$ se obtiene una porción explícita del coeficiente logarítmico en [225, (7)]. El intervalo desde la escala uno hasta $R N^{-\alpha}$ no está cubierto por esa equivalencia. En particular no afirmamos aún que la constante delante de $\log R$ en $p\sqrt R\,\mathbb E^\circ\sqrt G$ sea la misma en los dos cortes. Para $R=H$ se debe entender también la contribución de las escalas menores que $\ell$.

La prueba de §2 retoma el tomo II cap. 36 y la de §3 el tomo VIII cap. 187 §3 de la carpeta superior, archivos, versiones y dictámenes de [225, §4]. El paso (5) en tiempo se obtuvo con la cota de reloj de [229], necesaria a causa del factor $\ell$ variable. El mayorante para brechas grandes es de cualquier potencia fija, que es lo demostrado en [224]. No se ha trasladado la cola exponencial con parámetros de un compacto interior.

---

<a id="capitulo-231"></a>

## [231] Dos columnas vecinas con actividad en una ventana corta

En una discrepancia temporal, la existencia de un pago adicional contemporáneo en la columna anterior tiene un costo que tiende a cero al reducir la ventana respecto de $\ell$. Se prueba una cota para esa probabilidad y también para el número de pagos. Usamos un comparador libre con fuente de Poisson y huecos geométricos.

### 1. Resultado

Tomemos las dos pendientes en la ley ordinaria de [229]. En un intervalo $(0,u]$ llamemos $V_u$ al suceso de al menos una transferencia de discrepancia en la columna cero. Denotemos por $R_i(u)$ el exceso de corriente de la pendiente mayor en la columna $i$ en ese intervalo, como en [229]. En particular $R_0(u)$ es al menos la cantidad de eventos de transferencia en la columna cero. Para cada $0<\epsilon<1/2$ y $p\ge1$ fijos, con $M=\sqrt\ell$, $N=2\ell/\delta^2\to\infty$ y $N\le\ell^\nu$, se tiene
$$
 \mathbb E\left[\mathbf1_{V_u}\mathbf1_{\{R_{-1}(u)>0\}}
          \left(1+\frac{R_0(u)}{\sqrt u}\right)^p\right]
        \le \frac{C_{p,\epsilon,\nu}}{\sqrt N}
                               (u/\ell)^{1-\epsilon}
                                  \qquad(1\le u\le\ell).          \tag{1}
$$
En el lado izquierdo los dos pagos pueden estar en cualquier orden y en instantes arbitrariamente próximos.

### 2. El comparador con fuente

En una lista finita de columnas $b,\ldots,0$, $b<0$, colocamos en $b$ una fuente que sube de a uno según un Poisson de tasa $1+\lambda$ desde altura cero. En las demás columnas usamos los Poisson unitarios. Sean $F_j(t)$ las alturas del modelo **libre**, con aumentos permitidos en el índice de columna sin cobro ni consumo de tiempo. Al usar una marca en $j>b$, $F_j$ sube una unidad y se empujan los valores consecutivos de su derecha que eran iguales al valor previo. En una marca de la fuente se empuja con la misma regla. Esta evolución conserva las alturas no decrecientes. Se obtiene también por maximización desde las alturas iniciales con las transiciones libres, incluyendo la opción de permanecer en la fuente un tiempo cualquiera y luego avanzar. Se verifica directamente por inducción sobre las marcas.

Tomamos los huecos iniciales $F_j-F_{j-1}$ independientes, con ley
$$
           \Pr(Y=k)=(1-z)z^k\quad(k\ge0),\qquad
                 z=(1+\lambda)^{-1},\qquad \mathbb E Y=1/\lambda .
$$
Esa ley producto de huecos se conserva en cada tiempo determinista. En efecto numeremos los huecos $1,\ldots,d$ donde $d=-b$, con la fuente en el índice auxiliar cero. Un reloj interior de índice $i$ suma una unidad en el hueco $i$ y la sustrae del primer hueco positivo estrictamente posterior si existe. La fuente sólo sustrae la unidad en el primer hueco positivo, si lo hay. Para sumar las tasas de entrada de un vector final de huecos, incluidas las transiciones nulas de la fuente, fijemos primero el índice $k$ del que se ha sustraído, $1\le k\le d$. El reloj causante debe ser el último índice positivo estrictamente anterior a $k$ en el **vector final**, o el de la fuente si no lo hay. El predecesor queda determinado restaurando la unidad en $k$ y quitándola del índice causante si es interior. La razón de sus pesos producto, anterior sobre final, es uno para un reloj interior y $z$ para la fuente. Multiplicando por la tasa da uno en ambos casos. Para $k=d+1$ que significa sin sustracción, se usa el último índice positivo o la fuente si no hay ninguno. El aporte es $1/z$ tanto para una transición interior como para la nula. La suma es $d+1/z$, la tasa de salida total incluyendo la transición nula. El número de marcas es localmente finito con tasa constante, así se concluye la invariancia.

### 3. Un intervalo anterior y sus orígenes

Pongamos $A=\ell/u\ge1$. Elegimos $0<\alpha<1/100$ suficientemente pequeño según $p,\epsilon$ al final. Sea
$$
         B=B_0 A^\alpha,\qquad K=B^4,\qquad T=\ell K,\qquad
         W=2K^{2/3},
$$
con $B_0$ constante suficientemente grande. Para $V_u=\{Z_0(0)>Z_0(u)\}$ usamos la localización de [228, §2] con $D=B$ y con los destinos adicionales de la pendiente mayor en las tres columnas $-2,-1,0$ en los tiempos cero y $u$. Se tiene $DW\le K/8$ y $K$ queda en un grado polinómico fijo. El suceso $U$ de masa anterior y el éxito $G$ de localización cumplen por [226, (2)–(4)] y [227],
$$
 \Pr(U)\le C B^2/\sqrt N,\qquad
         V_u\cap G\subset U,\qquad
 \Pr(V_u\cap G^c)\le C_q B^{-q}/\sqrt N                          \tag{2}
$$
a orden arbitrario, ya que $L\le C K$ en la notación de [226]. El suceso $U$ se determina hasta $-T$. En el acierto $G$, todos los orígenes indicados caen dentro de $I=\mathbb Z\cap[-3K,-K/3]$ para $B_0,\ell,N$ grandes, por $c'/c\to1$. Se puede exigir la misma inclusión para todos los tiempos intermedios en esas tres columnas. En efecto, con la entrada fija a tiempo $-T$, el menor y el mayor origen óptimo hacia un mismo sitio son no crecientes con la duración. Si un óptimo de un destino anterior empezase estrictamente a la izquierda de uno hacia el mismo sitio a tiempo posterior, se encontrarían a más tardar en el destino anterior. Intercambiando prefijos resultarían ganadores los dos orígenes hacia ambos destinos, lo que da las dos monotonías. Se leen las alturas después de las marcas y se pueden usar también límites a izquierda.

Los momentos necesarios para absorber fallos son
$$
        \mathbb E[\mathbf1_{V_u}(1+R_0(u)/M)^q]\le C_q/\sqrt N
                                                           \quad(q\ge1).
                                                                    \tag{3}
$$
En efecto se procede como en [229, §2] con los momentos de orden $q$ en [228, (1)], usando $m=1$. Basta $R_0(u)\le R_0(2\ell)$. Para el Poisson centrado en esa duración se integra la cota de [226, (2)] hasta nivel $N$ en unidades $M$, eligiendo orden de fallo y de cola mayor que $4q+10$, y sobre $N$ la cola ordinaria a ese mismo orden. Se usa también $\Pr(V_u)\le C/\sqrt N$ por [227, (2)].

### 4. Comparación con caminos libres en una caja finita

Añadimos a la losa desde $-T$ el modelo de §2 con $b=-\lceil4K\rceil-1$, fuente y huecos iniciales mutuamente independientes e independientes de la realización estacionaria original completa, incluidos los gradientes y las marcas, tasa $1+\lambda$ con
$$
                            \lambda=B^2/M .
$$
Se tiene $\lambda\le1$ para $\ell$ grande en todo el rango. En las columnas interiores se usan los relojes originales. Sea $F^I$ la evolución libre desde las alturas originales de pendiente mayor en $I$ a tiempo $-T$, sin más entradas ni fuente. El modelo $F$ de §2 y $F^I$ usan costos libres idénticos en las columnas $\ge\min I$.

Salvo probabilidad $\le C_q B^{-q}$ para todo $q$ fijo, se cumplen las propiedades siguientes, expresables sólo con los relojes y los auxiliares desde $-T$.

1. En $F$ para los destinos $-2,-1,0$ a tiempo cero, todos los óptimos provienen de la fuente. Para comprobarlo, el valor de cada destino es al menos la cuenta de la fuente en $T$, que es $\ge T+\lambda T/2$ con el costo de fallo indicado por Chernoff, pues $\lambda\sqrt T=B^4$. La mayor altura inicial de las columnas interiores es la suma de $d=O(K)$ geométricas. A todo orden fijo su norma es $\le C_q K/\lambda=C_q M B^2$, mientras que $\lambda T=M B^6$. Por Markov a orden suficiente esa altura es $\le\lambda T/8$ con el costo indicado. La mejor cadena sin fuente tiene, antes del precio inicial, premio a lo sumo el libre en $d$ columnas a duración $T$. Por [113, (1)] es $\le T+\lambda T/4$ salvo el mismo tipo de fallo, pues su centro es $T+2\sqrt{Td}=T+O(M B^4)$ y su escala de cola es a lo sumo $\sqrt T=M B^2$. La ley de la cadena más larga se lee con la misma orientación de columnas, por reflexión si se invierte la numeración.

2. Para toda pareja de $i\in I$ a $j\in\{-2,-1,0\}$ y duración $T+s$, $0\le s\le u$, el libre y el premio de semilla original difieren en a lo sumo
$$
                           E=C K^2\log^2(2+\ell) .
$$
En efecto en las $O(K)$ columnas y el tiempo total $T+u$ exigimos que cada intervalo completo de la malla de longitud $l=\log^2(2+\ell)$ contenga entre una y $3l$ marcas y que el último parcial no exceda $3l$. Vale salvo fallo menor que toda potencia de $\ell^{-1}$ por unión y las colas de Poisson, ya que la duración y el número de columnas están acotados polinómicamente en $\ell$. Un intervalo de longitud $h$ tiene entonces $\le C(h+l)$ marcas por columna y todo intervalo de longitud $3l$ contiene una marca interior.

   El libre reparte la duración en $j-i+1$ intervalos consecutivos que pueden ser vacíos, recogiendo marcas de cada columna en su propio intervalo. Para hacerlos viables se mezcla su partición con la uniforme en proporción $3l(j-i+1)/(T+s)<1$, dando a cada tramo longitud al menos $3l$. Cada corte se mueve $\le 3l(j-i+1)$ y la pérdida total es $\le E$ por las cotas de cuentas, incluso al descartar las marcas en los cortes. La nueva cadena visita todas las columnas y es viable para la semilla de [59, §2]. El otro sentido es inmediato por libertad de avance.

3. Para cada columna interior, el Poisson compensado desde cero en $[0,u]$ tiene máximo en módulo $\le B\sqrt u$. Esto sigue de Doob y las normas de Poisson a orden suficientemente alto, antes de la unión sobre $O(K)$ columnas, porque $u\ge1$.

Denotamos el acierto de las tres pruebas por $J$. En $G\cap J$ se tiene
$$
      F_j^I(s)-E\le h_j^{r+\delta}(s)\le F_j^I(s),
                \qquad j=-2,-1,0,\quad 0\le s\le u .              \tag{4}
$$
Se usan las mismas constantes de anclaje para la entrada y la salida. Además, por la tercera prueba y la monotonía de las alturas libres en la columna,
$$
                  F_j^I(s)-F_j^I(0)\le s+C K B\sqrt u .
$$
En efecto cada candidato empieza desde un sitio en el corte cero con altura a lo sumo $F_j^I(0)$ y en cada una de las $O(K)$ columnas su cuenta difiere de la duración del tramo en $\le 2B\sqrt u$ (ampliando la constante para marcas en las puntas). No hay fuente en $F^I$. Así para los tres destinos, usando también el Poisson propio como minorante de los aumentos de OSBD,
$$
             \left|h_j^{r+\delta}(s)-h_j^{r+\delta}(0)-s\right|
                 \le E+C K B\sqrt u\le C_\alpha B^9\sqrt u .
                                                                    \tag{5}
$$
Usamos $\log^2(2+\ell)\le C_\alpha (\ell/u)^\alpha\sqrt u$ en el rango de (1). Los controles incluyen los límites izquierdos.

### 5. Dos huecos del comparador

La primera prueba de §4 da por intercambio en el modelo libre
$$
       F_i(0)-F_{i-1}(0)\le F_i^I(0)-F_{i-1}^I(0),
                       \qquad i=-1,0.                            \tag{6}
$$
En efecto el camino hacia $i$ desde la fuente y el de $F^I$ hacia $i-1$ deben cruzarse por el orden de las puntas. El primero parte a la izquierda de todos los orígenes permitidos del segundo. Se expande cada avance libre en pasos contiguos sin premio y se intercambian los sufijos en un contacto en una columna interior, conservando los dos precios iniciales. Si el contacto está a la hora de una marca, se lee el camino en la malla ordenada de instantes antes y después de cada cobro, con los pasos de columna permitidos en cada corte. Los cobros que efectivamente usan las dos trayectorias se mantienen con multiplicidad en la suma. La cola del camino procedente de la fuente ya no usa esa fuente después de entrar en las columnas del otro camino.

En $V_u$ y $R_{-1}(u)>0$, cada uno de los dos gradientes $\eta_{-1},\eta_0$ de la pendiente mayor fue estrictamente positivo justo antes de alguna marca en $(0,u]$. Por (5), en el acierto $G\cap J$ esto obliga a
$$
        h_i^{r+\delta}(0)-h_{i-1}^{r+\delta}(0)
                                 \le C_\alpha B^9\sqrt u
                           \qquad(i=-1,0).
$$
Por (4) y (6) los dos huecos correspondientes de $F$ están entre cero y $C'_\alpha B^9\sqrt u$. En la ley marginal de $F$ el costo es, por §2,
$$
            \le C_\alpha \lambda^2 B^{18} u
                            = C_\alpha B^{22}/A .                 \tag{7}
$$
Se usó $\Pr(Y\le v)\le (1+v)\lambda$. Este suceso sobre $F$ es independiente de $U$, no se condiciona en $G$ ni en $J$ al evaluar su costo. Por (5) y la tercera prueba de §4, $R_0(u)\le C_\alpha B^9\sqrt u$. En consecuencia por (2) y (7) el término de (1) sobre $G\cap J$ se acota por
$$
                        C_{\alpha,p}\frac{B^{24+9p}}{A\sqrt N}.
$$

En la parte de $V_u$ excluida, por (2) y la independencia de $U$ respecto de $J$ la probabilidad es $\le C_q B^{-q}/\sqrt N$ a orden arbitrario. Para los momentos del factor de (1) se usa Cauchy–Schwarz con (3) a orden $2p$. El costo es $\le C_q A^{p/2} B^{-q/2}/\sqrt N$. Se elige $\alpha(24+9p)<\epsilon$ y después $q$ suficientemente grande. Esto demuestra (1).

La comparación de huecos con fuente retoma el mecanismo de [05, §4] y [M, lema 5.2]. Se dio el balance directamente para el modelo libre y se usaron [113], [226]–[228] para los demás controles. No se ha supuesto una ley geométrica para los gradientes de OSBD. El factor $N^{-1/2}$ al multiplicar (7) por la cota de $U$ procede de la localización relativa, y en ningún paso se condicionó el producto geométrico en una discrepancia contemporánea.

---

<a id="capitulo-232"></a>

## [232] Un retorno temporal microscópico, la intensidad y la raíz de las brechas cortas

Se identifica la ley de la próxima brecha y de su pago final en la ley de Palm temporal por evento. Se determina el primer término de la intensidad y la porción del momento logarítmico que proviene de escalas anteriores a $\ell$.

### 1. Resultados

Sean $P_t^\circ,p_t$ la ley por evento de transferencia positiva y su intensidad en la columna cero en [225]. Usamos $\ell,N\to\infty$, $H=\ell N$, $N=2\ell/\delta^2\le\ell^\nu$. Sea $G$ el tiempo hasta el evento siguiente y $Y$ la masa transferida en ese evento. Para una referencia, tomemos dos Poisson independientes de tasa uno $P,Q$ iniciados en cero y definamos
$$
 \begin{split}
    \tau&=\inf\{s>0:P(s)-Q(s)=2\},\\
    L&=\inf\{s>\tau:Q(s)>Q(\tau)\},\qquad
    J=1+P(L)-P(\tau).
 \end{split}                                                        \tag{1}
$$
Se tiene $L\stackrel{\rm ley}=\tau+\operatorname{Exp}(1)$ con el sumando exponencial independiente de $\tau$ y $\Pr(J=k)=2^{-k}$ para $k\ge1$. Se especifica en (1) la dependencia entre $L$ y $J$.

Con constantes que pueden depender de $\nu$,
$$
 \begin{split}
   d_{\rm TV}\big(\operatorname{Ley}_{P_t^\circ}(G,Y),
                                 \operatorname{Ley}(L,J)\big)
                                  &\le C\ell^{-1/8},\\
   |P_t^\circ(G>u)-\Pr(L>u)|
              &\le C u^{-1/2}(u/\ell)^{1/8}\quad (1\le u\le\ell).
 \end{split}                                                       \tag{2}
$$
Y para $\Delta v=v(r+\delta)-v(r)$,
$$
       p_t=\frac{\Delta v}{2}\big(1+O(\ell^{-1/16})\big)
           =\frac{1+O(\ell^{-1/16}+N^{-1/2})}{\sqrt{2H}} .         \tag{3}
$$
En particular el número medio de unidades por evento tiende a dos. Para la media de la raíz hasta la escala de una columna se obtiene
$$
   \mathbb E^\circ_t[\sqrt G\,\mathbf1_{\{G\le\ell\}}]
                                 =\frac{\log\ell}{\sqrt\pi}+O(1). \tag{4}
$$
En unidades de [230] se multiplica (4) por $p_t\sqrt H$. Con el factor exacto $\sqrt H\,\Delta v/2$ en lugar de $p_t\sqrt H$ el error sigue siendo acotado. Con el factor límite $1/\sqrt2$ la sustitución puede costar además $O(N^{-1/2}\log\ell)$ por (3).

### 2. Ley de referencia

La caminata de saltos $+1,-1$ con tasas unitarias es simétrica. Por reflexión a la primera visita a dos y condicionando en el número de saltos se tiene
$$
        \Pr(\tau>u)=\Pr(-2\le P(u)-Q(u)\le1)
                         =\frac{2}{\sqrt{\pi u}}+O(u^{-3/2})
                                                \qquad (u\ge1).
$$
En efecto los caminos que tocan dos y terminan en $k<2$ se corresponden con los que terminan en $4-k>2$. Para $|k|\le2$ el término puntual se escribe
$$
   \frac1{2\pi}\int_{-\pi}^{\pi} e^{-2u(1-\cos t)}\cos(kt)\,dt
                     =\frac1{\sqrt{4\pi u}}+O(u^{-3/2}).
$$
La diferencia con el integrando gaussiano se acota por $C(t^2+u t^4)e^{-c u t^2}$ en ese intervalo y fuera de él se integra la cola gaussiana. Esto da también la finitud de $\tau$. Por la propiedad de Markov fuerte en $\tau$ se obtienen las dos afirmaciones de ley posteriores a (1), contando las marcas de $P$ antes de la primera nueva de $Q$. Al integrar sobre la exponencial, separando sus valores mayores que $u/2$ y usando el teorema del valor medio para el término principal en el resto, se sigue
$$
                 \Pr(L>u)=2/\sqrt{\pi u}+O(u^{-3/2})\quad(u\ge1).
                                                                    \tag{5}
$$
En particular ninguna de estas leyes requiere datos estacionarios de columnas anteriores.

### 3. Terminar la masa presente

En cada evento real de transferencia $\sigma$ en la columna cero llamamos $C_\sigma$ a la condición $\omega_0(\sigma)=0$ **después** de la actualización, y $G_\sigma$ a su brecha siguiente. En ese punto construimos $L_\sigma,J_\sigma$ como en (1) con los incrementos futuros de los relojes de $-1,0$ en ese orden. Por el futuro fresco tienen la ley de (1), independiente del pasado hasta $\sigma$ en la observación por evento. En efecto se pueden enumerar los eventos en una ventana determinista como tiempos de parada sucesivos y aplicar Markov fuerte a cada uno antes de sumar y dividir por la intensidad. Ello funciona también con una condición sobre el pasado del evento incluido el estado justo posterior.

Usamos $p=p_t$ en esta prueba y escribimos $C$ con subíndice $0$ para la condición en el evento de observación de Palm. Distingamos la constante genérica $C$ de esa condición. Para $1\le w\le\ell$, en un intervalo de longitud $w$ a lo sumo un evento cumple $C_\sigma$ a menos que haya también una transferencia desde la columna anterior en ese intervalo. En efecto después del primero hay que reponer masa en cero. En particular dos de esos eventos exigen $V_w$ y $R_{-1}(w)>0$ en la notación de [231]. La cuenta total de eventos está acotada por $R_0(w)$. Se deduce por [229, (1)] y [231, (1)] a $\epsilon=1/8$ que
$$
   wp P_t^\circ(C_0)
          \le C\sqrt{w/H}+ C\frac{\sqrt w}{\sqrt N}(w/\ell)^{7/8}.
$$
Dividiendo, con $p\asymp H^{-1/2}$ y $w=\sqrt\ell$, obtenemos
$$
                        P_t^\circ(C_0)\le C\ell^{-3/16}.          \tag{6}
$$
Para los eventos que además tienen $G_\sigma>u$, $1\le u\le w$, su cuenta en el intervalo es a lo sumo $1+w/u$. Por la misma necesidad de reponer masa después del primero,
$$
  wp P_t^\circ(C_0,\ G>u)
           \le C\sqrt{w/H}+C\frac{1+w/u}{\sqrt N}(w/\ell)^{7/8}.
$$
Con $w=u(\ell/u)^{1/4}$, dividiendo por $wp$ y multiplicando por $\sqrt u$, los términos cuestan a lo sumo $C(u/\ell)^{1/8}$ y $C(u/\ell)^{5/32}$. Así
$$
          P_t^\circ(C_0,\ G>u)
                     \le C u^{-1/2}(u/\ell)^{1/8}.                \tag{7}
$$

### 4. Comparar el primer pago

Si falla $C_\sigma$, hasta el evento siguiente la masa en cero se mantiene positiva. En efecto sólo puede disminuir cuando hay transferencia. En $\sigma$ el gradiente de la pendiente mayor se reinicia en $-1$ por [229]. El siguiente pago positivo de exceso en esa pendiente es por tanto el siguiente evento de transferencia. Con sólo los pagos de una unidad procedentes de $-1$, el primer exceso ocurre en $L_\sigma$ unidades de tiempo desde $\sigma$, con cantidad $J_\sigma$. Antes de la primera llegada a dos, la diferencia de cuentas antes de una marca de cero es a lo sumo uno. Después de llegar a dos la primera marca de cero encuentra gradiente previo al menos uno. El exceso adicional que pueda llegar de $-1$ sólo adelanta la primera ocasión de pago. Luego
$$
           G_\sigma\le L_\sigma\qquad\text{si falla }C_\sigma .
$$
Si el reloj de $-1$ no pagó ningún exceso entre ambos eventos, se tiene igualdad, y si además falla $C_{\sigma+G_\sigma}$ se transfiere toda la cantidad $J_\sigma$. Para ver lo último, cuando hay pago positivo del gradiente mayor y el menor es no negativo quedan los dos en $-1$. Por tanto si queda masa, el gradiente menor no pagó exceso.

Para $1\le w\le\ell/2$, en la ley de Palm la probabilidad de que haya un exceso procedente de $-1$ dentro de los $w$ tiempos siguientes se acota por
$$
         \frac{1}{wp}\mathbb E\left[
               R_0(2w)\mathbf1_{V_{2w}}\mathbf1_{\{R_{-1}(2w)>0\}}
                                     \right]
                          \le C(w/\ell)^{3/8}.                    \tag{8}
$$
Se sumó sobre los eventos de $(0,w]$ y se utilizó [231]. Por invariancia de Palm al pasar al evento siguiente, la probabilidad de $C_{\sigma+G_\sigma}$ en la observación por evento es la de (6). Para esta invariancia basta sumar una prueba acotada en los puntos de un intervalo y en sus sucesores. Las sumas difieren a lo sumo en dos términos de borde y las medias, divididas por la longitud y por $p$, son las dos medias a comparar por estacionariedad. Se hace crecer la longitud, usando la existencia de puntos a ambos lados de [224].

Se acoplan así $(G,Y)$ y $(L,J)$ bajo $P_t^\circ$ con fallo a lo sumo la suma de dos veces (6), (8) y $\Pr(L>w)$. Con $w=\sqrt\ell$ se obtiene la primera línea de (2), incluso con $O(\ell^{-3/16})$.

### 5. Precisión de la cola de la brecha siguiente

La desigualdad superior para $P_t^\circ(G>u)$ sigue de $G\le L$ fuera de $C_0$ y (7). Para la inferior necesitamos estimar la frecuencia de eventos $\sigma$ con
$$
             C_\sigma^c,\qquad G_\sigma\le u<L_\sigma .
$$
Supongamos $1\le u\le\ell/2$ y contemos esos eventos en $(0,u]$. Exigen un exceso en $-1$ entre $\sigma$ y $\sigma+G_\sigma$ pues de lo contrario el primer pago estaría en $L_\sigma$. De los eventos contados **anteriores** al primer exceso de $-1$ en $(0,2u]$ hay a lo sumo uno. En efecto el siguiente evento de cero debe ser posterior a ese exceso. La esperanza de esta parte cuesta por [231]
$$
             \Pr(V_{2u},R_{-1}(2u)>0)
                         \le C N^{-1/2}(u/\ell)^{7/8}.
$$
Para los restantes conservamos sólo las condiciones de que ya hubo un exceso de $-1$ desde el comienzo del intervalo y de que $L_\sigma>u$. La primera se conoce en la parada. Por independencia del futuro y (5), la media de su cuenta se acota por
$$
    \Pr(L>u)\mathbb E\big[R_0(u)\mathbf1_{V_u}
                          \mathbf1_{\{R_{-1}(u)>0\}}\big]
                  \le C N^{-1/2}(u/\ell)^{7/8}.
$$
No se ha supuesto independencia entre los incrementos futuros empleados para paradas diferentes. Dividiendo estas dos cotas por $up$ se obtiene el costo $C u^{-1/2}(u/\ell)^{3/8}$. Para los eventos con $C_\sigma$ y $L_\sigma>u$, la probabilidad de Palm es $P_t^\circ(C_0)\Pr(L>u)$ por la misma independencia a partir de la parada. Junto con (6) esto da la otra desigualdad de la segunda línea de (2). Para $\ell/2<u\le\ell$ bastan (5) y [230, (1)].

### 6. Intensidad y raíz

La ley del pago final $Y$ es también la del pago en el punto de muestreo, por la invariancia de §4. Para cada $q>1$ fijo, se tiene $\mathbb E_t^\circ Y^q\le C_q/p$ por compensación como en [225, §1], pues la cantidad transferida en una marca está acotada por la parte positiva del gradiente mayor, con momentos ordinarios acotados por [216, (2)]. Bajo el acoplamiento de §4, Hölder en el fallo da
$$
             |\mathbb E_t^\circ Y-2|
             \le C_q p^{-1/q}(\ell^{-1/8})^{1-1/q}
             \le C_\nu \ell^{-1/16}
$$
tomando $q$ grande según $\nu$, por $p^{-1}\le C\sqrt{\ell N}$ y $N\le\ell^\nu$. Se usó $\mathbb E J=2$. De $\Delta v=p\mathbb E_t^\circ Y$ y [225, §1] resulta (3).

Finalmente la media truncada de (4) es
$$
     \frac12\int_0^\ell u^{-1/2} P_t^\circ(G>u)\,du
                           -\sqrt\ell\, P_t^\circ(G>\ell).
$$
El segundo término se acota por [230]. En $[1,\ell]$, (2) permite sustituir la cola por (5) a costo $O(1)$ ya que $\int_1^\ell (u/\ell)^{1/8}du/u$ está acotada. El tramo inicial cuesta a lo sumo uno. Esto prueba (4). Las fórmulas no identifican aún la parte de la raíz correspondiente a $\ell<G<H$.

La prueba se basa en las observaciones por evento de [225] y las cotas [229]–[231]. En particular no se tomó una ley de Palm de pendiente única de la carpeta superior ni se supuso que los puntos de transferencia constituyan un proceso de renovación.

---

<a id="capitulo-233"></a>

## [233] Tres caminos disjuntos hacia una ventana estrecha en una franja determinista

Se acota un suceso de los relojes que no especifica los precios de entrada. Los dos caminos exteriores se sustituyen por óptimos entre puntas deterministas antes de prohibir los contactos en el límite.

### 1. Resultado

Usamos $K,\ell\to\infty$, $K\le\ell^\nu$, $\nu\ge1$ fijo, $W=2K^{2/3}$, $T=\ell K$ y $S=\sqrt\ell K^{1/3}$. Sean $0<\lambda<1/2$ y $D=\lambda^{-\zeta}$, para una $\zeta>0$ que se fija abajo. A tiempo cero se da una ventana de radio $D W$ centrada en $i_0$ real. A tiempo $bT$, $1/2\le b\le1$ determinista, se da otra de radio $D\lambda^2 W$ centrada en $i_0+b K$. Se admiten desplazamientos deterministas de los dos tiempos por una misma constante.

Para cada $0<\epsilon<1$ se puede escoger $\zeta>0$ de modo que para $\lambda$ suficientemente pequeña y **después** $K,\ell$ suficientemente grandes según $\lambda,\epsilon,\nu$,
$$
 \Pr\left\{\begin{array}{l}
     \text{existen tres óptimos de semilla entre esas ventanas}\\
     \text{con posiciones disjuntas dos a dos en toda la franja}
       \end{array}\right\}\le \lambda^{3-\epsilon}.              \tag{1}
$$
Cada uno maximiza entre sus propias puntas y se permiten empates y elecciones con los relojes. La disjunción se exige también en las puntas y con ambas lecturas laterales de las marcas. Se pueden incluir factores constantes prefijados en los dos radios. La cota no tiene un prefactor dependiente del número de columnas.

### 2. Una ventana inicial grande en el paisaje

Primero, en el paisaje dirigido, para $D=\lambda^{-\zeta}$ y duración $b$ como arriba, la probabilidad de tres geodésicas disjuntas en el **abierto** entre ventanas de radios $2D,2D\lambda^2$ centradas en cero se acota por
$$
                C D^{9/2}\lambda^3\log^C(2/\lambda)
                       +C\lambda^{10} .                           \tag{2}
$$
Se supone $0<\zeta<1/10$ y $\lambda$ suficientemente pequeña. En efecto tomamos sólo el último tramo de duración $h=D^{-3}/8$. Desde la punta final se cambia a unidades $h,h^{2/3},h^{1/3}$ en tiempo, espacio y altura. La duración total en esas unidades es $b/h$ y las pendientes de las rectas entre las puntas son acotadas por $4D h^{1/3}/b$. Las posiciones finales en esas unidades son de módulo $\le C D^3\lambda^2$. Por [191, (1)] en la orientación hacia atrás, con fallo $\le C\lambda^{10}$ todas las posiciones a distancia $h$ del final en el tiempo original tienen módulo $\le C\log^{2/3}(2/\lambda)$ en las nuevas unidades.

En el tramo final las tres restricciones son geodésicas por aditividad de la acción. Aplicamos [204, (1) y §3] con $k=3$, parámetro pequeño $C' D^{3/2}\lambda$ y parámetro de ventana grande igual a uno, absorbiendo el logaritmo en los anchos como allí. En detalle, a $\lambda$ fija el compacto para la simulación de [204, §2] es fijo. En [203, (1)] el parámetro logarítmico es comparable con $\log(2/\lambda)$ y con exponente fijo absorbe el ancho $C\log^{2/3}(2/\lambda)$ de la ventana grande. Se usa la inversión de las dos ventanas permitida en [204]. La disjunción en el abierto basta por el recorte en las dos puntas de esa prueba. Resulta (2) con $m=3$ en el exponente de [204]. No se pagó un número de celdas dependiente de $D$ en la franja larga.

### 3. Reemplazo de los exteriores en los relojes

Tomamos la menor columna de cada ventana y conectamos ambas por el óptimo de posiciones mínimas, cuando hay acceso. Hacemos lo mismo con los dos máximos y la trayectoria de posiciones máximas. En el suceso de (1) hay acceso para ambos salvo error que tiende a cero, por [209, (2)] para las ventanas compactas a $\lambda$ fija. Las dos elecciones son deterministas como funciones de los relojes, una por pareja. En caso de varias listas que produzcan las mismas posiciones extremas usamos un orden boreliano de las listas. Como en [227, §2], quitar marcas no cobradas por el elegido no le quita la condición de elegido.

Por orden de los extremos, el camino inferior queda débilmente a la izquierda de cualquier óptimo entre las ventanas, y el superior débilmente a la derecha. En efecto una inversión de posiciones permitiría intercambiar en los dos encuentros que la rodean y violaría la extremalidad. Se permite que uno de los encuentros esté en la punta común. El mínimo y el máximo de dos óptimos entre las mismas puntas se realizan por intercambio entre contactos. En (1) las tres trayectorias originales tienen orden estricto fijo por los pasos unitarios y la ausencia de marcas simultáneas. Si conservamos la intermedia, esa trayectoria y las dos elecciones exteriores son todavía estrictamente disjuntas. En particular, en cada uno de los tres pares al menos un miembro es una de las dos elecciones a extremos deterministas. Dos caminos disjuntos en posiciones no pueden cobrar una marca común.

### 4. Paso al límite a razón fija

Fijemos $\lambda$ y consideremos cualquier sucesión de tamaños admisibles. Por traslación podemos suponer $|i_0|\le1$. Extraemos $b\to b_*\in[1/2,1]$. Trabajamos con la indicadora de (1) incluyendo el acceso de §3 y en el valor uno seleccionamos los tres caminos de §3. La selección de testigos se hace sobre conjuntos finitos medibles a tamaños fijos, y en el valor cero se pueden poner tres curvas constantes. Parametrizamos linealmente el tiempo por $[0,1]$, restamos el avance nominal y dividimos las posiciones por $W$, interpolando en una malla determinista de paso $\le1/K$.

Las tres curvas son ajustadas conjuntamente con el paisaje de [209]. Para verlo, se toman las coordenadas exactas de cada punta y se aplica [209, §3] con déficit cero en un compacto fijo según $\lambda$. Con fallo que tiende a cero, cada una de las tres curvas y la versión escalonada correspondiente están a distancia uniforme tendiente a cero de una curva del paisaje con déficit tendiente a cero. Por [183, (4), (6)] dichas curvas tienen en ese compacto radios y módulos uniformemente controlados en probabilidad. Se obtiene ajuste asintótico en continuas. En todo límite conjunto de una subsucesión, cuando la indicadora es uno, los límites son geodésicas de duración $b_*$ entre las ventanas de §2. En efecto se puede realizar la convergencia en los espacios de curvas y de núcleos continuos de manera casi segura y pasar las sumas de cada partición racional usando las aproximaciones, extrayendo de nuevo para fallos sumables si es necesario. Para cada partición sus incrementos de tiempo son positivos y la convergencia del paisaje es en compactos. La continuidad da la condición de geodésica. En este paso no se exige unicidad entre puntas elegidas por los relojes.

Para un par, en esa rama del límite la coincidencia en algún intervalo interior de longitud positiva tiene probabilidad cero. Fijemos un intervalo racional compacto no trivial en el tiempo parametrizado. Por §3 un miembro del par proviene de una elección con puntas deterministas. Aplicamos [213, §5] a esa elección, con entrada en un solo sitio y $K'=bK$, $W'=b^{2/3}W$, $S'=b^{1/3}S$. Con probabilidad tan próxima a uno como se quiera podemos exigir para el tramo las restricciones de radio de esa nota y un piso $-C S'$ para el premio centrado del otro miembro. En efecto para el radio usamos el ajuste recién probado, y para el piso se aplica [209, (2)] entre las puntas del tramo, aleatorias pero en un compacto a duración acotada por abajo, con [183, (2)] y la optimalidad entre las propias puntas. El centrado en el tramo es el que usa el avance real.

Con esas restricciones, la probabilidad de que la distancia en el tramo sea $\le\eta W'$ sin cobros comunes tiende a cero en límite superior al hacer $\eta\downarrow0$ después del límite en los tamaños, por [213, §5]. No se requiere que el segundo miembro sea determinista. Una coincidencia de las curvas límite en el intervalo implica distancia reescalada tendiente a cero en una representación de la convergencia conjunta, pues el error de la interpolación respecto de las versiones escalonadas también tiende a cero en probabilidad. Equivalentemente se usa el abierto de distancia estrictamente menor que $\eta/2$ en las curvas interpoladas reescaladas por $W'$ y se paga aparte el error de interpolación. Después se retiran las restricciones de radio y piso. Agotando los intervalos racionales y los tres pares queda excluido todo intervalo común.

Por [Dauvergne, lema 3.3(2)](https://arxiv.org/pdf/2302.07802#page=25) y [lema 5.1](https://arxiv.org/pdf/2302.07802#page=46), ya comprobados en [215, §2], cualquier encuentro interior de dos geodésicas del paisaje implica un intervalo común de longitud positiva, simultáneamente para todas las geodésicas. Se concluye que los tres límites son disjuntos en el abierto. Por (2), la probabilidad límite superior de (1) se acota por el lado derecho de (2). Elegimos $9\zeta/2<\epsilon/2$ y luego $\lambda$ pequeño para que esa cota sea menor que $\lambda^{3-\epsilon}/2$. La extracción en toda sucesión prueba (1), con uniformidad en $b$ y las traslaciones.

### 5. Comparación y dependencias

Consultamos los caps. 189 y 190 §§1–2 del tomo IX, `../avances/objetivo_2/manuscrito_unidades.md`, `cbb0d2d5999dbbb7`, dictámenes favorables en `../avances/objetivo_2/unidades/revision.md`, `e23b126057749b63`, §§1–2 y 10, consulta del 14 de diciembre. Allí 189 suministra una cota para las dos ventanas desiguales. Aquí se prueba (2) directamente desde [204] al acortar el tramo. No se usa 189 como prueba de [204] ni de su extensión. En 190 §2 se comparan elegidos para tres entradas con destinos posiblemente aleatorios. La sustitución de §3 permite aplicar la variante de un destino de [213] a **cada par**, obteniendo (1) para todo el conjunto de óptimos. La prueba usa sólo una razón fija en el paso de los relojes al paisaje y no afirma por sí sola uniformidad cuando $\lambda$ varía con el tamaño.

---

<a id="capitulo-234"></a>

## [234] Tres ramas disjuntas hasta una escala variable

Se itera [233] hacia un intervalo del tiempo final. La contracción de los radios se obtiene de estimaciones de puentes entre dos ventanas y de independencia entre intervalos alternados.

### 1. Resultado

Sean $K,\ell$ y las unidades $T=\ell K$, $W=2K^{2/3}$ como en [233], $K\le\ell^\nu$ para un grado fijo $\nu\ge1$. Escribimos $i(u)=i_0+Ku$ para la columna nominal a tiempo $Tu$, con $i_0$ real determinista. Para cada $0<\epsilon<1$ hay $a>0$ tal que si $0<r<1/2$ y $K\ge r^{-10}$, se cumple
$$
 \Pr\left\{\begin{array}{l}
  \text{hay tres óptimos de semilla hasta }T\text{ con orígenes}\\
  \text{a distancia }\le r^{-a}W\text{ de }i(0)
       \text{ y destinos a distancia}\\
  \le r^{2-a}W\text{ de }i(1),\text{ disjuntos dos a dos en posiciones}\\
  \text{en todo el tramo }[0,T(1-r^3)]
                 \end{array}\right\}\le C_{\epsilon,\nu} r^{3-\epsilon}.
                                                                    \tag{1}
$$
Se pueden incluir factores constantes en ambos radios ajustando la constante. No se imponen precios a las puntas ni se fija regla de desempate. El intervalo de disjunción incluye ambos extremos y las dos lecturas en las marcas. En particular se acota la probabilidad de tres antepasados distintos a tiempo $T(1-r^3)$ entre los caminos **inferiores** hacia una misma punta desde cualesquiera entradas en la ventana. Si dos elegidos de ese tipo coinciden antes de ese tiempo, desde la coincidencia hacia el destino común siguen el mismo sufijo mínimo entre sus propias puntas, por sustitución del sufijo y minimalidad, aun si sus precios de entrada son diferentes.

### 2. Una banda preliminar hasta el último corte

Primero tomamos $\lambda=2^{-J}$ con $J$ entero grande pero fijo y $r=\lambda^m$ con $m$ entero. Sea $n=3Jm$. Usamos los cortes
$$
      u_l=1-2^{-l},\qquad K_l=2^{-l}K,\qquad W_l=2 K_l^{2/3}
                          \qquad(0\le l\le n).
$$
Tenemos $K_n\ge r^{-7}$ y $W_n=r^2 W$. Si $\pi$ es un óptimo de semilla entre las ventanas de §1, escribimos
$$
                       q_l=\frac{|\pi(Tu_l)-i(u_l)|}{W_l}.
$$
Tomamos $0<a<1/10$. Con fallo $\le C_p r^p$ para todo $p$ fijo,
$$
                  \max_{0\le l\le n} q_l\le C_0 r^{-a}            \tag{2}
$$
para **todos** esos óptimos. El mismo resultado vale para una lista $0,\ldots,n$ con $2^{-n}$ entre $r^3$ y un múltiplo fijo de $r^3$.

En efecto aplicamos [226, (1)] al tramo entre $Tu_l$ y $T$, en la mitad, con radios $C_0 r^{-a} W_l,r^{-a}W_n$ y parámetro $D=r^{-a}$. Para $r$ pequeño la diferencia de radios es $\le K_l/2$ por $K_l\ge r^{-7}$. Dividiendo la nueva cota por $W_{l+1}$ se obtiene
$$
        q_{l+1}\le\left(2^{-1/3}(C_0+1)+C 2^{2/3}\right)r^{-a}
                                                     \le C_0 r^{-a}
$$
para $C_0$ fijo suficientemente grande, siempre que $q_l\le C_0 r^{-a}$. Se usa que cada tramo del óptimo maximiza entre sus propias puntas. El inicio es inmediato. Para los radios con factores fijos se cambia el uno en la expresión y se ajusta $C_0$. Unimos $O(\log(1/r))$ fallos de potencia arbitraria eligiendo el orden en [226] según $a,p$. Se usa el resultado para $r$ suficientemente pequeño, cuando los tamaños de todos los tramos superan los umbrales de esa nota.

### 3. Una cota local del radio normalizado

Para $1\le l<n$ usamos sólo los relojes de $[Tu_{l-1},Tu_{l+1})$. El avance nominal del puente vale $3K_l/2$ y la fracción de tiempo hasta $Tu_l$ vale $2/3$. Centramos las ventanas sobre $i$ en los extremos de ese intervalo, con radios $jW_{l-1}$ y $kW_{l+1}$, para enteros $0\le j,k\le\lceil C_0r^{-a}\rceil$. La diferencia de radios es $\le3K_l/4$ para $r$ suficientemente pequeño. Hay una variable $U_l\ge1$ tal que en **todos** estos puentes y para todos los óptimos con esas puntas
$$
 |\pi(Tu_l)-i(u_l)|\le
 \tfrac13 jW_{l-1}+\tfrac23 kW_{l+1}
                 + U_l W_l (1+j+k)^{1/2},\qquad
            \Pr(U_l>z)\le C_p z^{-p}\quad(z\ge1).                \tag{3}
$$
Tomamos el máximo de uno y de los excesos normalizados de la primera desigualdad, omitiendo los pares sin acceso. Se aplica [226, (1)] con parámetro proporcional a $z(1+j+k)^{1/2}$, aumentando el orden a más de $\max(4,p)$ para sumar sobre los enteros. Para $z$ acotado se amplía la constante. Los $U_l$ de una misma paridad son independientes.

En (2) aplicamos (3) con los enteros superiores de $q_{l-1},q_{l+1}$. Queda
$$
 q_l\le \tfrac{2^{2/3}}3 q_{l-1}
        +\tfrac{2^{1/3}}3 q_{l+1}
        +C+C U_l\sqrt{1+q_{l-1}+q_{l+1}} .
$$
La suma de los dos coeficientes es estrictamente inferior a uno. Por Young aumentamos un poco cada uno, con suma aún $\theta<1$, dejando un resto $C U_l^2$. Formamos la matriz no negativa de esos coeficientes en los vecinos, con filas cero en los bordes. Su potencia de orden $k$ tiene norma de filas $\le\theta^k$ y entradas cero para $|l-i|>k$. Iterando hasta infinito con (2) en ambas fronteras se sigue
$$
     q_l\le C_1\left(r^{-a}(\theta^l+\theta^{n-l})+
                        \sum_{i=1}^{n-1}\theta^{|l-i|}U_i^2\right).
                                                                    \tag{4}
$$
La cota vale simultáneamente para todas las trayectorias del enunciado.

### 4. Cantidad de franjas con radio grande

Fijamos $\epsilon_0,\beta>0$ con $(3-\epsilon_0)(1-\beta)>3-\epsilon/2$. Tomamos $\zeta$ de [233] para $\epsilon_0$, $D=2^{J\zeta}$. Agrupamos los índices en $m$ franjas $[3Jk,3J(k+1)]$. Llamamos buena una franja si para ambos extremos el lado derecho de (4) es $\le D$.

En primer lugar, el término de los bordes vale $\le D/2$ salvo en índices a distancia $\le C(1+a Jm)$ de alguno de ellos. Se pierden a lo sumo $C'(1+am)$ franjas. Se elige $a$ suficientemente chico y luego $m$ suficientemente grande para que esto sea $\le\beta m/2$. Las constantes de (4) son independientes de $a$ en $(0,1/10)$ para $r$ suficientemente pequeño.

En segundo lugar, sea $M=c D$ con $c>0$ tan pequeño que $C_1 c\sum_{j\in\mathbb Z}\theta^{|j|/2}<1/2$. Para que la suma en (4) contribuya más de $D/2$ en un índice $l$ de la lista de extremos es necesario algún $U_i^2>M\theta^{-|l-i|/2}$. Cada $i$ puede afectar a lo sumo
$$
      Y_i=\mathbf 1_{\{U_i^2>M\}}
           \left(1+\frac{C_\theta}{J}\log(U_i^2/M)\right)
$$
índices de la lista, por el paso $3J$. Cada índice afecta a lo sumo dos franjas.

Para $B>0$ fijo y $J$ suficientemente grande, (3) implica
$$
                 \mathbb E\exp(B J Y_i)\le 1+e^{-J}.               \tag{5}
$$
En efecto el exceso sobre uno se acota por
$e^{BJ}\mathbb E[(U_i^2/M)^h]$ con $h\ge B C_\theta$ y $h\zeta\log2>B+2$. Se fija $h$ antes de aumentar $J$. Si $\sum_i Y_i>\beta m/4$, alguna paridad suma más de $\beta m/8$. Por independencia en esa paridad y (5), el costo es a lo sumo
$$
                  2\exp(-BJ\beta m/8+3Jm e^{-J}).
$$
Primero elegimos $B$ según $\beta$ para que esto sea $O(r^6)$ tomando $J$ grande. Con el fallo de (2) del mismo orden, hay al menos $(1-\beta)m$ franjas buenas.

### 5. Tres caminos en las franjas

Para $l=3Jk$, $h=l+3J$, definimos el evento de tres óptimos de semilla disjuntos de $Tu_l$ a $Tu_h$ entre ventanas centradas en $i(u_l)$ e $i(u_h)$ de radios $D W_l,D\lambda^2 W_l$. Estos eventos tienen ventanas deterministas y son independientes entre sí. Por [233, (1)] con $b=1-\lambda^3$, su probabilidad es $\le\lambda^{3-\epsilon_0}$, pues $K_l\ge r^{-7}$, $K_l\le\ell^\nu$ y se toma $r$ pequeño **después** de fijar $J$.

Bajo (2), si existe la terna de §1, en cada franja buena se cumple el evento recién definido, por restricción a las puntas propias y (4). Sin condicionar en el conjunto de franjas buenas, la probabilidad de (1) queda acotada por
$$
        C r^6+2^m\lambda^{(3-\epsilon_0)(1-\beta)m}
                                             \le C r^{3-\epsilon},
$$
para $J$ suficientemente grande. Para los $m$ acotados se amplía la constante.

Dado $r$ arbitrario pequeño se toma $r'=\lambda^m$ con $r\le r'<r/\lambda$. Usamos para $r$ el exponente $a/2$ en ambos radios. Para $r$ pequeño $r^{-a/2}\le (r')^{-a}$ y $r^{2-a/2}\le (r')^{2-a}$. La disjunción exigida hasta $T(1-r^3)$ implica la exigida hasta $T(1-(r')^3)$ y la hipótesis de tamaño también se conserva. El factor $\lambda^{-(3-\epsilon)}$ queda en la constante. Esto completa (1), también con factores fijos en los radios.

### 6. Procedencia y alcance

Se adaptan la contracción y la cuenta de índices del tomo VIII, caps. 179 §3 y 180 [DFS], versión 9566b0e75bf78ac0, y la iteración a un solo lado del tomo IX, cap. 190 §§2–3 [DFU], cbb0d2d5999dbbb7. Dictámenes favorables para las hipótesis de esas líneas en VIII, §§8 y 14 [DFS], c6c8b8635ce08111, y IX, §§1–2 y 10 [DFU], e23b126057749b63. La resta de forma en direcciones interiores se sustituye por [226, (1)] con parámetros polinómicos. El estimador (3) se construye en el propio tramo de relojes. La terna de [233] puede elegirse una vez vistos los relojes. No se invoca la cota de tres ramas de la otra línea ni una tasa de convergencia de [233] en función de $\lambda$.

---

<a id="capitulo-235"></a>

## [235] Cuántas veces cambia un antepasado en una lista de destinos

Contamos en los propios relojes y simultáneamente para todas las entradas de una ventana. No hace falta una estimación interior del número de ramas.

### 1. Resultado

Escribimos $T=\ell K$, $W=2K^{2/3}$ con $K\le\ell^\nu$ para $\nu\ge1$ fijo. Sean $C_0\ge1$, $0<\epsilon<1$, $p\ge1$ fijos. Hay $0<a<1/10$ y $A\ge10$ tales que para $0<q<1/2$, $K\ge q^{-A}$, vale la siguiente propiedad salvo fallo de probabilidad $\le C q^p$. El centro $i_0$ es real determinista. Se consideran dos intervalos de columnas
$$
       I=\{|i-i_0|\le C_0 q^{-a} W\},\qquad
       I'=\{|j-i_0-K|\le C_0 W\}.
$$
Para **toda** entrada de precios en $\mathbb R\cup\{-\infty\}$ sobre $I$ se lleva a cada destino accesible de $I'$ un óptimo inferior. El número de posiciones distintas a tiempo $T-s$, $s=q^3T$, en esa lista es a lo sumo
$$
                     C q^{-2-\epsilon}
                   \big(1+q^{4a}\log^2 K\big)^{5/3}.               \tag{1}
$$
Por lo tanto para $K\le q^{-B}$, $B$ fijo arbitrario, es $\le C_B q^{-2-\epsilon}$. La constante de probabilidad y las demás constantes pueden depender de $C_0,\epsilon,p,\nu$. Se puede reducir $a$ ajustando las constantes. También vale con el óptimo superior. Las entradas, los subconjuntos de destinos y las listas de entradas se pueden elegir después de ver todos los relojes.

Por óptimo inferior entendemos el mínimo en posiciones entre las cadenas de premio total máximo, donde el premio suma el precio inicial y los cobros. Se usan los cortes de [59, §2], con ambos lados en marcas. Con estos datos finitos el mínimo existe por intercambio de tramos. En efecto ante una inversión de orden que termine en encuentro se pueden permutar los prefijos hasta el encuentro, incluyendo el precio de partida. Ambos prefijos maximizan con la misma entrada al punto común y tienen el mismo valor. Entre encuentros se intercambian tramos de igual premio. Esto permite seguir el mínimo de dos óptimos hacia una misma punta y después iterar sobre la familia finita. Los precios $-\infty$ no participan. Si la lista es vacía su cuenta vale cero.

Para dos destinos ordenados los elegidos inferiores son ordenados en cada instante. Si hubiera inversión, habría encuentro posterior y al punto de encuentro ambos seguirían el mismo prefijo inferior. La afirmación sobre el prefijo se debe a que sustituirlo por uno mejor o de igual premio más bajo contradice la elección. Por la misma razón, si las posiciones en $T-s$ son distintas, los dos permanecen disjuntos en posiciones en $[T-s,T]$. Esto incluye la lectura posterior a una marca y excluye un cobro común. Cada tramo de un elegido es inferior entre óptimos de semilla con sus propias puntas, por sustitución. Estas propiedades valen también con el máximo en posiciones, usando los prefijos superiores.

### 2. Ventanas en el último tramo

Usamos $a>0$ tal que $23a/3<\epsilon$, que se puede disminuir. Los cálculos son para $q$ suficientemente pequeño, ya que para $q$ separado de cero se puede hacer trivial la cota de fallo. Partimos $I'$ en $O(q^{-2})$ intervalos de radio $\le q^2 W$, con centros $x$ deterministas. Ponemos
$$
        K_*=q^3 K,\qquad W_*=q^2 W,\qquad
        S_*=\sqrt\ell K_*^{1/3},\qquad
        J=\lceil q^{-4a}+\log^2 K\rceil .
$$
Para cada intervalo todos los óptimos de semilla desde $I$ a ese intervalo están a tiempo $T-s$ dentro del radio $C q^{-a} W_*$ de $x-K_*$ salvo costo de cualquier potencia de $q$. Para verlo usamos como centro al inicio $x-K$ en [234, §2], con el factor constante necesario en el primer radio. Usamos el tramo diádico final de duración entre $2s$ y $4s$. Después, en ese tramo, [226, (1)] con parámetro $q^{-a}$ en el corte de fracción $1-s/(T2^{-l})\in[1/2,3/4]$ da el radio afirmado. La diferencia de radios en esa aplicación es $O(q^{-a}W_*)\le K_*/2$ por $A\ge10$. Aquí sólo se necesita la banda preliminar (2) de [234], independiente de la estimación de tres ramas.

En la última franja de duración $s$ se hacen los $J+1$ cortes en fracciones
$$
                   u_i=1/3+i/(3J),\qquad 0\le i\le J .
$$
En ellos todos los caminos considerados caen dentro del radio $C' q^{-a} W_*$ de $x-K_*+K_*u_i$, con fallo total $\le C q^p$ incluso tras tomar la unión sobre los intervalos. Para que la unión no cueste $\log^2 K$ cuando $K$ es enorme justificamos a continuación el control simultáneo.

En efecto, para la última franja empezamos con radios comunes $C q^{-a} W_*$ en ambos extremos. Subdividimos en mitades los intervalos de longitud $2^{-j}s$ mientras $2^{-j}K_*\ge 8$. Los dos radios son iguales y deterministas en cada nivel. Ampliamos el radio para todos los nodos en
$$
                  C' q^{-a}2^{j/3}2^{-2j/3}W_* .
$$
Por [226, (1)] con $D=q^{-a}2^{j/3}$ y $u=1/2$, la transición en el nivel $j$ falla con probabilidad $\le C_h 2^j q^{a h}2^{-jh/3}$ para cada ventana y $h>3$ arbitrario. Los radios acumulados son $\le C''q^{-a}W_*$. Entre nodos finales se usa monotonía temporal de la posición, que da un error adicional de a lo sumo ocho columnas al restar la recta. Tomando $a h>p+2$ resulta la afirmación en **todos** los cortes, incluso si se eligen con los relojes.

### 3. Piso y separación

Trasladamos la columna entera $\lfloor x-K_*\rfloor$ y usamos en la franja final los parámetros $K_*,\ell$ de [209] y [213]. Sean $\rho>0$ el exponente de $R=K_*^\rho$ en [209] y $\delta>0$ el de [213]. Tomamos $A$ tan grande que
$$
 (A-3)\min(\rho,\delta)>p+10 .
$$
Entonces $R/2$ y $K_*^\delta$ superan los radios necesarios $C q^{-a}$ en unidades de $W_*$, con la traslación incluida. Para $q$ pequeño el conjunto de posibles posiciones en ambas caras de la franja final, en los radios del §2, cae en $[-K_*^2,K_*^2]$ tras la traslación. También
$$
       \log^2 K_*\le J\le K_*^\delta,\qquad K_*^{-\delta}\le1/3,
$$
pues $K_*\ge q^{-(A-3)}$ implica $\log K\le (1+3/(A-3))\log K_*$.

El premio centrado entre los cortes $u_0$ y $u_J$ de cada camino está por encima de $-C_2 q^{-2a} S_*$ salvo costo total $C q^p$. El centrado es la resta de $s v(r)/3$ más $r$ por la diferencia de las columnas efectivas, con $r=r(1/\ell)$ de [209]. El tramo maximiza entre sus propias puntas. Aplicamos [209, (2)] simultáneamente en los radios de §2 y [183, (2)] con constante aleatoria $\le q^{-a}$ y duración relativa $1/3$. La parábola cuesta a lo sumo $C q^{-2a}$ y $q^{-a}\log^{2/3}(2+q^{-a})=O(q^{-2a})$. El fallo de [209] cuesta a lo sumo $C K_*^{-100\rho}$ por intervalo y el del recorte del paisaje, cualquier potencia de $q$. La conclusión sobre los relojes no requiere un paisaje común para las distintas traslaciones.

Aplicamos [213, §1] con $l=1/3$ para la losa de duración $s$, para los óptimos inferiores de semilla entre sus dos caras. El orden fijo de certificados se obtiene minimizando la integral de la posición tras maximizar el número de cobros y desempatando por la lista de marcas como en [233]. Una desigualdad estricta de posiciones persiste en un intervalo por finitud y ausencia de simultaneidad. El criterio elige por ello el mínimo en posiciones, y quitar o añadir marcas ajenas a una lista no cambia su lugar en el orden. Se usa también el orden que maximiza la integral si se trabaja con el superior. El costo $C K_*^{-20\delta}$ se puede unir sobre los intervalos.

Sobre el acierto, consideremos dos destinos del mismo intervalo y los elegidos inferiores desde una misma entrada con distintas posiciones en $T-s$. En la franja final el primero es el óptimo prescrito en [213] para sus puntas. El segundo es disjunto, así que no puede quedar a distancia $\le\lambda_0 W_*(3J)^{-2/3}$ en **todos** los cortes del tercio medio. En ese caso [213, (1)] le daría un premio centrado en ese tercio estrictamente menor que
$$
              -d_0 3^{-1/3}J^{2/3}S_*<-C_2 q^{-2a}S_*
$$
para $q$ pequeño por $J\ge q^{-4a}$, contradicción.

### 4. Cuenta

Para una entrada se elige en un intervalo un destino por cada posición distinta en $T-s$ y se ordenan. Si hay $m\ge1$ representantes, cada pareja consecutiva tiene la separación del §3 en algún corte. En cada corte las diferencias entre vecinos son no negativas y suman a lo sumo $2 C'' q^{-a} W_*+16$ por el §2. Luego
$$
       (m-1)\lambda_0 W_*(3J)^{-2/3}
                     \le (J+1)(2 C'' q^{-a}W_*+16).
$$
Esto da $m\le C q^{-a}J^{5/3}$, con el mismo resultado para la elección superior. Sumando los intervalos se obtiene (1) por $a+20a/3<\epsilon$. No se paga ninguna unión sobre los precios. Por orden, el número de cambios al recorrer la lista con acceso es el número de posiciones distintas menos uno cuando la lista es no vacía.

### 5. Relación con las otras cuentas

El tomo IX, cap. 190 §4 [DFU], versión cbb0d2d5999dbbb7, con revisión §§2 y 10 [DFU], e23b126057749b63, usa una cota interior en esperanza sobre datos independientes de la última franja. Aquí usamos la partición de ese argumento, [226] en vez de un módulo interior y la suma de separaciones de [227, §4] con la versión simultánea de [213]. No se usa (RamasD) del tomo II ni la conclusión para tres ramas del tomo IX. A cambio de las pérdidas en (1) la cota admite entradas elegidas con los relojes. Si se quiere una potencia pura de $q$ se puede trabajar con cualquier grado fijo $B$ como en §1.

---

<a id="capitulo-236"></a>

## [236] Centrado por la masa en intervalos escogidos con el equilibrio

Separamos una estimación del horizonte estacionario de su traslado a OSBD. En los relojes usamos la tasa absoluta de [222] también para los indicadores. El acoplamiento de perfiles que se usa para todos los bloques y el que determina la probabilidad del átomo pueden ser distintos.

### 1. Definiciones y resultado

Fijamos $\nu\ge1$, $n\le\ell^\nu$ entero, $n,\ell\to\infty$, $D=\sqrt{\ell n/2}$, $r=r(1/\ell)$ como en [212]. Sea $f$ una función real en $C([0,1])^2$, con $|f|\le1$ y constante Lipschitz $\le1$ en el máximo de las dos normas uniformes. Se fija antes de ver los perfiles. Para $0<l\le1$ tomamos la pareja **auxiliar** en equilibrio ordinario simultáneo con pendientes $r+Dl/n$ y $r-Dl/n$. Los signos $+,-$ se refieren a ese orden. Para cada $x$ entero definimos por interpolación lineal
$$
 X_x^\pm(j/n)=\frac{h_{x+j}^\pm-h_x^\pm+r j}{D}
       \quad(0\le j\le n),\qquad Z_x=X^-_x(1)-X^+_x(1).
$$
Se observa a tiempo determinista y $\mathbb E Z_x=2l$.

Sean $B,W$ brownianos estándar independientes en $[0,1]$, $L_l=B-W-l\,\mathrm{id}$ y $M_l(u)=\max_{0\le v\le u}(W(v)+lv)$. Para $0\le l\le1$ ponemos
$$
     c_l(f)=\mathbb E\int_0^{M_l(1)}
        e^{-2l q}f\big(L_l,L_l+2(M_l-q)^+\big)\,dq .
                                                                    \tag{1}
$$
En particular
$$
        |c_l(f)|\le C,\qquad |c_l(f)-c_0(f)|\le C l,\qquad
                      c_0(1)=\sqrt{2/\pi}.                        \tag{2}
$$
En efecto $\|M_l-M_0\|_\infty\le l$, el cambio del peso está acotado por $2lq$ y el máximo a deriva cero es normal plegado por reflexión.

Para enteros $m,k\ge1$ denotamos por $\mathcal I(m,k)$ las uniones de a lo sumo $k$ intervalos en $[0,m]$. En ese dominio, si $x=\lfloor nt\rfloor$, ponemos
$$
 F_n(t)=f(X^+_x,X^-_x)\mathbf 1_{\{Z_x>0\}}-c_l(f)Z_x.
$$
Existe $\eta>0$ según $\nu$ tal que para $1\le m\le n^\eta$ y $0<l\le1$,
$$
 \begin{split}
 \mathbb E\sup_{E\in\mathcal I(m,k)}\left|\int_E F_n(t)\,dt\right|
     &\le C\log(2m)\sqrt{k l m}+C n^{-\eta},\\
 \left\|\int_0^m |F_n(t)|\,dt\right\|_2
     &\le C(lm+\sqrt{l m^{3/2}})+C n^{-\eta}.
 \end{split}                                                       \tag{3}
$$
La primera cota permite cualquier elección de los intervalos en un espacio de probabilidad ampliado. En la segunda basta $C lm$ si $l\sqrt m\ge1$. En (3) el error aditivo es absoluto.

### 2. El par límite

Sea $(G_{-l/2},G_{l/2})$ el par del horizonte de [212]. Sobre dos brownianos bilaterales estándar independientes $B,W$ realizamos esa ley conjunta por
$$
 \begin{split}
        Y(t)&=W(t)+lt,\quad A(t)=\sup_{v\le t}Y(v),
               \quad Q(t)=A(t)-Y(t),\\
        L(t)&=B(t)-W(t)-lt,\quad U(t)=L(t)+2(A(t)-A(0)).
 \end{split}
$$
En [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242#page=63) las entradas independientes son $L$ y $B+W+l\,\mathrm{id}$ de varianza dos y derivas $-l,l$. Su diferencia en ese orden inverso es $2Y$. Como en [215, §4], $Q(t)$ es exponencial de parámetro $2l$ y es independiente de los incrementos futuros. Escribimos $P_t V(u)=V(t+u)-V(t)$, $0\le u\le1$, y
$$
 Z(t)=2(A(t+1)-A(t)),\qquad
 F(t)=f(P_t L,P_t U)\mathbf1_{\{Z(t)>0\}}-c_l(f)Z(t).
$$
Por estacionariedad de $Q$, $\mathbb E Z(t)=2l$. Dado $Q(t)=q$ se obtiene el par reanclado de (1) con los incrementos futuros de $B,W$ y $Z(t)=2(M_l(1)-q)^+$. La integración en $q$ da $\mathbb E F(t)=0$. Usaremos ambos perfiles conjuntamente, no sólo el proceso de sus diferencias.

### 3. Centrado del promedio browniano

Para cualquier intervalo $I=[a,b]\subset[0,\infty)$ de largo $h\ge1$,
$$
                 \mathbb E\left(\int_I F(t)\,dt\right)^2\le C l h.
                                                                    \tag{4}
$$
Sea $u(Q(t))$ la esperanza condicional de $F(t)$ dados los incrementos hasta $t$. Por §2 y la cola gaussiana del máximo futuro a deriva acotada,
$$
      |u(q)|+\mathbb E(F(t)^2\mid Q(t)=q)\le C e^{-c q^2}.
$$
El máximo no tiene átomos por reflexión a deriva nula y equivalencia de leyes en la unidad de tiempo bajo deriva acotada. Así $u$ es continua por convergencia dominada. En particular $\mathbb E F(t)^2\le C l$. La diferencia $F(t)-u(Q(t))$ está centrada condicionalmente al tiempo $t$ y es medible al tiempo $t+1$. Sus covarianzas se anulan a distancias de al menos uno. Integrando sobre la banda restante obtenemos (4) para la diferencia.

Para el término restante tomamos
$$
 g'(q)=-2\int_q^\infty e^{-2l(y-q)}u(y)\,dy,\qquad
 g(q)=-\int_q^\infty g'(y)\,dy .
$$
Se tiene $g'(0)=0$ por centrado, $g''/2-lg'=u$ y $|g(q)|+|g'(q)|\le C e^{-c' q^2}$ uniformemente incluso para $l$ pequeño. En $dQ=-dW-l\,dt+dA$ la medida $dA$ está soportada por los ceros de $Q$. Aplicamos Itô a $g(Q)$, sin contribución de $dA$, y queda
$$
         \int_I u(Q(t))\,dt=g(Q(b))-g(Q(a))+
                              \int_I g'(Q(t))\,dW(t).
$$
La esperanza de $(g^2+(g')^2)(Q(t))$ es $\le C l$ por la densidad de $Q(t)$. La isometría y $h\ge1$ concluyen (4).

Para un conjunto de $\mathcal I(m,k)$ se reúnen primero los intervalos superpuestos. Las celdas unitarias sólo parcialmente cubiertas aportan en módulo a lo sumo
$$
        \sqrt{2k}\left(\int_0^m F(t)^2\,dt\right)^{1/2}
$$
porque son a lo sumo $2k$ celdas. Las restantes celdas enteras elegidas se descomponen en intervalos diádicos maximales, a lo sumo $2k$ por nivel. En cada nivel el aporte absoluto está acotado por $\sqrt{2k}$ veces la raíz de la suma de los cuadrados de las integrales en **todos** los diádicos del nivel incluidos en $[0,m]$. Por (4) cada nivel cuesta en media a lo sumo $C\sqrt{k l m}$. La misma cota vale para las partes de celda. El supremo es medible por continuidad de la primitiva y se obtiene la primera línea de (3) para $F$, sin error aditivo.

Finalmente $|F|$ se domina por el indicador de masa y $C Z$. El indicador es la suma del término centrado para $f=1$ y $c_l(1)Z$. Por (4) basta considerar
$$
          \int_0^m Z(t)\,dt\le 2(A(m+1)-A(0)).
$$
Si $V=\max_{[0,m+1]}Y$, el incremento de $A$ es $(V-Q(0))^+$ y su segundo momento se acota por $\mathbb E[V^2\min(1,2lV)]$. Para $l\sqrt m\ge1$ usamos $\mathbb E V^2=O((lm)^2)$ y para $l\sqrt m<1$ usamos $2l\mathbb E V^3=O(lm^{3/2})$, en ambos casos por reflexión para la parte sin deriva. Esto prueba la segunda línea de (3) para $F$, sin el último error.

### 4. Acoplamiento y costo del átomo

Tomamos $\gamma$ de [222], reducida a menos de $1/100$ si es preciso. Usamos $m\le n^{\gamma/2}$ y el acoplamiento de **los dos perfiles** de índices $-l/2,l/2$ en $[-n^\gamma,n^\gamma]$. Salvo probabilidad $C n^{-4\gamma}$ la norma del error es $\le n^{-10\gamma}$. Por el módulo de cada marginal browniana sobre $[0,m+2]$, los desplazamientos de hasta $2/n$ cuestan $\le n^{-10\gamma}$ simultáneamente salvo fallo de cualquier potencia de $n$. Basta unir sobre la malla de paso $1/n$ aplicando reflexión en tramos de largo $4/n$ y agregar la deriva acotada. El reanclaje en $\lfloor nt\rfloor/n$ del perfil interpolado coincide exactamente con la interpolación del bloque. Así salvo el fallo total $C n^{-4\gamma}$ se tiene para todo $t\in[0,m]$
$$
 \big\|(X^+_{\lfloor nt\rfloor},X^-_{\lfloor nt\rfloor})
                           -(P_t L,P_t U)\big\|_\infty
                     \le C n^{-10\gamma}.                         \tag{5}
$$
Aquí no se necesita que el acoplamiento incluya $B,W$ de §2, basta la ley conjunta de los dos perfiles.

Para cada $t$ determinista, sean $V_n=\{Z_{\lfloor nt\rfloor}>0\}$ y $V=\{Z(t)>0\}$. Fuera del fallo en (5), $V\setminus V_n$ exige $0<Z(t)\le C n^{-10\gamma}$. Su probabilidad se acota por $C l n^{-10\gamma}$ condicionando en $M_l(1)$ en §2, pues la densidad del exceso pasado está acotada por $2l$. Por otro lado
$$
              |\Pr(V_n)-\Pr(V)|\le C n^{-4\gamma}
$$
por [222, (2)] y [215, (5)] para $a=t,b=t+1$ y la pareja de índices. Esto usa únicamente las leyes marginales de los dos sucesos. En consecuencia **en el propio acoplamiento (5)**
$$
       \Pr(V_n\triangle V)\le
          |\Pr(V_n)-\Pr(V)|+2\Pr(V\setminus V_n)
                                     \le C n^{-4\gamma}.           \tag{6}
$$
No se pide (6) simultáneamente en $t$ ni se suma el costo sobre $mn$ puntos.

Las variables $Z_x,Z(t)$ tienen cuartas normas acotadas uniformemente. Para los relojes usamos [216, (2)] con la dirección de cada pendiente, comparable con $1/\ell$ por [208, §2] y [212, §2], ampliando el grado fijo y agregando el desplazamiento de centro $l$. Para el límite bastan las marginales brownianas. De (5)–(6), la propiedad Lipschitz y Hölder sobre el fallo de (5) resulta
$$
          \sup_{0\le t\le m}\|F_n(t)-F(t)\|_2\le C n^{-\gamma}.
$$
Por Minkowski, la integral del módulo de la diferencia tiene segunda norma $\le C m n^{-\gamma}$. Esto prueba (3) tomando $\eta=\gamma/2$.

### 5. Dependencias y cambio de método

Los §§2–3 verifican el argumento browniano del tomo IX, cap. 191 §§1–3 [DFU], versión cbb0d2d5999dbbb7. El cap. 192 §§1–2 formula el paso a densidad fija. Dictamen de IX, §§3 y 10 [DFU], e23b126057749b63, favorable bajo las respectivas hipótesis. Aquí el §4 reemplaza la normalización por susceptibilidad y el estimador interior de masa positiva pequeña. No se divide por $l$ el error de [222], no se supone una cota relativa discreta y no se usa (CU). La estimación del §3 depende sólo de la ley de dos índices del horizonte. Para los momentos discretos se conserva el alcance de [216, §5].

---

<a id="capitulo-237"></a>

## [237] Ley relativa de los perfiles en un bloque ocupado

El costo de error mantiene el factor $\sqrt{n/N}$ incluso si éste es mucho menor que cualquier potencia de $1/n$. Las observaciones son ordinarias antes de condicionar por la presencia en un intervalo determinista.

### 1. Resultado

Sea la pareja estacionaria de [219] a tiempo cero, con $h^+,h^-$ para las pendientes $r+\delta,r$ respectivamente, $r=r(1/\ell)$, $N=2\ell/\delta^2\to\infty$, $N\le\ell^\nu$ para $\nu\ge1$ fijo y $\ell\to\infty$. Para $1\le n\le N$ entero ponemos
$$
   D=\sqrt{\ell n/2},\qquad z=\sqrt{n/N}=\delta n/(2D),
                 \qquad \rho=r+\delta/2.
$$
Para $x$ entero escribimos
$$
 X_x^\pm(j/n)=\frac{h_{x+j}^\pm-h_x^\pm+\rho j}{D}
       \quad(0\le j\le n),\qquad Z_x=X^-_x(1)-X^+_x(1).
$$
Interpolamos linealmente. La variable $Z_x$ es la masa en $(x,x+n]$ en unidades de $D$, con media $2z$. Esta notación de bloque difiere de la diferencia de alturas sin incrementar en [219].

Para $f$ de módulo y constante Lipschitz a lo sumo uno en el par de perfiles y $c_z$ de [236, (1)], existe $e=e(\nu)>0$ tal que
$$
 \left|\frac{\mathbb E[f(X^+_0,X^-_0)\mathbf1_{\{Z_0>0\}}]}{2z}
                         -c_z(f)\right|\le C_\nu n^{-e}.          \tag{1}
$$
En particular para $p_n=\Pr(Z_0>0)$ y $S_*$ de [215, (5)],
$$
 \begin{split}
  p_n&=1-S_*(n/N)+O_\nu(\sqrt{n/N}\,n^{-e})\\
     &=2\sqrt{2/\pi}\sqrt{n/N}
                   \left(1+O_\nu(n^{-e}+\sqrt{n/N})\right).
 \end{split}                                                       \tag{2}
$$
El primer término de la primera línea es $2z c_z(1)$ por [236, §2]. La segunda sigue de [236, (2)]. Como $c_z(1)$ es positivo continuo en $[0,1]$ por (1) de esa nota, la ley condicionada en el bloque ocupado dista $\le C_\nu n^{-e}$ de $c_z/c_z(1)$ en distancia acotada Lipschitz. Para $n$ acotado se usa [228, (2)] y se ajusta la constante. Se usa la normalización de punto medio para identificar toda la familia límite. Si se centra con $r$, se resta $z\,\mathrm{id}$ en ambos perfiles, también en la ley de comparación.

### 2. Parámetros y caso de separación suficiente

Sean $\gamma$ de [222] y $\eta$ de [236]. Fijamos $\epsilon=1/8$ en [234]–[235] con grado $4\nu+4$, $p=10$ en [235], y tomamos un exponente de margen $a>0$ permitido por ambos resultados y $A\ge10$ de [235]. Usamos un factor constante fijo, por ejemplo cuatro, en los radios de [235]. Fijamos
$$
      0<b<\min(1/1000,a/20),\qquad
      0<\kappa<\min(\gamma,\eta,1/A,1/10).
$$
Para $z\ge n^{-\kappa}$ acoplamos por [222, (1)] en los índices $-z,0$ y el intervalo $[0,1]$. En el centrado por $r$ las derivas del horizonte son $-2z,0$. Al añadir $z\,\mathrm{id}$ a los dos perfiles, su par tiene la ley de [236, §2] con $l=z$, pues se desplazan ambas entradas brownianas por la misma función sin modificar su diferencia. Por el acoplamiento de los indicadores y la condición sobre $f$, el error en el numerador de (1) respecto de $2z c_z(f)$ es $\le C n^{-4\gamma}$. Basta dividir por $2z$.

Para $z<n^{-\kappa}$ ponemos
$$
 \begin{split}
       m&=\lfloor n^\kappa\rfloor,\qquad W=mn,\qquad
            K=(W/2)^{3/2},\qquad T=\ell K,\\
       D_0&=m^b,\qquad l=m^{-1/2+2b},\qquad
                   q=m^{-1/5},\qquad s=q^3 T.
 \end{split}                                                       \tag{3}
$$
Así $W\le N$, $K/\sqrt N\le W$, $m\le n^\eta$ y $q^{-A}\le K\le q^{-B}$ con $B$ fijo suficientemente grande según $\kappa$, para $n$ grande. Además $C m^{2b}\le q^{-a}$ eventualmente para cualquier $C$ fijo. Siempre podemos aplicar las cotas de grado fijo con grado ampliado de antemano.

### 3. Cuatro entradas y un suceso del pasado

Para cada pareja reanclamos sus dos alturas en una misma columna, por separado, a tiempo $-T$ y las propagamos hasta cero. Esto conserva los incrementos espaciales y los elegidos. Leemos los óptimos inferiores de cada entrada hacia todos los destinos enteros de $[0,2W]$, en el sentido de [235, §1]. Hay acceso desde el equilibrio por permanencia en la columna. Para cada destino las entradas fuera del cono aleatorio de dependencia son irrelevantes, por lo que el argumento de intercambio para el mínimo se aplica a la familia finita pertinente.

Sea $I$ el conjunto de columnas a distancia $\le C_0 D_0 W$ de $-K$, para $C_0$ fijo suficientemente grande. Definimos
$$
 \begin{split}
 U&=\{\text{la diferencia verdadera } h^- -h^+
                        \text{ no es constante en }I\text{ a tiempo }-T\},\\
 G&=\{\text{todos los orígenes de los elegidos verdaderos están en }I\}.
 \end{split}
$$
Por [227, (1)], $\Pr(U)\le C z m^{(1+b)/2}$. Además para todo $d>0$
$$
       \sup_{0\le x<W}\Pr(Z_x>0,\ (U\cap G)^c)\le C_d z m^{-d}.
                                                                    \tag{4}
$$
Para verlo usamos [226, (2)] con $m_0=1$, $A_0$ acotado por [227], parámetro $D_0$ y los destinos $x,x+n$ a tiempo cero. En [228, §2] usamos como tamaño de ventana $W\le N$, agregando los extremos $0,2W$ para las dos pendientes. Se cumple $D_0 W\le K/8$ y $2\ell W\le T/10$ para $n$ grande. Los centros de origen están a distancia $\le 2W+C K/\sqrt N$ de $-K$. La localización implica $G$ por orden y en $Z_x>0$ implica $U$ por [226, (3)]. El factor de [226, (2)] es $O(\sqrt{D_0 W/N})$. Se elige la potencia de $D_0$ según $b,d$ y se obtiene (4). Sólo se pide (4) por $x$.

Tomamos otra pareja ordinaria a tiempo $-T$, con pendientes $r\pm Dl/n$, independiente de todo el sistema verdadero y de los relojes de la losa. Más precisamente, sólo se toma así su **entrada**, que hacemos evolucionar hasta cero con los mismos relojes de $[-T,0)$ de las trayectorias verdaderas. Toda la pareja auxiliar en la losa es independiente de $U$. Por estacionariedad ordinaria a tiempo cero tiene la ley de [236]. Definimos $\widehat G$ pidiendo que sus dos elegidos a todos los destinos tengan orígenes en radio $C_1 m^{2b} W$ de $-K$, a la izquierda estricta de $I$ para el signo $+$ y a la derecha estricta para el signo $-$.

Para esas pendientes las direcciones $\widehat c_\pm$ satisfacen
$$
        (\widehat c_\pm-c)T
                       =\pm(1+o(1))\,m^{2b}W/2,\qquad c=1/\ell .
$$
En efecto $Dl/(n\sqrt\ell)=l/\sqrt{2n}$. Para cada $\theta>0$ pequeño comparamos con apoyos en $c(1\pm(1\pm\theta)\sqrt 2\,l/\sqrt n)$, tomando el signo exterior de la pendiente y ambos interiores. En [208, (7)] se puede tomar grado mayor que $2\nu+2$ ya que $l/\sqrt n\ge W^{-1/2}$ y $W\le\ell^\nu$. Así los incrementos de pendiente en módulo son $(1\pm\theta+o(1))Dl/n$. Por orden de los apoyos se encierran las dos direcciones y se deja bajar $\theta$. Multiplicar por $K$ da la fórmula. Aplicamos [217, (1)] en ambas direcciones y en los destinos extremos con radio $m^{2b}W/10$. Los avances nominales son comparables con $K$ y se absorben los redondeos en el radio. Por orden y elección de $C_1$ se obtiene para todo $d>0$
$$
            \Pr(U\cap\widehat G^c)\le C_d m^{-d}\Pr(U).
$$
No se condicionó en $G$ al invocar independencia.

Sea $A_0'=U\cap G\cap\widehat G$. En este evento se puede restringir cada entrada a su ventana correspondiente. Los elegidos originales siguen siendo óptimos inferiores entre los restringidos, porque se retienen y no se añaden competidores. Hacia cada destino el orden de las trayectorias, de izquierda a derecha, es
$$
               \widehat h^+,\quad h^+,\quad h^-,\quad\widehat h^- .
                                                                    \tag{5}
$$
En el origen las dos centrales están ordenadas por crecimiento de $h^- -h^+$ a tiempo $-T$. Si se invirtieran, permutar los caminos no disminuiría la suma. Por optimalidad ambos seguirían siendo ganadores, contradiciendo la elección inferior para $h^+$. Los dos flancos se ordenan por $\widehat G$. El orden se mantiene porque desde el primer contacto hacia el mismo destino el sufijo inferior entre los dos puntos es común.

### 4. Copiar los incrementos

En la pareja verdadera usamos provisionalmente los perfiles $X_{x,r}^\pm=X_x^\pm-z\,\mathrm{id}$ centrados por $r$. Con $0\le t<m$ y $x=\lfloor nt\rfloor$ definimos
$$
       F(t)=f(X_{x,r}^+,X_{x,r}^-)\mathbf1_{\{Z_x>0\}}-c_l(f)Z_x.
$$
En la auxiliar tomamos $\widehat F=F_n$ de [236], con el mismo centrado por $r$, y escribimos $\widehat Z_x$ para su masa normalizada. En $A_0'$ vale para todo $0\le x<W$
$$
                              0\le Z_x\le\widehat Z_x .           \tag{6}
$$
Para el signo $+$, el auxiliar hacia $x+n$ parte a la izquierda del verdadero hacia $x$, luego hay un encuentro. Permutando las colas se tiene que el incremento auxiliar entre $x$ y $x+n$ es menor o igual que el verdadero. Para el signo $-$ se usa el auxiliar hacia $x$ y el verdadero hacia $x+n$ y se obtiene la desigualdad inversa. Se conservan los cobros cortando en una misma lectura de las marcas. Esto prueba (6).

Sea $C_*$ el éxito simultáneo de [235, (1)] para la ventana de radio $4 q^{-a} W$ y destinos en $[0,2W]$, centrando el origen en $-K$. Contiene las cuatro ventanas de entrada para $n$ grande, por (3). La excepción es un suceso de los relojes de la losa de probabilidad $\le C q^{10}$, independiente de $U$. Tomamos $A'=A_0'\cap C_*$. Por (4), el control de $\widehat G$ y el de $C_*$,
$$
        \sup_{0\le x<W}\Pr(Z_x>0,(A')^c)
                         \le C z\,m^{(1+b)/2-2}.                  \tag{7}
$$
En la última excepción se impone $U$ tras haber excluido su complemento por (4). Por [228, (2)] $\mathbb E|F(t)|^2\le Cz$ y $F(t)=0$ fuera de la presencia. Por Cauchy–Schwarz, introducir el indicador de $A'$ en $\mathbb E\int_0^m F(t)\,dt$ cuesta a lo sumo $C z m^{(1+b)/4}$.

En $A'$ anotamos para las cuatro listas sus posiciones a tiempo $-s$. Cada una cambia a lo sumo $C q^{-2-1/8}$ veces por [235] y (3). Sea $E$ el conjunto de $t\in[0,m)$ para los que las dos posiciones verdaderas hacia $x$ son distintas. Es unión de a lo sumo
$$
                       k=\lceil C m^{17/40}\rceil
$$
intervalos, aumentando la constante. Fuera de $A'$ se toma vacío. Marcamos un $t$ en $A'$ cuando alguna posición de la misma lista difiere entre $x$ y $x+n$, o cuando entre las cuatro posiciones hacia $x$ aparecen al menos tres distintas. Sea $B_t$ este evento, incluido en $A'$.

En $A'\setminus B_t$,
$$
                        F(t)=\mathbf1_E(t)\widehat F(t).           \tag{8}
$$
Por monotonía cada lista mantiene una misma posición de corte hacia todos los destinos de $[x,x+n]$. Si las dos verdaderas coinciden en el corte, se leen los mismos incrementos en el bloque y $Z_x=0$. Si difieren, (5) y la exclusión de tres posiciones obligan a que cada verdadera coincida en el corte con su auxiliar del mismo signo. Las alturas de cada signo en todo el bloque son la altura de entrada en ese sitio de corte más los óptimos de semilla desde allí, y por lo tanto se copian los incrementos. El centrado común asegura (8).

### 5. Costos y signo

Un cambio de una lista entre destinos consecutivos aporta a lo sumo $n$ puntos $x$ y por tanto longitud a lo sumo uno en $t$. Para tres posiciones hacia un mismo $x$, el corolario de [234, (1)] se aplica con centro inicial $x-K$, pues el desplazamiento respecto de $-K$ es $\le W$. La cota cubre todas las elecciones y la prueba de tres caminos en la losa es independiente de $U$. Se usa para cada $t$ determinista y se integra, sin unión sobre los destinos. Si $\Pr(U)>0$,
$$
           \frac1m\int_0^m\Pr(B_t\mid U)\,dt
             \le C\left(\frac{m^{17/40}}m+q^{3-1/8}\right)
             \le C m^{-23/40}.                                   \tag{9}
$$
Si $\Pr(U)=0$ los términos con $A'$ son nulos. Por (6) el error en (8) sobre $B_t$ es $\le C(1+\widehat Z_x)$. La norma de orden cien de este mayorante condicional a $U$ está acotada por independencia y [216, (2)], como al final de [236]. Por Hölder en el producto de esa ley y tiempo uniforme,
$$
 \mathbb E\left[\mathbf1_{A'}\int_0^m
              |F(t)-\mathbf1_E(t)\widehat F(t)|\,dt\right]
      \le C\Pr(U) m^{1-(23/40)(99/100)}\le C z m^{0.94}.
$$

El módulo de la integral firmada que queda en $A'$ se domina por el supremo de [236, (3)] calculado con el perfil auxiliar. Es independiente de $U$ aunque la elección de $E$ no lo sea. Resulta
$$
 \mathbb E\left[\mathbf1_{A'}\left|\int_E\widehat F(t)\,dt\right|\right]
 \le C z m^{(1+b)/2}
       \left(\log(2m)\sqrt{k l m}+n^{-\eta}\right)
 \le C z m^{0.98}.
$$
En el primer sumando el exponente antes del logaritmo es $77/80+3b/2$. Con (7)–(9) y estacionariedad,
$$
              |\mathbb E F(0)|=m^{-1}\left|\mathbb E\int_0^m F(t)\,dt\right|
                                      \le C z m^{-1/50}.
$$
Como $\mathbb E Z_0=2z$, esto aproxima el cociente de (1) en el centrado provisional por $c_l(f)$. Para volver a $\rho$ se paga $z\Pr(Z_0>0)/(2z)\le C z$ por [227]. Por [236, (2)] el cambio a $c_z$ cuesta $\le C(l+z)$. En (3) y $z<n^{-\kappa}$ estos errores se absorben en $C m^{-1/50}$. Así podemos tomar $e=\kappa/50$ en (1).

### 6. Dependencias y mejoras respecto del argumento interior

Consultamos tomo IX, caps. 193 §§1–2 y 194 §§1–5 [DFU], versión cbb0d2d5999dbbb7, y revisión §§4 y 10 [DFU], e23b126057749b63, favorables bajo las hipótesis indicadas allí. Se conserva el uso de los dos flancos y de la selección de intervalos. Las constantes de dirección interior y el supuesto (CU) no se trasladan. [208, (7)] da los flancos con los exponentes de (3). Para (4) basta controlar los destinos extremos y el bloque en presencia de masa en ese mismo bloque, por [226]–[228]. No hace falta una estimación de $\Pr(U\cap G^c)$ por sí misma. [235] controla el suceso de demasiados intervalos en los relojes de la losa. [236] y [222] permiten usar $m$ potencia fija de $n$ y comparar con $c_z$ en todo el rango. Los insumos de la otra línea en [216] y [221] se precisan en sus respectivos §5. No dependen de la presente estimación.

---

<a id="capitulo-238"></a>

## [238] Transporte en presencia de masa desde un único corte anterior

Las altas probabilidades bajo la ley ordinaria de [218] no bastan cuando la discrepancia que se quiere observar es extremadamente rara. Comparamos todos los destinos con un mismo corte anterior. Esto también permite tiempos negativos y ambas lecturas laterales.

### 1. Resultado

Se usan las pendientes $r+\delta,r$ y los parámetros $N,\ell,\nu$ de [219], con $N,\ell\to\infty$, $N\le\ell^\nu$. Escribimos $h^+,h^-$ en ese orden y
$$
 Z_i(u)=h_i^-(u)-h_i^+(u),\qquad c=1/\ell,\qquad
 M=\sqrt\ell,\quad \rho=r+\delta/2,\quad w=v(r)+c\delta/2,
$$
$$
 Y_i^\pm(u)=h_i^\pm(u)-h_0^\pm(0)+\rho i-wu .
$$
Se conserva el ancla de cada altura en todas las comparaciones de niveles de $Z$. Para $1\le n\le N$ entero, $B\ge2$ fijo, ponemos
$$
      z=\sqrt{n/N},\qquad
      \mathcal B=\{(i,u):i\in\mathbb Z,\ |i|\le B n,\
                                      |u|\le B\ell n\}.
$$
Consideremos $V=\{Z_y(t)>Z_x(s)\}$ con dos puntos deterministas de $\mathcal B$. En particular se admite la presencia de masa entre dos sitios o la de pagos en un intervalo. Sea $0<\epsilon<1/6$ y $a=n^{2/3+\epsilon/4}$.

Para cada $p\ge1$ hay una constante $C$ según $\epsilon,p,B,\nu$ tal que, salvo fallo de probabilidad **en intersección con $V$** a lo sumo $C z n^{-p}$, simultáneamente para $(i,u),(j,v)\in\mathcal B$,
$$
 \begin{array}{ll}
 i-cu+a\le j-cv &\Longrightarrow\quad Z_i(u)\le Z_j(v),\\
 |i-cu-j+cv|\le 3a &\Longrightarrow\quad
       \max_\pm|Y_i^\pm(u)-Y_j^\pm(v)|\le C M n^{1/3+\epsilon}.
 \end{array}                                                       \tag{1}
$$
Ambas lecturas en tiempos de marca están incluidas. Más aún, si $L_n$ es el supremo de la segunda diferencia en (1) sobre los pares ahí definidos, para cada $b\ge1$ fijo
$$
        \mathbb E[\mathbf1_V L_n^b]\le C_b z (M n^{1/3+\epsilon})^b .
                                                                    \tag{2}
$$
Se incluye el costo de mover las posiciones en el margen $3a$. Los resultados sirven también para $n\le A N$ con $A\ge1$ fijo, ajustando constantes.

### 2. Aislar el pasado

Podemos suponer $B$ entero redondeando hacia arriba. Denotamos por $u_0=-B\ell n$ el menor tiempo y tomamos
$$
      K=40 B n,\quad T=\ell K,\quad W=2K^{2/3},\quad
                t_* =u_0-T,\qquad D=n^{\epsilon/8}.
$$
En la malla de tiempos $\ell m$ con $|m|\le B n$ consideramos todos los destinos de la caja para ambas pendientes. Pedimos el evento $G$ de que los orígenes en $t_*$ estén a distancia $\le DW$ del centro propio $i-c_\pm(\ell m-t_*)$, donde $c_-=c$ y $c_+$ es una dirección de $r+\delta$. Incluimos en $G$ los dos puntos de $V$ con ambas pendientes. Para todo $p$ fijo
$$
              \Pr(V\cap G^c)\le C_p z n^{-p}.                    \tag{3}
$$
Para $n\le N$ usamos [226, (2)] con $m_0=1$, tras trasladar el inicio a $u_0$, y [228, §2] agregando un destino por vez. El intervalo de tiempos de la caja es de longitud $\le T/10$ y $D W\le K/8$ para $n$ grande. El parámetro $L$ de [226] es $O_B(n)$, pues $|c_+/c-1|\le C N^{-1/2}$ por [218, (3)] en escala $N$ (se puede tomar la parte entera). Sumamos $O_B(n^2)$ pruebas después de aumentar el orden en $D$. Usamos $A_0\le C_\nu$ por [227]. Para $N<n\le A N$ basta [217, (1)] por destino, porque $z\ge1$.

En $G$ se pueden centrar todas las lecturas en $i-c(u-t_*)$ al precio de aumentar el radio a $2DW$ para $n$ grande. El desplazamiento adicional es $O_{A,B}(\sqrt n)$. En $V\cap G$, [226, (3)] implica el evento $U$ de que hay masa en un intervalo determinista de longitud $O_B(n)$ en $t_*$ cubriendo los dos radios de los testigos. Se tiene $\Pr(U)\le C z$ por [227]. Para $n>N$ basta uno. El evento $U$ es independiente de los relojes posteriores a $t_*$. No condicionamos en $G$.

### 3. Comparación en la malla

En $G$, para cualesquiera dos puntos de la malla con $i-cu+a/2\le j-cv$, todos los orígenes del primero están estrictamente a la izquierda de todos los del segundo, pues $4DW=o(a)$. Aplicamos [218, (6)] con el corte $t_*$ y el crecimiento de $Z$ en ese corte. Resulta $Z_i(u)\le Z_j(v)$. Para tiempos intermedios se usa que $Z$ decrece débilmente en tiempo. Redondeamos $u$ hacia abajo y $v$ hacia arriba en la malla, modificando cada coordenada trasladada en a lo sumo uno. Esto prueba la primera afirmación de (1) para $n$ grande. Casi seguramente no hay marcas en los tiempos de malla.

Para las alturas, en cada destino de malla $(i,u)$ y desde cada columna entera $k$ tal que
$$
             |i-k-c(u-t_*)|\le 6a
$$
pedimos acceso de semilla y
$$
      |H_{t_*,u}(k,i)-(u-t_*)v(r)+r(i-k)|
                                    \le C M n^{1/3+\epsilon}.     \tag{4}
$$
Se trata de una lista determinista de tamaño $O_B(n^3)$ en los relojes posteriores a $t_*$. Su falla tiene probabilidad $\le C_p n^{-p}$ para todo $p$. En efecto la duración corresponde a $K'=c(u-t_*)\asymp_B n$ y $i-k\in[K'/2,2K']$ para $n$ grande. La falta de acceso cuesta $C e^{-c_1\ell n}$ por el tiempo gamma del avance inmediato. Por [217, (3)] y [208, (6)] el módulo centrado con $H^+$ tiene norma de cualquier orden fijo $h$ a lo sumo
$$
               C_h M ((K')^{1/3}+a^2/K')
                           \le C'_h M n^{1/3+\epsilon/2}.
$$
Se usa un grado polinómico fijo ampliado para el error aditivo en [208, (6)], como en [228, (4)]. Aumentando $h$ se concluye por Markov y unión. Por §2 en intersección con $V$ se paga por este fallo a lo sumo $C_p z n^{-p}$, incluyendo (3). Cambiar en (4) $v(r),r$ por $w,\rho$ agrega a lo sumo $3\delta a\le C_A M n^{1/6+\epsilon/4}$.

Para dos destinos en la malla con $|i-cu-j+cv|\le4a$, todo origen en $t_*$ de un ganador hacia uno de ellos satisface la condición de (4) hacia ambos por $2DW=o(a)$. En la fórmula de máximo para una misma pendiente tomamos un origen ganador para el primero y lo usamos como competidor para el segundo. Restando los dos valores centrados con ese origen común se acota superiormente la diferencia de las alturas centradas por $C M n^{1/3+\epsilon}$. Para la cota inferior se intercambian los papeles. Las alturas de entrada se cancelan exactamente. No intervienen incrementos del perfil del pasado condicionados por $U$.

### 4. Tiempos intermedios

En cada intervalo de malla $[u,u+\ell]$ y columna $i$ sea
$$
 P_{i,u}=\sup_{0\le d\le\ell}
        |\#\{\text{marcas en }i\text{ en }(u,u+d]\}-d|.
$$
Por la desigualdad maximal del Poisson compensado, $\|P_{i,u}\|_h\le C_h M$ para todo $h\ge1$ y $\ell\ge1$ (se puede tomar primero un orden par mayor). Se pide $P_{i,u}\le M n^{1/3}$ simultáneamente, con fallo de cualquier potencia de $n$ por unión. Se multiplica por $\Pr(U)$ al imponer $V\cap G$ como en §3.

La evolución de cada altura durante el intervalo suma ese conteo y un exceso no decreciente, inicialmente cero. El exceso final está acotado por el módulo del incremento centrado entre los extremos más $\ell|w-1|+P_{i,u}$. Los extremos a la misma columna están en el margen de §3. Además $\ell|w-1|\le C M$ por [208, (4)] y el valor de $\delta$. Por tanto la oscilación centrada hasta cualquier instante del intervalo está acotada por $C M n^{1/3+\epsilon}$ con las mismas excepciones. Así se pasa de $4a$ en la malla a $3a$ en todos los tiempos, incluyendo límites por izquierda. No se suma sobre $\ell$ pruebas por sitio.

### 5. Momentos y dependencias

Para $h\ge1$ en cada sitio e intervalo de malla se tiene incluso
$$
          \mathbb E[\mathbf1_V P_{i,u}^h]\le C_h z M^h .           \tag{5}
$$
Por [226, (2)] en su tercera línea con parámetros de §2 y potencia uno, para un suceso de esos relojes de probabilidad $b$ se tiene costo en $V$ a lo sumo $C z(\sqrt b+N^{-1})$. A la vez es a lo sumo $b$. El mínimo es $\le C' z\sqrt b$ por $\min(b,zN^{-1})\le\sqrt{b z N^{-1}}$ y $N^{-1}\le z$. Al integrar la cola de $P_{i,u}$ con momentos de orden mayor que $2h$ resulta (5). Para $n$ acotado en ese argumento se puede fijar $D=1$ y aumentar $K$ a $C_B n$ con constante grande para tener $DW\le K/8$. Para $n>N$ se usa directamente el momento ordinario.

Para los valores de malla, [228, (1)] trasladado a $u_0$ da
$$
      \mathbb E[\mathbf1_V|Y_i^\pm(u)|^h]\le C_h z(M\sqrt n)^h .
$$
Se resta en ambas lecturas la altura en $(0,u_0)$. Las correcciones de pendiente y velocidad en cada una cuestan $O_B(\delta n)=O_{A,B}(M\sqrt n)$, por [218, (3)] y las definiciones. Si $N<n\le A N$, se puede usar [228] con tamaño $\lfloor N\rfloor$ y caja ampliada por factor constante. La misma alternativa sirve en (5) por el argumento ordinario ya dado.

Sumando esas cotas y (5) en la malla y usando el exceso de §4 obtenemos
$$
          \mathbb E[\mathbf1_V L_n^h]
                         \le C_h n^2 z (M\sqrt n)^h .
$$
En el fallo de (1) usamos esta cota con $h=2b$ y Cauchy–Schwarz, tomando $p>2+b/3$. Fuera del fallo usamos (1) y $\Pr(V)\le C z$ por [228, §2]. Resulta (2), también para $n$ acotado, donde se ajustan las constantes.

El problema de tomo IX, cap. 198 §§1–3 [DFU], versión cbb0d2d5999dbbb7, revisión §§6 y 10 [DFU], e23b126057749b63, se trata aquí sin la estimación interior para el techo con origen libre ni una unión sobre tiempos físicos enteros. Ambas darían costos sin control al variar $\ell$. La localización desde un solo corte es [226] con el agregado de destinos de [228]. El argumento del exceso es el de [218, (5)]. La prueba no utiliza [237] ni el coeficiente de presencia que se busca transferir al tiempo.

---

<a id="capitulo-239"></a>

## [239] Una misma presencia y dos colas relativas

Comparamos la observación espacial y la temporal en los mismos relojes. La aproximación será relativa incluso en la transición entre un número grande de columnas y la escala $N$.

### 1. Las dos ventanas

Sean $N,\ell,\nu$ y las pendientes como en [219], $N,\ell\to\infty$, $N\le\ell^\nu$, $H=\ell N$. En ley ordinaria para $u\ge\ell$ sea $n=\lfloor u/\ell\rfloor$ y consideremos
$$
        E=\{Z_n(0)>Z_0(0)\},\qquad
        F=\{Z_n(0)>Z_n(u)\},\qquad Z_i(t)=h_i^-(t)-h_i^+(t).
$$
Para todo $A\ge1$ fijo, $1\le n\le A N$, $\epsilon>0$ fijo,
$$
         \Pr(E\triangle F)\le C_{A,\nu,\epsilon}
                             \sqrt{n/N}\, n^{-1/3+\epsilon}.       \tag{1}
$$
Las leyes de la realización completa de los relojes y equilibrios bajo cada uno de los dos condicionamientos distan por tanto $O_{A,\nu,\epsilon}(n^{-1/3+\epsilon})$ en variación total.

En efecto, para $n$ grande sea $a$ de [238] con parámetro $\min(\epsilon,1/12)$, $j=\lceil 2a+2\rceil$. En el éxito de [238, (1)]
$$
            Z_{-j}(0)\le Z_n(u)\le Z_j(0)
$$
pues $-1<n-u/\ell\le0$. El fallo en intersección con $E\cup F$ cuesta a lo sumo $C_p\sqrt{n/N}\,n^{-p}$ para $p$ arbitrario, empleando [238] con cada una de las dos parejas testigo y caja fija. Las dos afirmaciones de orden son las mismas con cualquier testigo. Fuera de esa excepción ambos eventos quedan entre la presencia en $(j,n]$ y la presencia en $(-j,n]$ en el corte inicial. Por [230, §2] $p_k=\Pr(Z_k(0)>Z_0(0))$ es la restricción de una función cóncava nula en cero. De ahí, por [227],
$$
        p_{n+j}-p_{n-j}\le\frac{2j}{n-j}p_{n-j}
                         \le C\sqrt{n/N}\, n^{-1/3+\epsilon}.
$$
Usamos $j<n/2$. Para $n$ acotado basta [230, (4)], que también da probabilidad de ambos sucesos $\ge c_A\sqrt{n/N}$ en todo el rango. De la fórmula de densidades para los condicionamientos se obtiene la afirmación de variación total.

### 2. Por punto y bajo la ley ordinaria

Usamos la intensidad $p$, la escala $R$, una unidad $d$ y la ley de Palm por punto $P^\circ$ de acuerdo con la tabla
$$
 \begin{array}{c|cccc}
    &p&R&d&P^\circ\\ \hline
   \text{sitios}&p_s&N&1&P_s^\circ\\
   \text{eventos}&p_t&H&\ell&P_t^\circ .
 \end{array}
$$
En ambos casos $R=dN$. $G$ es la brecha hasta el siguiente punto en unidades físicas. Escribamos
$$
       P(u)=p\mathbb E^\circ\min(G,u),\qquad
       B(x)=1-S_*(x),\qquad
       \Pi(x)=\int_x^\infty\frac{e^{-y/2}}{\sqrt{2\pi}\,y^{3/2}}\,dy .
$$
Por [230, §2] $P$ es la probabilidad ordinaria de presencia a longitud $u$, con interpolación lineal entre enteros en espacio. Existe $e=e(\nu)>0$ tal que para $1\le m\le A N$ real y en los dos casos
$$
 \begin{split}
       |P(dm)-B(m/N)|&\le C_A\sqrt{m/N}\,m^{-e},\\
       \left|p R\,P^\circ(G>dm)-\Pi(m/N)\right|
                       &\le C_A\sqrt{N/m}\, m^{-e}.              
 \end{split} \tag{2}
$$
Las constantes también dependen de $\nu$. En particular, para $1\le m\le N$,
$$
    p\sqrt{R\,dm}\ P^\circ(G>dm)
            =\sqrt{2/\pi}+O_\nu\big(m^{-e}+\sqrt{m/N}\big).        \tag{3}
$$
En la segunda línea de (2) el error es relativo de potencia en cada rango escrito, pues $\sqrt{x}\Pi(x)$ se mantiene separado de cero en $0<x\le A$.

Para la primera línea en espacio y $m$ entero $\le N$ usamos [237, (2)]. Si $N<m\le (A+1)N$ entero se aplica [222, (2)] con tamaño $m$, índices $-\sqrt{m/N},0$ e intervalo $[0,1]$, ampliando el grado de $\nu$ a $\nu+1$. Así el error es $O_A(m^{-e_0})$ para cierto $e_0>0$ que puede elegirse común a los dos rangos. Por [219, §3] para $V$ normal estándar
$$
                 B(x)=\mathbb E\min(1,x/V^2),\quad
                 B'(x)=\Pi(x),\qquad x>0 .
$$
El paso de entero a real cuesta $O(1/\sqrt{m N})$ por monotonía y $\Pi(x)\le C x^{-1/2}$. Para tiempo usamos la misma fórmula en $n=\lfloor m\rfloor$, con (1) y traslación de la columna $n$ a cero para el segundo evento. Se obtiene la primera línea con algún exponente $\alpha>0$, que tomamos $\le1/6$ y que sirve también ampliando la constante $A$ a $2A+2$.

Para la segunda línea sea $x=m/N$ y $h=m^{-\alpha/2}$. Para $m$ mayor que una constante, $h\le1/2$ y $m(1-h)\ge1$. Por concavidad, la derivada por la derecha de $y\mapsto P(Ry)$ en $x$ está entre las dos secantes a distancia $xh$. Esa derivada es $p R\,P^\circ(G>dm)$ aun en los átomos, por convergencia dominada. Cambiar $P(Ry)$ por $B(y)$ en cada secante cuesta $O_A(x^{-1/2}m^{-\alpha}/h)$ por el primer renglón. Cada secante de $B$ dista a lo sumo $C h x^{-1/2}$ de $\Pi(x)$ porque $|B''(y)|\le C x^{-3/2}$ para $y\in[x/2,2x]$. Así basta $e=\alpha/2$. En $m$ acotado usamos [230, (1)] y la cota de $\Pi$. Finalmente $\Pi(x)=\sqrt{2/\pi}\,x^{-1/2}+O(1)$ en $(0,1]$ por integración del error de quitar el exponencial hasta uno. Esto prueba (3).

### 3. Qué se trasladó

Para las dos ventanas anidadas seguimos el argumento del tomo IX, cap. 198 §4 [DFU], versión cbb0d2d5999dbbb7, dictámenes §§6 y 10 [DFU], e23b126057749b63. El uso de [238] con los dos testigos evita la necesidad de un cono de ancho $O(n)$ en tiempo físico $\ell n$. El control físico para duración menor que $\ell$ se encuentra en [232], con una referencia diferente. Para la derivada se usó la inversión local de [230]. La potencia en (2) se mide con el avance efectivo, aun si la duración física crece mucho más rápido que cualquier potencia de ese avance.

---

<a id="capitulo-240"></a>

## [240] Coeficiente de la raíz de una brecha de Palm y transición entre exponentes

Usamos los dos muestreos por punto de [225] y las unidades de [239]. El término principal de la media temporal de la raíz se simplifica si se conserva la ley por evento. Al ponderar por la intensidad hay una corrección explícita que puede divergir.

### 1. Resultados

Sean $N,\ell\to\infty$, $N=2\ell/\delta^2\le\ell^\nu$, $H=\ell N$, $p_s,p_t$ las intensidades de sitios ocupados y de pagos positivos. Escribimos $G$ para la longitud física de la siguiente brecha desde un punto bajo la ley de Palm correspondiente, sin ponderar por masa. Entonces
$$
 \begin{split}
 p_s\sqrt N\,\mathbb E_s^\circ\sqrt G
           &=\frac{\log N}{\sqrt{2\pi}}+O_\nu(1),\\
 \mathbb E_t^\circ\sqrt G
           &=\frac{\log H}{\sqrt\pi}+O_\nu(1),\\
 p_t\sqrt H\,\mathbb E_t^\circ\sqrt G
           &=\frac{1}{\sqrt{2\pi}}\left(
                    \log N+\frac{\log\ell}{1-\sqrt{2/N}}\right)+O_\nu(1).
 \end{split}                                                       \tag{1}
$$
El denominador temporal de la última línea no se puede reemplazar por uno con resto acotado si $(\log\ell)/\sqrt N$ es no acotado. Por ejemplo, se admite $N=\log\ell$. Las dos fórmulas de tiempo son compatibles porque
$$
             p_t\sqrt H=
             \frac1{\sqrt2(1-\sqrt{2/N})}+O_\nu(\ell^{-1/16}).
                                                                    \tag{2}
$$

Hay una descripción de todos los órdenes cercanos al crítico. Para $b>0$ sea $h=b-1/2$ y
$$
      D_h(L,U)=\int_L^U v^h\,\frac{dv}{v}
         =\begin{cases}(U^h-L^h)/h,&h\ne0,\\
                         \log(U/L),&h=0 .
           \end{cases}
$$
En la observación espacial ponemos $(R,C_*,a_*)=(N,\sqrt{2/\pi},p_s\sqrt N)$ y en la temporal $(R,C_*,a_*)=(H,2/\sqrt\pi,1)$. Uniformemente en $b$ en cualquier compacto de $(0,\infty)$ y $1\le L\le U\le R$,
$$
 \left|a_*\,\mathbb E^\circ[G^b\mathbf1_{\{L<G\le U\}}]
                -b C_* D_h(L,U)\right|\le C\max(L^h,U^h).         \tag{3}
$$
Para la media completa vale el mismo resultado con $L=1,U=R$ en los términos deterministas.

En particular para $b=1/2+\theta/\log R$, $|\theta|$ acotado, bajo la ley por punto con peso $G^b/\mathbb E^\circ G^b$, el logaritmo $\log G/\log R$ dista $O(1/\log R)$ en Kolmogórov de la probabilidad en $[0,1]$ con densidad proporcional a $e^{\theta x}$. Esta afirmación se refiere a una brecha bajo una ley ponderada. No es un promedio empírico de una lista de brechas dependientes.

### 2. La intensidad temporal con resto uniforme

Escribimos $M=\sqrt\ell$. En [208, (4)] $r=-M+O(M^{-2})$. Para $0\le u\le\delta$ tenemos $\delta/M=\sqrt{2/N}=o(1)$. La función $v$ es convexa por [208, (1)] y localmente Lipschitz por ser un supremo de funciones afines de pendientes acotadas. Donde existe $v'(r+u)$, cualquier dirección óptima coincide con esa derivada. Por [208, (5)] uniformemente ahí
$$
          v'(r+u)=(-r-u)^{-2}+O(M^{-5})
                    =(M-u)^{-2}+O(M^{-5}).
$$
Se ha usado el primer renglón de [208, (5)], sin derivar el resto del segundo. Por integración y continuidad absoluta
$$
             \Delta v=\frac{\delta}{M(M-\delta)}+O(\delta M^{-5}).
$$
Esto conserva un factor $\delta$ aun para intervalos de pendiente muy cortos. Sustituyendo en [232, (3)] y usando $\sqrt H=M\sqrt N$ se obtiene (2).

### 3. Un error integrable en la longitud logarítmica

En ambas observaciones
$$
       \int_1^R\left|a_*\sqrt u\,P^\circ(G>u)-C_*\right|
                            \frac{du}{u}\le C_\nu .               \tag{4}
$$
En espacio es [239, (3)] integrado con $m=u$. Para tiempo, primero en $1\le u\le\ell$, por [232, (2) y (5)],
$$
     \left|\sqrt u\,P_t^\circ(G>u)-2/\sqrt\pi\right|
                    \le C_\nu\left(u^{-1}+(u/\ell)^{1/8}\right).
$$
El error es integrable con norma uniforme. Entre $\ell$ y $H$ escribimos $m=u/\ell$. Por [239, (3)] y (2),
$$
     \left|\sqrt u\,P_t^\circ(G>u)-2/\sqrt\pi\right|
       \le C_\nu\left(m^{-e}+\sqrt{m/N}+N^{-1/2}+\ell^{-1/16}\right).
$$
Los términos constantes se integran sobre una longitud logarítmica $\log N$, que es $O_\nu(\log\ell)$. Así se obtiene (4). Aquí importa la distinción entre $\log N$ y $\log H$, pues no se ha supuesto $\log\ell=O(\log N)$.

Al escribir $T(u)=P^\circ(G>u)$, se tiene incluso en las longitudes atómicas
$$
 \mathbb E^\circ[G^b\mathbf1_{\{L<G\le U\}}]
    = L^b T(L)-U^b T(U)+b\int_L^U u^b T(u)\,\frac{du}{u}.
$$
Los bordes multiplicados por $a_*$ cuestan $O(\max(L^h,U^h))$ por [230, (1)]. En la integral usamos (4) y el mismo máximo. Se obtiene (3). La contribución de $G\le1$ es acotada y la de $G>R$ cuesta $O(R^h)$ por [230, (1)] con orden de cola mayor que el supremo de los exponentes considerados. Esto da el enunciado para la media completa.

Para $b=1/2$ resultan las dos primeras líneas de (1). Multiplicando la segunda por (2) se obtiene la tercera, porque $N^{-1/2}\log N$ y $\ell^{-1/16}\log H$ son acotados. Para la ley ponderada con $b=1/2+\theta/\log R$ aplicamos (3) entre $1$ y $R^x$, $0\le x\le1$. El término principal es $b C_* \log R\int_0^x e^{\theta y}\,dy$ y los errores incluyendo el extremo inferior son $O(1)$ uniformemente para $\theta$ acotado. Se divide por la fórmula de la media completa con término principal de orden $\log R$. Las dos colas exteriores cuestan $O(1/\log R)$ en esa ley. En $\theta=0$ la ley de comparación es uniforme.

### 4. Por debajo del exponente crítico en tiempo

Para $0<b<1/2$ fijo, si $L_0$ tiene la ley de $L$ en [232, (1)], se tiene además
$$
          \mathbb E_t^\circ G^b=\mathbb E L_0^b
                                 +O_{b,\nu}(\ell^{-e_b})           \tag{5}
$$
para algún $e_b>0$. La diferencia de colas en $(0,1)$ se acota por la variación total $O_\nu(\ell^{-1/8})$. Hasta $\sqrt\ell$ desde uno, el error relativo a $u^{-1/2}$ es $\le C_\nu\ell^{-1/16}$ por [232, (2)]. Desde $\sqrt\ell$ hasta infinito ambas colas son $\le C_\nu u^{-1/2}$ por [230, (1)] y [232, (5)]. Integrando contra $b u^{b-1}$ se obtiene (5) con $e_b=\min(1/16,(1/2-b)/2)$.

Se cotejó el tratamiento del exponente crítico del tomo IX, cap. 204 §1 [DFU], cbb0d2d5999dbbb7, con dictámenes §§9 y 10 [DFU], e23b126057749b63. Su estimación para listas en ventanas ocupadas y con tiempo medido en unidades de avance no se usó en esta prueba. Aquí se trata la ley por punto en unidades físicas y se integran las colas de [232] y [239] en los dos rangos. En particular ninguna estimación de la otra línea sobre brechas de tamaño inferior a una unidad de avance se aplica al intervalo $[1,\ell]$.
