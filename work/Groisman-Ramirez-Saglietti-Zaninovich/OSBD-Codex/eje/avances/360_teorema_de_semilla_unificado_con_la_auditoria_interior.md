# Teorema de semilla unificado con la auditoría interior

**15 de diciembre de 2026. Objetivo B.** Se verifican las entradas pendientes en [326, §4] con la versión revisada de densidad fija. Los resultados se apoyan en ambas investigaciones, con revisión interna. La rama del eje de [326, §§1–3] sigue sin utilizar el teorema de paisaje para OSBD interior.

## 1. Enunciado

En los relojes ordinarios bilaterales de tasa uno fijemos una sucesión determinista con
$$
      0<c\le c_0<1,\qquad cT\to\infty .
$$
La dirección $c$ puede cambiar con $T$. Escribimos $H$ para el premio de semilla en $(Ts,Tt]$ con las permanencias, $-\infty$ sin acceso, y $H^+=\max(H,0)$. Sean
$$
 \begin{gathered}
     r=-G'(c),\quad \sigma^3=v''(r)\chi(r)^2/2,\quad
     \tau=2\sigma^2/\chi(r),\qquad
     a_T=\sigma T^{1/3},\qquad w_T=\tau T^{2/3},\\
     i=\lfloor cTs+w_T x\rfloor,\qquad
     j=\lfloor cTt+w_T y\rfloor,\\
     A_T^+(x,s;y,t)=\frac{H^+_{Ts,Tt}(i,j)
                    +r(j-i)-T(t-s)v(r)}{a_T}.
 \end{gathered}                                                       \tag{1}
$$
La varianza $\chi$ es por fila en equilibrio ordinario, en las unidades de altura física de [325, (1)]. Con $A_T$ denotamos el mismo campo dejando $H$ sin piso. Hay un acoplamiento de los experimentos de la sucesión y un solo directed landscape $\mathcal L$ tal que en cada compacto $\mathcal C$ de $\{s<t\}$, para todo $p\ge1$ fijo,
$$
  \boxed{\displaystyle
   \left\|\sup_{\mathcal C}|A_T^+-\mathcal L|\right\|_p\to0,\qquad
             \sup_{\mathcal C}|A_T-\mathcal L|
                                \xrightarrow{\mathbb P}0 .}          \tag{2}
$$
Se admiten simultáneamente las dos convenciones de inclusión en cada extremo temporal. Los supremos se entienden con control medible o en sentido exterior. Las interpolaciones de (1) en mallas regulares deterministas de paso tendiente a cero convergen en ley en $C_{\rm loc}(\{s<t\})$ con la topología uniforme en compactos.

En particular si $k\to\infty$ es entero y $\limsup(k-1)/T<1$, tomando $c=(k-1)/T$ se tiene
$$
 \boxed{\displaystyle
        \frac{H^+_{0,T}(0,k-1)-TG(c)}{\sigma(c) T^{1/3}}
                              \Longrightarrow {\rm TW}_{\rm GUE}.}   \tag{3}
$$
La conclusión admite el centro $kg(T/k)$ con el mismo divisor. Se tiene convergencia de momentos de todo orden fijo, también en acceso con $H$ para la ley condicionada al éxito. Las funciones de distribución convergen uniformemente en su argumento. La uniformidad sobre parámetros deterministas es para $cT$ suficientemente grande dado $c_0$ y una tolerancia. No se requiere un acoplamiento simultáneo en el continuo de direcciones.

## 2. Cotejo de la entrada interior

Usamos como teorema interior la ruta A09 en `../avances/auditoria_kpz/`, consultada en sólo lectura el 15 de diciembre. La tabla da prefijos del SHA-256. En las filas de capítulos numerados el directorio es `prueba/`.

| Fuente | Versión | Uso |
|---|---|---|
| `DICTAMEN.md` | d85706f6ab605333 | §§1, 3 y 5, fallo interno favorable |
| `RUTAS.md` | 0143574379f5ac5b | A09, sin hipótesis de secantes |
| `DEPENDENCIAS.md` | 219169a49683d39a | Insumos de A08 y A09 |
| `VERSIONES.tsv` | a0fa86512b01f93a | Versiones de los capítulos |
| `01_modelo.md` | 93ea5f5cd5d0db5a | Líneas 5–7, 24–39, (Dual) |
| `03_equilibrio.md` | cf6eb30e13fe82ad | Líneas 12–28, ley y unicidad |
| `06_velocidad.md` | 965f6e6cf985d751 | M14, (Inversas) |
| `53_browniano.md` | e844e540da3eb6b2 | J56, varianza por fila |
| `55_cocientes.md` | a8f92a16dba8caee | J63–64, curvatura positiva |
| `61_conversion.md` | 82b19268d9721929 | U01–04, líneas 5–62 |
| `74_osbd.md` | a6be33d5442d2f38 | Líneas 5–26, (Campo-OSBD) |
| `76_conclusion.md` | bb6651588ec38893 | A08–09, (Paisaje) y (GUE) |

En `lecturas/` se cotejaron `integral_segundas.md`, 1a3124b1336eb23a §§4–5 y 8, y `cierre_paisaje.md`, 3fe46e6572f2dcaa §§1, 7 y 8. Esta última lectura verifica la implicación de los insumos previos y la versión actual de 76. El control de esos insumos es el declarado por separado en el dictamen. El programa `control_interior_360.py` cotejó las 244 implicaciones de la ruta A09, marcadas verificadas en el inventario, y las 742 relaciones con filas anteriores de esa ruta. Comprobó las huellas de los 62 archivos de prueba en el registro de versiones. El sello conjunto en el orden de esa ruta comienza por 2f06992cfdb3b10e. No figura la carpeta de este trabajo entre las fuentes del inventario, ni hay llamadas a su ruta desde esos capítulos. En particular la identificación interior usa su propia ley de referencia, la curvatura allí demostrada y la comparación de 70–76. En la prueba del eje la comparación abstracta también se usa, con una verificación diferente de las hipótesis y la referencia de [290]. Además se cotejó `lecturas/manuscrito.md`, 005f26ee4d7aaeb4, dictamen favorable sobre el manuscrito, en particular líneas 5–22, 220–265 y 265–305. El programa también comprobó la igualdad de las 62 fuentes con los originales revisados en su archivo comprimido de huella 36675b400402e076, incluido el capítulo 53 actualizado después de las primeras lecturas. La comprobación informática controla el grafo declarado. El fundamento matemático de la entrada es el teorema interior revisado en su propia línea.

Los máximos $W_T(r)$ de 01 y [208, §1] tienen la misma ley para cada precio y duración fijos, pues en los cortes deterministas no hay marcas casi seguramente. Por sus límites en primera norma se trata del mismo $v$. Las dos definiciones de $G$ coinciden por (Dual) y [208, (3)] y dan $G(c)=c g(1/c)$. La parametrización es $r=(v')^{-1}(c)$ con inversa continua en el interior. El coeficiente de 53 es la varianza de $h_0-h_n$ dividida por $n$ en el límite, con el mismo equilibrio ordinario de precio $r$ usado en [325]. Sólo se aplican las cotas de 61, 74 y 76 con $c$ en un compacto **interior fijo**, de modo que los precios quedan en otro compacto interior. En esa situación, para (1), 76 da convergencia al paisaje de la interpolación de 61 y proximidad en probabilidad a los crudos sobre compactos. La línea 52 de 61 da además momentos acotados del supremo con piso de todo orden fijo. Se han verificado las entradas pendientes de [326, §4].

## 3. Uniformidad y acoplamiento

Escribimos $K=cT$. Por [325, §5] y las cotas interiores de §2 hay constantes positivas, dependientes de $c_0$, que en todo el rango encierran entre sí cada una de las razones
$$
      \frac{a_T}{c^{-1/2}K^{1/3}},\qquad
      \frac{w_T}{2 K^{2/3}} .
$$
Ambas tienden a uno si $c\to0$. En un compacto de $s<t$ tenemos eventualmente $j\ge i$ porque $w_T/K\to0$. La probabilidad de algún fallo de acceso es $\le C e^{-dT}$, también admitiendo ambas convenciones de extremos. En efecto sean $t-s\ge d_0>0$ y $|x|,|s|,|y|,|t|\le D$. Se recorta $(s,t)$ hacia dentro con una malla fija de paso menor que $(1-c_0)d_0/8$, usando puntos estrictamente interiores. En los intervalos recortados la duración física excede a $j-i$ en al menos $(1-c_0)d_0 T/2$ para $T$ grande. Las filas involucradas son $O_D(T)$ en valor absoluto y basta unir el control de la cola inferior del alcance de Poisson de [208, §1] en los intervalos recortados y filas finales posibles. Se prolonga por verticales.

En toda subsucesión extraemos otra en que $c$ converge. Si el límite es positivo aplicamos §2. Si es cero, usamos [326, (4)–(5)] con $\ell=1/c$, $K=cT$ y los argumentos espaciales multiplicados por $w_T/(2K^{2/3})$. Los enteros $i,j$ son así exactamente los de (1), también en el centro. El cambio de divisor es por un factor tendiente a uno y las nuevas coordenadas permanecen en un compacto fijo mayor. Como en [326, §4], la ley límite es la del paisaje por reflexión espacial simultánea. Los momentos de cualquier orden fijo del supremo de (1) se mantienen acotados en esa subsucesión por [326, (5)] y los momentos del paisaje usados allí.

Tomemos para toda la sucesión la interpolación multilineal de (1) sobre malla de paso tendiente a cero, poniendo valor cero fuera de $\{s<t\}$ en los vértices. En las dos alternativas de la extracción, la distancia uniforme entre el campo con piso y su aproximación continua en un compacto mayor tiende a cero en probabilidad. El módulo de la aproximación al diámetro de las celdas también, por ajuste. Por convexidad de la interpolación, la nueva malla conserva ambas conclusiones, así como la ley límite. Los momentos del supremo se controlan también desde el compacto mayor. Por el criterio de subsucesiones valen la convergencia de la interpolación común, la aproximación en probabilidad y la acotación de los momentos para la sucesión completa. Para la última conclusión, una divergencia a lo largo de alguna subsucesión sería imposible después de extraer.

El espacio de funciones continuas con convergencia local uniforme es polaco. Representamos las interpolaciones con convergencia casi segura a un solo paisaje y completamos los relojes por su distribución regular condicional en cada una, como en [290, §4]. Los relojes se pueden realizar en un producto numerable de espacios estándar de configuraciones localmente finitas. En esta realización el error con piso en cada compacto tiende a cero en probabilidad y luego en toda norma fija por los momentos de orden superior y los del paisaje.

Para incluir las variantes temporales en la misma cota, en cada caja se pueden realizar las inclusiones deseadas mediante extremos $Ts',Tt'$ arbitrariamente cercanos, en la convención ordinaria y con las mismas filas. Se usan las filas finitamente numerosas entre $i,j$ y la finitud local de sus marcas. Se toman $x'=x-cT(s'-s)/w_T$ y análogamente $y'$, conservando exactamente los pisos. El cambio en el centro tiende a cero al acercar los extremos para cada $T$ fijo. La continuidad del mismo paisaje y el error uniforme sobre un compacto mayor dan la cota simultánea. Por el acceso ya verificado se obtiene también (2) sin piso.

En $(0,0;0,1)$ para $K=k-1$ se tiene $Tv(r)-r(k-1)=TG(c)$, y (3) se sigue de la ley del paisaje en ese punto, con las fuentes de [326, §2] y 76. Para $T$ grande el valor $k/T$ sigue por debajo de una constante menor que uno. En $[c,c+1/T]$ la derivada $G'$ está acotada en módulo por $C c^{-1/2}$ por [208, (4)] y continuidad interior. Por ello
$$
              \frac{|kg(T/k)-TG(c)|}{a_T}\le C K^{-1/3}.
$$
La convergencia de momentos condicionada resulta de los momentos con piso, Hölder y el fallo exponencial de acceso. La uniformidad en el umbral se sigue de la continuidad de la ley límite como en 76 y su revisión. La uniformidad para parámetros deterministas de estas afirmaciones y de la aproximación en (2) en el sentido del ínfimo de errores sobre acoplamientos se deduce por contradicción eligiendo una sucesión testigo. Sólo se ha aplicado el resultado interior para **semilla**. $\square$
