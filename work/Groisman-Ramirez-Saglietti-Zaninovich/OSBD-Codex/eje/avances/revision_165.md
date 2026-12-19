# Revisión adversarial de [165] · Independencia en ventanas separadas

**13 de diciembre de 2026. Dictamen favorable a (3) y (4).** Revisé [165](165_independencia_de_campos_en_ventanas_separadas.md), versión d26a6005ca1f, con [164, (1)–(2)](164_estabilidad_al_reemplazar_relojes_en_pocas_franjas.md) y [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md). No encontré una falla de composición. Las observaciones, incluidas sus escalas, orígenes y pendientes de apoyo, se fijan determinísticamente. La selección de perfiles puede usar conjuntamente los relojes de todas ellas.

## 1. Parámetros y geometría

Sirve $0<\rho\le\min(\rho_{164},1/1000,\epsilon_{87}/100)$. Entonces $K_a\ge R^{1000}$, $\ell_a\ge K_a^{1/\nu}$ y $E_a=K_a^{\epsilon_{87}}\ge R^{100}$ uniformemente. No se requiere un grado polinómico común para los orígenes, pues cada estimación marginal se hace trasladando una ventana por un vector determinista.

Para $b$ anterior a $a$ se tiene $r\le1$. En la fila $n$ la diferencia de los tiempos centrales del tubo de $b$ y el de $a$, dividida por $w_a$, es
$$
 \frac{U_b-U_a-\ell_a(I_b-I_a)+(\ell_b-\ell_a)(n-I_b)}{w_a}
       = e+v z .
$$
Como $2v=rK_a^{1/3}(\ell_b/\ell_a-1)$, la identidad para $p$ en (1) es exacta. El encuentro exige $|d|\le5R(1+r)$, $|z|\le5R$ y $|e+vz|\le2R^4(1+p)$.

* Si $r\le R^{-40}$, toda la proyección del tubo anterior usa a lo sumo $1+10K_aR^{-39}\le q_a$ enteros.
* Si $r>R^{-40}$ y $|v|\le R^{40}$, se tiene $p\le1+2R^{40+40/3}K_a^{-1/3}\le2$. En un encuentro, $|e|\le6R^4+5R^{41}$, y también $r^{-1}<R^{40}$. Todos los términos de $D_{ab}$ quedan por debajo de $R^{50}$.
* Para $|v|>R^{40}$, la condición sobre $e+vz$ limita todas las filas comunes a un mismo intervalo. Su cantidad de enteros es a lo sumo
$$
 1+\frac{4K_bR^4(1+p)}{|v|}
 \le 1+8K_aR^{-36}+8r^{2/3}K_a^{2/3}R^4 .
$$
Dividiendo por $K_aR^{-30}$ se obtiene la cota $R^{30}/K_a+8R^{-6}+8R^{34}K_a^{-1/3}=o(1)$. Esto cubre ambos signos de $v$, incluso si $p$ crece sin cota.

El uno en estas cuentas incluye el caso de contacto en una punta. Se utiliza (2) para la pareja ordenada con $a$ posterior. La hipótesis sobre ambas orientaciones alcanza sin suponer simetría de $D_{ab}$.

## 2. La ley conjunta del acoplamiento

Sea $N$ la medida de Poisson original sobre tiempo y fila, $N_a$ copias independientes entre sí y de $N$, y $A_a=\mathcal T_a\setminus\bigcup_{b\text{ anterior}}\mathcal T_b$. Las medidas
$$
      M_a=N|_{A_a}+N_a|_{A_a^c}
$$
tienen cada una la intensidad original y la ley completa de Poisson. Son mutuamente independientes porque los $A_a$ son deterministas y disjuntos, incluso en una misma fila. La dependencia de $M_a$ con $N$ está permitida por [164]. En el tubo de $a$ las discrepancias quedan cubiertas por los intervalos de §1, uno por cada observación anterior como máximo. Se satisface así la premisa de [164, (2)] en toda realización. No se condiciona la ley a un suceso de coincidencia.

Para cada $a$, se toma el núcleo condicional del paisaje dado $M_a$ en el acoplamiento traducido de [87]. Usar el producto de esos núcleos preserva la independencia de los paisajes al integrar por la ley producto de los $M_a$. Cada pareja $(M_a,\mathcal L_a)$ tiene la ley exigida. La independencia es entre paisajes. No se exige independencia respecto de los relojes originales. Los aciertos de [164] y [87] sólo se intersectan por unión de fallos.

Las visitas usan las filas relativas $(i,j]$ y los tiempos $i\ell_a+w_ax,j\ell_a+w_ay$ de [58, (1)], con $i=\lfloor K_as\rfloor,j=\lfloor K_at\rfloor$. El reinicio usa $i,\ldots,j$ y los tiempos de [59, (1)]. En cada comparación con $M_a$ se conservan las mismas unidades y el mismo centro. Las precisiones de [87, §1] implican los factores entre $1/2$ y $2$ de [164] para $R$ grande. Para incluir ambos redondeos basta aplicar las entradas con $\max(B_0,1)$.

Se puede comparar todo perfil original con la semilla de $M_a$ por [164], y ésta con el paisaje por [87]. Esto evita trasladar al sistema independiente una regla de selección dependiente de $N$. Como $\mathcal D_R\subset\mathcal D_{E_a}$, se paga $R^{-6}+E_a^{-4}\le R^{-5}$ y el fallo total es $\le CmR^{-100}\le CR^{-99}$. La finitud común permite los supremos y las interpolaciones con las convenciones de [87, §5] y [59, §6].

## 3. Límites y columnas

Para $m$ fijo puede tomarse el mínimo de $\min_a K_a^\rho$ y $\min_{a\ne b}D_{ab}^{1/50}$, omitiendo el segundo término si $m=1$. Este radio tiende a infinito. La desintegración respecto del vector de paisajes conserva en cada índice una única familia original para todas las observaciones. La construcción deja libre la dependencia de esas familias entre índices distintos. Con unidades sólo equivalentes el cambio de variables de §4 conserva exactamente los tiempos, el centro y las perturbaciones, y la continuidad uniforme en un compacto ampliado basta para la conclusión cualitativa.

En el ejemplo de exponentes distintos sirve $\nu>\max_a\{\alpha_a/(1-\alpha_a)\}$, con $\nu\ge1$, y $0<\delta<\rho\min_a\alpha_a$ con $50\delta<\min_{a\ne b}|\alpha_a-\alpha_b|$ si hay parejas. Para (4) se puede tomar origen común $(0,1)$. La punta final indicada tiene imagen $(T,k_a)$, pues $\lfloor k_a(1-1/k_a)\rfloor=k_a-1$. Se incluyen exactamente las columnas $1,\ldots,k_a$. Con $\ell_a/w_a=1/(2k_a^{2/3})$, las puntas convergen a las del marginal de [59, (3)]. El valor de (4) es el campo reiniciado menos $c_{\ell_a}/s_a=O(k_a^{-1/3})$ por [57, (2)], y $s_a=\sqrt T\,k_a^{-1/6}$. Esto da la ley producto para columnas deterministas con perfiles aun dependientes entre sí. El argumento no identifica una ley producto para columnas escogidas buscando extremos del campo.
