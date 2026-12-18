# Revisión independiente de [358] · Barreras de entrada y renovación

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [358, §§1–3](358_dos_barreras_de_entrada_bajo_la_medida_de_candidatos.md), SHA-256 5215593d4ea21e906f456ab6c1700b3275024f3b23f3e58dadc0784af6ed1a83. Considero demostrados los tres puntos del enunciado y la inclinación (4). No encontré una implicación inválida. La estimación es de masa integrada para cada par de destinos deterministas y umbral entero en el rango dado, uniforme en los destinos, el umbral y el horizonte $N$. La igualdad exterior se refiere a las alturas durante la losa. Preciso en §5 el alcance del condicionamiento para renovar los relojes.

## 1. Versiones y ley

Identifico los otros archivos por prefijos SHA-256. Cotejé los siguientes insumos.

* [59, §§1–2](59_transferencia_osbd.md) ee11e302642973a4 y [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) 87629ecc0263d104 para caminos, regla de salto y equilibrio ordinario bilateral. La entrada se fija a $u-S$ o se usa en diferencias. En la consulta de relojes anteriores se ancla antes de la consulta o se condiciona sólo en gradientes y relojes pasados.
* [208, §1 y (4)–(5)](208_forma_dual_y_curvatura_media.md) e6d08132f68154dd y [329, (3)](329_maximo_afin_con_constantes_explicitas_uniformes_a_la_izquierda.md) be71d8d7d0e40c51 para el cono, la media del perfil, la expansión de $v$ y la concentración a precios negativos. En [329] bastan $L=5,U=3$ en las unidades físicas, incluso si el precio varía con la escala de la iteración.
* [272, (1)–(4)](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) d2013a5779e9764c, [273, §§1 y 3](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) a82066016d1b5d79 y [275, (1)](275_contacto_exponencial_uniforme_a_todas_las_edades.md) 8cf7e13da53c7a22 para el evento $C_i(z)$, la consulta, el paso terminal y $A\le C$. El límite de $M^{1/20}$ en [273, (1)] no limita el supremo cerrado en [275, (1)]. Tampoco se reutiliza el ensayo de semillas de [273, §3] a distancias que no satisfagan sus restricciones.

En particular se mantiene en $J_i$ el orden de premios desde $i,i+1$ de [273, §1], con el umbral de precio $e_i=(P_{i+1}-P_i)^+$. Los ensayos nuevos son de relojes ordinarios. Para un ensayo en las últimas $D$ unidades del corte $u$, con fallo de probabilidad condicional $\le\delta$ dados el futuro posterior a $u$ y el pasado hasta $u-D$, el precio que se usa es
$$
 C w(z)\exp[C\log^{100}(2+D)]\sqrt\delta .
$$
La elección del horizonte de consulta siempre es determinista para cada ensayo indexado. El horizonte $N$ recorta la integración en $u$ y no limita la antigüedad consultable. En particular no se paga la cantidad de aristas del cono de las puntas. Las dependencias indicadas preceden a la renovación y no requieren mejorar el exceso de contacto.

## 2. Escalas y concentración desde la primera distancia

Pongo $L_0=\log M$. Para cualquier potencia fija $t>0$, $K^t=o(M)$. Se tienen
$$
 \sqrt S=M/K^8,\qquad \Delta=M/K^6,\qquad
 \frac{S}{b\Delta}=K^{-9},\qquad \frac{K\Delta}{b}=K^{-4}.
$$
En particular las tolerancias son grandes aunque sean pequeñas frente a los saltos de barrera.

Para $m\in[K,\lceil4S\rceil]$ el índice de parada $J$ es al menos uno. Por la potencia de la recurrencia y el redondeo,
$$
 (6/5)^{J-1}\log m<24\log M,\qquad
 M^{24}\le m_J\le 2M^{144/5}.
$$
Como $\log 8/\log(6/5)<12$ resulta $8^J\le C L_0^{12}$. Luego $M/K\le a\le b_J=o(M)$, con extremo inferior divergente. En todos los pasos $d\le d'\le 2d^{6/5}$, $T=100d'a^2\le 200M^{154/5}$ para $M$ grande, luego $\log(2+S+T)=O(L_0)$.

En (5) hay a lo sumo doce ensayos por paso. Poniendo $v_0=c_1 d^{4/5}$ como parámetro de cola en [329, (3)], se tiene
$$
 \frac{\sqrt{T v_0}}{ad}\le \sqrt{200c_1},\qquad
 \frac{\sqrt{T\log(2+T)}}{ad}\le C\sqrt{L_0/d^{4/5}}=o(1),\qquad
 \frac{\log(2+T)+v_0}{ad}=o(1).
$$
Aquí $d^{4/5}\ge L_0^{400}$. Se fija $c_1>0$ pequeño primero, y después $M$ grande. El error requerido $ad/20$ queda cubierto simultáneamente, con fallo $\le24e^{-c_1d^{4/5}}$ sin independencia de los ensayos.

## 3. Secantes e intercambio en los dos sentidos

Para el máximo $W_T^{(j)}(r)$ el número de avances de **cada** ganador es una pendiente de apoyo inferior de la función convexa del precio. Sólo hay finitos orígenes accesibles y el precio entra como $+rn$. La secante izquierda es cota inferior y la derecha es cota superior. Como $v(-x)=1+x^{-1}+O(x^{-4})$, los dos cocientes del flujo son
$$
 \frac{v(-a)-v(-11a/10)}{a/10}=\frac{10}{11a^2}+O(a^{-5}),\qquad
 \frac{v(-19a/10)-v(-2a)}{a/10}=\frac5{19a^2}+O(a^{-5}).
$$
Los errores de dos términos de (5) suman $ad/10$ y al dividir por $a/10$ cuestan $d\le d'$. Con $T/a^2=100d'$ quedan un mínimo de $80d'$ avances hacia $d$ desde la primera recta y un máximo de $35d'$ hacia $-d'$ desde la segunda.

En las coordenadas del paso escribo $F_j=h^0_j$ y $L^\alpha_j=\alpha j+W_T^{(j)}(-\alpha)$. Los tres perfiles se propagan desde la misma época en los mismos relojes. Los caminos avanzan de uno en uno al cobrar una marca en la fila de llegada. En un encuentro se intercambian las continuaciones conservando los prefijos con sus alturas iniciales y los cobros hasta el encuentro inclusive. También sirve un origen común. La composición usa premio $-\infty$ sin acceso.

Si algún origen real hacia cero estuviera a la derecha o en el origen de un ganador de $L^a_d$, las trayectorias se encontrarían y
$$
 F_0+L^a_d\le F_d+L^a_0,\qquad F_d-F_0\ge ad-ad/10.
$$
La infracción $F_d-F_0<ad/2$ fuerza así todo origen real hacia cero a estar estrictamente a la izquierda de $d-80d'\le-79d'$. Todo origen de $L^{2a}_{-d'}$ pertenece a $[-36d',-d']$. El orden inicial vuelve a estar invertido respecto de los destinos, y ahora
$$
 F_0+L^{2a}_{-d'}\le F_{-d'}+L^{2a}_0,\qquad
 F_0-F_{-d'}\le 2ad'+ad/10<4ad'.
$$
El último umbral es exactamente $b_{l+1}m_{l+1}/2$ en el intervalo que termina en $y_{l+1}$. El argumento deja los precios en las entradas de cada perfil. Intercambiar tramos con premios corregidos por precios distintos sin reponer esas entradas no justificaría las desigualdades. Los empates y las verticales están incluidos.

## 4. Costos bajo la medida e índices de las barreras

Para un par $(y-i,m)$ fijo, los desplazamientos de todas las filas de prueba respecto de $i$ quedan fijados antes de usar los relojes. Los fallos de (5) sólo miran el tramo de longitud $T$ anterior a $u-S$. Se les aplica la consulta con $D=S+T$, dejando la ley de ese tramo intacta. Para $z\le K^{12}$ se tiene $\log w(z)=O((1+\log L_0)^{100})$. El exponente total de cada pago es a lo sumo
$$
 C L_0^{100}-c_1 d^{4/5}/2 .
$$
En el último paso se usa directamente [272, (4)] con $k=y_J-m_J$, $n=s=m_J\ge M^8$, antigüedad $S$ y exponente $102$. Con $Y=h_k^0-h_{k+n}^0$, una infracción daría $Y>-b_Jm_J/2$, mientras $r(c)m_J=(-M+o(M))m_J$. Su desviación positiva sería mayor que $M m_J/2$. La tolerancia dividida por $Mm_J$ es $\le C M^{-11}L_0^{C_2}=o(1)$. La masa cuesta a lo sumo
$$
 C\exp\{C L_0^{100}-(24L_0)^{102}\}.
$$
El número de pares de partida es $O(K(1+S))$ y hay $O(1+\log\log M)$ niveles. Los dos pagos caben en $\mathcal E$ aun tras las uniones. Queda (4) en todo el rango. Para la cota superior de los gradientes [272, (3)] da por fila $C\exp(C L_0^{100}-d_1K)$ a antigüedad $S$.

En (4) con $m=K$ se toman los extremos derechos $i-1$ e $i+K+1$. Los índices de los incrementos $h_j^0-h_{j-1}^0$ son exactamente $[i-K,i-1]$ e $[i+2,i+K+1]$. Cada promedio es al menos $b/2$ y permite escoger el primer índice admisible en cada lista. Se tiene $p\le i-1$ y $i+1\le q\le i+K$, con $q-p+1\le2K+1$. La selección es medible en la entrada. Los gradientes acotados por arriba en el primer punto son de signo contrario a los saltos exigidos en (1), de modo que ambas propiedades son compatibles.

## 5. Exterior y renovación

Para $y=p-1$ se tiene $|y-i|\le K+1$. Todo origen hacia esa fila a duración $s\le S$ es viable a duración $S$ por espera vertical. Por [208, §1] basta excluir un Poisson de media $S$ mayor que $\lceil4S\rceil$, con costo $e^{-cS}$. En el cono, para $l\ge K$, (4) da directamente $h^0_{y-l}\le h^0_y-bl/2$. El aporte de esas fuentes se domina por $h^0_y+W_s^{(y)}(-b/2)$. Para $l<K$ se tiene $h^0_{y-l}\le h^0_y+K^2$ porque los índices de los gradientes utilizados permanecen en $[i-3K,i+3K]$.

En cada entero positivo hasta $S$ y en $S$, el error de [329, (3)] con parámetro $c_3K^4$, dividido por $\Delta$, es a lo sumo
$$
 C\left(\sqrt{L_0}/K^2+\sqrt{c_3}+(L_0+K^4)/\Delta\right).
$$
Se obtiene $\le1/4$ fijando $c_3$ chico y $M$ grande. El sesgo respecto de $s$ está acotado por $CS/b=o(\Delta)$ por [208, (5)]. Para una duración intermedia la prolongación conserva cada origen lejano y sólo cuesta una unidad en la cota. En las filas cercanas, con $x=\Delta/(10K)=K\sqrt S/10$, se tiene $1\ll x\ll S$ y $x^2/S=K^2/100$. Exigir error $\le x-1$ en la misma malla asegura error $\le x$ en tiempo continuo por monotonía. Chernoff cuesta $\le C(1+S)e^{-cK^2}$ por fila. Un tramo de permanencia de duración $v$ recoge a lo sumo $v+2x+2$ aun admitiendo ambos extremos. Hay a lo sumo $K$ filas visitadas y la suma de las duraciones es $s$. Se obtiene el primer renglón de (2) porque $K^2+2Kx+2K\le2\Delta$. Los mismos controles bastan para la segunda barrera y los relojes originales de (3).

Las pruebas de la última losa se imponen sobre todas las opciones prefijadas antes de seleccionar $p,q$, con [272, (2)] a duración $S$. El exponente menos favorable queda acotado por $C L_0^{100}-cK^2$ tras ajustar constantes y sumar los factores polinómicos. Así se justifican las cotas de masa. Para la renovación sólo se retienen las propiedades de la entrada y (2), que se leen desde fuera una vez elegidos los extremos. No se exige un éxito común de los ensayos auxiliares de todas las barreras después de reponer los relojes.

En cada juego interior que cumple (3) la vertical en $p$ excede la altura de $p-1$ al menos en $b/2-3\Delta>0$, incluso en los límites izquierdos. Luego la evolución desde $p$ ignora el vecino izquierdo. Dentro de la franja toda fuente tiene altura inicial a lo sumo $h_q^0+4K^2$, y a lo largo de a lo sumo $4K$ filas se cobran a lo sumo $s+8K\Delta+8K$ marcas por la misma suma de permanencias. El margen de la vertical de $q+1$ frente a $q$ es al menos
$$
 b/2-\Delta-4K^2-8K\Delta-8K>0 .
$$
La actualización en $q+1$ utiliza sólo su propio valor anterior. Para toda fila más a la derecha se propaga la igualdad por inducción en la distancia a $q+1$ con los mismos relojes. Esto cubre simultáneamente toda la losa. El gradiente de índice $q+1$ puede variar porque contiene $h_q$.

Bajo la ley ordinaria, fijados $i,u$, se puede desintegrar por la entrada, el futuro posterior a $u$ y los relojes de las filas exteriores de la losa. En cada elección de $p,q$ los relojes interiores conservan su ley producto, pues la elección depende sólo de la entrada. Al integrar contra $\mu_z$ se mantiene $\mathbf1_{C_i(z)}$ dentro del promedio sobre los relojes interiores. El evento de déficit puede cambiar al renovarlos. (3) es una restricción sobre esos relojes y su fallo está pagado en masa para los originales. El resultado no identifica la ley condicional interior bajo el sesgo ni traslada por sí solo al proceso de visitas la comparación del libre de [357, (1)–(3)](357_comparar_perfiles_finales_por_el_nucleo_traspuesto_del_libre.md) 82b5d0addb09062d. Sí se cumplen sus rangos numéricos $m=q-p+1\le4K$, $S\ge K^{20}$ y $\log S\le K^{1/2}$.
