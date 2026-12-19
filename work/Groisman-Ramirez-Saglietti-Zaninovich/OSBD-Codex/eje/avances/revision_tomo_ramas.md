# Tomo XII · Revisión independiente de la integración

**15 de diciembre de 2026 UTC. Dictamen favorable sobre el tomo recompilado.** Cotejé [la portada](portada_ramas.md), [el manuscrito](manuscrito_ramas.md), [la composición](manuscrito_ramas.tex), [el PDF de 44 páginas](manuscrito_ramas.pdf) y [el generador](tomos_eje.py) con las notas y los dictámenes de [304]–[315]. Las cuatro precisiones pedidas para las pp. 2–4 quedaron incorporadas. No encuentro una pérdida de hipótesis ni un cambio de conclusión al integrar. **Las dos cotas de [305, (1)] siguen pendientes.** El tomo da la reducción condicional y herramientas para abordarla. En particular [315] todavía trabaja en la ley ordinaria.

## 1. Versiones y método

Las huellas son los primeros 16 caracteres de SHA-256. Para la versión revisada se tiene `f444a2f221540f1e` en la portada, `5c2e49c95aa2b486` en Markdown, `afc40da4d79bea24` en TeX, `a4fee00ae0426277` en PDF y `5473d1e0a8b1f9a3` en el generador.

| Capítulo y dictamen | Primera página | Nota incorporada | Etiquetas |
|---|---|---|---|
| [304](revision_304.md) | 7 | `570a3d53be911229` | 4 |
| [305](revision_305.md) | 11 | `b475554bbd3bd301` | 5 |
| [306](revision_306.md) | 14 | `0694ac8c487c7e4c` | 6 |
| [307](revision_307.md) | 17 | `06e004084e229077` | 7 |
| [308](revision_308.md) | 21 | `f0e7c89fde017d84` | 7 |
| [309](revision_309.md) | 25 | `86c7826cf9b6f1aa` | 5 |
| [310](revision_310.md) | 28 | `d9a164c0f2383a2e` | 3 |
| [311](revision_311.md) | 31 | `0f4f187dabbaba6e` | 9 |
| [312](revision_312.md) | 34 | `dc5c2156690227fc` | 5 |
| [313](revision_313.md) | 38 | `30c2058adeddd99b` | 3 |
| [314](revision_314.md) | 40 | `02d39a8a2efe1004` | 4 |
| [315](revision_315.md) | 42 | `b4788655da85b2b3` | 4 |

Once notas llevan la huella de su propio dictamen favorable. En [313] la lectura inicial se refería a `6ae1999541102057`. El párrafo final del §3 incorporado en la p. 39 recoge la precisión de [la revisión de 313, §4](revision_313.md), cotejada también en [la de 315, §1](revision_315.md). Al separar las caras y los intervalos abiertos, agotar las desigualdades estrictas por márgenes cerrados y minimizar en el compacto se conservan las parejas admisibles aisladas que podrían perderse restringiendo directamente las épocas a racionales.

Comparé cada cuerpo del Markdown con la nota correspondiente por separado, sin usar la función de edición para reconstruir el original. Cambian el nivel del título, la fecha introductoria, las viñetas, el formato de las fuentes de densidad fija y la posición de dos rótulos respecto del cierre de un entorno de alineación, en [305, (3)] y [306, (1)]. En la p. 11 se conserva expresamente «Resultado condicional». Se preservan las listas y las hipótesis de los lemas. Este dictamen controla la integración y las interfaces con las conclusiones revisadas. Descansa en los dictámenes de la tabla para las pruebas individuales.

## 2. Ley, unidades y reducción

* El precio es $r=\mathbb E(h_{i-1}-h_i)$, con $j=v(r)$ y $c=v'(r)$. En [304]–[306], $r=Mp$ con $p$ en un compacto negativo y $c'=M^2c$ acotado y separado de cero. La elección $M=c^{-1/2}$ comienza en [307] y da $p\to-1$, $c'=1$. El transversal $i-u$ usa tiempo reducido. Se preservan $T w_{1/B_T}(p)=4B_T^2$ para duraciones grandes, $R_T=B_T^2$ para tubos y $2R_T$ como divisor espacial del campo. En los comparadores de [314] se conserva $M$ al inclinar el precio.
* En las pp. 2, 7 y 14 se distinguen $I_{ab}=D_{ab}+B_{ab}/2$, su integral en las filas y en el tiempo físico $\mathcal I_{ab}$ y la esperanza $\mathfrak m_{b-a}$. En $d\nu_n=I_{0n}\,d\lambda/\mathfrak m_n$, la medida $\lambda$ ya incorpora el ambiente ordinario. Integrar el punto da densidad $\mathcal I_{0n}/\mathfrak m_n$ sobre ese ambiente. La p. 2 ya distingue ambas leyes. Con $1/2\le\mathfrak m_n\le C$, la segunda línea de [305, (1)] equivale, a constantes uniformes, a controlar el sesgo normalizado. En [306] se preservan la independencia conjunta de los auxiliares respecto del fondo y el punto, el nuevo sorteo condicional y la elección inferior. El cambio de tiempo lleva el factor $M^2$ tanto a la integración de puntos como a la intensidad ordinaria.
* La p. 2 ya precisa el radio $n^2$ y la normalización $\|F\|_\infty+M\sqrt n\sum_z L_z(F)\le1$ para pruebas invariantes por suma común. En la p. 11 se comparan $D\le D'\le2D$ al mismo precio, con $D\ge M^{P_0}$, $P_0\ge40$ fijo, en un compacto ampliado alrededor de $-1$. El $n$ de la síntesis corresponde a $D$. El tamaño posterior de apertura satisface $n\ge M^{2P_0}$. Se conservan la potencia $1024$, la pérdida a $1023$ y $\Gamma(p)^2=2\mathfrak m_\infty/c'$, de modo que la varianza física por sitio sería $2\mathfrak m_\infty/c$. La potencia $25$ de la estimación final cubre el $24$ enunciado. La conclusión sobre todos los compactos y el empalme con [292, §2] retienen sus respectivas hipótesis.

## 3. Del reloj al control por coronas

* En [307, (5)] la cola bilateral es para una pareja determinista dentro del rango prescrito. El suceso de existencia con toque de celda recibe la cota superior. La entrada de [290] es el paisaje con el reloj de radio positivo, previo a la comparación de [305]. En [308] se conservan el marco común determinista y una misma regla extrema. La probabilidad comparable con $\min(1,n/R_T)$ corresponde a orígenes en equilibrio ordinario. La localización de la separación ordinaria y la del punto marcado tienen errores distintos en (6) y (7).
* En [309] el umbral se fija con información exterior y la estimación condicional incluye la existencia del competidor con suficientes pasos moderados. La probabilidad de perder esos pasos se estima en la ley ordinaria. La p. 3 ya explicita el orden $\lim_{\rho\downarrow0}\limsup_{M,T\to\infty}$ de [310]. Se conserva la coincidencia exacta en el corte $\beta'<\beta$ para todas las consultas vecinas del ensayo, en ambos sentidos de lectura y con las dos listas prefijadas o conjuntamente independientes de la losa.
* En [311] la duración es completa y el cobro compartido se obtiene por pareja en la misma losa. Puede variar la marca de una pareja a otra. El control de salida $H+14C$ se convierte a altura física multiplicando por $MB$ y se suma en losas disjuntas en tiempo. [312] distingue el cobro por parejas del sitio de reunión de todos los óptimos exactos de §1. En el ensayo de dos ambientes se mantiene la misma muestra local ordinaria dados ambos exteriores, con las mismas decisiones de construcción y el mismo centro para los activos comparados.
* En [313] se prescribe una punta y la otra queda libre en (2). Las posiciones se expresan en filas y se dividen por $R$, con $\xi=1/40$. En [314] la p. 4 ya describe el encaje de **incrementos** entre los de rectas evolucionadas. El evento $E_k$ se lee en los últimos $2s_k$, aunque la unión pueda requerir historia arbitrariamente larga. En [315] las excepciones se presupuestan por centro, con simultaneidad para hasta $n^{A_0}$ centros deterministas y fallo $O(n^{-H})$. Se mantienen la distinción entre $\ell_m$ y $L_0$, el sentido temporal de cada ensayo lateral y la fijación conjunta de las listas al condicionar. La portada reserva para la continuación la comparación de masas.

## 4. Referencias y PDF

Ejecuté en modo de verificación `python3 -B avances/tomos_eje.py ramas --verificar --pdf`. Concuerdan 12 capítulos en cinco partes, 48 secciones y subsecciones, 122 fórmulas separadas, 1446 en línea y 62 etiquetas. Contrasté además el orden y el destino de las 227 referencias numéricas en prosa entre Markdown y TeX. De ellas, 116 llevan a los capítulos del tomo. Las otras 111 llevan a la ficha del tomo que incluye el capítulo citado, 84 a [Escala], 22 a [Corr], cuatro a [Unif] y una a [Equil].

Los 38 identificadores distintos de [DFK] coinciden con las huellas de archivos consultados en lectura en `../avances/auditoria_kpz/`. Hay 41 menciones en el PDF. Las tres históricas remiten a `revisadas/25_excesos_v1.md`, `revisadas/33_ramas_v1.md` y `revisadas/39_premios_v1.md`. En [305] la referencia abreviada `6d142f9c97972021` identifica `lecturas/browniano.md`. La bibliografía y la p. 19 conservan el mismo enlace de [TW] a la página 7 de la versión citada, ecuaciones (22) y (24).

Revisé las 44 páginas renderizadas, los folios, las tablas de versiones de las pp. 7 y 14 y los rótulos de las fórmulas por capítulo. Hay 27 marcadores y 168 destinos con página válida. Las 424 áreas de enlace interno, incluidas la navegación y las citas partidas entre líneas, apuntan a destinos existentes. El índice lleva a las doce páginas de la tabla. No vi recortes ni fórmulas superpuestas. Para copiar fórmulas conviene usar el TeX. En la extracción automática de la p. 2 con `pypdf` el signo de suma de los costos Lipschitz se lee como otro carácter, aunque comprobé que se imprime correctamente en el PDF.
