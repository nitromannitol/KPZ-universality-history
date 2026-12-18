# Revisión independiente de [367] · El prefijo y las visitas finales

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [367, §§1–4](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md), SHA-256 56116961474f6135755b9b634150e4f6c3e4cb274f1a91ac2ecced2c78ce624e. Verifiqué (1) y (2), incluidos los presupuestos y las dos pruebas de (5). Respecto de fe01482cd9ef0dd6, la frase inicial precisa que se usa el mismo cargo y el mismo tope. Cotejé el agregado reconstruyendo la huella anterior. Con esa precisión no encuentro una objeción pendiente.

Es una probabilidad en la ley ordinaria de la raíz. La cota (1) incluye la existencia de un nodo elegido después de ver los relojes dentro de las listas indicadas. Los intervalos de filas, el corte $f$, los parámetros y las particiones se fijan antes. (2) alcanza a todos los nodos del corredor. La uniformidad de las constantes en los datos deterministas no da un supremo adicional de (1) sobre esos datos.

## 1. Versiones y alcance de las fuentes

Los identificadores abreviados son prefijos SHA-256.

* [350, §1](350_tres_correcciones_hasta_orden_227_sobre_102.md) 8d4c35545cb0d157 fija la altura de la raíz. [367] permite $\lambda\asymp\ell$ en vez de la especialización $\lambda=\ell$ usada al cerrar [350]. Las entradas de [367] son uniformes en compactos de $\lambda/\ell$.
* [02, §1](02_induccion_cajas.md) c96ff8c783388a64, [07, (MC3)](07_tres_brazos.md) 8ccef29692a96d46, [08, (2) y (6)](08_geometria_minima.md) e290b22afb1755c4, [revisión de 08, §§1 y 6](revision_08.md) a242bbef439c10ba y [113, §1](113_colas_de_charlier_por_el_semigrupo.md) 46a233703d175e83 aportan la convención de extremos, duración, módulo y precios de la canónica.
* [10, §1](10_cortes_canonicos.md) 01bd2f9fcbc64b07, [115, §2](115_arranque_directo_y_pendiente_de_apoyo.md) 46c6907530d1f715 y [138, (1)](138_margenes_mas_alla_de_tres_medios.md) b12ddea5a2ca3d20, con [revisión de 138, §2](revision_138.md) 13b11bc336f7a589, dan la estimación simultánea de visitas de un intervalo en una caja de altura polinómica.
* [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) 6071775aa29ce05a, [126, §§1–2 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [152, §§1–2](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf y [156, §2](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231 fijan malla, topes y selectores. De [250, §3](250_probabilidad_de_activar_los_nodos_seleccionados.md) bfe9a02ea9cba2c4 y [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) 7dfe99c5981b76f8 se reutiliza la construcción del reducido, que verifico para el rango presente.
* [136, §2](136_precio_de_dos_omisiones_en_la_malla.md) 5cefd1c4237c5d20 da la geometría de la banda. [119, (3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de cuenta las celdas. [341, (2)](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) a312217bfff95b6e, con [dictamen](revision_341.md) 72572fa25feaa3b3, cubre la omisión de una cadena arbitraria entre extremos móviles.

## 2. Déficit del prefijo y costo de las nuevas visitas

Tomé una ventana de grado fijo mayor que 121 que contenga también los redondeos de tiempos. El margen macroscópico da $f\asymp M$. Los nodos de [126, §2], incluidos los intervalos agregados al cubrir el corredor, están a distancia $\le K w_M$ de $f\lambda$ por $d^2\le w_m\ell^{-2\eta}\le w_H\ell^{-2\eta}$. En particular $\theta_j=x_j/f$ satisface $|\theta_j-\lambda|\le K\ell M^{-1/3}$.

En [138, (1)] se limita la longitud del intervalo exigido, que aquí es $|A^-|\le H\le\ell^{23/20}$. Se puede tomar, por ejemplo, el margen $1/2$ en su exponente de altura. La raíz de $f$ filas puede ser mucho más alta por [10, §1]. Usando la pendiente verdadera $\theta_j$ y $0\le v_2(\theta_j)\le C/\ell$ resulta simultáneamente
$$
 0\le C(x_j)-C^-(x_j)
 \le C\ell^{3/20}+C_\delta\ell^\delta(1+\ell^{3/40})
 \le \lfloor\ell^{4/25}\rfloor=b_* ,
 \qquad 0<\delta<1/200 .
$$
Hay margen estricto para el piso entero. En el acierto hay viabilidad. También puede asegurarse la visita de todas las filas del prefijo en todos los nodos reservando por fila un intervalo sucesivo de longitud $\lambda/2$ antes del menor nodo, con fallo $\le f e^{-\lambda/2}$.

En un óptimo de $C^-(x_j)$ se fija el corte con lado tras $l=\max A^-$. Las exigencias quedaron en las primeras $l$ filas. Optimizar las restantes hasta $x_j$ y tomar en ellas la canónica de últimos cruces conserva el valor. Con una palabra finita los máximos se realizan y se pueden resolver los empates mediblemente. La cadena así completada tiene déficit $\le b_*$ respecto del libre del prefijo. Para todo $h\ge\ell^{1/30}$ de §2,
$$
 b_*/s_h\le\ell^{4/25-1/2-1/90}=o(1),
 \qquad h^{-1/3}\sqrt{\Lambda+b_*/s_h}=o(1).
$$
Se aplica [08, (2)] a la caja de $f$ filas y pendiente $\theta_j$. Al centrar por $\lambda$ se añade a lo sumo $K w_h(h/M)^{1/3}$. Así (4) vale incluso para las bandas elegidas con la cadena. Para las $R$ filas de $I$ la pendiente entre sus cortes es comparable con $\ell$. Exigirlas en esa caja cuesta a lo sumo $C R/\ell+C_{\delta'}\ell^{\delta'}(1+\sqrt{R/\ell})\le\ell^\xi$ con $0<\delta'<\xi$ por [138, (1)]. La restricción anterior pesa a lo sumo su libre local, de modo que ésa también es una cota de la pérdida al sustituirla. Se preservan todas las visitas de $A^-$ y se obtiene (2) por inclusión de requisitos. En las concatenaciones se usa el mismo lado de cada tiempo en ambas partes.

## 3. Del selector al segundo déficit

En las primeras $f$ filas se conserva el intervalo $[0,M'\lambda]$. En las filas posteriores a $f+p_0$ se conserva $[p_0\lambda,M\lambda]$ y se resta $p_0\lambda$ al tiempo. Como $p_0\asymp H=o(M)$ y $M'=M-p_0$, resultan filas independientes de tasa uno con márgenes proporcionales en $f$. El corredor cabe porque $K w_M=o(M\ell)$. Los tres perfiles del prefijo en los nodos siguen usando exactamente sus relojes iniciales.

La selección sólo requiere la comparación en la raíz reducida. Su máximo libre $\bar L$ tiene un corte en el corredor ampliado por [08, (2)] a déficit cero. En cada celda de ancho $w_H$ el perfil
$$
       \mathcal R(x)=C(x)+F^{\rm ext}(x+p_0\lambda)
$$
oscila en $\le K s_H$ por [07, (MC3)] aplicado desde las dos puntas deterministas, invirtiendo tiempos, lados y filas en la segunda. Los dos términos lineales tienen pendientes opuestas $\pm(1+\lambda^{-1/2})$. Ambos corredores admiten las ampliaciones polilogarítmicas y $w_H$ cabe con margen en ambas escalas. El mejor punto de división de cada partición pierde a lo sumo $K s_H$ respecto de $\bar L$. La selección del extremo izquierdo y el tránsito dentro de su celda hasta $x_j$ pierden a lo sumo otros $K' s_H$. Los nodos admisibles de [156] están dentro de las celdas pues $2d^2/w_H$ pierde una potencia y hay un número fijo de particiones.

Esta deducción funciona también cuando $H>\ell$. No se invoca en ese rango la cota de activación de [250] ni el resultado final de [339]. Tampoco se necesitan los pesos de [125], la condición $T_H\le1$ o una ley condicionada en el selector. Completando el prefijo exigido por la cola exterior libre, el déficit en la caja reducida es
$$
       \bar L-\mathcal R(x_j)+C(x_j)-C^-(x_j)
             \le K s_H+b_*\le K' s_H .
$$
Este presupuesto gobierna la lista de entradas. Intentar deducir (4) en una banda corta sólo de este presupuesto introduciría el factor $\sqrt{s_H/s_r}$ de [250] y para ciertos radios ni siquiera garantizaría la hipótesis de pendiente de [08, (2)].

## 4. Testigos, herencia y remuestreo

La desigualdad estricta $C^->C^+$ obliga a **todo** óptimo de $C^-$ a omitir alguna fila de $I$. En particular la omite la cadena elegida después de hacer canónico el sufijo. Fijada la fila $i$, la banda de $9r$ filas queda en el prefijo. Distinguí los dos ensayos.

1. Si la banda está en el sufijo libre, entre los cortes propios la restricción realiza el libre local. De existir un óptimo local con un cruce posterior, sustituirlo conservaría el peso y retrasaría esa coordenada en el sufijo, contradiciendo la elección de últimos cruces. Esta elección es simultánea por la identidad de suma de los dos pesos bajo máximo y mínimo coordenados de particiones. Se trabaja en la rejilla común con los lados de los cortes y se pueden borrar columnas vacías sin cambiar las marcas cobradas. La omisión pertenece así a la canónica privada.
2. Si la banda toca $A^-$, el exceso del libre local sobre su restricción es $\le b_*$. En efecto reoptimizar allí entre los mismos cortes da una cadena para $C(x_j)$, incluso si se pierden visitas anteriores. Una mejora mayor violaría (3). Aquí se conserva la omisión de la restricción original, sin exigirla a la canónica local.

Para cada $i,r$ se remuestrea sólo la banda del reducido. La duración de la testigo vieja está en $9r\lambda+[-K w_r,K w_r]$ por (4) con $h=9r\le10H$. El óptimo nuevo cumple la misma cota por [08, (2)] a déficit cero. Como $r\ge\ell^{1/30}$, el error relativo $O(K r^{-1/3})$ es pequeño. A iguales cortes de esas duraciones los dos libres locales distan $\le K_2s_r$ por [113, (1)] con el centro de la duración efectiva. El redondeo interior y exterior a tiempos enteros cambia ese centro en $O(1)$ y permite unión polinómica incluyendo ambos lados.

Denotando por $\widehat L$ el máximo nuevo, pasar su óptimo a la caja vieja da $\widehat L\le\bar L+K_2s_r$. Pasar la testigo a la nueva y optimizar allí la banda deja peso $\ge\bar L-K's_H-K_2s_r$. El presupuesto nuevo es por tanto $\le K's_H+2K_2s_r\le K''s_H$ y se conservan los dos cortes exteriores de la banda. Basta que estas épocas sean cortes admisibles en la copia, aunque hayan dejado de ser marcas. No se reclama conservación de la omisión, el selector ni las visitas previas en la copia.

## 5. Cuenta de pares y suma sobre las filas

La entrada a la banda tiene margen proporcional en $M'$. Con $U=w_H\ell^\zeta$ para $\zeta>0$ suficientemente pequeño, $1\le U\le w_{M'}$ y $K''s_H/\sqrt U\le\ell^{-\zeta/3}$. [119, (3)] y Markov a orden fijo suficientemente alto dan a lo sumo $\ell^\zeta$ celdas salvo fallo de la potencia que se pida. Cada una se cubre con $\le C\ell^\zeta(H/r)^{2/3}$ celdas de ancho a lo sumo $w_r$. Para cada entrada fina se cubren **todas** las posibles salidas del intervalo de duración anterior con $\le K$ celdas de ancho $w_r$, recortándolas en los bordes si hace falta. La diferencia de centros es $9r\lambda+O(K w_r)$. La lista se trunca al tope indicado en [367, §3] por un orden determinista.

Después de pagar el fallo conjunto, sólo se fija la caja nueva. La banda vieja es independiente de la lista así calculada. En cada par las celdas caben en la escala $w_{9r}$, $9r$ crece como potencia y $i$ deja márgenes de proporción fija. [08, (6)] con intervalo unitario cuesta $K/\ell$ más excepción en el primer ensayo. En el segundo se cumplen $1\le b_*\le\ell^{1/4}$ y el déficit está medido al par de extremos propio que pide [341, (2)]. El costo es $C_\zeta\ell^{-1+\zeta}(1+b_*)^4$. Ambos sucesos abarcan todos los extremos del par, incluidos los elegidos con los relojes. Al multiplicar por $C K\ell^{2\zeta}(H/r)^{2/3}$ y elegir $3\zeta<\epsilon$ se obtiene (5). La unión no cuenta nodos ni condiciona en el acierto de las regularidades.

Para $i-l>\ell^{1/20}$ el radio entero de §4 es comparable con $\min(i-l,f-i)$ y al menos $\ell^{1/30}$ para $\ell$ suficientemente grande. Los $9r$ lugares caben estrictamente después de $l$ y antes de $f$ por $f-i\ge m$. Las dos listas de distancias positivas tienen enteros distintos dentro de cada una. Por tanto
$$
 \sum_{i-l>\ell^{1/20},\ i\in I}r_i^{-2/3}
 \le C\sum_{t=1}^R t^{-2/3}\le C'R^{1/3}.
$$
Para $1\le i-l\le\ell^{1/20}$ se tiene $f-i\ge m+R-\ell^{1/20}$, y el radio $\lfloor R/40\rfloor\asymp R$ deja la banda en el prefijo con margen macroscópico en el reducido. Respecto del costo $\ell^{-1+\epsilon}H^{2/3}R^{1/3}$ la pérdida de este segundo grupo es como máximo
$$
 C\ell^{1/20}(1+b_*)^4/R
       \le C\ell^{1/20+16/25-18/25}=C\ell^{-3/100}.
$$
Se absorben los fallos de potencia arbitraria porque el número de filas y pares es polinómico. El precio resulta $\ell^\epsilon q_H(R/H)^{1/3}$ como en (1). Puede exceder uno en parte del rango.

## 6. Cargo común y control finito de la distinción entre óptimos

Para $g^\pm=[C-C^\pm-a]_b$ con $a,b$ comunes, un cambio obliga a $C^->C^+$ y su tamaño está acotado por $C^--C^+$. Con cargos redondeados por separado ese paso podría fallar. En el rango $H>\ell$ de [367] el cambio de centro por tomar como referencia $|A^-|v_2(\lambda)$ en ambos es $\le C R/\ell=O(1)$, absorbible en el tope de [126, §4] con pérdida menor en [138, (1)]. La precisión está ahora en el texto. Las desigualdades (1) y (2) se formularon directamente para los perfiles.

Como contraste combinatorio enumeré en memoria las 87 381 palabras de longitud a lo sumo ocho en cuatro filas, con $A^-=\{1\}$ e $I=\{2,3\}$. En 25 872 eran viables las tres visitas y en 4 408 se daba desigualdad estricta. Para los 6 171 cortes tras la primera fila que realizaban el máximo con la visita previa en esas palabras, elegí el sufijo óptimo de últimos cruces. En las 61 710 restricciones a intervalos de filas se respetó el presupuesto local, y en las contenidas en el sufijo se heredaron los últimos cruces. En 45 palabras la canónica libre del prefijo sí visitaba las dos filas nuevas a pesar de la desigualdad estricta. Por ejemplo en $2,2,1,3,3,2,3$ los valores $C,C^-,C^+$ son $5,4,3$. Esta comprobación sólo examina la lógica finita de la selección. Las cotas uniformes proceden de los argumentos anteriores.
