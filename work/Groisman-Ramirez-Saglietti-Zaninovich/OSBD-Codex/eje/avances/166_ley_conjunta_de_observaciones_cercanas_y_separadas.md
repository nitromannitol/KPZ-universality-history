# Ley conjunta de observaciones cercanas y separadas

**13 de diciembre de 2026.** Damos el complemento de [165]. Las observaciones que se mantienen a distancias acotadas en las coordenadas relativas se leen en un mismo paisaje. Esto identifica los límites conjuntos sobre los mismos relojes para toda lista finita de observaciones, tras extraer los parámetros que determinan los cambios de coordenadas. Se incluye una estimación uniforme dentro de cada familia de parámetros acotados.

## 1. Un cambio determinista

Mantenemos (1) de [165] en el orden $a,b$, y la notación de las puntas y centros de esa nota. Si $D_{ab}\le C_0$ fijo, sea $\omega=\ell_b/\ell_a$, de modo que
$$
     \omega=1+\frac{2v}{r K_a^{1/3}},\qquad
     \phi_{ab}(x,s)=(e+p x+v s,d+r s).
$$
Es una identidad exacta que $\Phi_a\circ\phi_{ab}=\Phi_b$. En la segunda coordenada se usa que $I_b-I_a$ es entero y en la primera que $T_a=K_a\ell_a$. En particular estas aplicaciones afines se componen exactamente, $\phi_{ac}=\phi_{ab}\circ\phi_{bc}$, por sus fórmulas antes de redondear las filas. Escribimos $\phi z$ cuando se aplica $\phi$ a ambas puntas.

Para describir los límites usamos
$$
 \begin{split}
   \psi(x,s)&=(e+r^{2/3} x+v s,d+r s),\\
   (\mathcal U_{r,d,e,v} L)(z)
     &= r^{-1/3}L(\psi z)+v^2 r^{-4/3}(t-s)
                                   +2v r^{-2/3}(y-x) .
 \end{split}                                                       \tag{1}
$$
En particular, si se escribe $J(z)=L(z)+(y-x)^2/(t-s)$, la correspondiente función en (1) tras sumar la misma parábola es $r^{-1/3}J(\psi z)$. Esto comprueba directamente la composición de los términos de corrección para las aplicaciones $\psi$ en los parámetros límite. A escala finita la composición física exacta usa $\phi$.

Con posiciones de OSBD en las unidades nominales, excepto la posible perturbación común de los tiempos físicos, se tiene
$$
 B_b^G(z)=\frac{s_a}{s_b}B_a^G(\phi_{ab}z)
                            +P_{ab}(t-s)+Q_{ab}(y-x),              \tag{2}
$$
donde
$$
 \begin{split}
  P_{ab}&=\frac{K_b}{s_b}
     (g(\ell_a)+b_{\ell_a}(\ell_b-\ell_a)-g(\ell_b)),\\
  Q_{ab}&=\frac{w_b}{s_b}(b_{\ell_a}-b_{\ell_b}).
 \end{split}                                                       \tag{3}
$$
En efecto el valor crudo es idéntico para el mismo perfil con los mismos tiempos físicos y decisiones de extremos. Al cambiar el centro se usa $p w_a=w_b$ y $v w_a=K_b(\ell_b-\ell_a)$. Las perturbaciones de módulo $\le B_0\log(2+\ell_b)$ se pueden admitir en la primera observación con $2B_0$ por comparabilidad. Las pendientes de apoyo se pueden elegir libremente en las dos observaciones.

Para las visitas obligatorias $\mathcal H_b$ se tiene la identidad análoga con $\mathcal H_a$ en lugar de $B_a^G$ al hacer **únicamente** los siguientes cambios en la derecha. En cada posición espacial de $\phi_{ab}$ se sustituye $v s$ por $v\lfloor K_b s\rfloor/K_b$ y análogamente para $t$, manteniendo las coordenadas temporales de la imagen. En el término con $P_{ab}$ se sustituye $t-s$ por $(\lfloor K_b t\rfloor-\lfloor K_b s\rfloor)/K_b$. En efecto se recuperan así exactamente los tiempos físicos de [58, (1)]. En las dos cartas el número de filas es $\lfloor K_b t\rfloor-\lfloor K_b s\rfloor$ y la diferencia de centros se calcula usando la duración nominal con ese número.

## 2. Diferencia de centros

Para $\nu\ge1$ fijo, $K_a\le\ell_a^\nu$, hay $\zeta>0$ según $\nu$ tal que, uniformemente para $D_{ab}\le C_0$ y $K_a$ suficientemente grande,
$$
  \left|\frac{s_a}{s_b}-r^{-1/3}\right|
      +|P_{ab}-v^2 r^{-4/3}|+|Q_{ab}-2v r^{-2/3}|
                        \le C_{\nu,C_0} K_a^{-\zeta}.             \tag{4}
$$
Para el primer término se usa $s_a/s_b=r^{-1/3}\omega^{-1/2}$ y $|\omega-1|\le C K_a^{-1/3}$. Para los otros dos aplicamos [64, (1)–(2)] con $\gamma=1/1000$ y $H=\nu+1$. Las partes principales de $P_{ab}$ y $Q_{ab}$, en el mismo orden, son
$$
 \begin{split}
    \frac{K_b^{2/3}}{\sqrt\omega}(\sqrt\omega-1)^2
           &=\frac{4v^2r^{-4/3}}{\sqrt\omega(1+\sqrt\omega)^2},\\
    2 K_b^{1/3}(\sqrt\omega-1)
           &=\frac{4v r^{-2/3}}{1+\sqrt\omega}.
 \end{split}
$$
El resto total de aquellas cotas queda acotado por
$$
      C\ell_a^{-\gamma}
         (1+K_b^{2/3}\ell_a^{-2H}+K_b^{1/3}\ell_a^{-H}).
$$
Esto da (4), incluso para $v=0$, tomando $\zeta=\gamma/\nu$. El signo positivo de las correcciones en (1) procede de restar en la nueva caja su propio centro.

## 3. Comparación uniforme dentro de cada grupo

Fijemos $C_0\ge1$, $\nu\ge1$ y $B_0<\infty$. Tomamos una lista de $m$ observaciones principales $a$ como en [165]. Para algún $\rho_1>0$ según $\nu$ pedimos
$$
 R\longrightarrow\infty,\qquad 1\le m\le R,\qquad
 K_a\le\ell_a^\nu,\qquad R\le\min_a K_a^{\rho_1},\qquad
 D_{aa'}\ge R^{100}\ \ (a\ne a').
$$
Entonces hay paisajes independientes $\mathcal L_a$ acoplados con los relojes comunes de modo que, con probabilidad al menos $1-C_{\nu,C_0,B_0} R^{-100}$, **para cada observación principal y todas las observaciones $b$ con $D_{ab}\le C_0$** se tiene, con los parámetros de (1) calculados en el par,
$$
 \sup_{\mathcal D_R}\max\left\{
       |\mathcal H_b-\mathcal U_{r,d,e,v}\mathcal L_a|,
       \sup_G |B_b^G-\mathcal U_{r,d,e,v}\mathcal L_a|
                \right\}\le R^{-6}.                               \tag{5}
$$
Se usan las escalas nominales y se incluyen en $B_b^G$ las perturbaciones y los dos redondeos de [165, §1]. No hace falta acotar la cantidad de observaciones secundarias. El enunciado proporciona un evento medible antes de escogerlas y permite elecciones con los relojes para las cuales las variables de interés sean medibles.

Para probarlo tomamos $S=R^2$, $\rho_1\le\min(\rho/2,\zeta/100,1/500)$ con $\rho$ de [165]. Usamos [165, (3)] en las principales con radio $S$ y tope de perturbaciones aumentado para incluir las de $b$ y los redondeos. Esto da error $S^{-5}$ y probabilidad de fallo $O(S^{-99})$. Se elige en cada principal una pendiente de apoyo fija para esa comparación. Para $z\in\mathcal D_R$, las tres imágenes usadas, $\phi_{ab}z$, su corrección para las visitas y $\psi z$, están en $\mathcal D_S$ para $R$ grande por la cota en (1) de [165]. Las distancias entre ellas son a lo sumo $C R K_a^{-1/3}$ por (1) de esa nota y por el error de las partes enteras.

Para cada paisaje principal pedimos las cotas de [87, §6] usadas en (5) y (8) de esa nota con radio $S$. Cuestan fallo de potencia arbitraria, incluso tras sumar los $m$ casos. Así el paisaje tiene norma a lo sumo $C S^3$ en $\mathcal D_S$. El módulo entre las imágenes es $o(S^{-5})$ pues $R K_a^{-1/3}=o(S^{-20})$. El precio de (4) en el producto y las dos traslaciones se acota por $C K_a^{-\zeta}(S^3+R)$ y el del redondeo temporal del término con $P_{ab}$ por $C/K_b$. En conjunto, al aplicar (2) y su versión para las visitas, el error es a lo sumo $C' S^{-5}=o(R^{-6})$. Esto prueba (5). Se hizo una sola comparación de campos por principal. Las restantes son identidades y cotas simultáneas en los parámetros.

## 4. Todas las listas finitas

Para una lista finita de observaciones deterministas en los mismos relojes supongamos $K_a,\ell_a\to\infty$ y $K_a\le\ell_a^\nu$ para algún grado fijo común. De toda sucesión se puede extraer otra en la cual, para cada par ordenado,

* los cuatro parámetros $(r,d,e,v)$ de (1) de [165] convergen a valores finitos con $0<r<\infty$, o bien
* $D_{ab}\to\infty$.

Basta extraer sucesivamente en los pares, usando la compacidad de los conjuntos $D_{ab}\le C$. El primer caso es una relación de equivalencia en la lista. En efecto en ese caso $p\to r^{2/3}$, la inversa afín se mantiene acotada en los parámetros y la composición de dos aplicaciones con parámetros convergentes tiene la misma propiedad. Se usa la fórmula exacta para $\phi_{ab}$, con inversa $\phi_{ba}$ y composición como en §1.

Elegimos una principal $a$ en cada clase y tenemos la siguiente ley conjunta en el límite,
$$
    (\mathcal H_b,B_b^{G_b})\quad\longrightarrow\quad
       (\mathcal U_{r,d,e,v}\mathcal L_a,\
                         \mathcal U_{r,d,e,v}\mathcal L_a)          \tag{6}
$$
para cada $b$ de su clase, donde se utilizan los parámetros límite del par $a,b$ y los paisajes de las distintas clases son independientes. Se incluye $b=a$ con transformación identidad. La convergencia es localmente uniforme en probabilidad en un acoplamiento con un mismo vector de paisajes a lo largo de la sucesión extraída. Es simultánea para todos los perfiles y perturbaciones de [165]. En efecto se elige $R\to\infty$ suficientemente lento en §3, se usan las leyes condicionales como en [165, §4] y se aplica continuidad uniforme en compactos a las transformaciones de (1). Si los parámetros ya tienen esos comportamientos se usa la sucesión entera. La ley descrita no depende de la elección de representantes puesto que se obtuvo como límite de la misma ley conjunta. Cada copia transformada tiene ley de directed landscape por la marginal de [87, (1)].

El mismo argumento de cambio de unidades de [165, §4] conserva (6) cuando en $B_b$ se usan escalas deterministas $\tau_b\sim w_b$, $\sigma_b\sim s_b$ y sus centros ajustados. Para las interpolaciones de los dos campos en mallas deterministas de paso tendiente a cero con la convención de [58, §5] se obtiene convergencia conjunta en ley en la topología uniforme sobre compactos. En particular, para dos campos reiniciados enteros la convergencia de esas interpolaciones a una ley producto de paisajes ocurre **si y sólo si** $D_{ab}\to\infty$. La divergencia en un sentido implica la del otro por la fórmula de la inversa en toda subsucesión acotada. Si falla hay una subsucesión con transformación finita e invertible en (6). El segundo campo es una función medible del primero y es no degenerado en un punto, lo cual impide la independencia. Se trata de campos completos y no de una afirmación de necesidad para dos valores aislados.

## 5. Lectura a tiempo final común

Si las observaciones tienen origen común y $T_a=T_b=T$ entonces
$$
        d=e=0,\qquad v=\frac{K_a-K_b}{2K_a^{2/3}} .
$$
Por tanto si $|K_a-K_b|/K_a^{2/3}\to\infty$ se obtiene independencia en el límite, aun cuando el cociente de las escalas tienda a uno. Si $v\to v_0$ finito, necesariamente $r\to1$. Para $K_a,K_b$ enteros aplicamos las mismas puntas que en [165, (4)] y obtenemos en la normalización de esa fórmula, en el orden $a,b$,
$$
     \big(\mathcal L(0,0;0,1),\
                    \mathcal L(0,0;v_0,1)+v_0^2\big) .
$$
Esta descripción vale conjuntamente para una lista finita de desplazamientos con límites finitos al usar el mismo campo principal. El signo de la coordenada $v_0$ viene de mantener fijo el tiempo físico al aumentar o disminuir el número de columnas.
