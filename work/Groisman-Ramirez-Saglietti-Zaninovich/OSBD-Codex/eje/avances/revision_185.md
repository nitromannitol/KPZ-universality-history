# Revisión adversarial de [185] · Aproximación bilateral por acción

**13 de diciembre de 2026. Dictamen favorable a (1)–(4).** Revisé [185](185_aproximacion_bilateral_de_las_curvas_por_accion.md), versión c3bf5236a92e, con [183, §§1–2](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), versión 49a073418c9f, [184, §§1–4](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md), versión bdb0eac5bdcf, y las convenciones de [58, (1)], [59, §§1–2] y [87, (1), (8), §§4–6]. No encontré una laguna en ninguna dirección. Importan la consulta de visitas cerradas para el sufijo y la reserva de una unidad física en cada extremo para construir la cadena de OSBD.

## 1. Alcance y errores uniformes

Se fija la escala $K,\ell$ del acoplamiento, con $K\le\ell^\nu$, y el apoyo determinista de [184, §1]. Se usa el evento de esa nota para $D+2$, intersectado con los sucesos de probabilidad uno de ausencia de empates de tiempos entre marcas distintas y de continuidad y composición simultánea del paisaje. La comparación es uniforme en los datos de caja, perfiles, perturbaciones y convenciones permitidas, así como en las cadenas, cortes y curvas. El fallo $O(R^{-100})$ se refiere a cada escala. Todas las elecciones posteriores se justifican por implicación determinista sobre ese evento, sin condicionar las leyes ni unir excepciones sobre las elecciones.

En particular $K,\ell\ge R^{10000}$. Cuando $h\le K^{1/2}$, en OSBD se tiene
$$
 e_l-x=(\{Ks\}+1-h)\ell/w+(\tau/w-1)x+\delta_1/w.
$$
Para $e_{m_0}$ se usa $h=0$ y para $e_j-y$ el primer coeficiente es $\{Kt\}$. En visitas las correcciones espaciales extremas son cero. Las cotas quedan en $o(R^{-40})$ aun al sustituir $\delta_1,\delta_2$ por $\delta_1+1,\delta_2-1$. La corrección afín de $f$ tiene norma acotada por el mayor error en $m_0,j$. Una cadena vacía de déficit admisible queda excluida por [184], pues tendría $h=m\asymp_B K$.

El radio reducido requiere usar [87, §6] a ese radio para (8), como prevé [184, §2]. Con separación temporal mínima $1/R$ y cambios de coordenadas $\le R^{-40}$, la cota de (8) es
$$
 O\big(R^{1-40/3}L_R^{2/3}+R^{-19}L_R^{1/2}+R^{-36}+R^{-38}\big)
 =o(R^{-5}).
$$
Los tiempos de consulta $r/K$ dan exactamente la fila $r$ en [58, (1)], incluso para $r$ negativo. En el dominio de [185, (4)] el residuo de [183, (2)] cuesta $O(R^{-1/3}L_R^{4/3})$ porque $M=O(L_R^{2/3})$ y la suma de logaritmos es $O_B(L_R)$. El error $R^{-4}$ de [87, (1)] cabe en esa cota.

## 2. Tramos y prolongaciones

Por [184, (1)] el déficit de la cadena frente a las visitas cerradas a $(l,j]$ entre $u,v$, en unidades $s_K$, es a lo sumo $d+C R^{-4}$, pues $c_\ell h-G_0\ge0$. Cada tramo entre cortes hereda ese tope. Sustituirlo por un óptimo cerrado daría una cadena en el mismo problema cerrado del sufijo. Si el tramo toca una punta excluida de OSBD, este argumento sigue siendo válido porque la comparación se hace con el máximo cerrado. En cada juntura las filas son disjuntas y se mantiene el orden estricto de las marcas, aun si una de ellas ocurre en el corte. También se permiten cortes coincidentes dentro de la lista.

Escribo $Q=q/K\in[2/R,3/R]$. Para una separación $H\in[2/R,10/R]$, las posiciones prolongadas tienen módulo a lo sumo $(1+2Q/H)R^{1/4}\le5R^{1/4}$ por [184, §3]. Cada enlace y cada tramo extendido tienen duración reescalada entre $2/R$ y $13/R$, con niveles divididos por $K$ en el rango de (4). La duración física de cualquier consulta de (4) es positiva, pues el término espacial es a lo sumo $wR=o(K\ell/R)$. La finitud simultánea en [87] garantiza los máximos. Los enlaces pueden usar filas de otras partes de la cadena, ya que sólo se comparan los dos tramos extendidos con sus respectivos máximos.

Para el corte intermedio sean $A=(r-r_0)/K+Q$, $A'=(r_1-r)/K+Q$, $\lambda=(e_{r_1}-e_{r_0})/H$ y $\eta=e_r-p(r)$. Las dos parábolas superiores de los tramos extendidos menos las de los enlaces suman
$$
 -\frac{(\lambda A+\eta)^2}{A}
 -\frac{(\lambda A'-\eta)^2}{A'}+2Q\lambda^2
 =-H\lambda^2-(1/A+1/A')\eta^2 .
$$
Aquí se cancela exactamente la pendiente, incluso cuando sea grande. Como $1/A+1/A'\ge4/(H+2Q)\ge R/4$, la cota inferior del tramo da
$$
 |\eta|^2\le C(d/R+R^{-4/3}L_R^{4/3}).
$$
Esto prueba (3) hasta distancias de una fila de los extremos, sin consultar el campo en separaciones menores que $1/R$. La interpolación lineal mantiene la desigualdad y la corrección afín se cancela al restar la cuerda.

## 3. De la cadena a la curva

Uniformemente en $t-s\in[1/B,2B]$, para $R$ grande el paso $(t-s)/N$ está entre $4/R$ y $5/R$. Se tiene $m/K=t-s+O(1/K)$. Los pisos de los niveles interiores afectan cada paso en $O(1/K)$ y comenzar en $l$ resta $h/K=O(K^{-1/2})$ del primero. Todos los pasos satisfacen (3), y tanto $r_b/K$ como $p_{r_b}$ distan de $t_b$ en $O_B(K^{-1/2})$ a lo sumo. Las posiciones interiores son las mismas en las dos consultas. Los cambios en los extremos se estimaron en §1.

Por [184, (1), (3)] el valor centrado del sufijo es al menos $\mathcal L(z)-d-O(R^{-4})$. Al sumar las cotas superiores de visitas entre los nodos los centros se suman exactamente. En este paso se usa la precisión $O(R^{-4})$ por nodo de [87, (1), (8)], de modo que $N=O_B(R)$ paga $O_B(R^{-3})$ en total. Por [183, §2] la concatenación de geodésicas tiene acción exactamente igual a la suma sobre los nodos. Toda partición puede refinarse insertando las junturas, y el refinamiento sólo disminuye la suma. Esta construcción rige para nodos aleatorios y puntas que admitan varias geodésicas.

Aunque [183, §1] anuncia el módulo común para $a\le1$, su (6) en §2 se deduce para todo $a$ finito. En (3)–(5) se arrastra el mismo déficit y la suma diádica no usa $a\le1$. Para $a\le D+1$ y $M\le C_*L_R^{2/3}$, a distancias $\le12/R$ la cota de (6) es $C_{B,D} E_R(a)$ por monotonía de $h^{2/3}\log^{1/3}(C/h)$ en el rango usado. Se tiene $E_R(a)\le E_R(d)+O(R^{-2})$ incluso en $d=0$. Entre dos nodos de $f$ las distancias temporales a los dos nodos correspondientes de la curva son $\le12/R$. Esto justifica el uso de la combinación convexa de los extremos. El prefijo omitido añade oscilación $\le h\ell/w=O(K^{-1/6})$ en tiempo $O_B(K^{-1/2})$, absorbible con el mismo módulo. Resulta (1).

## 4. De la curva a la cadena

Para cualquier curva con $a\le D$, [183, (4)] acota todas sus posiciones por $C_B(1+M+\sqrt D)=o(R)$. Cada intervalo interior entre nodos de la construcción inversa es una consulta de visitas viable de [87, (1)]. En OSBD se usan $u+1,v-1$ exclusivamente para las visitas cerradas auxiliares. Esto vale incluso si $B_0=0$. Las marcas quedan estrictamente dentro de $u,v$ y la primera fila es $m_0+1=i$, con dato cero para todos los perfiles. Las reglas de [59, §2] admiten omitir marcas. Se pueden mantener los cortes de los nodos, completar dentro de cada tramo y restituir $u,v$ en los extremos. Para una misma curva y caja física la cadena así elegida sirve bajo cualquier inclusión de puntas y perfil admitido.

El valor centrado pierde $2b_\ell/s_K$ al restituir los extremos en OSBD. En visitas no se modifica. En OSBD la diferencia de centros es
$$
 m c_\ell+b_\ell(v-u)-\chi
 =c_\ell(m-K(t-s))+b_\ell(\delta_2-\delta_1).
$$
Dividida por $s_K$ es $O(K^{-1/3})$ por [57, (2)] y la acotación de $\log(2+\ell)/\sqrt\ell$, aun si $K$ crece muy lentamente. En visitas la diferencia es cero. La partición elegida tiene suma al menos $W(\gamma)$ por definición. Tras sumar $O_B(R)$ comparaciones y restar de [184, (2)] resulta $d\le a+C R^{-3}\le D+1$. Sólo ahora se aplica (3) a esta cadena, con $h=0$ y los extremos restituidos. El mismo cálculo de posición da (2). Para cada máximo del paisaje, $a=0$, la conclusión garantiza una cadena de déficit a lo sumo $C R^{-3}$.
