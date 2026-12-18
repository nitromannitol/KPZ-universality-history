# Identificación de operadores desde espigas por comparación de dos acciones

## 1. Enunciado

Tomamos como referencia $R$ el paisaje dirigido de [Dauvergne, Ortmann y Virág v7](https://arxiv.org/pdf/1812.00309v7), abreviado DOV, y escribimos
$$
        R_{s,t}h(y)=\sup_x\{h(x)+R(x,s;y,t)\}.
$$
Sea $\mathcal D$ la clase numerable de espigas sobre un conjunto finito no vacío de posiciones racionales, con alturas racionales, inactivas en el resto. Denotamos por $\delta_x$ la espiga de altura cero en $x$. Los tiempos serán racionales. Consideramos operadores aleatorios $K_{s,t}$ definidos sobre $\mathcal D$, con salidas leídas en $\mathbb Q$, para $s\le t$, bajo las siguientes condiciones.

1. Para cada entrada fija $f\in\mathcal D$ y $s<t$, la salida tiene la ley del perfil $R_{s,t} f$ restringido a $\mathbb Q$. Usamos $K_{s,s}f=f$.
2. Los operadores en intervalos temporales cerrados disjuntos son conjuntamente independientes, para cualquier familia finita.
3. Para $s\le r<t$ y $f,g\in\mathcal D$, si $g\le K_{s,r} f$ entonces $K_{r,t}g\le K_{s,t} f$.
4. Para $s<t$, $f\in\mathcal D$ y $a\in\mathbb Q$, $K_{s,t}(f+a)=K_{s,t} f+a$.

Los órdenes en 3 son simultáneos en las posiciones de $\mathbb Q$ y la implicación se exige casi seguramente en cada caso, también si el antecedente es un suceso aleatorio.


**Teorema de identificación.** La familia completa $(K_{s,t} f:s<t,\ f\in\mathcal D)$ tiene la ley correspondiente de $R$. En el mismo espacio existe un paisaje dirigido continuo $\mathcal L$ tal que casi seguramente, para todos esos índices,
$$
             K_{s,t}f(y)=\max_{x\in\operatorname{supp} f}
                         \{f(x)+\mathcal L(x,s;y,t)\}.
                         \tag{Operadores}
$$
En caso de salidas reales continuas para $s<t$, la igualdad vale simultáneamente en $y\in\mathbb R$.

Esto da [Dauvergne y Zhang v3, teorema 1.3](https://arxiv.org/html/2412.13032v3#S1) en la convención de su fórmula (6), sin pasar por el lema 3.2 ni por su teorema 1.1. En esa referencia las salidas están dadas sobre la recta como funciones semicontinuas superiormente. Para cada entrada y duración positiva, el máximo finito de referencia es continuo. La continuidad se transmite por igualdad en ley, pues la inclusión de las funciones continuas en el espacio de hipógrafos es continua e inyectiva para la topología uniforme en compactos de partida y la métrica de hipógrafos de [DZ v3 §2.1](https://arxiv.org/pdf/2412.13032v3#page=11) de destino. En efecto en la caja horizontal de radio $M$ se usa convergencia uniforme y fuera de ella el diámetro vertical es a lo sumo $2e^{-M}$. La imagen es boreliana por Lusin–Souslin. Las evaluaciones son medibles por pertenencia de un punto al hipógrafo. Si se añadiera el dato vacío, su salida debería ser el perfil inactivo. No se necesita para $K$ la hipótesis (Par), ni un núcleo que actúe por máximos, ni invariancia de escala o traslaciones. En particular, para un campo continuo con composición e independencia de los intervalos, la ley de las transiciones de espigas conduce al propio campo por (Operadores) en las entradas $\delta_x$ y continuidad. Es una vía adicional hacia (Unicidad-campo) en [72](../prueba/72_unicidad.md).

**Estrategia.** Usaremos el intercambio de losas de Dauvergne y Zhang y una cancelación de primer orden como en 72. La separación se estima directamente desde las espigas por [N383](dos_huecos_inversos.md), como en la propuesta de [N385 §6](../lecturas/revisar_huecos_inversos.md). Aquí reemplazaremos todos los incrementos de la losa corta por los de la entrada del origen mayor. La prueba probabilística de que esto alcanza se basa en comparar dos acciones en un destino.


## 2. Extensión, independencia y composición

**Extensión.** Al tomar $s=r$ en 3 se tiene monotonía en la entrada en cada intervalo. Para la extensión algebraica admitimos entradas y salidas en $\overline{\mathbb R}^{\mathbb Q}$ con ambos infinitos y sumamos sólo constantes finitas. Definimos
$$
            K_{s,t}h(y)=\sup_{f\in\mathcal D:\ f\le h}K_{s,t}f(y),
                        \qquad s<t .
$$
Se admite $-\infty$ en el supremo vacío. La expresión es conjuntamente medible en los datos y en la familia de operadores por numerabilidad. Es monótona y extiende al operador inicial. Conmuta con suma de una constante racional y por encierro también real. Todo esto vale a la vez para **todos** los datos en un suceso de probabilidad uno.

Si $h\equiv-\infty$ el conjunto de pruebas es vacío y la ley de salida es la del perfil inactivo. Para cualquier otro $h$ fijo se puede usar una sucesión creciente y cofinal de espigas bajo $h$, enumerándolas y tomando sus máximos parciales. Por 1 la ley del perfil de salida es la ley de
$$
                \sup_{x\in\mathbb Q}\{h(x)+R(x,s;\cdot,t)\}.
                         \tag{Ley individual}
$$
En efecto, en ambas leyes hay convergencia monótona en cada posición y se compara para cada miembro de la sucesión la distribución en cualquier lista finita de destinos. La aserción vale también condicionalmente para una entrada aleatoria independiente del intervalo. La suma con la referencia siempre tiene sentido porque sus alturas son reales. Usaremos diferencias de salidas sólo cuando sean reales. Para entradas que son restricciones de funciones reales continuas sobre $\mathbb R$ de crecimiento a lo sumo lineal por arriba la referencia usa indistintamente todos los reales, y da un perfil real continuo por coercividad y (Global) de [70](../prueba/70_interfaces.md). En particular, su restricción a los racionales determina ese perfil. Usaremos siempre la extensión continua cuando exista. Es medible por aproximación racional.


**Intervalos contiguos.** Para $\eta>0$ racional y $f\in\mathcal D$,
$$
          f-\eta\le K_{s,s+\epsilon}f
$$
con probabilidad tendiente a uno cuando $\epsilon>0$ racional tiende a cero. Basta verificar las posiciones del soporte usando la ley individual y en ella el competidor diagonal de la misma posición, cuyo premio es de orden $\epsilon^{1/3}$ en ley por escala de $R$. Por 3 y 4,
$$
                    K_{s+\epsilon,t} f\le K_{s,t} f+\eta
$$
en ese evento. Para cada destino fijo, los dos valores tienen leyes que convergen a la misma ley por continuidad de $R$ a duración positiva. Se sigue que su diferencia tiende a cero en probabilidad. En efecto, en todo límite conjunto subsecuencial hay orden casi seguro e igualdad de marginales, luego igualdad de los dos escalares usando la esperanza de una función estrictamente creciente y acotada. Por numerabilidad hay convergencia en probabilidad en la topología producto para el operador en entradas y consultas racionales. Al aproximar intervalos de interiores disjuntos por los intervalos que dejan esos huecos en cada inicio, la independencia conjunta pasa al límite en ley.

**Composición.** Para $s<r<t$ se tiene
$$
                  K_{r,t}(K_{s,r}h)\le K_{s,t}h.
$$
En efecto, si $g\in\mathcal D$ satisface $g\le K_{s,r} h$, para $\eta>0$ racional existe $f\in\mathcal D$, $f\le h$, con $g-\eta\le K_{s,r} f$. Basta aproximar cada posición del soporte de $g$ y tomar el máximo de las entradas elegidas, por monotonía. Se aplica 3, se deja bajar $\eta$ a cero usando 4 y se toma supremo sobre $g$.


Para una entrada fija de espigas o continua de crecimiento a lo sumo lineal por arriba las leyes de ambos miembros son iguales. Por independencia, el primer miembro tiene la ley de aplicar dos veces la referencia en intervalos sucesivos. En los racionales el supremo intermedio se obtiene por continuidad para cada origen y destino. La composición de $R$ da así la ley individual del segundo miembro. Por el orden ya probado hay igualdad casi segura en cada posición y por tanto en todas las racionales. Se puede iterar en cualquier partición racional a partir de una entrada de espigas, y también se puede empezar con datos aleatorios independientes de la familia de operadores usada, por integración. Sólo precisamos igualdad para las entradas que se indican, sin escoger una misma realización válida para todos los perfiles continuos.

Una vez que se conozca para cada intervalo la ley conjunta de las salidas desde todas las $\delta_x$, quedará identificado el operador en $\mathcal D$. En efecto,
$$
             K_{s,t}f\ge\max_{x\in\operatorname{supp}f}
                          \{f(x)+K_{s,t}\delta_x\}
$$
por monotonía y 4, y entonces el lado derecho tendrá la misma ley que el izquierdo. Se concluye de nuevo por orden. La composición y la independencia en intervalos consecutivos determinarán la ley conjunta de todos los operadores subdividiendo en los tiempos de cualquier lista finita.

## 3. Comparación de dos acciones

Para $h,g$ fijos en un intervalo de evolución, sea $K$ el operador de ese intervalo y $P$ un núcleo independiente de ley de referencia para el mismo intervalo. Si en el destino $y$ las acciones son integrables se tiene para $a\ge0$
$$
   \mathbb E\big(|Kh(y)-Kg(y)|-a\big)^+
          \le \mathbb E\big(|Ph(y)-Pg(y)|-a\big)^+.
                 \tag{Contraste}
$$


En efecto, para la parte positiva de $Kh(y)-Kg(y)-a$ basta tomar la esperanza de
$$
                 K(h\vee(g+a))(y)-K(g+a)(y) .
$$
El integrando domina esa parte positiva por monotonía. Las dos esperanzas se pueden calcular con $P$, para el cual el mayorante se convierte en igualdad por la acción por supremos. Sumando la otra orientación se obtiene (Contraste). La construcción no supone conservación de máximos por $K$. La comparación es condicional en cualquier familia de datos exteriores independientes del operador, con $h,g$ medibles en dicha familia. Para entradas con perfiles de salida continuos vale en las posiciones racionales necesarias y por continuidad se pueden usar esas posiciones en mallas densas.

## 4. Intercambio de losas

Por traslación de las etiquetas de tiempo escribimos el intervalo de interés como $[0,T]$. Podemos suponer $0<T\le1$, pues dividiendo el tiempo por $b^3$, el espacio por $b^2$ y las alturas por $b$, con un entero positivo $b$ grande fijo, se conservan los racionales y las hipótesis por escala de la referencia. Esto es un cambio de unidades en los dos lados de la afirmación a probar.

Fijamos $k$ parejas $(x_i,y_i)$ racionales con $x_1\le\cdots\le x_k$. Sean $K,R$ independientes. Para $0<s<T$ racional ponemos
$$
                Y_i^s=K_{s,T}(R_{0,s}\delta_{x_i})(y_i)
$$
y tomamos $Y_i^0=K_{0,T}\delta_{x_i}(y_i)$, $Y_i^T=R_{0,T}\delta_{x_i}(y_i)$. Basta comparar las leyes de $Y^0,Y^T$.


Tomemos $\gamma$ racional entre cero y $T/2$. En un paso $s<t=s+d$ de la partición de $[\gamma,T-\gamma]$ en $n$ partes iguales, escribimos
$$
 \begin{aligned}
 H_i&=R_{0,s}\delta_{x_i},\qquad
 Q_i(h)=K_{t,T}h(y_i),\qquad m_i=Q_i(H_i),\\
 P&=K_{s,t}\quad\text{o}\quad R_{s,t},\\
 A_i&=P H_i,\qquad
 A'_i= H_i+(P H_k-H_k),\\
 Z_i&=Q_i(A_i),\qquad Z'_i=Q_i(A'_i).
 \end{aligned}
$$
En cada caso se tienen tres familias independientes, el pasado $R_{0,s}$, el centro $P$ y el futuro $K_{t,T}$. La ley de $Z$ es la de $Y^s$ o la de $Y^t$, respectivamente, por composición. Las operaciones con perfiles continuos se hacen por restricción a los racionales y posterior extensión. Cada par $(H_i,A_i)$ tiene la ley de las dos filas de $R$ desde $x_i$ hasta las duraciones $s,t$ en un mismo paisaje, por la ley individual condicionada en $H_i$ y por composición. En particular $A'_i$ es continuo y decrece cuadráticamente por (Global), ya que en la diferencia $H_i-H_k$ se cancelan los términos cuadráticos.

Fijados pasado y futuro, en las dos elecciones de $P$ coinciden las leyes de cada $Z_i$ por separado y la ley **conjunta** de $Z'$, pues para esta última sólo se consulta $P H_k$. Para un test $\varphi$ de clase $C^2$ acotado con primeras y segundas derivadas acotadas definimos


$$
        B_m(z)=\varphi(z)-\varphi(m)-\nabla\varphi(m)\cdot(z-m).
$$
La diferencia de esperanzas del paso se acota por la suma para ambos $P$ de $\mathbb E|B_m(Z)-B_m(Z')|$. Los términos lineales tienen la misma media condicional y el término en $Z'$ también. Los momentos usados se justifican en §5. Para $0<\alpha<1$,
$$
 \begin{aligned}
 |B_m(z)-B_m(z')|
 \le C_{\varphi,k}\sum_i\big\{&
       \alpha |z_i-z'_i|+(|z_i-m_i|-\alpha)^+\\
             &+(|z'_i-m_i|-\alpha)^+\big\}.
 \end{aligned}
                \tag{Resto}
$$
Basta proyectar primero ambos vectores sobre el cubo de radio $\alpha$ alrededor de $m$. Allí el gradiente del resto es $O_{\varphi,k}(\alpha)$ y la proyección es no expansiva por coordenadas. Fuera se usa la cota global de ese gradiente.

## 5. El futuro en una sola coordenada

Ponemos
$$
        \ell=d^{2/3},\qquad V=\ell^{-\epsilon},\qquad
        L=V/8,\qquad q=\ell^{0.99},\qquad \alpha=q^{0.49}.
$$
El número $\epsilon>0$ será pequeño y fijo. Un costo rápido es $O_{j,\gamma}(\ell^j)$ para cada $j>0$, uniforme por paso. Se admite dependencia de $T$ y de la lista de parejas.

Fijemos $i$. Por (Contraste) en el futuro, condicionando en pasado y centro, los tres términos de (Resto) quedan acotados en media por los mismos términos en una columna de referencia


$$
            G(u)\ \stackrel{\rm ley}=R(u,t;y_i,T)
$$
independiente de todo el pasado y del centro, con
$$
    b=\max_u(H_i+G)(u),\qquad
    b_1=\max_u(A_i+G)(u),\qquad
    b_2=\max_u(A'_i+G)(u)
$$
en lugar de $m_i,Z_i,Z'_i$. En la comparación para cada término sólo se usa la pareja correspondiente. No se ha identificado la ley conjunta de tres salidas de $K_{t,T}$.

**Momentos y localización.** Por las leyes de los perfiles de §4 y (Global), en $H_i,A_i,H_k,A_k,G$ las desviaciones respecto de sus parábolas son a lo sumo $C_\gamma Z_*(1+|u|)^{1/4}$ en toda la recta, con $Z_*$ de momentos de todos los órdenes uniformes. Para $A'_i$ usamos como término determinista la parábola de $A_k$ más la diferencia de las de $H_i$ y $H_k$, que es afín con coeficientes acotados a $\gamma$ fijo. En consecuencia los tres máximos tienen todos los momentos acotados uniformemente, por competencia en cero y absorción en el descuento cuadrático. También se obtienen así los momentos de cada $m_i,Z_i,Z'_i$ por condicionamiento en su propia entrada. Salvo costo rápido, los tres máximos se alcanzan sólo en $[-L,L]$. Basta exigir $Z_*\le V$ y comparar el descuento de orden $u^2$ con $C_\gamma V(1+|u|)^{1/4}+C_\gamma(1+|u|)$ para $|u|\ge L$.


**Losa corta de referencia.** En la caja $[-3L,3L]$ las oscilaciones de las cinco curvas anteriores en tramos de longitud $4q$ son a lo sumo $C_\gamma V\sqrt q$ salvo error rápido. Vale lo mismo con $\rho=\ell^{12}$ en lugar de $q$. En efecto se usan mallas de paso $q$ o $\rho$ y ventanas de longitud seis veces ese paso. Por fila o columna, la cota (104) de [DOV](https://arxiv.org/pdf/1812.00309v7#page=57) para las curvas compensadas y el encadenamiento de [72, (Módulo-columna)](../prueba/72_unicidad.md) dan costo $C e^{-cV^2}$ por ventana. Se restituye la parábola de pendiente $O_\gamma(V)$ y se suma en un número polinómico de ventanas.

Introduzcamos una losa $P_0$ de referencia de duración $d$, independiente de los $H_j$. Para $j=i,k$, salvo fallo rápido,
$$
 \begin{aligned}
     P_0 H_j(u)&=\sup_{|x-u|<q}\{H_j(x)+P_0(x;u)\},\\
     |P_0 H_j(u)-H_j(u)|&\le\alpha
                    \qquad (|u|\le L).
 \end{aligned}
                       \tag{Local}
$$
Aquí $P_0(x;u)$ denota el núcleo de esa losa. Por (Par) en $O((1+L/\ell)^2)$ cajas imponemos
$$
            |P_0(x;u)+(x-u)^2/d|\le V\sqrt\ell
                             \qquad (|x|,|u|\le 3L).
$$


Fuera de la caja, para $|x|>3L$, $|u|\le L$, el descuento de orden $x^2/d$ frente al competidor en $u$ domina $C_\gamma V(1+|x|)^{1/4}+C_\gamma(1+L^2)$ al imponer (Global) con control $\le V$, de nuevo salvo error rápido. Dentro, si $b_*=|x-u|/q$,
$$
    |H_j(x)-H_j(u)|\le C_\gamma V\sqrt q(1+b_*),\qquad
    (x-u)^2/d=b_*^2\ell^{0.48}.
$$
Para $b_*\ge1$ gana el descuento. Para $b_*<1$ el incremento y el error de losa son $o(\alpha)$, pues $\sqrt q=\ell^{0.495}$, $\alpha=\ell^{0.4851}$ y exigimos $\epsilon<0.0099$. Se usa otra vez el competidor diagonal. Esto demuestra (Local).

Por (Ley individual) a $H_j$ fijado, la cota del segundo renglón de (Local) se transmite a $A_j$ para ambos operadores $P$, con el mismo costo **no condicionado**. Por definición de $A'_i$, fuera de un fallo rápido,
$$
             |b_1-b|\le\alpha,\qquad |b_2-b|\le\alpha.
$$
Los momentos ya probados y Cauchy–Schwarz dan un costo rápido en la esperanza de los dos excesos de (Resto), para el futuro de referencia y por (Contraste) también para el original.


## 6. El centro y la variación junto a un máximo

Consideremos las celdas $I=[z,z+q]$ de la red de paso $q$ que intersecan $[-L,L]$ en longitud positiva, y pongamos $I^+=[z-q,z+2q]$. Para el índice $i$ llamamos buena a una celda cuando $H_k-H_i$ es constante en $I^+$. Esta condición sólo usa el pasado. Vamos a demostrar que fuera de una excepción rápida,
$$
    |A_i(u)-A'_i(u)|\le\ell^4
                 \quad (u\in I\cap[-L,L],\ I\ \text{buena}).
                    \tag{Concordancia}
$$

Dados los $H_j$, sea $c=H_i(z)-H_k(z)$. En una celda buena las dos entradas $H_i$ y $H_k+c$ coinciden en $I^+$. Para $u$ racional en el trozo considerado, por conmutación con las constantes,
$$
       |A_i(u)-A'_i(u)|=|P H_i(u)-P(H_k+c)(u)|.
$$
Aplicamos (Contraste) con $a=0$ y referencia $P_0$, conservando el indicador de celda buena. Para esta referencia el contraste es cero donde rige (Local), pues las dos entradas coinciden en todo el entorno pertinente y las constantes se suman también en la referencia. La segunda norma de la diferencia de referencia es a lo sumo polinómica en $V$, por las leyes de las filas, (Global) y la definición de $c$. Por Cauchy–Schwarz, la esperanza de la izquierda multiplicada por el indicador de celda buena es rápida uniformemente en la celda y en el punto. No se condicionó en el éxito de (Local).


En cada trozo $I\cap[-L,L]$ de longitud positiva tomamos una red racional interior de radio $\rho=\ell^{12}$ con $O(1+q/\rho)$ posiciones. Por Markov a umbral $\ell^4/2$ y unión en todas estas posiciones y celdas, el fallo sigue siendo rápido. El módulo a escala $\rho$ de §5 cuesta en las cuatro curvas $O_\gamma(V\sqrt\rho)=o(\ell^4)$ y da (Concordancia) incluyendo las puntas. Se omiten las celdas cuya intersección tiene longitud cero, pues las demás ya cubren el compacto. En adelante sólo se usan estas últimas de longitud positiva.

**Las celdas restantes.** Si $x_i=x_k$ todas son buenas. Si $x_i<x_k$, por cruce, $H_k-H_i$ es no decreciente, como se deduce también de (Último salto) y del límite en [N383 §3](dos_huecos_inversos.md). Si una celda mala contiene un maximizador de $A_i+G$ o de $A'_i+G$ en $[-L,L]$, entonces fuera de las excepciones rápidas,
$$
 \begin{aligned}
        \Delta_{I^+}(H_k-H_i)&>0,\\
          b-(H_i+G)(z-q)&\le 3\alpha .
 \end{aligned}
$$
En efecto, en el maximizador se pierde a lo sumo $2\alpha$ en la segunda comparación al regresar a $H_i$, y al moverse al extremo izquierdo de $I^+$ se pierde $O_\gamma(V\sqrt q)=o(\alpha)$. Aplicamos (Separación por huecos) de N383 con ancho $3q$ y contacto del **origen menor** en ese extremo.


Esta aplicación usa una columna de referencia independiente, de duración $T-t$. Se puede mover su intervalo temporal junto al final del pasado por estacionariedad de la ley. El máximo global acota el exigido en la ventana de radio $V^{-30}$. Las duraciones exteriores están en $[V^{-1},1]$ para $\ell$ pequeño, las posiciones tienen módulo $\le V$ y $\log(1/(3q))\le V$. Exigimos además $\epsilon B_0<0.99$ con la constante de N383, de modo que $3q\le V^{-B_0}$. El costo rápido en $V$ lo es en $\ell$ a $\epsilon$ fijo. Sumando en $O(V/q)$ celdas, el fallo cuesta
$$
                    C V^{C+1}q^{0.59}+\text{error rápido}.
$$

En los controles, $|b_1-b_2|\le2\alpha$ y si los máximos se alcanzan en celdas buenas basta (Concordancia) con costo $\ell^4$. Si falla alguno de los controles de costo rápido, usamos los momentos. Por comparación en el futuro concluimos para ambas leyes del centro
$$
     \mathbb E|Z_i-Z'_i|
       \le \mathbb E|b_1-b_2|
       \le\ell^4+C\alpha V^{C+1}q^{0.59}+\text{error rápido}.
                      \tag{Reemplazo}
$$
No se escogieron lugares de prueba en función del futuro antes de usar el contraste. La eventual dependencia de los maximizadores respecto del futuro de referencia se trata por la unión sobre celdas deterministas.


## 7. Suma y extremos

Por (Resto), (Reemplazo) y los excesos de §5, el costo del intercambio en un paso es a lo sumo
$$
      C_{\varphi,k,\gamma}\left(\alpha\ell^4+
                                  V^{C+1}\alpha^2 q^{0.59}\right)
                                  +\text{error rápido}.
$$
El exponente $C$ es fijo e independiente de $\epsilon$. Sumando en $n=O(\ell^{-3/2})$ pasos, el segundo término es de orden a lo sumo
$$
   \ell^{-3/2-(C+1)\epsilon+0.99(0.98+0.59)}
                          =\ell^{0.0543-(C+1)\epsilon}.
$$
Se toma $\epsilon>0$ suficientemente pequeño para que el exponente sea positivo y se cumplan las exigencias anteriores. Al enviar $n$ a infinito obtenemos $Y^\gamma\stackrel{\rm ley}=Y^{T-\gamma}$ para cada $\gamma$, usando las partes reales e imaginarias de funciones características.

En el extremo inicial, para cada $i$ comparamos $Y_i^\gamma$ con $K_{\gamma,T}\delta_{x_i}(y_i)$. Por (Contraste), condicionando en el pasado y reintegrando, la primera norma de la diferencia es a lo sumo
$$
      \mathbb E\,|R(x_i,0;y_i,T)-R(x_i,\gamma;y_i,T)|.
$$
Se usó la composición del paisaje, con la misma referencia desde $\gamma$ para ambas entradas. La cota tiende a cero por continuidad conjunta y momentos uniformes cerca de duración $T$. El valor de $K_{\gamma,T}$ converge en probabilidad al de $K_{0,T}$ por la prueba de independencia en §2.


En el extremo final, la pareja formada por $Y_i^{T-\gamma}$ y $R(x_i,0;y_i,T-\gamma)$ tiene la ley de
$$
              \big(R(x_i,0;y_i,T),R(x_i,0;y_i,T-\gamma)\big)
$$
por la ley individual a pasado fijo y composición de la referencia. La diferencia tiende a cero en probabilidad, y el segundo miembro de la pareja en el espacio original converge casi seguramente a $Y_i^T$. Tomando la unión en la lista fija podemos enviar $\gamma$ racional a cero en ambos extremos. Esto identifica las leyes de las listas de parejas, permitiendo repeticiones.

El final de §2 identifica ahora la ley de toda la familia racional. En ese espacio los valores $K_{s,t}\delta_x(y)$ tienen casi seguramente extensión continua conjunta en $s<t$. En efecto lo mismo sucede en la referencia y la condición de continuidad uniforme en cada caja racional compacta separada de la diagonal temporal se expresa mediante una cantidad numerable de desigualdades en posiciones racionales. La extensión es medible por aproximación y tiene la ley del paisaje dirigido. La igualdad (Operadores) vale simultáneamente por numerabilidad, y por continuidad se extiende a destinos reales cuando están dados los perfiles continuos. Esto concluye la prueba.

