# Revisión independiente de [372] · Soporte en el costo individual de visita

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [372, §§1–4](372_el_soporte_en_el_costo_individual_de_visita.md), SHA-256 0963c1ccd68ea2c26a7aace1f80083c37841de9e74acd1c8518d7baab2d4e647. Considero justificadas (1)–(4). Detecté en la primera versión 4b0106d21c5f576b una imprecisión en la lectura del último ascenso futuro. En §3, punto 3 de la versión examinada ya figura el umbral $R-1$ si $R>1$, y el caso de nivel cero queda excluido. Reconstruí la huella anterior revirtiendo sólo esa frase en memoria. No cambia el precio del retorno. No encontré otra objeción.

Tomo como insumos [370, (1) y (4)](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) cf0dcf710ba14ce9 y [371, (1)–(3)](371_brecha_de_la_duplicacion_y_retorno_en_la_omision.md) 2471b4892a7121b6. Coinciden con las versiones de los dictámenes favorables [de 370](revision_370.md) f890fe63e96f1cbf y [de 371](revision_371.md) 0b2b7397077d6678. Los identificadores abreviados son prefijos SHA-256.

## 1. Ley, escala y regularidad

Se usa la ley ordinaria de la raíz determinista de duración $M\lambda$, con $M\ge\ell^{1+c}$ de grado fijo, $\lambda\asymp\ell$ y márgenes proporcionales de $i$. Los índices y el test se fijan antes del muestreo. La probabilidad $P=\Pr(Y\ne0)$ es un número determinista. Se pueden usar versiones borelianas del test sobre los dos conjuntos de relojes. La cota uniforme de (1) controla cada producto en esperanza, sin condicionar en los exteriores.

Con $r\le\ell^{1/4}$ la parte constante del corchete es uno. Aquí importa que en [151, §3](151_costos_con_relojes_en_ambos_exteriores.md) fe22fac5798d5dff se pruebe (3) **por fila**. No necesariamente cabe un intervalo de al menos $r$ filas que contenga a $i$ y conserve ambos retardos $r$. En la prueba por fila sólo se necesitan las dos anclas, $m=\lfloor r/4\rfloor$ de potencia positiva y $m/M$ con margen de potencia. El alcance para $m<\ell$ está en [134, §1](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) ea0e4100e2c76963. El argumento de las dos caras de [151] usa la misma omisión de últimos cruces y evita cambiar la regla de desempate por reflexión.

Para $r>\ell^{1/4}$ se tiene $m\asymp r$, $m\gtrsim\ell^{1/4}$, $m/M\le\ell^{-c}$ y
$$
 \ell^{-\rho-1/4}\le\vartheta\le\ell^{-\rho},
 \qquad \ell^\rho\le b=\sqrt H\le s_m\ell^{-\rho}.
$$
El extremo superior efectivo $s_m\vartheta$ es al menos una constante por $\ell^{1/4-\rho}$. Es mayor que el inferior y a lo sumo $\ell^{5/6}$, por lo que la lista de radios admite longitud $O_\rho(1)$. En [371] se puede tomar $\eta=\rho/2$ y disminuir las potencias fijas inferiores del tamaño en filas para absorber redondeos. Todas las necesidades de retorno se dan con $a\ge H/K_1\ge\ell^\rho$ para algún polilogaritmo fijo $K_1$ y $a\le H$. El radio de [371] será $b^2=H$ o $W\ge H$.

Para la regularidad temporal de [04, §2](04_costos_y_omision.md) b0f035d3abbd6ccc se usa [08, (2)](08_geometria_minima.md) e290b22afb1755c4 en el privado de $M-1$ filas. El centro $(i-1)M\lambda/(M-1)$ difiere de los de ambas caras en $O(\lambda)$. Las ventanas quedan en los corredores de [07, (MC3)](07_tres_brazos.md) 8ccef29692a96d46 y dentro del tiempo físico, salvo excepción de potencia arbitraria. En efecto $H\le s_m^2\ell^{-2\rho}$ y ambas alturas son comparables con $M$. Esto permite usar el módulo incluso para $H<\ell$. En la fila privada se usa concentración de Poisson. Maximizando en $0\le u\le H$ la cota $-u/D+K(1+\sqrt u)$ se obtienen las dos cotas $K'\sqrt H$ y $K'D$ para $I(H)$. La restricción de grado de [04, (CI)] sólo se necesita para su suma final, ajena a esta aplicación.

Los costos $c_i$ son polilogarítmicos salvo fallo arbitrario por [01, §5](01_dos_omisiones.md) c21cb3320a0ff2fc. El costo es cero al visitar la canónica. En inviabilidad común se pueden comparar las convenciones a precio arbitrario, pues reservar a cada fila un intervalo sucesivo de duración $\lambda$ acota ese fallo por $M e^{-\lambda}$. Los costos finitos se dominan por el total de marcas, con momentos polinómicos.

## 2. Lectura de las fibras y soporte del representante

### Desintegración y selección

Usé [04, §§2–3 y 5], [20, §2](20_pisos_y_costos.md) ebd67293dde34abb y [03, §§1–3](03_puente_todas_las_escalas.md) b8acf0e67e56bfe0. Cotejé las convenciones con la [auditoría de conteos, §§2–4](auditoria_coeficiente_conteos.md) 9668be692f321706.

Al distinguir la caída de $C$ en $s$ se usan los dos límites. Las dos supervivencias fijan precisamente la última caída desde el máximo privado y la omisión. La inversión conserva tiempos y tiene densidad constante por etiquetado. Fijar las expulsiones y terminales deja a cada longitud superior su piso de segunda longitud. Al fijar además el exterior y las alturas en los extremos de las dos semiventanas quedan puentes uniformes. De la fila privada se revela su medida de puntos exterior y en cada lado el estado $I(H)$. El exterior se comprueba a partir de ese estado y de $J(H)$ conocido por los extremos. No se revelan los totales interiores de la fila privada. De este modo, en la ley restringida a $O_i$, la desintegración da el producto de las dos leyes de [03] con pisos. Al aumentar el radio se propagan los estados por las marcas ya conocidas, así que el indicador $E_H$ de elección del mayor radio admisible se decide en $\mathcal D_H$. No hace falta que el éxito en sí sea monótono en el radio.

### Brecha y fallo de piso

En la orientación creciente de una cara con $n$ filas, escribo $k=n-m$. Al reemplazar la primera longitud por sus cuerdas manteniendo el salto central, la inversa que produce $C_k$ cambia a lo sumo en la norma del cambio de la primera longitud. Esto se sigue de los ínfimos con terminal fijo en [124, (1)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef. El supremo que se resta para la brecha tiene el mismo control, de modo que la brecha completa cambia a lo sumo en el doble. El margen de (F) garantiza positividad real en toda la ventana, inclusive los lados de cada marca. Si falla (F), la brecha cae por debajo de $6B+1$ en algún corte, donde $B$ es la tolerancia de cuerda de [04].

Sea $S_k(z)$ la segunda longitud ordinaria en las primeras $k$ filas. Las expulsiones de etiquetas hasta $k$ son las mismas al restringir el alfabeto, por la recursión de [04, §3]. Como $S_k(z)\le C_k(z)$, se tiene
$$
 S_n(u)=\sup_{z\le u}\{S_k(z)+L_{R_{k+1:n}}(z,u)\}
 \le\sup_{z\le u}\{C_k(z)+L_{R_{k+1:n}}(z,u)\}.
$$
Se usan cortes después de un prefijo y el resto de la palabra a continuación, incluso al invertir tiempo y filas. La brecha duplicada es pues menor o igual que la ordinaria. Un fallo de separación de cuerda y piso da una brecha ordinaria pequeña en esa ventana al reponer el desvío de cuerda. Por tanto el rechazo a escala $W$ implica $\mathcal B(\sqrt W)$ salvo los fallos arbitrarios de regularidad. El polilogaritmo de [371] se elige después de los de la separación. Esto evita pagar por separado [04, (P)].

### Representante

En (F) los términos de la ventana del ínfimo inverso no pueden ser minimizantes en ninguna realización regular de la fibra. Queda determinado el perfil de entrada en todo el horizonte y de éste se recuperan los relojes hasta $i-1-m$ y desde $i+1+m$, respectivamente. Los índices incluyen las filas exigidas por $Y$. Sea $G$ la regularidad simultánea, y $\mathbb E_o$ la esperanza bajo la ley restringida y normalizada en $O_i$, si tiene masa positiva. Un representante válido es
$$
 U_H^*=E_H
 \frac{\mathbb E_o[Y{\bf1}_G\mid\mathcal D_H]}
      {\mathbb E_o[{\bf1}_G\mid\mathcal D_H]},
$$
con cero al anularse el denominador. El cociente es medible, de módulo a lo sumo uno y coincide con $E_HY$ casi seguramente en $G$, por la constancia recién probada. En particular para cualquier suceso $F$, también para un retorno interior,
$$
 \Pr(O_i,U_H^*\ne0,F)
 \le\Pr(O_i,E_H=1,Y\ne0,F,G)+\Pr(G^c).
$$
Este paso evita atribuir al representante el soporte de $Y$ en realizaciones irregulares. El reemplazo frente a $X_i$ cuesta una excepción arbitraria por momentos. La ley de los puentes que se integra a continuación es la de toda la fibra.

Si $H=H_{\max}$, en el primer término se conserva $Y\ne0$ y, para el retorno, $\mathcal G(\sqrt H)$ de [371, (3)]. El suceso $Y\ne0$ usa sólo los dos exteriores autorizados allí. En radios menores se conserva el rechazo del radio inmediatamente superior $W$, se olvida $Y$ y se aplican [371, (1)–(2)]. Esto demuestra las dos cotas con $B_H$ de [372, §3], incluida (2), con excepción aditiva arbitraria. En ningún paso se divide por $P$.

## 3. El retorno y el precio por radio

En esta sección escribo $P_*,Q_*$ para los conteos de [03] y $e=0,1$ en el pasado y futuro, respectivamente. En [04, (V)] probar $c_i\ge R$ requiere en cada mitad el nivel $R-e$ tras los saltos de $N$. La unidad procede de $C(s)=C(s-)-1$. En el futuro a $R=1$ la condición es automática. En el resto se usa la probabilidad de prefijo corto de [03, (4) y (8)] a ese nivel. Las hipótesis de extremos son las de §1 y $0\le I(H)\le P_*(H)-Q_*(H)$ por supervivencia. El margen de las cuerdas se fija suficientemente grande frente a la pérdida de la probabilidad de supervivencia y estado en [03, §3]. Así quitar y reponer pisos en estos cálculos cuesta una potencia arbitraria. La suma en el tercer total es esencial. Tras multiplicar ambas probabilidades de prefijo corto se suman los errores por ser factores en $[0,1]$.

* Para $j=J(H)$ con $I(H)=0$ se tiene $P_*(H)-Q_*(H)=j$, por lo que el corte a distancia $H$ tiene déficit privado $j+e$. Si $I(H)>0$, el maximizador de $T(H)$ debe usar al menos una marca de $N$, pues sin ellas da a lo sumo $Q_*(H)$. Usa entonces la última hasta $H$. En tiempo físico ésa es la primera de la visita pasada o la última de la visita futura. El tramo se completa con el perfil libre de la cara opuesta al extremo elegido. Se obtiene una visita de pérdida a lo sumo $j+e$, incluso si $H$ no es un salto. En efecto mover el extremo a la marca más lejana sólo mejora la opción con extremo en $H$, por monotonía de la cara libre. La ausencia de marcas en la segunda mitad cuesta $e^{-H/2}$ antes de exigir la omisión, porque $s$ y los radios se determinan sin el reloj de $i$ en este cálculo. Se hace la unión sobre la lista determinista antes de seleccionar.
* Para $2^d\le1+j<2^{d+1}$ y $2^d\le\sqrt H$ basta (2) con $a=H/2$ y tolerancia $2^{d+1}+1$. El factor $2^{-d}$ deja $O_\alpha(\ell^\alpha B_H/\sqrt H)$ por nivel más excepción. Para $1+j>\sqrt H$ basta la masa del soporte. Esto cubre el error trivial del estado final por debajo del umbral, con el factor polilogarítmico permitido. El otro sumando de [03, (8)] se cobra directamente por la misma masa.
* Si se pasa el nivel positivo en los saltos y el estado final alcanza ese nivel, en la última subida se tiene $I=0$ y $P_*-Q_*=R-e$. Si el prefijo tiene más de $L$ letras, la subida tiene lugar a distancia al menos $L/10$ en regularidad, pues la cuenta total de los tres procesos hasta $L/10$ es menor que $L$ por el módulo de los incrementos. Aquí $L=\lfloor H/\log^{C_2}(2+\ell)\rfloor$. Hay un corte privado lejano de pérdida $R$. Esta es la lectura corregida de §3, punto 3. Cambiar la cola al prolongar hasta el tiempo físico exige una visita lejana de pérdida a lo sumo $R+1$. Se vuelve a la ley original con pisos para ambos descartes y se usa (2) con $a\ge H/K_1$. No se requiere un precio de prefijo largo uniforme en el estado condicionado.

En cada lado el nivel cero da uno. Por [03, (7)] al sumar sobre $R\ge1$ el producto de los factores principales es $\kappa_D$. Su cola exponencial y el tope polilogarítmico de $c_i$ permiten el recorte con error arbitrario. El precio por radio queda en $C_\alpha K\ell^\alpha B_H/\sqrt H$ más excepción.

## 4. Balance de pérdidas

En el máximo se tiene $B_H/\sqrt H=P/(\ell s_m\vartheta)$ y $P/\vartheta\le\ell^\rho P^{3/4}$. Para el siguiente $W$ de un radio menor y $t_W=\sqrt W/s_m\le\vartheta$, la última desigualdad de [371, (1)] da
$$
 \frac{U(\sqrt W)}{\sqrt H}
 \le\frac{\sqrt{W/H}}{\ell s_m}
                  (t_W^3+\ell^{1/4}/m)
 \le \frac{\ell^{2\rho}}{\ell s_m}
                  (\vartheta^3+\ell^{1/4}/m).
$$
Sin ningún éxito se aplica la misma desigualdad de [371] a $\sqrt{H_{\min}}=\ell^\rho$ sin dividir por el radio, de coste $\ell^\rho(\vartheta^3+\ell^{1/4}/m)/(\ell s_m)$ antes de las pérdidas. La cota $\vartheta^3\le P^{3/4}+\ell^{-3/4}$ y $m\le\ell$ absorben el truncamiento de $P$ por abajo. Las excepciones aditivas se absorben incluso para $P$ superpolinómicamente pequeño, pues $1/(\ell s_r)\ge\ell^{-11/6}$ y el segundo término del corchete de (1) es al menos $\ell^{-3/4}$. Se pueden tomar $\alpha+2\rho<\epsilon$ con holgura para los logaritmos y la lista acotada. Por $m\asymp r$ esto prueba (1), también al cruzar $r=\ell^{1/4}$.

## 5. Suma y aplicación en la malla

En [348, (6) y §§4–5](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) 3ff07266e9b43b22, [dictamen](revision_348.md) 0aee9ea0d456d00e, se conserva el término de conteo de omisiones. Las piezas en cada mitad empiezan en $h_0=\min(m,\lfloor H/8\rfloor)$, ahora con $m$ el margen de [348]. Si la pieza prevista es $a=2^j h_0$, la efectiva $h$ cumple $a\le h<3a$ y tiene al menos $a$ de margen por ese lado. El otro margen es al menos $\lfloor H/2\rfloor$. Por tanto $r=\lfloor h/8\rfloor$ sirve en (1) y [348, (6)], con potencia inferior común y $r\le\ell$. Las sumas de $h^{1/3}$ y $h^{2/3}$ dan los términos con $P$ y $P^{3/4}$, respectivamente. Si $A=\ell^{1/4}$, se tiene también
$$
 \sum_h h^{2/3}\min(1,A/h)\le C\min(H,A)^{2/3}.
$$
En efecto hasta $A$ se suma una progresión creciente, y desde $A$ la decreciente $A h^{-1/3}$. Se conserva el factor exterior $\ell^{-3/2}$, que multiplicado por $H^{2/3}$ da $q_H/s_H$.

Las duraciones pertenecen a la misma canónica. Por $p'(\lambda)=-p^2(1+1/D)$ se conserva el signo de [348, (6)] al multiplicar por $\kappa_D$. Para centrar se resta la cuenta con test uno multiplicada por $\mathbb EY$, de módulo a lo sumo $P$. En [370] se puede tomar $\zeta=1/2$. Cada $Z_i$ es la diferencia mixta vecina con requisitos vacíos de [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) ae6c38970910ce94. Por [370, (1) y (4)] la primera media de $|D_J-\sum c_i|$ se acota a pérdidas arbitrarias por $H\ell^{-2}+H^{5/3}\ell^{-5/2}$. Dividir por $q_H/s_H$ da exactamente $s_H/\ell+H/\ell$. Centrar cuesta a lo sumo el doble. Así se obtiene (3).

Para (4) permanecen todas las restricciones de [348, (7)] y [152, §1](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf, en particular los cargos nulos, $m^3\ge H\ell^\omega$ y $T_d\le1$. Con [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) 7dfe99c5981b76f8 se retiran $\max J-f+m$ filas para la selección. Cada suma seleccionada de orden positivo de [156, §§2–3 y 6](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231 conserva lectura hasta $f$ y desde $\max J+m+1$. Para su soporte basta la existencia de un nodo seleccionado de peso no nulo, evento de coste $C_\alpha\ell^\alpha q_H$ por [339, §2] y [250, §3](250_probabilidad_de_activar_los_nodos_seleccionados.md) bfe9a02ea9cba2c4. El truncado escalar y la división por un tope determinista conservan esa condición necesaria. El tope de orden uno utiliza [346, (6)](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) b0cc7475faa841da y el de orden $j\ge2$ usa $T_d^j\le T_d^2$. Por [156, (4) y §6] la media de cada suma de orden positivo es de potencia arbitraria, también tras el truncamiento por el control de sus excepciones. Esto permite centrar la lectura de costo y duración sin restar al test una constante que pudiera ampliar su soporte.

Con $|J|\asymp H$, (3) aplicada a estos tests permite reemplazar $P$ por $q_H$ y $P^{3/4}$ por $q_H^{3/4}$ a pérdidas menores que la permitida. Los restantes sumandos de $Z_H$ tienen comparabilidad uniforme al variar $|J|/H$ entre $1/4$ y uno. El resultado es (4) únicamente en el primer renglón. No se mejora aquí la duración ni la parte de errores de la malla.

## 6. Controles finitos complementarios

Enumeré en memoria las palabras de diez marcas sobre tres filas. En las 9076 con omisión central, caída privada antes del extremo final y al menos una marca privada, contrasté el costo por máximos directos de primera y última marca con (V). Por cada sentido comprobé 24 616 cortes de estado $I=0$, 16 226 con $I>0$ y 41 542 casos de última subida para los niveles positivos admisibles. La marca más lejana en la lectura del pasado es la primera en tiempo físico y en la del futuro es la última.

En todas las palabras de ocho marcas sobre cuatro filas calculé la segunda longitud por inserción y por las expulsiones. Para cada una de las tres posiciones de duplicación y cada prefijo, incluido el vacío, verifiqué que esa longitud no supera la duplicada y que ésta no supera la primera. Son 1 769 472 comparaciones. Estos controles buscan contraejemplos pequeños y no intervienen en las estimaciones uniformes anteriores.
