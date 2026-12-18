# Revisión adversarial independiente de [401] · Centrado de la duración por nodo

**15 de diciembre de 2026. Dictamen favorable** para [401](401_centrar_la_duracion_en_un_perfil_exterior_al_nodo.md) `a9859d51dae53c01c10edfe3a0d79cd0abc99c2b3ba40d30e76c2d3d89743cb0`. Bajo las hipótesis completas de [373, §1], se verifican (1) y (2) con $n$ fijo. El factor $b_0/b$ se conserva en la parte de duración. La precisión agregada en §3 respecto de la versión `511c278c1e9af5b2` sitúa correctamente la cota de déficit en la regularidad de [125, (1)]. No hallé una laguna pendiente.

## 1. Alcance y versiones

Las huellas cortas son prefijos SHA-256. Cotejé los siguientes insumos.

* [373, §§1–5](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [340, §§3–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [248, §§2–3](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b` y [117, (1)](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94` para el rango, los pagos y la expansión de la diferencia.
* [124, (2)–(3) y §5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125, (1), (3) y §3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126, §§2–3](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [152, §2](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf` y [156, §§2–6](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231` para la malla y la selección.
* [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [08, (2)](08_geometria_minima.md) `e290b22afb1755c4` y [119, (2)–(3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de` para los cruces, las duraciones, la disjunción y los momentos. [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977` y [03, (7), (13)](03_puente_todas_las_escalas.md) `b8acf0e67e56bfe0` para el residuo y el coeficiente.
* Contrasté los dictámenes de [119](revision_119.md) `b1e8f60b60791fa8`, [125](revision_125.md) `1b84604a127d2dfb`, [156](revision_156.md) `cb2b206652835423` y [373](revision_373.md) `0b29dea214697110`.

Se conserva la raíz determinista ordinaria con $M$ de grado fijo, $\lambda/\ell$ en un compacto positivo, $\ell<H\le\min(\ell^3,M\ell^{-c_2})$, $m\ge\ell^{c_1}$, los tamaños entre $H/4$ y $H$, $R\ge\ell$, $p=\max J-f\asymp H$ y los márgenes macroscópicos. En particular se mantiene $B=o(s_M)$ de [373]. El tope que usa [124] dentro de la banda es $2b$. El presupuesto $B_d$ de [401, §3] sirve sólo para detectar eventos en el libre.

## 2. La resta en la fibra

Llamo $\mathcal F_i$ a los datos de [125, §3] para $I_i$, ampliados por la cara derecha independiente completa. Incluyen los terminales, los relojes de expulsiones y el exterior de la primera longitud $C$ con las dos alturas extremas. El total $n_i$ está fijado, mientras que el reparto en las dos mitades y las listas ordenadas internas quedan libres con el piso de [125]. Las exigencias de regularidad en la raíz se imponen después del cálculo de la media condicional.

Para $n_i>0$, en coordenada relativa $t\in[0,1]$ la cuerda sube $n_i t$. Entre $r/(n_i+1)$ y $(r+1)/(n_i+1)$ el aumento artificial es $r$, con error respecto de la cuerda entre $-(n_i-r)/(n_i+1)$ y $r/(n_i+1)$. La cota uno cubre ambos lados y el caso $n_i=0$ da error cero. El perfil $C^{[i]}$ es $\mathcal F_i$-medible, aun si un salto artificial cae en el nodo central. La independencia de la cara derecha excluye coincidencias temporales con sus marcas casi seguramente. El último corte lateral y el sufijo de últimos cruces se deciden con listas finitas. Así $\Theta(C^{[i]})$ es $\mathcal F_i$-medible y su módulo está acotado por $K_0 w_H$. La propiedad necesaria es la constancia en la fibra. El perfil puede estar correlacionado con su exterior y no necesita ser una primera longitud realizable.

Por [156, (4)] se insertan en esperanza los filtros y selectores para $\Theta(C)$ antes de hacer la resta. A $j$ fijo se usan las mismas $j+1$ particiones y la misma inclusión y exclusión para los dos signos. Es posible porque $2d^2/w_H\le2\ell^{-2\eta}$ y se trata de un orden fijo. La selección usa el libre reducido de [152], con independencia del signo. Extraer el menor índice da exactamente $e_i W_i^\pm L_i^\pm$ con los mismos filtros en $L_i^\pm$ y la convención de orden cero aun si el intervalo restante es vacío.

Si el filtro determinista de $i$ falla, el sumando se anula. En otro caso todos los puntos de división que deciden los indicadores de selección de la partición común son exteriores a $I_i$. Los otros filtros sólo comprueban admisibilidades deterministas. Los pesos de $L_i^\pm$ tienen índices a distancia al menos dos, incluso si comparten una punta fija con $I_i$. En el tubo bueno $\mathcal B_i$ la inversión de [125] mantiene los relojes hasta $f-m$. Los pagos modificados de [373, §3] son comunes en todos los tiempos y [124, §5] preserva ambos desplazamientos con tope $2b$. Los indicadores de bondad, repartos y pesos de esos otros nodos quedan fijos. Esto vale sin imponer que los demás nodos sean buenos.

En detalle, $V_i^\pm=e_i L_i^\pm\Theta(C^{[i]})$ admite en $\mathcal B_i$ una versión exterior de igual tope polinómico, tomando
$$
 \bar V_i^\pm=\frac{\mathbb E[V_i^\pm\mathbf1_{\mathcal B_i}\mid\mathcal F_i]}
                    {\Pr(\mathcal B_i\mid\mathcal F_i)}
$$
cuando el denominador es positivo y cero en caso contrario. Como $W_i^\pm$ se anula fuera del tubo, $\mathbb E[W_i^\pm V_i^\pm]=\mathbb E[\bar V_i^\pm\,\mathbb E(W_i^\pm\mid\mathcal F_i)]$. No se pierde ninguna potencia por dividir por la probabilidad del tubo.

A total $n_i$ fijo y con alguna realización buena se extiende el desplazamiento común $g$ del nodo al cálculo binomial sin piso de [125]. El rango $|a-n_i/2|\le 2Qd$ del recorte $\psi$ queda a distancia mayor que $b$ de los bordes por $n_i\ge d^2$, $Q=o(d)$ y $|g|\le b$. Luego
$$
  \sum_{a=0}^{n_i}\big(p_a\psi(a)-p_{a+g}\psi(a+g)\big)=0
$$
para ambos signos de $g$. El tubo legal absorbe toda la masa salvo $O((1+d^2)e^{-cQ^2})$ y el normalizador del piso es al menos uno menos ese error. Si no hay masa buena, el peso vale cero. Con $Q\ge\log^2(2+\ell)$ queda la media condicional de potencia arbitraria. A $j$ fijo la cantidad de términos es polinómica. Se justifica (3) sin alterar los pesos ni los selectores.

Por [373, (5)–(6)] y [125, (4)] el precio de los dos productos en (4) es
$$
 C_{\alpha,n} K\ell^\alpha T_d^{j-1}
       \left(\frac{b_0}{d}+\frac b d\theta\right)
   = 2 C_{\alpha,n} K\ell^\alpha T_d^{j-1}\frac{b_0}{d}.
$$
El segundo sumando se omite si $j=1$. Las cotas de orden $j-1$ sirven con las particiones de orden $j$ por el control simultáneo en los filtros utilizados. Se conserva la suma con signo de los índices posteriores antes de tomar módulos.

## 3. Cortes, ampliación de celdas y disjunción

En la regularidad de [125, (1)] se tiene $\|C-C^{[i]}\|_\infty\le Qd+1=:a_d$ simultáneamente para todos los nodos. Si $z'$ maximiza $C^{[i]}+F$, entonces
$$
 C(z')+F(z')\ \ge\ \max(C^{[i]}+F)-a_d
                         \ \ge\ L-2a_d .
$$
Se usan los dos lados de cada marca en una lista común. El sufijo elegido realmente maximiza $F(z')$ en el mismo lado, y se completa con un prefijo original de valor $C(z')$. El corte original da déficit cero. Si ambos últimos máximos estuvieran fuera de $I_i$, se compararían allí con la misma función y por maximalidad serían el mismo corte, incluido el lado. La selección del sufijo a igual corte es idéntica. Así un cambio requiere un corte real de déficit $\le B_d=4a_d$ dentro de $I_i$.

El cociente $B_d/d$ no permite aplicar [119, (3)] a ancho $d^2$. Para $0<\tau<\min(\alpha/2,\eta)$ se tiene
$$
 1\le l_d=d^2\ell^\tau\le w_m\ell^{-2\eta+\tau}\le w_M,\qquad
 B_d/\sqrt{l_d}=4(Q+1/d)\ell^{-\tau/2}\le\ell^{-\tau/4}.
$$
La frontera $f$ es interior. En una partición determinista de ese ancho [119, (3)] y Markov de orden $r$ dejan a lo sumo $\ell^{\alpha/2}$ celdas con tales cortes, salvo probabilidad $C_r\ell^{-r\alpha/2}$. Cada una toca a lo sumo $3+\ell^\tau$ intervalos $I_i$, por el paso $d^2$, con las puntas incluidas. Luego hay a lo sumo $C_\alpha\ell^\alpha$ índices que pagar, con el fallo arbitrario requerido. Es innecesario que el conjunto de esos índices sea exterior.

Pongo $u=\min J-f-1\ge m$ y $p=\max J-f$. Si dos sufijos comparten una marca de la fila $f+t$, el problema restante justo después de esa marca, todavía en su fila, es idéntico. Cada cola es óptima por sustitución. Reemplazarla por la de últimos cruces preserva la parte hasta esa marca, de modo que la elección canónica asegura que ya coinciden todos los cruces desde la salida de la fila $f+t$. Esto cubre múltiples marcas de esa fila, así como $t=u$ y $t=p$. Para $t\le u$ la duración es idéntica.

Si la primera coincidencia está en $J$, entonces $u<t\le p$. Hay $h=m,2m,\ldots$ con $h<t\le2h$ y $h<p$. Sean $z_a,z'_a$ los tiempos de los dos cruces en la frontera $f+a$. Se tiene $z_t=z'_t$ y $z_p=z'_p$. Para $a=u,t$, [08, (2)] da
$$
 |z_a-z_0-a\lambda|+|z'_a-z'_0-a\lambda|\le K w_h .
$$
En efecto $m\le a\le2h$, $m$ crece como potencia y $B_d/s_a\le B_d/s_m\le\ell^{-\eta/2}$. Así $a^{-1/3}\sqrt{\Lambda+B_d/s_a}=o(1)$. Restando las dos estimaciones se elimina el posible cambio de $z_0$ y se obtiene $|z_u-z'_u|\le2K w_h$. El recorte de la duración es 1-Lipschitz. Esta cota no requiere estimar el tramo corto de $t-u$ filas. Sin marca común hasta $p$ se usa directamente $2K_0w_H$.

Escribo $\mathcal E_h$ por la existencia en la raíz original de dos cadenas de déficit $\le B_d$ disjuntas en las primeras $h$ filas posteriores a $f$. Las bandas de longitudes diádicas y $p$ son deterministas, tienen altura al menos $m$ y fronteras interiores por los márgenes de $f$ y $J$. [119, (2)] con $Z$ seguro da $\Pr(\mathcal E_h)\le K B_d/s_h+O_A(\ell^{-A})$ para cada una. En el acierto conjunto se cumple la desigualdad de variables
$$
 \sum_i|\Theta(C)-\Theta(C^{[i]})|
 \le C_\alpha K\ell^\alpha
 \left(\sum_{h=m,2m,\ldots<p} w_h\mathbf1_{\mathcal E_h}
                   +w_H\mathbf1_{\mathcal E_p}\right).
$$
Los eventos de existencia son comunes a todos los nodos. No se condiciona en el índice que produjo el cambio o el primer encuentro ni se suman probabilidades sobre todos los nodos de la malla. Como $B_d\le Kd$, $\sum_h w_h/s_h=\sum_h s_h\le C s_p$ y $s_p\asymp s_H$, se obtiene (5). Basta el tope $2NK_0w_H$ en los fallos. Multiplicar por (4) cancela $d$ y deja $K\ell^{2\alpha} T_d^{j-1}w_H b_0/s_H$. El número de filtros es acotado a $n$ fijo y $2\alpha<\epsilon$ absorbe los logaritmos. Las pérdidas de potencia arbitraria se absorben aun si $T_d$ es pequeño, porque su inverso tiene grado acotado. Se sigue (1).

## 4. Sustitución en la interacción

La mejora procede de la combinación alternada **antes** de la última estimación de duración de [373, §5]. Para la mitad de la media buscada quedan, una vez pagados los errores de malla,
$$
 \sum_{j=1}^n(-1)^{j-1}\mathbb E[(S_j^+-S_j^-)\Phi(C)] .
$$
Se tiene $2\Phi(C)=D_J-e$ en la regularidad. Las constantes se retiran por [156, (3)–(4)] con lectura uno. Para el residuo centrado por la media verdadera se mantiene [155, (1)] en el alcance de [340, §3], con el test de ambos exteriores de [373, §5]. El centrado auxiliar por nodo se hizo únicamente en el cálculo de duración. La información de la cara derecha que interviene en $\Theta(C^{[i]})$ no se incorpora al test para el residuo.

Por [08, (2)] para $|J|\asymp H$ el recorte de $V_J-\lambda|J|$ no actúa salvo fallo arbitrario. La diferencia de ese centrado con $V_J-\mathbb E V_J$ es constante. El término lineal se controla entonces por (1), pues
$$
 p'(\lambda)=-\frac1{\sqrt\lambda(1+\sqrt\lambda)^3},\qquad
 |\kappa_{\sqrt\lambda}p'(\lambda)|w_H
             \le C\ell^{-2}w_H=Cq_HH^{-1/3}.
$$
Al volver desde la mitad de la media se cancela el factor $1/2$ de $\Phi$. Con $\sum_{j=1}^n T_d^{j-1}\le n$, queda el precio $C_{\epsilon,n}\ell^\epsilon q_H H^{-1/3} b_0/s_H$. Como $b_0=\theta b$, se obtiene (2) junto con los términos de malla y residuo ya multiplicados por $\theta$ en [373]. La convención conjunta de inviabilidad de [117] y los momentos polinómicos del total de marcas permiten absorber las excepciones. El resultado controla el módulo de la media de la diferencia. Una interacción aislada tras retirar la punta sigue con el precio de [340].

## 5. Contraste finito de los últimos cruces

Como intento de refutación adicional enumeré en memoria todas las $5^6$ palabras de seis marcas en cinco filas, con épocas $1,\ldots,6$, terminal $7$ y frontera $f=2$. Para cada palabra tomé tres intervalos $[a+1/29,a+4+1/29]$, $a=0,1,2$. Reemplacé los aumentos interiores por los de §2 y maximicé en cada sufijo enumerando las parejas de cortes de sus tres filas. Usé el extremo derecho de la meseta con el lado anterior a la marca siguiente y comprobé la realización simultánea de los mayores cruces de las dos fronteras.

En las 46 875 comparaciones de perfiles cambiaron 7 007 cortes iniciales. Se verificaron la localización de al menos uno de los cortes cambiados en el intervalo y la pérdida de a lo sumo dos veces la distancia uniforme. Para $J$ igual a $\{4\}$, $\{4,5\}$ y $\{5\}$ hubo 6 556 cambios de duración entre 140 625 comparaciones sin truncar. En 3 357 de ellos hubo marca común en $J$ y en todos coincidió el cruce final. Nunca hubo cambio con una marca común antes de $J$. Este control finito sólo comprueba convenciones y detecciones. La cota uniforme usa el argumento de las secciones anteriores.
