# Revisión adversarial de [272] · Incrementos bajo la medida de aristas

**14 de diciembre de 2026. Dictamen favorable.** Revisé [272](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md), SHA-256 abreviado d2013a5779e9764c. Se justifican (2)–(5), con la misma masa integrada $A$ de (1) y sin un tope común para las edades. No encontré una laguna matemática. La consulta se refiere a una fila elegida por el futuro y a parámetros deterministas. La cota de $A$ uniforme en el horizonte sigue siendo una cuestión separada.

## 1. Entradas, versiones y orden lógico

Se trabaja en el equilibrio ordinario de gradientes enteros $\eta_i=h_{i-1}-h_i$, de media $r=r(c)$, en los relojes de tasa uno. A cada corte determinista la entrada en diferencias es independiente de los relojes posteriores. Al comparar alturas en una losa se usa una misma ancla. El déficit, los incrementos y la selección por la lista son invariantes por adición de una constante al perfil.

Cotejé en sólo lectura las siguientes entradas de densidad fija, bajo la autorización de [consulta](../EJE_consulta_densidad_fija.md).

* [03, equilibrio y orden](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad, y [06, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d. El equilibrio entero a precio realizado admite la versión por el pasado de los relojes y el orden simultáneo para las listas finitas de precios. $v'$ y $r=-G'$ son inversas estrictamente crecientes en los abiertos pertinentes. La identificación con [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) también está detallada en [la revisión de 269, §1](revision_269.md).
* [07, Desde-recta y Testigo](../../avances/auditoria_kpz/prueba/07_encaje.md), 2bdf74abb1464766, y [su segunda lectura, §§1–2](../../avances/auditoria_kpz/lecturas/encaje.md), c8c9a1f144bbe9ea. Se usa convergencia cualitativa en los mismos relojes para cada precio y distancia fijos. El testigo de una fila se usa únicamente a un precio interior auxiliar fijo, por ejemplo $r(1/2)$. La versión de 07 precede a cualquier necesidad de (CU).
* [14, Consulta e Intervalo](../../avances/auditoria_kpz/prueba/14_testigos.md), 32ed25d81821bcc7. La [lectura de testigos](../../avances/auditoria_kpz/lecturas/testigos.md), a86d95eda01fbb7d, se refiere a N049, b68a13020370b448. La [lectura de las aristas](../../avances/auditoria_kpz/lecturas/arista_nueva.md), 860f8c6e090241d2, verifica la precisión posterior sobre las consultas a varias escalas en N053, 32ed25d81821bcc7, concediendo Consulta y Sitio. Es correcta la atribución del método. Comprobé de nuevo la versión de [272] sin trasladar constantes de compactos interiores variables.

[269, (2)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, proporciona la exponencial ordinaria uniforme de la parte positiva. Para ésta basta el orden y Gradiente de 07 a precio fijo. [270, (1)](270_dos_signos_espaciales_por_entrada_desde_una_fila.md), cb8d5c8ffd249c16, da órdenes crecientes en la ley ordinaria. [271, (3)](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, usa esa cota a órdenes fijos y da la continuidad requerida de la inversa en unidades reducidas. Para la separación de precios en (5) sirve [268, (1)](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f. Los dictámenes de [268](revision_268.md), [269](revision_269.md), [270](revision_270.md) y [271](revision_271.md) son favorables. Estas entradas preceden al cambio de medida de [272]. Ni la estimación relativa buscada ni el cierre en el horizonte de [258] son premisas.

## 2. Condicionamiento y absorción

En (2) se toma una cota $\delta$ común a los índices, casi seguramente sobre $J_i$ para casi todo $u$. Puede truncarse en uno. La información condicionante $\mathcal H=\mathcal G_u\vee\mathcal F_{u-D}$ fija la lista, el umbral y la entrada en el extremo anterior. La losa abierta intermedia conserva su ley de Poisson. Las marcas en épocas deterministas tienen probabilidad cero. El uso de diferencias en $\mathcal F_{u-D}$ evita revelar el futuro a través de un ancla posterior.

Denoto $N_J=\int\mathbb E\sum_i{\bf1}_{J_i}\,du$. Entonces $A\le B_*\le C N_J<\infty$ antes de cualquier absorción. Para la segunda desigualdad se descarta el déficit y se condiciona en el futuro, que fija $k=k_i(u)$. Basta [269, (2)] por $e^{\sqrt y}\le C_d e^{dy}$ para $y\ge0$. La finitud puede depender de $N_J$. Las constantes finales en (2)–(4) no dependen de él.

En la clase de tope $v$, todo origen de un camino hacia $i$ en la losa pertenece a $[i-v,i]$. Si $Y$ es el máximo de las $v$ partes positivas indicadas, el incremento de la altura en $i$ es a lo sumo $v(1+Y)$, por telescopía espacial en la entrada y por el número de cobros. Las verticales aseguran la monotonía temporal del máximo con la lista fija. En $\{Y=y\}$ y para un candidato de umbral $z$, son por tanto necesarias las condiciones
$$
 J_i,\qquad e_i\le z'=z+v(1+y),\qquad d_i(h(u-D))\le z',\qquad Y=y .
$$
Son $\mathcal H$-medibles. $z'$ es entero por la integralidad de los gradientes, incluso con precios y umbrales reales. Al estimar la integral de estas condiciones se traslada sólo el perfil a $u$ por estacionariedad e independencia del futuro. Una unión sobre las $v$ filas y Markov dan $v e^{-\sqrt y}B_*w(z')$, también para $y=0$.

Para justificar el orden de los pagos, la probabilidad condicional de $E$ intersectado con la clase es $\le\delta$ en la primera. En las demás se acota por el mínimo de $\delta$ y la probabilidad de más de $v/2$ cobros. Para $m\ge16D$, la cuenta de palabras hacia atrás de [255, §2](255_rareza_relativa_uniforme_para_gradientes_positivos.md) da $2^mD^m/m!\le(e/8)^m$, condicionalmente en $\mathcal H$. La media geométrica cuesta $C\sqrt\delta e^{-dv}$. No se separan como independientes la clase y $E$. Este mayorante se multiplica por el indicador de las condiciones necesarias **antes** de integrar.

Para el cociente del peso, en $u_0>(1+v)^2$ el incremento de $\log w$ se domina por $C(1+\log^{99}(2+2u_0))/\sqrt{1+u_0}$, acotado. En el otro rango $2+u_0+v\le(2+v)^2$. Sustituyendo $v(1+y)$ y separando el logaritmo se obtiene la cota del texto. La serie en $y$ converge porque $\log^{100}(2+y)=o(\sqrt y)$. Para $v>v_0$ también se suma $v\exp(C\log^{100}(2+v)-dv)$ uniformemente en $D$. El término inicial cuesta a lo sumo $C\sqrt\delta\exp(C\log^{100}(2+D))$, aparte de $B_*w(z)$. Así vale (2) con $B_*$.

Para $y$ grande, usar $x=y/2$ en Testigo a la pendiente auxiliar cubre la excedencia, por el orden de los gradientes. Un ensayo de duración $R$ antes de $u-a$ cabe en la losa de $D=a+R$ y, a fila fijada por el futuro, su probabilidad condicional es la ordinaria. Las duraciones son deterministas a $y$ fijo. En la clase $R\asymp2^l y$ hay un número acotado de ensayos. Quitando el factor de $a$, la raíz de la probabilidad y el costo de consulta dejan a lo sumo
$$
 C\exp\{C'(1+\log y+l)^{100}-d' y\,2^{2l/9}\}.
$$
Se absorbe uniformemente en $l\ge0$ pues $(1+l)^{100}2^{-2l/9}$ es acotado y $(1+\log y)^{100}=o(y)$. Las clases con $c_*y\le R<y$ cuestan lo mismo ajustando constantes. Esto da (3) con $B_*$. A $a=0$ se escoge $y_0$ fijo grande para que
$$
 C e^{C\log^{100}2}\int_{y_0}^\infty
             e^{-dy}\frac{e^{\sqrt y}}{2\sqrt y}\,dy\le1/2 .
$$
La parte anterior cuesta $e^{\sqrt{y_0}}Aw(z)$. El supremo da $B_*\le2 e^{\sqrt{y_0}}A$, sin división por una masa posiblemente nula, y los $y$ acotados se cubren con $\mu_z(1)\le Aw(z)$. Queda justificado el cierre de (2)–(3) sin usar (4).

## 3. Dos horizontes y cadena de rectas

Con $s\ge M^8$ y $\Delta=s^{-4}$ se tiene $3\Delta\le3M^{-32}=o(c)$. Todas las direcciones, incluidas las dos de comparación intermedias, están en $[c/2,2c]$. Por [208, (3)–(4)](208_forma_dual_y_curvatura_media.md) los precios son negativos, de módulo comparable con $M$, y quedan a la izquierda de un precio interior fijo. El módulo de [268] en esa semirrecta da para las dos separaciones de velocidad $\lambda/4$ la cota inferior $\exp[-C\log^2(C/\lambda)]$ en precio. Primero se elige $C_1$ en la definición de $\epsilon$ para que $36\epsilon$ sea menor que $\lambda$ por ambas separaciones de precio.

Si $T\ge4$, $T_j/T\ge T^{j/2}\ge2^j$. Así $t\lambda/4\ge T\Delta/8\ge s$ al aumentar $C_0$. El cono de la losa final limita a $3t$ el avance de todos los caminos hacia cada punta, salvo costo $Ce^{-dt}$. Para destino $y$ escribo $W_L^y(z)$ para el máximo con precio por avance en duración $L$. Si el óptimo largo avanza $m$ en la losa común, el premio con precio en esa losa vale
$$
 W_{t'}^y(z)-W_{t'-t}^{y-m}(z),
$$
donde el segundo máximo termina al principio de la losa común. El prefijo debe ser óptimo allí por concatenación. Se ensayan todas las filas posibles $y-m$ antes de seleccionar el camino. Para el horizonte corto basta el máximo en $t$. Se obtiene en ambos casos el minorante $tv(z)-2\epsilon t$.

El precio auxiliar superior de $z_1$ da la desigualdad del texto. Para $z''=r(v'(z_2)-\lambda/4)<z_2$, la misma comparación da
$$
 (z_2-z'')m\ge t[v(z_2)-v(z'')]-3\epsilon t
        \ge t(z_2-z'')(v'(z_2)-\lambda/4)-3\epsilon t .
$$
Resultan $m_1\le t(v'(z_1)+\lambda/3)$ y $m_2\ge t(v'(z_2)-\lambda/3)$. Las filas iniciales correspondientes a destinos $k,k+n$ difieren en $m_2-m_1-n\ge t\lambda/12>0$ en orden inverso. Los saltos unitarios y la ausencia de simultaneidades permiten intercambiar las colas después del encuentro conservando los premios totales. Si $H^j$ son las alturas desde cada recta, queda $H^1_{k+n}+H^2_k\ge H^1_k+H^2_{k+n}$, exactamente $Y^{z_1}\le Y^{z_2}$ para ambas asignaciones de tiempos. Los precios por avance se usaron para la localización. La comparación final usa las alturas con el valor de sus orígenes respectivos.

Para cada prueba de duración $L\in\{t,t'-t,t'\}$, $1\le L\le t'$, [223, (2)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, tiene exponente de módulo al menos $d\epsilon^2t^2/(M^2t')$ con umbral $\epsilon t$. Las $O(1+t)$ filas y el prefactor $C(1+t')$ caben en $C(1+t')^2$. Ahora
$$
 2C_1\log^2(C_1/\lambda)+2\log M
    \le C'(C_1)(1+j)^2\log^2s
    \le (C_0/12)(3/2)^j\log^2s
$$
con $C_0$ elegido después de $C_1$ y común a todos los niveles y los tres centros. Se obtiene $t^{1/2}t^{-1/12}=t^{5/12}$, que absorbe el prefactor. No hay restricción superior en $s$.

Sin fallos, la cadena inferior es no decreciente y la superior no creciente. Fijados $M,s,n$ y el centro $c'$, la diferencia en primera norma por variar el precio a horizonte $T_j$ vale $n|r(c'\pm2^{-j}\Delta)-r(c')|$ por orden y conservación de la media. Tiende a cero por continuidad. Desde-recta al precio límite permite una subsucesión común casi segura hacia el incremento del equilibrio **en esos relojes**. Esto demuestra la inclusión (5) salvo nulo. El paso se hace antes de ponderar y no pide velocidad de convergencia. Para la fila elegida basta la unión numerable sobre las filas y Tonelli en $u$, con $s,n,a$ fijos.

## 4. Qué evento se transfiere en (4)

Sea $U=M^2\sqrt n(\log s)^{C_2}$. El primer encaje cubre el fallo por sus propios ensayos y por el evento
$$
 F=\{Y_T^{r(c-\Delta)}(n)<rn-U\}
       \cup\{Y_T^{r(c+\Delta)}(n)>rn+U\}.
$$
En la ley ordinaria, los otros encajes dan $S_n^{r(c-2\Delta)}\le Y_T^{r(c-\Delta)}(n)$ y $Y_T^{r(c+\Delta)}(n)\le S_n^{r(c+2\Delta)}$, salvo sus respectivos fallos. Las rectas intermedias son literalmente las mismas en los dos usos porque se conservan $T,\Delta$ y las filas.

Aplicando [271, (3)] con $\epsilon=1$ en un compacto reducido que contenga $1,1\pm2M^2\Delta$, la diferencia de medias cuesta $\le C M^{5/3}s^{-1/3}\le C M^{-1}$. En [270, (1)] se usa $M_\pm=(c\pm2\Delta)^{-1/2}\asymp M$ y $\log(2+M_\pm+n)=O(\log s)$. Para $b_1>b_0+202$, $q=\lceil(\log s)^{b_1+2}\rceil$ y, por ejemplo, $C_2=12(b_1+2)+2$, la norma $q$ es $\le U/(2\mathrm e)$ para $M$ suficientemente grande según $b_0$. La diferencia de medias cabe en $U/2$. Markov y la unión de los fallos auxiliares dan $\Pr(F)\le C\exp[-(\log s)^{b_1}]$.

Sólo $F$ y los ensayos del primer encaje se consultan bajo el déficit. El primero usa $D=a+T$, los segundos $D=a+T_{j+1}$. La información condicionante fija $k$ y deja intactos los relojes necesarios. Las desviaciones de los equilibrios auxiliares dependientes del pasado remoto no requieren esa propiedad. Separando el costo de $a$, el primer término paga en el logaritmo $O((\log s)^{200})-(\log s)^{b_1}/2$. En la serie, $\log^{100}(2+T_{j+1})=o(T_j^{5/12})$ uniformemente para $T_j\ge T$ y la suma es $O(e^{-d'T^{5/12}})$. Ambos precios permiten el exponente negativo de (4). Para $n\le C_1s$ con $C_1$ fijo basta sustituir $s$ por $\max(1,C_1)s$ y absorber el factor de umbral aumentando $C_2$ y, si hace falta, el inicio del rango de $M$.

## 5. Alcance respecto del horizonte

La edad $a$ es determinista y su costo sigue explícito. No se ha establecido una cota condicionada en cada futuro con el mismo $A$, ni un control simultáneo para parámetros escogidos mirando el tramo examinado. Para aplicar (4) al paso terminal de [257, §3](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md), con su recorte $r_{\rm rec}\le M^{1/10}$, se tiene $a=S\le M^{20}$ y se puede tomar $s=n=D_J\ge M^{B_H}$ con $B_H>8$. Entonces $M^2\sqrt n(\log n)^{C_2}=o(Mn)$ uniformemente en ese rango y, con $b_0>100$, el exponente negativo absorbe el costo de $a$ y la unión sobre $O(S)$ longitudes. Este pago usa el nuevo par $w,A$ de [272] en todas las consultas. No autoriza a intercambiar los pesos de [255] y [272]. El control de $A$ para déficits grandes de [258, §2](258_exceso_uniforme_hasta_edades_exponenciales.md) sigue exigiendo una estimación independiente.
