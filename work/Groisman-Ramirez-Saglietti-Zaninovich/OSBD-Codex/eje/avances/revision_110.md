# Revisión de la comparación uniforme de los campos en [110]

**13 de diciembre de 2026. Dictamen favorable.** Verifiqué [110, (1)–(3)](110_dos_campos_centrados_sobre_los_mismos_relojes.md), versión de prefijo SHA-256 06723118b950db13, tomando como entrada [109, (1) y (6)](109_segundo_momento_con_los_mismos_relojes.md), de7ca5870ec7696b. La prueba de [109] y su dependencia de [108] se revisan por separado. La deducción del campo es válida para $2\le\nu<3$ fijo, $K,\ell\to\infty$ y $K\le\ell^\nu$, incluso cuando $K$ crece más lentamente que toda potencia positiva de $\ell$. No encontré una implicación inválida.

## 1. Uso puntual del segundo momento

En $\mathcal D_{3R}$, con $R=K^\epsilon$, $i=\lfloor Ks\rfloor$, $j=\lfloor Kt\rfloor$, $d=j-i$, se tiene $|d-K(t-s)|<1$. Esto da $K/(4R)\le d\le7KR$ para $K$ grande. En las puntas nominales de [58, (1)](58_campo_de_visitas.md) vale
$$
 \lambda=(v-u)/d,\qquad
 |\lambda/\ell-1|=2K^{2/3}|y-x|/d\le C R^2 K^{-1/3}=o(1).
$$
Para cada consulta de malla las puntas, las filas y $\lambda$ son deterministas. Al trasladar las mismas filas y los mismos relojes de los dos problemas se obtiene una caja de $d$ filas y duración $d\lambda$ con la ley requerida. Se aplica [109, (1)] con parámetro de tamaño $\lambda$ y grado $\nu+1$, pues
$$
   d\le7\ell^{\nu(1+\epsilon)}=o(\lambda^{\nu+1}).
$$
El radio de los perfiles en [109] puede fijarse en uno. Basta que cada perfil valga cero en cero y $-\infty$ fuera de ese punto. Así se usa la excepción puntual de [109, §1] y no se necesita una constante uniforme en radios crecientes de perfiles. Las dos tangentes se evalúan en el desplazamiento cero. La diferencia de los valores de prueba es exactamente $L_{(i,j]}(u,v)-K^0_{(i,j]}(u,v)-d v_0(\lambda)$.

La razón de los cuadrados de las unidades es $(\lambda/\ell)(d/K)^{2/3}\le C R^{2/3}$. Por tanto el costo normalizado en segundo momento es a lo sumo
$$
 C\ell^{-\gamma}\left(R^{2/3}+R\ell^{\nu/3-1/2}\right)
 \le C' R\ell^{-\alpha},\qquad \alpha=\gamma-\nu/6>0.
$$
Aquí $\nu/3-1/2\le\nu/6$, y el intervalo $\nu/6<\gamma<1/2$ es abierto y no vacío para cada $\nu$ admitido.

## 2. Tangentes, viabilidad y malla

En el orden libre menos visitas, los centros nominales difieren en
$$
 d v_0(\ell)+(\beta-b_\ell)w_K(y-x).
$$
Al restar esta cantidad de $d v_0(\lambda)$ y dividir por $d$ queda
$$
 v_0(\lambda)-v_0(\ell)-(\beta-b_\ell)(\lambda-\ell)
 =g(\ell)+b_\ell(\lambda-\ell)-g(\lambda)
           -(\sqrt\lambda-\sqrt\ell)^2/\sqrt\ell .
$$
Es el resto de [64, (2)](64_curvatura_de_la_forma.md) con el signo indicado y $H=4$, para cualquier apoyo determinista permitido. [72, (1)](72_potencia_casi_media.md) permite el mismo $\gamma$ de [110]. Como $\min(\ell,\lambda)\asymp\ell$, al multiplicar por $d/s_K$ el módulo se acota por
$$
 C\ell^{-\gamma}\frac d{K^{1/3}}
  \left(\frac{K^{4/3}R^2}{d^2}+\ell^{-8}\right)
 \le C'\ell^{-\gamma}\left(R^2 K/d+R K^{2/3}\ell^{-8}\right)
 \le C''\ell^{-\gamma}R^3 .
$$
El cuadrado se absorbe en (2) porque $R^5\ell^{-2\gamma+\alpha}\le\ell^{\alpha/100-2\gamma+\alpha}=o(1)$ por la elección de $\epsilon$. Las filas y tiempos quedan en una ventana polinómica fija de $\ell$ y todas las duraciones son comparables a $d\ell$. La cota inferior [74, (2)](74_cortes_con_dos_leyes.md) implica viabilidad simultánea salvo fallo de potencia arbitraria. El cálculo del momento se hace con piso cero y sin condicionar en esa viabilidad. El paso a las alturas crudas sólo agrega la probabilidad del fallo.

La malla de paso $R^{-20}$ tiene $O(R^{21})$ puntos por coordenada y $O(R^{84})$ en total. Al aproximar un punto de $\mathcal D_{2R}$ la separación temporal queda al menos en $1/(2R)-2R^{-20}\ge1/(3R)$. Markov al cuadrado con umbral $R^{-6}$ cuesta $C R^{12}R\ell^{-\alpha}$ por punto. La unión da $C R^{97}\ell^{-\alpha}=O(R^{-403})$ por $R^{500}\le\ell^\alpha$. El fallo de viabilidad también cabe en $O(R^{-100})$. No se requiere independencia entre cajas solapadas.

## 3. Acoplamientos marginales y extensión al dominio

La construcción del primer párrafo de [106, §2](106_identificacion_del_limite_en_los_mismos_relojes.md) para el libre no usa la cota sobre $\rho$ de ese capítulo. Verifiqué los dos regímenes de [87, §§2–4](87_tasa_del_campo_en_un_dominio_creciente.md) con $R_0=K^{\epsilon_0}$.

* Para $K\ge\ell^{1/100}$, [86, §1](86_acoplamiento_uniforme_de_una_franja.md) cubre el libre en los bloques de $q=\lfloor K R_0^{-20}\rfloor$ filas aun si $q<\ell^{1/100}$. Se conserva $q\ge K^{0.99}\ge\ell^{0.0099}$ para el umbral de [74, (4)]. La composición de [67, §3](67_defecto_medio.md) permite filas vacías y la tangente $d a_0(\ell)+\beta(V-d\ell)$ se suma exactamente. [74, (2)] cubre los cuatro enlaces de [87, (7)]. No cambia el número de bloques ni el costo del acoplamiento.
* Para $K<\ell^{1/100}$, [71, (4)](71_acoplamiento_diadico.md) en la ventana entera cuesta en unidades $s_K$ a lo sumo $C R_0 K^{2/3}\ell^{-1/2}\log^{11}(2+\ell)=o(R_0^{-10})$ por [87, (2)]. El libre usa la misma tangente que la referencia browniana con deriva. No se necesita comparar el logaritmo de $\ell$ con una potencia pequeña de $K$.

Se juntan las dos leyes condicionales de los paisajes dados los relojes completos, conservando cada ley conjunta marginal y los mismos relojes. Las estimaciones se unen sin pedir independencia de los paisajes. Al ser $\epsilon<\epsilon_0/4$, $\mathcal D_{3R}\subset\mathcal D_{R_0}$ y $R_0^{-4}=o(R^{-6})$. La distancia entre los paisajes en la malla es entonces a lo sumo $2R^{-6}$ salvo los fallos admitidos.

En [87, (8) y §6] se impone la cota de la constante aleatoria a nivel $R$ en ambos paisajes, con fallo de potencia arbitraria en $R$ por sus marginales. Para distancias de orden $R^{-20}$ y separación temporal $\ge1/(3R)$, el costo en cada uno es
$$
 O\left(R^{-17/3}\log^{2/3}R+R^{-9}\log^{1/2}R+
         R^{-16}+R^{-18}\right)=o(R^{-5}).
$$
Así en $\mathcal D_{2R}$ se tiene la aproximación de $\mathcal P_{\ell,K}$ al paisaje de las visitas con error $o(R^{-5})$. El paso desde la malla sólo exige continuidad cuantitativa de los paisajes. El mismo acoplamiento de visitas incluye todas las variantes de OSBD de [87, (1)].

## 4. Columna adicional y extremos físicos

Para $z\in\mathcal D_R$, sean $p=Ts+\tau x$, $q'=Tt+\tau y$ y $D=(B_0+1)\log(2+\ell)$. La duración nominal es al menos $K\ell/R-O(\tau R)\gg D$. Los dos intervalos cerrados con puntas $p'=p\pm D$, $q''=q'\mp D$ encierran estrictamente todas las perturbaciones, cualquiera sea la convención de marcas. Se usa monotonía del libre por inclusión y se evalúa cada extremo del encierro en
$$
 \left(\frac{p'-(i-1)\ell}{w_K},\frac{i-1}{K}\,;\quad
       \frac{q''-j\ell}{w_K},\frac jK\right).
$$
Los pisos recuperan exactamente $i-1,j$, incluso para $K$ real y tiempos negativos. Para $M=j-i+1$ se tiene $0<M-K(t-s)<2$. La variación temporal es $\le2/K$ y la espacial es $O(K^{-2/3}+R\ell^{-1/2}+D/w_K)$. Ambas son $o(R^{-20})$ porque $20\epsilon<2/3$, $21\nu\epsilon<1/2$ y $D/\ell\to0$. Las puntas quedan en $\mathcal D_{2R}$.

El centro de la franja libre menos $\chi_{\rm lib}$ vale exactamente
$$
   (M-K(t-s))\sqrt\ell+\beta\big((q''-q')-(p'-p)\big).
$$
Su costo dividido por $\sigma$ es $O(K^{-1/3}+D/s_K)$. La cota de [87, (5)] da $\sup_{\mathcal D_{2R}}|\mathcal L|\le CR^3$ en el acierto, de modo que el cambio de divisor cuesta además $O(R^3\ell^{-1/2})$. Todos estos términos son $o(R^{-4})$ porque $4\epsilon<1/3$ y $7\nu\epsilon<1/2$. Con el módulo anterior se obtiene (1) con la constante uno para $K,\ell$ grandes.

## 5. Ley de la diferencia y alcance

Al volver a las unidades físicas se suma $\chi_{\rm lib}-\chi$, con los dos signos de (3). En un compacto se puede retirar la contribución de pendiente eligiendo en [109, (6)] $0<\delta<1-\nu/3$ suficientemente pequeño. Entonces $K^{1/3}\ell^{-1+\delta}=o(1)$. El argumento admite elecciones distintas de las perturbaciones en cada campo y de los perfiles en cada consulta. Los extremos semilla y plano y los intervalos del encierro dan controles simultáneos medibles, con la compleción de [58, §5]. La diferencia sólo depende de los relojes. Para una sucesión se conserva la ley de cada índice por desintegración dado el paisaje de las visitas, como en [87, §5].

Con escalas sólo equivalentes, cambiar $x,y$ por $(\tau/w_K)x,(\tau/w_K)y$ en los campos de columnas conserva los índices, los tiempos y los centros requeridos, antes de multiplicar los valores normalizados por $s_K/\sigma$. Basta la continuidad del paisaje sobre un compacto ampliado para la conclusión sin tasa. Finalmente $K=T^{a+o(1)}$ da $\log K/\log\ell\to a/(1-a)<3$ si $0<a<3/4$. Se puede fijar $\nu$ admisible por encima de ese límite. El razonamiento no utiliza la rigidez de [105] ni la expansión de [103].
