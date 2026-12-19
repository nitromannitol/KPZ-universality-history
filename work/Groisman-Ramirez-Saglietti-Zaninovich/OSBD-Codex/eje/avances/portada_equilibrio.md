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
