# Revisión independiente de las capas enteras para varias épocas

**15 de diciembre de 2026. Dictamen favorable.** Verifiqué [277](277_capas_enteras_para_una_lista_espaciotemporal.md), SHA-256 abreviado 7a8765dc3f5fc850, tomando como entrada [276, §§1–3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md), 98a3861602aec07f, con [dictamen favorable](revision_276.md). Se sostienen (1), su signo, la retirada (2), la fórmula discreta (3) y (4) a toda duración positiva. No encontré una brecha. La cota interior de varianza de [276, §4] no se necesita.

## 1. Entradas, ley y convenciones

La ley es la ordinaria en la recta de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104, con $\eta_i=h_{i-1}-h_i$ entero, flujo $j=\mathbb E(1+\eta_i^+)=v(r)$ y perfil en diferencias independiente del futuro de cada corte determinista. Para las versiones de 07–11 cotejé la tabla de [269, §1](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, con su [dictamen](revision_269.md). Las estimaciones uniformes necesarias son (2)–(3) de esa nota. El costo $j-1=O(1/M)$ es [208, (4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd.

Cotejé las siguientes fuentes de densidad fija en lectura del 15 de diciembre.

* [03, orden, Capas e Intercambio](../../avances/auditoria_kpz/prueba/03_equilibrio.md), cf6eb30e13fe82ad. El argumento de entrada de Poisson en el tándem se reemplaza en la recta por la retirada de §2. Las dos tasas de cada arista son uno.
* [04, Masa](../../avances/auditoria_kpz/prueba/04_listas.md), 8498e4198f10e151, y [06, Inversas](../../avances/auditoria_kpz/prueba/06_velocidad.md), 854da77aad4e8c0d, con [lectura común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f. De [07, Origen](../../avances/auditoria_kpz/prueba/07_encaje.md), 2bdf74abb1464766, con [segunda lectura](../../avances/auditoria_kpz/lecturas/encaje.md), c8c9a1f144bbe9ea, basta el resultado a tres precios fijos.
* [09, Datos-arista y Rutas](../../avances/auditoria_kpz/prueba/09_intercambio.md), e22f03afb8a2c047, y [lectura diádica](../../avances/auditoria_kpz/lecturas/diadica.md), 7e6344a04a5c7e4e. [17, Retirada](../../avances/auditoria_kpz/prueba/17_contactos.md), 054ba929901b8b99, con [lectura de flujo, §3](../../avances/auditoria_kpz/lecturas/flujo.md), 9e7821466d55b431, cubre la lista simultánea. Verifiqué el paso a varias épocas y a capas enteras por separado.

## 2. Masa condicional y retirada

Trasladamos la primera lectura a cero. Para cada $T$ usamos una sola ancla entera anterior a $-T$ para la muestra y sus modificaciones. Los cambios de ancla comunes preservan las diferencias y el test. Fijamos primero el precio, la lista y $\phi$ acotada.

Para los relojes posteriores a $-T$ sea $p_i$ el premio crudo hacia $a$ desde la fila $i$ en ese corte. La lista $p$ tiene soporte viable finito no vacío. Escribiendo $F_p(g)=\max_i(g_i+p_i)$, resulta
$$
 L_a^*=\sum_{i:p_i>-\infty}
      [F_p(g+f_i(g)e_i)-F_p(g)],\qquad g=h(-T).
$$
A lista determinista fija, la media de $F_p(g(w))-F_p(g(0))$ en la evolución ordinaria vale $jw$ por estacionariedad de $F_p(g)-g_0$ y la media de la corriente. Cada salto en el soporte cuesta a lo sumo $f_i$ y fuera del soporte no cambia el máximo. Por compensación y estacionariedad la suma de medias de sus incrementos vale $j$. Esto prueba
$$
 \mathbb E[L_a^*\mid\mathcal H]=j
$$
para $\mathcal H$ generada por los relojes posteriores a $-T$ y las dos entradas auxiliares en ese corte, elegidas conjuntamente independientes de la entrada original y de esos relojes. La entrada original en diferencias mantiene su ley dada $\mathcal H$. La masa no se está condicionando en las alturas terminales originales.

Si todas las respuestas de la inserción en $i$ coinciden, $\phi$ queda igual en cada sumando por invariancia ante traslaciones enteras. Si difieren y $A_i^a>0$, se tiene $\sum_b|A_i^a-A_i^b|\ge1$. En el cono de $a$ truncamos $f_i(-T)$ a $b_T=C_0\log(2+T)$. El fallo cuesta $\le C(1+T+t)e^{-d b_T}$ por independencia y alcance. Como $\|L_a^*\|_2=O(1+T+t)$, se paga $o(1)$ por Cauchy–Schwarz al elegir $C_0$ grande. El resto del error al sustituir $K(-T)$ por $\mathbb E[L_a^*\phi(h)]$ es a lo sumo
$$
 C\|\phi\|_\infty b_T M(1+T)^{-1/4}
       \sum_{b=(y,s)}(|x-y|+t-s)=o(1)
$$
por [269, (3)]. La suma sólo aparece antes del límite puntual.

Fijemos un intervalo entero $J$ en cero. Sea $F$ el fallo de que contenga todos los orígenes viables en cero de todas las lecturas, incluyendo las propias filas para las de tiempo cero. Es $\mathcal H$-medible y su probabilidad se hace arbitrariamente pequeña por el cono. Los dos auxiliares de precios $r\pm\delta$ son ordenados entre sí y estacionarios marginalmente. Sea $G$ el fallo del encaje del original entre ellos en los gradientes internos de $J$. El hueco mínimo $\Delta$ de las tres velocidades consecutivas es positivo a $r,\delta$ fijos. Con tolerancia $\gamma<\Delta/5$ en (Origen), el origen del superior hacia $i$ menos el original hacia $i-1$ es a lo sumo $1-(\Delta-4\gamma)T<0$. El cruce da $h_i^++h_{i-1}\le h_{i-1}^++h_i$, equivalente a $\eta_i\le\eta_i^{\rm sup}$, donde el último símbolo designa el gradiente del auxiliar superior. El otro cruce da la cota inferior. Por unión sobre el intervalo fijo,
$$
 \Pr(G)\le C_{J,r,\delta}e^{-d_{r,\delta}T^{1/3}},
 \qquad \mathbb E[L_a^*{\bf1}_G]=o_T(1).
$$
El segundo paso usa la segunda norma de la masa, pues $G$ consulta el estado original.

El desacuerdo $D$ entre auxiliares dentro de $J$ es $\mathcal H$-medible y tiene probabilidad $\le2\delta |J|$ por orden, medias e integralidad. Fuera de $F\cup G\cup D$ los perfiles original e inferior en $J$ difieren por una constante. Los máximos que producen todas las lecturas usan exclusivamente esos orígenes y conservan la misma diferencia, aun en épocas distintas. La evaluación $\phi(h^-)$ del inferior es $\mathcal H$-medible por invariancia del ancla. Al restar su identidad de masa queda
$$
 |\mathbb E[(L_a^*-j)\phi(h)]|
 \le 2\|\phi\|_\infty
 \left(2j[\Pr(F)+\Pr(D)]+\mathbb E[L_a^*{\bf1}_G]+j\Pr(G)\right).
$$
Enviamos $T\to\infty$, luego $\delta\downarrow0$ y por último ampliamos $J$. Esto prueba (2). Aplicar Cauchy–Schwarz en $D$ habría dejado crecer el costo en $T$. La identidad condicional exacta evita ese problema.

## 3. Cambio entre lecturas y capas discretas

A horizonte finito los cruces se pueden sumar antes de retirar el límite espacial. Para actuar a distancia $m\ge2$ se requiere una cadena ordenada con al menos $m-2$ avances ordinarios y a lo sumo dos avances provistos por las inserciones. Con duración máxima $T_*$, las elecciones de los omitidos y las medidas factoriales dan la cota $C(1+m)^2(1+T_*)^m/(m-2)!$. Las amplitudes dobles se acotan por la suma de las simples en el fondo previo, por la regla local y contracción. En una unidad iniciada en $w$, el supremo de $f_i$ se domina por $f_i(w)$ más la corriente de $i-1$ en esa unidad. [269, (2)–(3)] y Cauchy–Schwarz tras Mecke permiten sumar las raíces de las colas y pasar a los límites laterales. Para $\phi$ acotada basta $|P(h,A)|\le\|\phi\|_\infty A_a$.

Para la arista $i,k=i+1$, cuando la prueba en $k$ pasa una marca real en $i$, el fondo de evaluación es $h^i=H-U$ y la respuesta cambia de $U$ a $U+d'$. Cuando la prueba en $i$ pasa la de $k$, el fondo es $h^k=H-X$ y la respuesta pasa de $X+d'$ a $X$. Con tasa uno en ambos casos, Mecke da los cuatro signos del §3 en el ambiente sin ambas marcas. Si $U_a>0$, entonces $d'_a=D_0$ y las capas $w>D_0$ de $U+d'$ reproducen las de $U$ tras restar $D_0$ al índice. Para $1\le w\le D_0$ se tiene coordenada a coordenada $(U+d'-w)^+=U+(d'-w)^+$, incluso en el empate $w=D_0$. Si $U_a=0$ la primera parte es vacía y sólo se leen $1\le w\le d'_a\le D_0$. También se admite $D_0=0$. En todos los casos
$$
 P(H-U,U+d')=P(H-U,U)+P(H,d').
$$
Esto prueba la reducción a (3).

En el recorrido partido la coordenada $a$ pasa por $H_a+z$ con $z=-w$ en la primera parte y $z=d'_a-w$ en la segunda. En el unido se tiene $z=d'_a-w$ para $1\le w\le X_a+d'_a$. Ambos leen exactamente $-X_a\le z<d'_a$. Las coordenadas retiradas tienen respuesta cero. Para una activa $b$, (Orden-X) en la orientación de [276, §2] vale porque $x\le y$ y $t\ge s$. Si $d'_a>d'_b$, entonces $X_b=0$ y $C_b=Q_b$. Para $r_0=d'_b-d'_a\ge0$ ambas coinciden en $z\ge0$. En $z<0$ se tiene
$$
 Q_b-C_b=\max(-X_b,z+r_0)-\max(-X_b,z)
        =\sum_{l=0}^{r_0-1}{\bf1}_{\{z+l\ge-X_b\}}.
$$
Entre $-X_a$ y $-1$ hay $\min(X_a,X_b+l)$ índices que cumplen la condición. El peso resultante es exactamente $D_{ab}$, sin $B_{ab}/2$. Por ejemplo, para $X_a=1$, $X_b=0$, $d'_a=0$, $d'_b=1$, la única capa da cero, mientras $B_{ab}=1$. Mover la evaluación al extremo derecho alteraría esa contribución.

En cada nivel todos los $C_b$ son menores o iguales que los respectivos $Q_b$ con la misma coordenada $a$. Basta monotonía separada para obtener el signo no negativo de partido menos unido. Para el módulo, una telescopía por coordenadas en la red entera cuesta $\sum_b L_b D_{ab}$. A cada par le corresponde el fondo ordinario sin las dos inserciones y el intervalo $u<s$. Se puede sumar sobre los tramos separados por las demás lecturas y después aplicar [276, (3)] al par trasladando $s$ a cero. El costo total es $\le C\epsilon_M\sum_bL_b$, sin precio adicional por el número de épocas.

Como control independiente de índices enumeré en memoria vectores de tres coordenadas con valores en $\{0,\ldots,5\}$. Para las 4131 elecciones de $D_0,U,d'$ con $d'_k\le D_0$ y $U_k>0\Rightarrow d'_k=D_0$ se verificó la igualdad de recorridos ordenando $w$ de mayor a menor. En 1876 se tenía $U_a=0$. Para las 22506 parejas $X,d'$ que satisfacen $d'_a>d'_b\Rightarrow X_b=0$ en cada una de las otras dos coordenadas se verificaron la igualdad del nivel de $a$, el orden y la suma discreta. De las 45012 comparaciones individuales, 1300 tuvieron $D_{ab}=0$ y $B_{ab}>0$. Es un control finito del álgebra.

## 4. Cortes, extremos y varianza

Al atravesar hacia adelante una época $s<t$, la respuesta en cada lectura de esa época desaparece. A cada fila de prueba le corresponde a lo sumo una de esas lecturas, pues las puntas son distintas. En el límite por la izquierda sólo responde en $b$ la fila $y$, con respuesta $f_b$. Las respuestas en lecturas posteriores no cambian al atravesar ese corte, casi seguramente por finitud del cono y ausencia de marcas en el corte. En la capa $w$ se resta $(f_b-w)^+$ a la coordenada $b$. El signo es por tanto el mismo que entre épocas para el test no creciente. Si $y>x$ se tiene $A_y^a=0$ y el costo es nulo. En cualquier caso se paga a lo sumo
$$
 L_b\mathbb E[f_b(f_b-1)/2]
 \le \tfrac12 L_b\|f_b\|_4^2\sqrt{\Pr(f_b>1)}
 \le C L_b M^{-1/2}.
$$
Por integralidad $\Pr(f_b>1)\le j-1$. El costo se absorbe en $\epsilon_M$ para $M$ grande. En la época final se usa $K(t-)$ sin retirar las lecturas simultáneas. Sólo la fila $x$ paga en $a$ y las otras respuestas son cero, incluidas las de esa misma época. Por eso las evaluaciones terminales son precisamente $h+l e_a$ para $0\le l<f_a$.

Para retirar el truncamiento escalar del test basta
$$
 \sum_{l=0}^{f_a-1}|\phi(h+l e_a)|
 \le f_a|\phi(0)|+
       f_a\sum_b L_b(|h_b-h_a|+f_a).
$$
Las diferencias de alturas tienen segunda norma finita a cada lista fija por [269] y suma finita de gradientes. El mayorante es integrable y el recorte conserva signo de la variación y constantes Lipschitz. Si la lista adicional es vacía el test es constante y (1) es igualdad por la media de $f_a$.

Para $\phi=h_a-h_b-jt$ en las dos lecturas de la fila cero, la diferencia con signo en (1) es
$$
 \mathbb E[(f_a-j)Y_t]+\tfrac12\mathbb E[f_a(f_a-1)]
              =\tfrac12(V'(t)-j)
$$
por compensación y $\mathbb E f_a=j$. El signo y la cota de (4) siguen con $L_b=1$. El integrando de la compensación es continuo en $t>0$ por ausencia de saltos en cada tiempo determinista e integrabilidad de los supremos locales. Así se controla la derivada en cada tiempo positivo. Las constantes finales son comunes aunque la retirada se haga por separado para cada lista y precio. No se está tomando la ley en una época elegida según los relojes ni una distribución condicional dada la historia observada.
