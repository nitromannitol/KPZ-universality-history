# Revisión independiente de la integración del tomo XI

**15 de diciembre de 2026 UTC. Dictamen favorable para la edición de 47 páginas.** Verifiqué la correspondencia entre la portada, las trece notas, sus dictámenes, la composición y el PDF. Quedan resueltas las observaciones sobre los guiones de las órdenes, el alcance a entrada fija y el signo del corrimiento. No encontré otra objeción a la integración. Tomé las demostraciones individuales y los controles aritméticos de sus revisiones respectivas.

## 1. Corte y referencias

Identifico los archivos por prefijos SHA-256. Cotejé [portada](portada_pareja.md) `603a7a5cec751f51`, [compositor](tomos_eje.py) `533f1fcc62fdef3e`, [manuscrito](manuscrito_pareja.md) `12e6bb1925534f43`, [TeX](manuscrito_pareja.tex) `73191394b0d89c3a` y [PDF](manuscrito_pareja.pdf) `2ca4eec65730075d`. Las versiones de las notas incorporadas son las de la tabla. Los enlaces de la primera columna llevan a sus dictámenes.

| Capítulo | Página inicial | Fuente |
|---|---:|---|
| [280](revision_280.md) | 7 | `f08bbaf8831ecded` |
| [281](revision_281.md) | 9 | `949156ac35d18547` |
| [293](revision_293.md) | 11 | `88223dc73b50c656` |
| [294](revision_294.md) | 16 | `86ac90d916ae0b6e` |
| [295](revision_295.md) | 19 | `dec58afa9c8645c6` |
| [296](revision_296.md) | 22 | `532bef282c566011` |
| [297](revision_297.md) | 25 | `debf8022a71c7599` |
| [298](revision_298.md) | 28 | `f7f8f73e743c36f2` |
| [299](revision_299.md) | 32 | `705084350ae9db72` |
| [300](revision_300.md) | 35 | `3b962bc9fdf0ccb3` |
| [301](revision_301.md) | 39 | `bd6fb1a150bd96ca` |
| [302](revision_302.md) | 43 | `f57f0ad54f733574` |
| [303](revision_303.md) | 45 | `f56764bbfd5a7384` |

Comparé cada capítulo con la fuente y controlé las precisiones posteriores al primer dictamen. En [293, §5] se trunca primero el valor físico y se comparan tests acotados. En [294, (2)] las brechas son enteras positivas. En [295] el retorno sin vaciado se usa como cota superior. En [296, (2)] se explicita la pareja central $i=\lfloor M/2\rfloor$. En [298] se recoge la [verificación separada](revision_298_variante.md) de la igualdad para $I_B$ y la cancelación del perfil de tiempos grandes.

Desde `eje/` pasó `python3 -B avances/tomos_eje.py pareja --pdf --verificar`. Hay 51 secciones y subsecciones, 160 fórmulas separadas, 1700 en línea y 80 etiquetas. Cotejé por separado las 206 referencias numéricas de la prosa en orden. Las 117 internas apuntan a los capítulos correctos. Las 89 externas llevan a la ficha bibliográfica del tomo correspondiente en la página 5. Comprobé la presencia de los capítulos en los tomos I, II y VII, con 8, 38 y 43 referencias respectivamente. Se conservan las trece anclas del índice. Los 28 marcadores y los 417 enlaces del PDF resuelven a destinos válidos, incluidos los de navegación y las citas partidas en dos líneas.

## 2. Fórmulas y reproducción

Tras normalizar fechas, jerarquía de títulos, viñetas y posición de etiquetas, las intervenciones de composición se limitan a [280], [281] y [301]. Revisé la representación de las 47 páginas y las etiquetas por capítulo. No observé cortes de fórmulas ni pérdidas de signos. En [280] el intervalo de $g(5)$ pasa al cuarto renglón del ejemplo, con los mismos extremos. Se preservan los pisos de inviabilidad y el signo $-\mathbb E\delta$ del aporte a la pérdida. En [281] se identifican por nombre la [revisión de 266, §5](revision_266.md) y su [segundo dictamen](revision_266_variante.md). En [301] la separación de (2) y (3) conserva las dos hipótesis y las referencias a ambas.

En el PDF anterior los pares de guiones en el código se extraían como una raya. En esta edición el compositor inserta `-{}-`. Leí las cuatro órdenes de las páginas 8 y 10 con `pypdf` y `pdfplumber`. Ambas lecturas coinciden carácter por carácter con el manuscrito, incluidas `--grupos --h 1 --fila-max 1 --orden 24` y `--control`. Para reutilizar fórmulas conviene tomar las fuentes, porque algunos signos extensibles se extraen como identificadores de glifo aun cuando se ven completos.

## 3. Alcance y convenciones

La página 3 distingue los aproximantes a orden fijo de [280] de la certificación por anchos obtenidos para una entrada dada. Se mantienen la distinción entre $n$ avances y $n+1$ filas de semilla y el costo de la malla completa. Las dos diagonales de [281] son las de $[\mathcal L^k]I$ para $k\ge1$ fijo, de signos positivo y negativo a potencias $3k+2,3k+3$ de $x$. Se conserva la justificación hasta $\mu=2$. La variable de malla y el orden de [280] son locales. En las masas de puente rigen $x=\ell^{-1/2}$ y $q=(1+x)^{-1}$.

La reducción [293]–[296] conserva la ley del último máximo y la lectura crítica mediante la cadena transformada. La parte positiva sólo procede del vértice. La parte negativa incluye el vértice y ambos semiejes abiertos. La identidad $I_B=1/(1+x)$ de [298] usa los pesos armónicos indicados. Para los extremos variables siguen haciendo falta [299]–[302]. Se preserva en [303, (2)] el cambio de índice que admite $m=0$ en la última fila con factor $q(m+2)/(m+1)$. El coeficiente del vértice se distingue como $B_-^0$ y $q^4$ aporta $-4S_0$.

Con $j=j^+-j^-$ y $2\log(1/x)=\log\ell$, el signo de $d_A<0$ se invierte. En la altura el numerador común es $2048-27=2021$ sobre $162\sqrt3\,\pi$, con factor $\kappa^2$. La portada retiene $-T(\ell,U)$ para el intervalo determinista de [265] con las obligaciones intermedias y el resto $\ell^{-5/2-1/2000}$. Queda abierta la cancelación del logaritmo en $g-g_3$.

La página 4 restringe correctamente el corrimiento positivo del centro $g_3-T$ a $0<z<\infty$. En [303, §3] es nulo en cero y se trata por separado la divergencia en grado fijo. Para el centro con ambos términos de cinco medios se mantienen los rangos suficientes $\nu<18003/4000$ y $a<18003/22003$, la cota independiente de pendiente, los perfiles entre semilla y plano y la reflexión de la carta física.
