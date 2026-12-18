# Lectura independiente de las invocaciones del tomo I en III.53–102

15 de diciembre de 2026, Santiago de Chile (UTC−3). Examiné la deducción de (CU) y sus entradas. Tomé el manuscrito [V228](../../objetivo_2/manuscrito_forma.md), [V227](../../objetivo_2/manuscrito_equilibrio.md), sus originales y las pruebas [AK01–55](../prueba/). En V180.3, por ejemplo, la clave indica el archivo y el punto precede al número de línea física. En AK las líneas corresponden a la prueba activa. Las claves y las huellas se detallan al final.

**Dictamen.** No encontré una dependencia circular de (CU), de (IB), de la presión cúbica, del paisaje o de la existencia previa de $v''$ en esta ruta de AK. Los reenvíos del tomo III son abreviaciones que hay que descomponer. En particular, importar literalmente (Celda) de I.5, el equilibrio browniano de I.19 o la aproximación a escala temporal cúbica de I.22 introduciría hipótesis injustificadas. Identifico abajo los reemplazos y las partes que pueden suprimirse. Este dictamen se refiere a las dependencias hasta el cierre de la curvatura. La identificación posterior del paisaje requiere otra prueba.

## Alcance de la comprobación

Contrasté las 50 secciones de III.53 a III.102 con los 50 originales. Coinciden línea por línea desde la línea 3 al normalizar el nivel de los títulos y los destinos de los enlaces. Si el título de capítulo cae en la línea $s$ del manuscrito, la línea $i\ge3$ del original se lee en $s+i+1$. En los 21 originales de I controlados sólo hace falta unir V114.189–190 en V227.2788 además de esas normalizaciones. Conté las remisiones a capítulos y busqué también los rótulos usados sin enlace, los enunciados previos realmente necesarios y las pérdidas de escala. No computé el aviso general de V228.39 ni los adelantos del índice como lemas.

| Tramo de V228 | Enlaces a capítulos de I | Capítulos que reciben los enlaces |
|---|---:|---|
| III.53–79 | 4 | I.3 dos veces, I.5, I.1 en una exclusión |
| III.80–94 | 29 | I.11 dos veces, I.5 dos veces, I.3 ocho veces, I.18, I.1, I.4 dos veces, I.8 tres veces, I.9 dos veces, I.10 cinco veces, I.6 tres veces |
| III.95–101 | 34 | I.12 tres veces, I.15 cuatro veces, I.8, I.7, I.11 cuatro veces, I.13 tres veces, I.16 dos veces, I.17 ocho veces, I.18 cuatro veces, I.14, I.20 tres veces |
| III.102 | 1 | I.22 |

Así hay 67 enlaces a 18 capítulos antes de III.102 y 68 a 19 al incluirlo. El conteo incluye repeticiones y menciones programáticas. No es el número de premisas. Los capítulos I.2 e I.19 aparecen como antecedentes indirectos de otras pruebas y se pueden omitir. Los rótulos homónimos Entrada, Techo, Inicio, Perder y FondoCaja tienen demostración local en III. No trasladé sus versiones de I por coincidencia del nombre.

**Ley y signos.** Se trabaja localmente de modo uniforme para $r$ en un compacto interior, ampliado para los cambios pequeños, con $j=v(r)$, $c=v'(r)\in(0,1)$ y precio $+r$ por avance. El perfil es $(h_i-h_0+ri)/\sqrt n$ en $i/n$. La entrada de equilibrio es ordinaria, a tiempo y sitio deterministas e independiente del futuro. Para máximos y cruces el premio crudo sin acceso vale $-\infty$. Usar $H^+$ en estimaciones requiere controlar el fallo de acceso. Las masas de inserción se integran con ley ordinaria, conteo de filas y Lebesgue en el tiempo, con la marca ensayada agregada en la fórmula de Mecke. La ley marcada $\nu_n=I_{0n}\lambda/M_n$ se distingue de la ordinaria en todo el razonamiento. Al extraer una subsucesión, las probabilidades positivas de eventos del límite pueden depender de su ley. AK31 obtiene la uniformidad por contradicción antes de usarlas a escala finita.

## Cuadro de las invocaciones y su reemplazo

### De la forma a la cota difusiva

| Capítulo y líneas | Pieza de I o antecedente aparente | Justificación disponible sin curvatura |
|---|---|---|
| III.53–55, 57–63, 67–68 | Ningún enlace ni premisa de I. El título del archivo de la nota B citado en V153.24 puede sugerir una presión. | AK01–07 construyen apoyo, equilibrio, semilla, separación de velocidades y encaje. La conexión y las estimaciones de palabras son finitas. La convexidad estricta no da todavía una segunda derivada. El anuncio V156.117 no es una premisa de la prueba del extremo siguiente. |
| III.56 V180.3, 25–97 | I.3 §3, V116.63–114. Intercambio por capas. V384 §§8 y 12 es otro antecedente. | AK03.30–145 lo rehace para el tándem finito con borde de entrada de tasa $j$. Las dos orientaciones tienen el mismo factor producto de tasas. En el borde se absorbe el aporte de la entrada y la suma de respuestas tiene media $j$. El orden convexo de corrientes se obtiene antes de cualquier argumento de contactos a horizonte infinito. V173.75 sólo evoca el paso al límite de las colas. |
| III.64–66, 70–71, 73–75 | La predicción del bit y los §§79.2–79.4 del Objetivo 1 en V163.9,20,37 no son el tomo I. Tampoco se necesita toda la presión de III.64. | AK04.3–37 usa la martingala de listas con saltos $p_i\ge0$ y $\sum_i p_i=j$, que da la cota de exponenciales a ambos signos. AK07–08 prueban el encaje y la extinción por umbrales. AK10–12 controlan el pasado, momentos y secantes con pérdidas. AK06 concentra también la mejora de III.74. |
| III.69 V177.12, 14–154 | I.3 §3 y V389.386–498. Área entre dos respuestas y máximo estricto. | AK09.5–122 obtiene las dos orientaciones en losa finita. La contracción de las antecesoras, seguida de las dos inserciones, cuesta a lo sumo $\mathrm e\,l(l+1)(2l+1)$ al truncar a $l$, por la primera marca única y los niveles disjuntos en la realización modificada. AK10.3–81 y AK11.14–104 retiran el pasado y dan los momentos. Queda fuera la cota uniforme del peso infinito de I.3. |
| III.72 V179.50,57 | I.5 §1, V296.34–40. Reflejar las listas hacia el tiempo contrario. | AK04.55–66 y AK18.30–56 permiten oscilar en ambos sentidos. Se refleja el máximo sobre los dos finales $j,j-1$ hacia los dos finales $-i,-i-1$ desde $-j$, para $j>i+1$, por inversión de la palabra y negación de filas. La igualdad discreta es simultánea para las listas. En III.72 basta la inclusión para un final dado, con costo de precio $\le \lvert z\rvert$ y prolongación por permanencia si la marca queda en el borde abierto. |
| III.76–78 V147.9,56, V192.3, V146.3,129,149 | Antecedentes del Objetivo 1, V049, V021 y V389 §81. | AK13.3–71, AK14.3–108, AK15.3–187 y AK16.10–49 rehacen bandas, testigos y aristas. El término cúbico en AK14.78–82 es el piso de separación de velocidades de AK12.53–86 con pérdidas logarítmicas. Se deduce por secantes y momentos. No se invoca la presión. |
| III.79 V162.70,81,91 | I.1 está expresamente excluido en la línea 70. La mención a (IB) sólo nombra el perfil. | AK13.55–71 usa $t=n/c$, Viaje y el piso de Poisson para $\operatorname{Var} S_n/n\ge j/c-o(1)$. AK16.51–68 da apoyo y ajuste con momentos. El paso al vacío usa orden y desviaciones. No se retorna de un criterio equivalente a presión hacia la forma. |

### Del reloj a la estabilidad

Escribo $w_h(r)=v'(r+h)-v'(r-h)$, $t_r(B)=B^2/w_{1/B}(r)$, $R_t=B_t^2$ con $B_t$ el reloj inverso, truncado abajo. La construcción usa este orden de implicaciones.

| Capítulo y líneas | Pieza de I | Justificación disponible sin curvatura |
|---|---|---|
| III.80–84 V171, V189, V181, V172, V164 | Ninguna. El uso de una entrada con soporte de ambos signos en III.83 podría confundirse con (IB). | AK18–19, en particular AK19.66–109, dan la retroacción y el control inicial con $B+hTw_h$. AK20.3–109 obtiene inmovilidad si $Tw_h/B^2\to0$ con $B=1/h$ mediante apoyo y orden convexo. AK21.27–98 cobra las barreras y usa entradas independientes a $r\pm3h$ para dar $hTw_{2h}\le CB$. Si $w_{2h}/w_h\to\infty$, tomar $T=B^2/\sqrt{w_hw_{2h}}$ contradice esa cota. El anuncio de V172.8 y la estimación separada de III.82 no se necesitan para esta inferencia. |
| III.85 V167.7–45,61 | I.11 §1, V117.5–52. Tramos de duración acotada. | AK22.3–52 da Radios y Reloj a partir de duplicación, con $0<\alpha<1<\beta$, $\theta=1/(2+\beta)<1/3<\Theta=1/(2+\alpha)<1/2$. AK01.3–20 y AK22.55–72 cubren tiempo acotado por palabras y Poisson. La comparación de centros a tiempo $t$ vale para desplazamientos $\le D/B_t$ con $D$ fijo. |
| III.86 V184.61 y III.87 V182.32 | I.5 §1 de nuevo, I.11 §1 para coronas cortas. | AK23.74–101 controla los saltos vecinos y las listas reflejadas. AK24.3–68 y AK25.3–64 cubren tramos, conexión y exceso multiescala con cocientes $B_u/B$ y penalización $B/B_u$, usando BK en piezas disjuntas. La reflexión de la losa límite queda en AK31.20–25. |
| III.88 V148.3, III.89 V174.14, III.93 V187.1–31 | Las remisiones son a las notas F y G o a estimaciones internas. | AK27 es auxiliar en esta deducción. AK28.5–82 prueba mezcla y la cota $C_\epsilon l^{1/2+\epsilon}$ para la segunda norma de la actividad de un intervalo. AK26.3–89 da ajuste, interpolación y composición de la losa. La regularidad se puede demostrar antes de la comparación de ramas. |
| III.90 V154.3,25,33,38 | I.3 §§1–4, V116.5–147, y la corrección entera de I.1 §2 V376.49–78. Peso, Medio, DosCaminos, Area, FlujoVarios, UnidadTest y Triangulo. | AK09.5–72 calcula rutas y áreas. AK15.171–187 paga el peso exponencial. AK17.3–112 retira el extremo remoto, prueba el flujo y da $I=B/2+D$, $\int B\,d\lambda=j$, $j/2\le M_n\le C$ y $\operatorname{Cov}(f_0,S_n)+\mathbb E f_0^2/2=M_n$. La desigualdad triangular para $D$ e $I$ se demuestra aparte en AK30.15–30. No hace falta la fórmula sumada de V376.80–101. |
| III.90 V154.3,40–54 | I.3 §5 V116.148–178 e I.18 §1 V114.30–50. PerfilPeso y ExteriorPeso. | AK17.115–134 conserva las pruebas exteriores de la caja, controla el cambio del perfil por $4l/\sqrt n$ y paga $C l^3$ sobre una sola unión ordinaria más $Ce^{-dl}$. La parte exterior se usa en la ley marcada. La extracción de una densidad límite para perfiles se puede omitir. |
| III.90 V154.59–83 | I.1 §4 V376.103–148, ecuaciones (6)–(7). I.3 §§6–7 V116.180–276, Nucleo, Reemplazo, Derivar y CampoSuave. | Del argumento de varianza sólo se toma la suma telescópica. En III la primitiva se acota por $Cl^{1+\Theta}$ usando AK22.47–52 y la cota de actividad de AK28.60–82. AK29.10–88 sustituye toda esta ruta por transporte y flujo finito. Se detalla abajo. |
| III.90 V154.88–94 y III.91 V160.44 | I.4 V248.1–97, Ciclo, Cerca y Pocos. | AK30.32–122 hace el cálculo para dos niveles de promedios finitos. El signo de los menores de orden dos y la disjunción de los soportes extremos cuando $z-x>2$ dan el signo del determinante de orden tres justo donde se necesita. Se usa la parte constante $j/2$ y la desigualdad para $D$. Se suma antes de extraer límites. A temperatura exterior uno, $P_2\ge1/6$ y $\mathbb P(Z_N\le48)\ge1/12$, uniformemente en $N$. Basta el ajuste difusivo. |
| III.91 V160.33–47,50–77 | I.5 §§1–3 y 5 V296.12–100,119–160. Losa, pérdida, exteriores y puentes. | AK31.11–105 reconstruye la evolución estacionaria contra cualquier límite ordinario del perfil independiente de la losa. Cambia la caída cuadrática de V296.20–26 por pérdida lineal en la distancia $k$. El costo exterior es sumable por $\sum_k (1+k)k^{1-q/2}<\infty$ para $q>6$ y el fallo exponencial. AK32.9–64 concatena con compensación y da la cola propia usando $x=Tw_{1/b}/b$, $N_T(x)=x/b$. |
| III.92 V186.3,13,16,24,26,30–53 | I.8 §§1–4 V110.5–79 e I.10 §2 V141.28–40. Paso negativo, familias, supervivencia, dos orígenes y ramas. | AK33.5–80 da el paso negativo por soporte, puentes y equilibrio. BK con $m=\lceil\sqrt k\rceil$, $O(1+D m^{2\Theta})$ celdas y $A,D=O(k^{1/4})$ admite la entropía $O(k^{1/4+\Theta}\log k)=o(k)$ y $A m^\Theta=o(m)$. Se obtiene la escala $\min(1,n/R)$ para orígenes distintos. |
| III.92 V186.58,65–74 | I.9 V292.11–53. Palabra de separación. | AK34.3–72 inserta la palabra $i,i+1,i^{d_0}$ y recupera la separación por la segunda letra. Se fija el largo y se integra el tiempo en Mecke. AK10 aporta olvido para el pasado remoto. La zona usa $T_n=t_r(\sqrt n)$. |
| III.94 V168.3,12,18,20,41,52,56 | I.6 §§2–3 V068.40–83 e I.10 §§1,3–5 V141.7–26,42–88. Caja alta, itinerario, rival y estabilidad. | AK35.5–85 usa covarianza de indicadores sobre $O(m^{1+2\Theta})$ cajas, de donde el costo $m^{-(1/2-\Theta)}$ con $m$ de orden $b^{-1/\Theta}$. AK36.17–78 prueba Rival y compara condicionando en el exterior, con lista de salidas controlada por AK33. Las excepciones geométricas se pagan sin condicionarlas en el éxito del test. |

### Del relleno al perfil y a la curvatura

| Capítulo y líneas | Pieza de I | Justificación disponible sin curvatura |
|---|---|---|
| III.95 V188.3,53,61 | I.12 §§1–2 V300.7–76. Relleno y comparación para un paso común. | AK38.5–105 hace que el costo de desvío $\exp[-d(B/b_l)^2]$ sea $o_\sigma(1)e^{-M N_l}$ para umbrales fijos, pues $N_l=lB/b_l$. La comparación de niveles usa $\gamma=1.2$ y $\gamma^2<2$, la cota superior de crecimiento de la tasa, BK y Harris. Los éxitos condicionales del relleno controlan los dos cortes y dan $M+14C$ para el cambio de perfil. |
| III.95 V188.3,66,72,75,82,87,92–96 y III.98 V158.63 | I.15 §§1–5 V295.7–109 e I.8 §5 V110.80–148. Premios activos e inactivos, fondo y marca común. | AK39.3–24 fuerza la marca común comparando extremos. AK39.26–119 construye premios con $\mathbb P(E)\ge p$, $\mathbb P(G^c\mid E)\le\pi$ y clasifica todos los cruces. El ancho de conectores cumple $b\le(\sigma/(2m))^{2\Theta}$. Sólo las condiciones exteriores correspondientes pasan a la marca en AK44.113–122. |
| III.96 V155.7–35 | I.7 §3 V097.89–114. Encaje desde el pasado. | AK40.14–61 usa rectas a $r\pm u$. Con $a=u B_s$ y $A=w_u/w_{1/B_s}$ deduce $R_{2s}(z)\le C a^{-\alpha} A R_s$ por comparar primero a radio $u$ y luego invertir el reloj. Así admite desplazamientos mayores que $O(1/B_s)$. |
| III.96 V155.40,60,88,93 | I.11 §§2–3 V117.54–135. Interior y pruebas laterales. | AK41.22–111 usa independencia de los anillos y selección espacial disjunta. En los ensayos laterales se fijan primero las distancias y después se reduce la tolerancia de probabilidad. La ley elegida por una separación requiere la transferencia posterior. |
| III.97 V150.3,22,44,58–83 | I.13 V072.5–169. Ensayo, recuperación y selección. Hay usos implícitos de I.6 e I.10–12 en la construcción. | AK42.5–99 prepara las franjas con la pérdida acumulada $D(t)$. AK43.1–80 cobra por lista fija $\prod_j C2^{-\gamma w_j}$, $\gamma=(1/2-\Theta)/\Theta>0$, y recupera las posiciones con costo por índice $C2^{l_j}$. AK43.82–112 descarta $l_j>\gamma w_j/4$, espacia y suma sobre pesos y retrasos. No se condiciona en la elección aleatoria de la lista para declarar independencia. |
| III.98 V158.13–31,63–69 | I.16 §§1–4 V137.5–99. Datos exteriores y partición. | AK44.3–32 toma $S=2^j/c$ para trasladar la malla por enteros y anchos espaciales diádicos. De $2\le(1+\epsilon)^2(1+C\epsilon^\alpha)$ se deduce $R_{2t}/R_t\ge1+d$. Los recintos quedan anidados y hay $\le Cq^{-(1+2\Theta)}$ hijas a razón temporal $q$. AK44.34–122 impone los puertos, fondos y frecuencias exteriores. Cada lista admite al menos dos de tres opciones de fechas. |
| III.99 V165.3,5,26,48,52,54,61,63,74–80 | I.17 §§1–8 V138.5–166. Sustitución, Media, conectores, Candidato y empalme. | AK45.26–99 usa $qS\ge1$, $q^{-\theta}/R+1/B=O(q^\theta)$ y $e_a=d a^{2\Theta}\le R_{2aS}/R$. AK46.21–71 fija la probabilidad de conectores antes de reducir la escala, paga el corrimiento por $O(m^{2\Theta-1})$ y fija $W$ tras los módulos. AK47.12–78 fija alturas antes de $\pi,\sigma$, elige las fechas antes del sorteo y renueva las losas breves. AK48.1–20 intercambia entre dos marcas comunes, conservando las diferencias que determinan $I,B$ para cada palabra consultada. |
| III.100 V151.18–44 | I.18 §§1–2 V114.11–84. Masa exterior y fallo de la hija. | AK49.14–71 obtiene la transición $m_D/m_C$ respecto de los relojes ordinarios entre recintos. La cola de masa se absorbe mediante $Cl^3/t_*$. AK49.72–95 contrae la última unidad preservando por separado las listas de cada trayectoria y pagando el corrimiento de tiempo. El fallo cuesta $Ck^3 2^{-k(h-1-2\Theta)}+Ce^{-dk}$ tras reforzar ambos tests. |
| III.100 V151.50–65 | I.14 V196.3–36 e I.18 §§3–4 V114.85–160. Borrar, SeparacionInterior, Etiqueta. | AK37.3–37 borra la marca real en $i+1$ tras el desempate inferior. Da $B=f_i-X_b\ge1$, $I=(f_i^2-X_b^2)/2\ge1/2$. AK50.19–34 domina la submedida común por cada transición tras dividir por $2\max(m_1,m_2)$. Se evalúan las etiquetas con relleno ordinario nuevo. AK50.36–81 completa ambas marginales, conserva la ley de cada lista y usa parada y frecuencia. |
| III.100 V151.69–77 | I.18 §5 V114.161–190 e I.3 §4. TestExterior, Factorizar y UnidadTest. | AK51.2–53 quita la losa entera de duración $O(n^{2/5})$ en todas las filas y paga $2n^{-1/20}$ por argumento a partir de $n^{9/20}$. Usa $T_n\ge d n^{1/(2\Theta)}$ con margen estricto sobre $n$. El $n^{3/2}$ de AK51.14 es sólo el ancho holgado de una zona espacial. Vuelve a la ley ordinaria por $\mathbb E_{\nu_n} Z_*=j/(2M_n)$ y Unidad. |
| III.101 V149.33,35,42 | I.20 §1 V325.3–31 y la posible derivación previa de la varianza por I.19. | AK52.9–37 suma las diferencias en tamaños comparables sobre potencias de dos. Define $\chi=2M_\infty/c$ por contactos y compara las listas de perfil en todas las posiciones consultadas para separaciones $d\ge n^{4/5}$, usando $O(n)\le d^2$ a tamaño grande. No usa (VarLim) de I.19. |
| III.101 V149.49,52,69,77,89,97,99 | I.20 §§2–4 V325.33–120 e I.3 §4. Grupo, Abrir, FlujoVarios y Peso. | AK52.39–97 sustituye el desplazamiento de grupos por integración por partes puntual y comparación gaussiana de una lista. AK53.2–47 deduce primero la ley del perfil, luego la varianza y su continuidad, finalmente (IB) con pendientes móviles. La tasa obtenida es $C e^{-d(\log(2+n))^{1/5}}$. |
| III.102 V157.17–55,59–118 | I.22 §2 V136.32–80 y la identidad de §1 V136.14–30. Recorte y reemplazo de la entrada. | AK54.5–74 traslada sólo la operación de restar $F(-z\,\cdot)$ y truncar en intervalo fijo al tamaño $nL$. Usa las estimaciones de perfil y de varianza con tasa ya probadas. AK54.76–110 y AK55.2–72 comparan diferencias segundas relativas con una única convolución positiva. La curvatura se obtiene al final, antes de usarla en AK55.74–83. |

## Comprobaciones adversariales de la dependencia

1. **Reflexión y ramas.** Con $j=i+1$ y una única marca en $i+1$, el premio directo de $i$ a $j$ es uno, mientras que la marca reflejada en $-j$ no permite llegar de $-j$ a $-i$. La igualdad por pareja sería falsa incluso con el piso de cero. Para separaciones macroscópicas el argumento de palabras de V296.40 trabaja con dos finales y el módulo local absorbe la fila extra. Tampoco corresponde invocar (Celda) de I.5 para descontar una parábola. La prueba lineal de AK31.27–35 basta. En AK31.64–89 la independencia es entre perfil y losa. El incremento del perfil desde el argmáximo de la losa tiene soporte no acotado, y mezcla bajo reanclaje por AK28. Es suficiente sin incrementos independientes.
2. **Prueba de escala.** La función local $v'(r)=c_0+\kappa r|r|$ a ambos lados de cero, restringida para que $0<v'<1$, verifica duplicación con $w_h(0)=2\kappa h^2$. Allí $B_T\asymp T^{1/4}$. Con $v'(r)=c_0+\kappa\operatorname{sgn}(r)\sqrt{|r|}$ se tendría $B_T\asymp T^{2/5}$. Son pruebas de insuficiencia de la inferencia abstracta desde duplicación, sin atribuir tales formas a OSBD. En ambos casos subsisten los márgenes $2\Theta<1$ y $\theta>0$. Por eso revisé los cambios de centro, el tiempo de las hijas, la entropía, la corrección de avance y el factor de los conectores a través de Radios y Reloj. El umbral $b\ge T^{2/3}$ de AK04.55–61 sólo asegura que $b^4$ cubre el soporte detenido de orden $T^2$. Las potencias de las primeras estimaciones de umbral y mezcla provienen de esos balances.
3. **Retirada y transporte.** El sesgo en el extremo remoto se retira antes de construir el núcleo. En AK17.20–43 la identidad condicional para $L_a$ vale dados los relojes de la losa y las entradas independientes de los comparadores. Fijar además la entrada verdadera destruiría esa identidad. Para una lista, el error de Unidad es $C\sum_iL_i$. Con $q(t)=\lfloor ct\rfloor$, $T=\ell/c$ y traslados en $t_k=k/c$, AK29.21–35 suma las alturas móviles. Cada traslado aporta $-\eta_{i+k}(t_k)+r$, incluido el de $T$. Al multiplicar por el test inicial desaparece la martingala. El término de borde se controla por el tránsito de dos filas y resulta
   $$
   |\mathbb E[(X(A)-cY(A))\Phi]|
   \le C_\epsilon\left(\ell^\Theta\|\Phi\|_2+
              \ell^{\Theta+1/2+\epsilon}\sum_iL_i\right).
   $$
   La segunda norma usa el tránsito sólo a tiempos deterministas. Esta desigualdad y Campo-finito bastan para Pocos. Se evita usar (BEu), una densidad límite de tres posiciones o la tasa de presión. Si se sigue el esquema de V154.70, una dominación $Cl^3\mathbb P_*(E)+Ce^{-dl}$ para cada $l$ entero basta para todas las normas finitas de la densidad, aplicándola a sus conjuntos de nivel $>2Cl^3$. El paso por esa desintegración no interviene en AK.
4. **Transferencias marcadas.** Con $N=\log_2 n$, V151.29–44 toma $k=\lceil N^{1/3}\rceil$ para absorber un costo $\exp(O(N^{1/4}))$ de la palabra. Trasplantar ese costo al $k=\lceil N^{1/5}\rceil$ de AK50.41 fallaría. AK49.72–95 usa la contracción de niveles en esa aplicación, diferente de la palabra que aún se usa para la frecuencia de los exteriores. En AK50 cada intento admisible tiene probabilidad al menos $p_*/(2t_*)$ con $t_*=N^{3/5}$ y hay orden $N^{4/5}$ de intentos si no se logró antes y las listas cumplen la frecuencia. Se cobra la frecuencia con las marginales preservadas, sin condicionar los ensayos en su cumplimiento. Esto produce $e^{-d N^{1/5}}$.
5. **Integración por partes.** En la ruta de V149.49 el exponente de ventana debe elegirse en $(\max(4/5,1/[2(1-\Theta)]),1)$. Un exponente fijo $9/10$ no serviría para todo $\Theta<1/2$. AK52 trabaja sobre el intervalo entre cero y $x_i$, con orientación $-\operatorname{sgn}(x_i)$. Al dividir por $\sqrt n$, el costo de transporte es $O(n^{\Theta+\epsilon-1/2})$ para $0<\epsilon<1/2-\Theta$. Las separaciones $<n^{4/5}$ cuestan $O(n^{-1/5})$. La suma orientada sobre el resto da
   $$
   \Sigma_{ik}=\frac{\chi(r)}{2n}(|x_i|+|x_k|-|x_i-x_k|)
   $$
   con redondeo de orden $1/n$. La interpolación gaussiana admite posiciones repetidas o nulas. La malla de orden $P=\lceil e^{\omega L_n}\rceil$, con $L_n=(\log(2+n))^{1/5}$, paga $P^{-1/4}+P^{-1/2}+P^4e^{-dL_n}$. El test lineal en una coordenada identifica la varianza y el acoplamiento ordenado da el módulo en la pendiente. No se usó su límite como entrada. La curvatura requiere las estimaciones cuantitativas de AK53.2–38. La formulación cualitativa de (IB) en AK53.40–47 es una consecuencia simultánea.
6. **Entrada de III.102.** Con $H=n^{-1/2}$, $t=n/w_H$, $m=\lfloor ct\rfloor$, la identidad es
   $$
   Q(z)=\frac{v(r+Hz)-v(r)-cHz}{H w_H}
       =\mathbb E X(z)+z(m-ct)/n .
   $$
   El recorte usa el perfil a pendiente $r+Hz$ y el futuro independiente. El test contra el perfil en $[-1,1]$ a tamaño $nL$ tiene costo Lipschitz $\sqrt L$ y corte $L^2$. Una cota absoluta de tercera derivada no asegura error relativo. Se usa la medida positiva de derivada segunda de una función convexa $L$-Lipschitz, de masa $\le 2L$. Para la única convolución resultante, $|f''(z)-f''(0)|\le CL^2z_0 f''(0)+Ce^{-dL^3}$ cuando $|z|\le z_0\le L^{-2}$. La cota inferior $D_z^2Q(0)\ge d z^{\beta-1}$ sale de integrar $w_s$ y aplicar Radios. Con $U=(\log(1/h))^{1/5}$, $n=\lfloor h^{-2}e^{-2b_*U}\rfloor$ y $z_0=h\sqrt n$, escoger $b_*<d_*/(2(\beta+1))$ y $\alpha_0<\min(d_*/4,b_*/8)$ para $L=\lceil e^{\alpha_0 L_n}\rceil$ da error relativo sumable en $[z_0/2,z_0]$. La desigualdad obliga a $f''(0)>0$. El factor común $H/w_H$ se cancela. Sólo después de la convergencia localmente uniforme de los logaritmos se identifica la derivada segunda distribucional con una función continua positiva y se invierte $v'$.

## Partes que pueden dejarse fuera

La cadena usada pasa por el equilibrio y los pisos difusivos, la duplicación, la regularidad variable de los campos, el transporte y Pocos, la cola propia, las ramas y la estabilidad, los rellenos y la comparación marcada, el perfil cuantitativo y el cociente de diferencias. En particular AK17 puede situarse antes del reloj. La retirada que allí se usa no necesita la mejora posterior de mezcla.

* La parte subcuadrática completa de III.64 y la primera construcción de coalescencia de III.65 se pueden sustituir por AK04 y AK08. La variante de III.82, el Bernstein de III.88 y la desintegración de III.90 no constituyen entradas obligatorias.
* V160.80–97 da una consecuencia de orden $\lambda^2 w_\lambda$ por la cola propia y concatenación. Ningún paso hacia III.102 exige esa consecuencia ni el §4 de I.5. La especialización bajo (CU) de AK32.77 es posterior a la estimación utilizada y queda fuera de la cadena. Las menciones a (CU) en AK07.108, AK16.3, AK27.3, AK39.3, AK49.3 y AK52.7 no son hipótesis de la deducción. El comentario condicional de AK19.111 tampoco suministra un momento usado antes de probarlo.
* El perfil de I.19 y las conclusiones de I.21, I.23 y siguientes no se necesitan. Las aplicaciones directas de resultados condicionales de los tomos precedentes empiezan en III.103, después de (CU). Esta lectura no infiere de ahí por sí sola la aplicación al precio cero ni la identificación del paisaje.

## Contraste posterior con el registro de dependencias

Una vez concluido el cuadro leí [DEPENDENCIAS](../DEPENDENCIAS.md) y [DICTAMEN](../DICTAMEN.md). En las filas del primero seguí recursivamente la columna de predecesores desde J64. Obtuve 208 claves contando J64, sin ciclo ni referencia faltante en ese subgrafo. El resultado de esa comprobación formal no descarta dependencias tácitas, que motivaron la lectura precedente.

* Las líneas 161–192 y 277–311 de DEPENDENCIAS separan Mixta y la corrección de I.1 de la ruta cuantitativa antigua. C09 llega por C29 y C28. Entre las B sólo intervienen B08–10. El acceso a H06–07 no requiere H08 ni la serie Q. Esto coincide con el papel de la mezcla, la cota de actividad y la cola propia.
* Las líneas 547–581 y 615–634 muestran que J47 pasa por J42 y que J52 usa directamente J47, J48, J51 y C04. El resultado con un número fijo de argumentos en J49 sería insuficiente para listas crecientes. Para la comparación puntual, J89 usa C28 y J52. J90 llega a J55 y J89 a J56. J60 usa J55 y J56. J57 expresa (IB) y es prescindible como nodo independiente. No aparecen J53–54, J58 ni el piso estricto J65 entre los antecesores de J64.
* El dictamen de las líneas 52–77, 123–143 coincide en las conclusiones. Hay un desfase editorial en la versión cotejada. La línea 71 conserva el rótulo C07–C09 junto al enlace actualizado de AK29 y la línea 132 aún llama «Apertura de intervalos» al enlace de AK52. La prueba activa se sigue por C28–29, C09 y J89–90. C07–08 y J53–54 describen la alternativa anterior. Corregir las etiquetas de esos enlaces evitaría combinar presupuestos de versiones diferentes.

## Versiones y reproducibilidad

Las claves siguen [VERSIONES.tsv](../VERSIONES.tsv). Verifiqué por SHA-256 los 133 archivos siguientes. Las fechas son locales. En cada bloque las claves siguen el orden de capítulo, salvo las siete de contexto. En I se incluye I.1–20 e I.22. AK04 es la versión de listas. Las secuencias permiten reconstruir las correspondencias de capítulos aun si cambia la numeración narrativa.

~~~text
Contexto  V227 V228 V389 V384 V049 V021 V066
I.1–10    V376 V115 V116 V248 V296 V068 V097 V110 V292 V141
I.11–20   V117 V300 V072 V196 V295 V137 V138 V114 V070 V325
I.22      V136
III.53–62 V156 V170 V161 V180 V173 V153 V194 V152 V185 V175
III.63–72 V166 V191 V159 V163 V144 V143 V177 V176 V193 V179
III.73–82 V195 V169 V178 V147 V192 V146 V162 V171 V189 V181
III.83–92 V172 V164 V167 V184 V182 V148 V174 V154 V160 V186
III.93–102 V187 V168 V188 V155 V150 V158 V165 V151 V149 V157
AK01–10   N017 N018 N019 N029 N025 N173 N031 N033 N036 N037
AK11–20   N039 N042 N048 N053 N058 N055 N059 N062 N063 N066
AK21–30   N067 N068 N076 N071 N078 N181 N079 N082 N239 N087
AK31–40   N090 N092 N107 N111 N185 N187 N116 N119 N125 N121
AK41–50   N122 N126 N128 N129 N131 N133 N134 N135 N199 N148
AK51–55   N143 N240 N241 N149 N151
~~~

Las huellas de bloque son el SHA-256 del texto UTF-8 que concatena las filas correspondientes del TSV sin cabecera, en orden lexicográfico de clave con las cuatro columnas separadas por tabulador y un LF al final de cada fila. La huella total usa las 133 filas ordenadas juntas.

~~~text
Contexto   2026-12-13  41ffb8078def52eb1b694d43d480005d3dbb27cccd1695e2585de424f2c4bb70
I          2026-12-13  976e9d678f24c421b082a1057d62d7e126334a12b0dd9529006bc100879c188b
III        2026-12-13  2b11f304bb4b0b8348fef6870fa982a46628f403a2b58727ecf6874276fea863
AK         14–15 dic   0d0494a99a05883ea058ab62f5843b3987f308bfeb402eb78fb854d43cfe29af
Total                  9434f466b03c115dff4c5c32f9f4ec4c1bb05222a60c5e6570b3e1e2fd5e7e6c
~~~

La tabla siguiente registra las huellas directas de los textos centrales y de los dos archivos del contraste final, junto con sus fechas de modificación en Chile.

~~~text
V227           2026-12-13 21:15:04  2e10e3e000ea06dfbbd84f6004c7f8ead76f64eb476fc7dcba08e04548a8fe08
V228           2026-12-13 23:42:17  1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25
N239           2026-12-15 01:01:03  586c2bdbb31fa5e784896e4821c69d3d7139b1257d5dffab0931f703c05807a6
N240           2026-12-15 01:01:04  b3626567b95cd8b04b28c4ac01cbd20ce83b3ebe32358d824353cc35b495ba9e
N241           2026-12-15 01:09:01  e844e540da3eb6b29d5d7192086c9dc87d614e892a2d669f0001f89542b13726
DEPENDENCIAS   2026-12-15 01:17:16  fac399f5feb73de4e7fb2c2945874af841e3556421b6f39b664bae4e6bad7fc7
DICTAMEN       2026-12-15 00:39:28  1e71ae3140f12e5466d7966e049651bbffbfaf6e768f0f8461c07a4c3c05df14
~~~

Los ejemplares 29 y 52 de [transporte](../revisadas/transporte/) coinciden byte por byte con N239 y N240. En el 53 de esa carpeta (15 de diciembre, 01:01:04, SHA-256 63f8ed3f8205fbc72d5485a1e7b4f1ace78aeb3281dd986329b60a5ed4aef748) la única diferencia con N241 es el delimitador matemático inicial de la línea 16. La lectura usa N241. N236–238 son los ejemplares previos conservados.
