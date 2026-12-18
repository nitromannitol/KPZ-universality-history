# Contactos y ecuación para el perfil sin (CU)

En un compacto de pendientes interiores se conservan **sin (CU)** las fórmulas (Peso), (FlujoVarios), (UnidadTest), (PerfilPeso), (Nucleo), (Derivar) y (CampoSuave) de [contactos](../contactos.md) con la ley ordinaria. Obtenemos además una forma más económica de (PerfilPeso) y de (ExteriorPeso) de [comparación](../comparacion.md). En toda la nota se usan las definiciones de [contactos §§1–3](../contactos.md). Los destinos son a tiempo cero.

## 1. Retirar el extremo remoto con una media condicional

Sea $A_i^a=h_a^i-h_a$ la ganancia en el destino $a$ por una inserción en $i$ a tiempo $-T$, $L_a=\sum_i A_i^a$. Se usará
$$
 \begin{aligned}
 \mathbb E[L_a\mid \text{relojes de la losa}]&=j=v(r),\\
 \|L_a\|_p&\le C_p(1+T),\\
 \mathbb E\sum_i |A_i^a-A_i^b|&\le C|b-a|(1+T)^{-1/12}.
 \end{aligned}
 \tag{Entrar}
$$
Son (Asignar), (Crudo) y el cálculo por variación total de [dos bloques §2](dos_bloques.md), que usa (ExtincionLibre). En la primera fórmula se integra la entrada independiente sobre la lista de premios que determinan los relojes posteriores.

Para toda función $\phi$ Lipschitz de un número fijo de alturas finales, invariante por constantes y acotada, a destinos fijos,
$$
              \mathbb E[L_a\phi(h)]-j\mathbb E\phi(h)\longrightarrow0 .
 \tag{Retirar}
$$
A diferencia de un argumento por uniformidad de momentos de $L_a$, nos bastará aquí su cota cruda. Con $B=B_T(r)$ y $u=B^\gamma$, $\gamma>0$ pequeño fijo, elegimos la pareja ordenada de [mezcla §1](mezcla.md) a $z_\pm=r\pm u/B$ independiente de la entrada verdadera y propagada por los mismos relojes. Por (EntreDos), en el intervalo fijo de gradientes que determina la prueba, los valores verdaderos quedan entre los de los comparadores salvo probabilidad menor que cualquier potencia inversa de $T$ por (Reloj). Ese fallo sigue siendo despreciable con peso $L_a$ por la segunda línea de (Entrar). La probabilidad de que los comparadores discrepen en el intervalo es $O_\phi(u/B)$, por orden, medias e integralidad. **Aun con peso $L_a$** la probabilidad se multiplica exactamente por $j$, condicionando en sus dos entradas y en los relojes de la losa. Por el mismo argumento la prueba evaluada en el comparador inferior tiene media ponderada exactamente $j$ veces su media ordinaria. La sustitución cuesta $o(1)$ en las dos medias, demostrando (Retirar).

En el extremo remoto de $\mathcal P_a$ de [contactos §3](../contactos.md), para comparar con $\phi(h)L_a$ restamos en el vector de respuesta a nivel $w$ la constante $(A_i^a-w)^+$. La diferencia es cero si todas las respuestas son iguales. En otro caso cada desigualdad se detecta por una diferencia entera de módulo al menos uno. Con las amplitudes en los conos acotadas por $C\log(2+T)$ el costo es por tanto a lo sumo
$$
           C_\phi\log(2+T)\sum_b\sum_i |A_i^a-A_i^b| .
$$
Por (GradExp), los conos de Poisson y una unión, el fallo cuesta cualquier potencia inversa prefijada aumentando $C$, y se retira con la segunda norma cruda. Por (Entrar) y (Retirar) llegamos a $j\mathbb E\phi(h)$. Para $\mathcal P_{b\setminus a}$ el límite es cero directamente por la última línea de (Entrar) y la acotación de $\phi$.

## 2. Identidades de intercambio y peso

(ContactoLibre) de [aristas §7](aristas.md) da (Peso) incluso con factor exponencial en $m_i+k_i$, donde $m_i=f_i+f_{i+1}$ son las dos actividades locales y $k_i$ cuenta las antecesoras de la fila $i$ en la última unidad. Las identidades (Medio), (Triangulo), (DosCaminos) y (Area) de [contactos §§2–3](../contactos.md) son algebraicas o a horizonte finito. Con §1 se obtienen (FlujoVarios) y (UnidadTest) por la misma resta de longitudes a nivel $w$ de su §4, para pruebas acotadas con las derivadas indicadas allí. En particular
$$
       \int B_{ab}\,d\lambda=j,\qquad
       j/2\le M_{b-a}=\int I_{ab}\,d\lambda\le C .
$$
Para funciones Lipschitz no acotadas se deduce (UnidadTest) por truncación como en aquella nota. También se extiende (FlujoVarios) a funciones $C^2$ con derivadas de órdenes uno y dos acotadas por truncación suave $\phi_M=M\kappa(\phi/M)$, tomando $\kappa$ suave acotada, idéntica cerca de cero y $|\kappa'|\le1$, con segunda derivada acotada. El costo adicional en la cota de las segundas derivadas es $O(\|D\phi\|_\infty^2/M)$. Se pasa al límite por (Peso), (GradExp) y los momentos del perfil en el número finito de sitios.

Verificamos la siguiente mejora a escala de perfil. Para $0\le F\le1$ Lipschitz en la métrica acotada de $C_{\rm loc}$ de [contactos §5](../contactos.md) y $l\ge2$ entero,
$$
   \int I_{ab} F(B_n)\,d\lambda
       \le C l^3\big(\mathbb E F(B_n)+l\,n^{-1/2}\operatorname{Lip}(F)\big)
                       +C e^{-d l} .
 \tag{PerfilDirecto}
$$
Para una partición determinista numerable de los puntos de prueba $(i,u)$ en celdas $C$, sea $E_C$ un suceso en los relojes exteriores a una caja que contiene para todo punto de la celda las filas a distancia $\le l+2$ durante $[u-1,u]$. Entonces
$$
      \int I_{ab}\mathbf1_{E_{C(i,u)}}\,d\lambda
              \le C' l^3\,\mathbb P(\cup_C E_C)+C' e^{-d l} .
 \tag{ExteriorDirecto}
$$

En efecto cortamos a horizonte finito y $m_i+k_i\le l$, usando (ContactoLibre) para la cola. Aplicamos exactamente [tiempo §3](momentos_tiempo.md) al par ordenado $a,b$, con truncamiento $l$. Al contraer la lista de antecesoras, todos los cambios quedan en la región indicada, con jacobiano inverso acotado por $\mathrm e$. Los valores finales antes de las dos inserciones no cambian. Al añadirlas, cada altura cambia en a lo sumo $2l$, lo que da error $\le4l/\sqrt n$ en la métrica del perfil reanclado. Los sucesos exteriores de la celda se conservan exactamente. Tras Mecke en la realización modificada se usa el mismo $F$ del perfil o el mismo indicador de la unión para todos los pares cobrados. El costo por realización es $\le\mathrm e\,l(l+1)(2l+1)$ por la primera marca única y los niveles disjuntos del máximo estricto, como en (PesoTiempo). La dirección de sustitución es del peso original al peso calculado en esa realización, antes de retirar las restricciones. El horizonte se abre por monotonía. Ésta es toda la prueba de ambas cotas.


## 3. Núcleo de Stein y cotas del error

Para un bloque $A$ de longitud $l$, ponemos $Y(A)=\sum_A(\eta_i-r)$, $X(A)=\sum_A(f_i-j)$. Por [mezcla](mezcla.md) y (EscalaPropia),
$$
 \begin{aligned}
       \|X(A)\|_2 &\le C_\epsilon l^{1/2+\epsilon},\\
  \sup_{t\le l}\left\|\int_0^t(X(A)-cY(A))\,ds\right\|_2
                                      &\le C l^{1+\Theta}.
 \end{aligned}
 \tag{PrimitivaLibre}
$$
Para la segunda línea se usa [varianza §4](../varianza.md), ecuaciones (6)–(7), con error por trayectoria característica $C B_l\le C' l^\Theta$ por (Reloj). La compensación de la corriente cuesta $O(l)$ y el resto de la integral de traslaciones $O(\sqrt l)$ por (DifusivoLibre). Las otras dos contribuciones se acotan por $C l B_l$.

Al extraer un límite de perfiles, [contactos §6](../contactos.md) aplica con (PerfilDirecto) y (UnidadTest), que dan tensión y una densidad conjunta $\mathcal K$ con normas de todo orden esencialmente acotadas en las posiciones. En efecto para cualquier $l$ entero la medida condicional límite de cada par, para casi todos los pares, se acota en un boreliano $E$ por $C l^3\mathbb P_*(E)+C e^{-d l}$. Se conserva la parte de densidad constante $j/2$ y (Nucleo) por (Triangulo) para $D$. Se mantiene la notación $\mathbb P_*$ para la ley del perfil límite.

Para [contactos §7](../contactos.md), con los mismos bloques de longitud $l$, ley estacionaria y escala espacial $n$, una prueba $\phi$ de las medias de las alturas normalizadas a escala $\sqrt n$ satisface
$$
 \left|\mathbb E[(X(A)-cY(A))\phi]\right|
 \le C_{K,\epsilon}\left(
    l^{\Theta}\|\phi\|_\infty+
    l^{\Theta+1/2+\epsilon} n^{-1/2} C_1+
    l^{\Theta} n^{-1} C_2\right),
 \tag{ReemplazoLibre}
$$
donde $C_1,C_2$ son las sumas de cotas de derivadas de órdenes uno y dos de la prueba respecto de esas medias. Es invariante por suma de constantes. En efecto al dividir por $l$ el producto de la primitiva de (PrimitivaLibre) y la prueba a tiempo $l$, el borde cuesta el primer término. En el generador, los términos de media común se cancelan. La norma dos está acotada por $C(C_1 l^{-1/2+\epsilon}/\sqrt n+C_2/(ln))$, por la primera línea de (PrimitivaLibre) y las cuartas normas de las actividades para el resto cuadrático. Multiplicar por la cota de primitiva da los otros dos términos, pues la parte martingala se integra con un proceso continuo de variación finita y media de la integral cero por los momentos a horizonte finito.

Tomando $\epsilon<1/2-\Theta$ y $l=\lfloor\delta n\rfloor$ a $\delta>0$ fijo se obtiene $o(\sqrt n)$ como en (Reemplazo). El resto de [contactos §7](../contactos.md), que sólo usa sumas espaciales difusivas, (Peso), (FlujoVarios) y la extracción anterior, demuestra (Derivar) y (CampoSuave). Así queda extendida la ecuación para cada límite sin (CU).


## 4. Pocas celdas cerca del máximo

Se conserva (Pocos) de [máximos](../maximos.md) para todo límite a pendientes variables. Explicamos el cambio necesario allí para no usar (BEu). En todo compacto fijo la seminorma Hölder de orden $1/3$ del perfil límite tiene momentos de cada orden. Se obtiene por la suma sobre los niveles diádicos de los incrementos máximos multiplicados por $2^{k/3}$ usando (DifusivoLibre) a orden mayor que seis y tan alto como se necesite. La misma seminorma en un compacto ampliado, llamado $H$, acota la de $Q_\delta$ simultáneamente para $0<\delta<1$ y la de su máximo logarítmico $F$ a temperatura fija, por traslado y comparación en norma uniforme.

En un intervalo de longitud $D$ fija positiva, una densidad proporcional a $e^{a f(x)}$ con $[f]_{1/3}\le H$ y $a>0$ fijo se acota por
$$
                     C_{D,a}(1+H)^3 .
$$
Basta integrar cerca de un máximo en un radio $\min(D,(1+aH)^{-3})$. También vale para el cociente de los pesos respecto de la cuadratura uniforme, usando un máximo de la malla y al menos un nodo si el radio es menor que el paso. Así las densidades $w_x,p_x$ de [máximos §1](../maximos.md) tienen mayorantes en toda norma fija, suficientes para las cuadraturas y para el paso $A_\delta\to A$ en (Ciclo) por Hölder. A $\delta$ fijo el supremo de $A_\delta$ se estima con la integral de $|\mathcal K|$ en un compacto. En el límite se usa la convergencia en segunda norma del núcleo promediado. La integración por partes y el signo del determinante, independientes de (CU), dan (Cerca) y por ello (Pocos). Las temperaturas se mantienen fijas durante estos pasos.

