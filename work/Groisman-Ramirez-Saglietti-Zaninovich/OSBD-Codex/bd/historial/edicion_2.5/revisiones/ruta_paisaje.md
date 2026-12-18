# De la ley espacial de BD bilateral al paisaje dirigido

**Propuesta condicional, versión 1.** Santiago de Chile, 15 de diciembre de 2026. El texto presupone los resultados de BD especificados en §1 y la comparación abstracta de densidad fija de §5. La comprobación de las premisas para el modelo bilateral y las adendas son autorrevisiones. Queda pendiente la demostración integrada del insumo browniano en BD y la revisión independiente de esta reducción.

**Conclusión.** Con curvatura positiva clásica e invariancia browniana de los perfiles de equilibrio en escalas grandes basta la ruta de §§1–5. En realidad se puede trabajar en **una sola pendiente**, sin acercar equilibrios de pendientes distintas. Esto incluye la vertical con perfil plano. La adenda de §§7–8 prueba una versión en unidades adaptadas que sólo pide ley browniana del perfil en la sucesión de escalas considerada. Allí se deduce la tangente cuadrática necesaria para el paisaje, aunque no se conozca la existencia de la curvatura clásica. La identificación usa la ley de los incrementos de equilibrio. No presupone la ley de la semilla, del plano, de ningún proceso de Airy ni una simetría del modelo bajo inversión temporal.

## 1. Modelo, insumos y escalas

Sólo BD lateral clásico en $\mathbb Z$. Poisson de tasa uno independiente por columna, observado en tiempos deterministas y extendido a toda la recta temporal. En la marca de $i$ cambia sólo $h_i$ a $\max(h_{i-1},h_i+1,h_{i+1})$. Al usar una marca se cobra uno al permanecer y cero al saltar al vecino cuando suena el **destino**. Puede omitirse una marca. Los retornos usan los mismos relojes. $H_{s,t}(i,j)$ es el máximo de semilla sobre $(s,t]$, con $-\infty$ sin conexión. $H^+=\max(0,H)$ sólo se usa cuando se pide una versión finita, en particular al interpolar. La pendiente es la media de $h_{i-1}-h_i$. El equilibrio de pendiente $r$ se toma con $h_0(0)=0$ e independiente de los relojes futuros.

Las fuentes locales se leen en el corte del 15 de diciembre a las 03:09 en Santiago. En estas tablas las huellas son los primeros doce dígitos de SHA-256.

| Archivo en avances | Versión y huella | Uso |
|---|---|---|
| [001](../avances/001_insercion.md) | v2, 94519088611d | §1, caminos y convención en marcas |
| [007](../avances/007_equilibrio.md) | v2, 43e15dbe86d2 | §§1–2, equilibrio ordinario y flujo |
| [088](../avances/088_duplicacion.md) | v1, a4dd657f7914 | §§1 y 6, (607),(609),(619),(620) |
| [089](../avances/089_fijacion.md) | v1, 0f961d245fb1 | §§1–2, (622),(625) |
| [091](../avances/091_tramos.md) | v1, b8016e728371 | §§1–6, (654),(655),(657)–(660) |

Fijamos precios deterministas $r=r_T$ en un compacto interior $K\Subset(-r_*,r_*)$, admitiendo una ampliación con margen. El caso puntual permite $r_T=r$ fijo. Escribimos
$$
 c=v'(r),\qquad B=B_T(r)=1/h_T(r),\qquad R=B^2,\qquad
 T h_T^2\,[v'(r+h_T)-v'(r-h_T)]=1 .
$$
En la ruta principal suponemos $v''(r)=\lambda>0$ finita y
$$
 \frac{h_i(0)-h_0(0)+r i}{\sqrt n}\ \Longrightarrow\
 \sqrt{\chi}\,W(x),\qquad x=i/n,\qquad 0<\chi<\infty .        \tag{I}
$$
Aquí $W$ es browniano bilateral estándar anclado en cero y la convergencia de la interpolación lineal es en $C_{\rm loc}(\mathbb R)$. Para $r$ fijo basta la derivabilidad de $v'$ en ese único $r$. Para uniformidad en $K$ pedimos $v''$ y $\chi$ continuas positivas y (I) a lo largo de cada sucesión $r_T\to r_\infty$ del compacto con coeficiente límite $\chi(r_\infty)$. Las premisas en BD continúan siendo condicionales.

La predicción en unidades clásicas es
$$
 \sigma^3=\lambda\chi^2/2,\qquad \rho=2\sigma^2/\chi,\qquad
 i=\lfloor cTs+\rho T^{2/3}x\rfloor,\quad
 j=\lfloor cTt+\rho T^{2/3}y\rfloor,
$$
$$
 \frac{H_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{\sigma T^{1/3}}
            \ \Longrightarrow\ \mathcal L(x,s;y,t),\qquad s<t . \tag{P}
$$
$\mathcal L$ es el paisaje dirigido de Dauvergne, Ortmann y Virág. La convergencia es de las interpolaciones en $C_{\rm loc}$ de las cuatro coordenadas. El campo crudo se aproxima uniformemente sobre cada compacto en probabilidad, con conexión simultánea salvo error tendiente a cero. La uniformidad en el precio es de leyes de cada campo para cualquier elección determinista, no conjunta en todos los precios.

Usaremos de modo equivalente unidades de altura $a B$ y de espacio $b R$, donde
$$
         b=(\chi/2)^{1/3},\qquad a=b^2.
$$
En efecto $B\sim(2\lambda T)^{1/3}$ por (620), luego $aB\sim\sigma T^{1/3}$ y $bR\sim\rho T^{2/3}$. Las dos comprobaciones de normalización son $\chi b/a^2=2$ y $b^2/a=1$. En las unidades clásicas equivalen a $\chi\rho/\sigma^2=2$ y $\rho^2=2\sigma\lambda$. En las adendas se admite también $\chi=\chi_T\in[d,C]$ convergente tras extraer.

## 2. Geometría y parábola sin hipótesis de simetría

Para $S\to\infty$ denotemos $B_S=B_S(r)$, $R_S=B_S^2$ y
$$
 Q_S(z)=\frac S{B_S}\{v(r+z/B_S)-v(r)-cz/B_S\}.
$$
En §§2–5 basta
$$
                Q_T(z)\longrightarrow z^2/4
                  \quad\text{en } C^1_{\rm loc}.                   \tag{Q}
$$
Por (620), $Q_T'(1)-Q_T'(-1)=1$. En la ruta clásica (Q) se obtiene por expansión de $v'$ alrededor de $r$ e integración. Se aplican las mismas expansiones a precios $r+O(1/B_T)$ **usando siempre la derivada en $r$**.

Anotemos las consecuencias de (Q) en una sucesión, sin suponer (Q) en otra. Para $d>0$ fijo y $z$ en un compacto, si $L=B_{dT}(r+z/B_T)/B_T$, la ecuación exacta para $L$ es
$$
    d L^{-2}\{Q_T'(z+1/L)-Q_T'(z-1/L)\}=1 .
$$
Probando valores fijos a ambos lados de $d^{1/3}$ y usando monotonía se tiene $L\to d^{1/3}$ uniformemente en ese compacto. En particular, con $S=dT$,
$$
 B_S/B_T\to d^{1/3},\qquad
 Q_S(u)=d(B_T/B_S)Q_T(u B_T/B_S)\longrightarrow u^2/4 .
$$
Así también $B_S(r+z/B_S)/B_S\to1$ para $z$ acotado.

Por 091 §§4–6 y el cambio de unidades, las interpolaciones están ajustadas. La malla se puede tomar de paso $1/T$ en las coordenadas de 091 y reparametrizar. Cambiar al piso entero en los extremos físicos cuesta a lo sumo una fila por extremo, absorbida por (657). Sea $A$ un límite. Es continuo, estacionario por traslación común de tiempos y por traslación común de posiciones, con independencia conjunta de restricciones a intervalos temporales deterministas de interiores disjuntos y composición por máximo simultánea para todos los tiempos y posiciones. Para la independencia se usan primero las lecturas crudas de listas densas. Las interpolaciones pueden consultar una época vecina. Para cualquier $d>0$ fijo,
$$
      P^{(d)}(x,s;y,t)=d^{-1/3}A(d^{2/3}x,ds;d^{2/3}y,dt)
$$
es el límite de los campos a escala $S=dT$, manteniendo el precio y las constantes $a,b$ de la sucesión. Esto sigue de los cocientes de escalas, la continuidad y (657). No se presupone que los campos $P^{(d)}$ tengan la misma ley. En adelante escribimos $C_d(x;y)=P^{(d)}(x,0;y,1)$.

Para $x=x_*+x_0$, $y=y_*+y_0$ con $x_0,y_0\in[0,1]$, $m=y_*-x_*$, elegimos $z=2b m$, $\widehat r=r+z/B_S$. Con $i=\lfloor bR_S x\rfloor$, $j=\lfloor cS+bR_S y\rfloor$,
$$
 \begin{aligned}
  (j-i-Sv'(\widehat r))/R_S
    &= b(m+y_0-x_0)-Q_S'(z)+O(1/R_S)
      =b(y_0-x_0)+o(1),\\
  \frac{S[v(\widehat r)-v(r)]-(\widehat r-r)(j-i)}{aB_S}
    &=a^{-1}\{Q_S(z)-zb(m+y_0-x_0)\}+o(1)\\
    &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}
$$
Los errores son uniformes dentro de **cada** cuadrado elegido. En la primera línea el radio final está acotado por una constante independiente de $m,d$, también en unidades $R_S(\widehat r)$. El cambio de centro de la segunda línea, más $(x-y)^2$, deja $(y_0-x_0)^2+o(1)$.

Para el centro $\widehat r$ usamos (622) en un vértice y (625) para los incrementos en las dos variables. Sobre una malla de cuadrados en las dos filas de extremos, la norma de orden $p>4$ del máximo de los incrementos en el nivel $l$ vale a lo sumo $C_p B_S 2^{2l/p-l/2}$, sumable hasta la unidad física. Se paga un número acotado de tramos al cubrir las pocas escalas que excedan $R_S(\widehat r)$. Todos los argumentos usan $H^+$, con acceso simultáneo a coste despreciable para el compacto fijado. Por convergencia de momentos truncados y monotonía se obtiene, para todo $p\ge1$,
$$
 \left\|\sup_{[x_*,x_*+1]\times[y_*,y_*+1]}
              |C_d(x;y)+(x-y)^2|\right\|_p\le C_p .              \tag{Par}
$$
Los $C_p$ son independientes de $d,x_*,y_*$. El umbral de $T$ para el cálculo anterior puede depender de los tres números. Se toma el límite con ellos fijos.

En particular por suma de momentos altos sobre las cajas enteras, para cualquier ancla determinista $(x_*,y_*)$,
$$
 |C_d(x;y)+(x-y)^2|
       \le Z(1+|x-x_*|+|y-y_*|)^{1/4},                           \tag{G}
$$
con $Z$ de normas de todo orden uniformes. La suma para el momento $p>8$ converge. El ancla se elige antes de la muestra.

## 3. Equilibrio y respuesta a todas las derivas

Para un núcleo $C$ escribimos $Cf(y)=\sup_x\{f(x)+C(x;y)\}$. Sea $\beta$ browniano bilateral de varianza 2 independiente del campo. Vamos a obtener, con $u$ real,
$$
 C_d\beta-(C_d\beta)(0)\ \stackrel{\rm ley}=\ \beta,\qquad
        \mathbb E[C_d(\beta+2u\,{\rm id})](0)=u^2 .             \tag{Est}
$$

### 3.1. Paso al límite con un solo precio

A tiempo $S=dT$ tomemos la entrada de equilibrio de precio $r$, ajena a los relojes de la losa. Interpolamos en las filas $x_i=i/(b R_S)$ los valores
$$
            f_S(x_i)=\frac{h_i(0)+r i}{aB_S}.
$$
Por (I) y $\chi b/a^2=2$ converge a $\beta$. Incluso si (I) sólo se pide a escala $n_T=\lfloor R_T\rfloor$ en una sucesión, la reparametrización por $b R_S/n_T$ tiene límite positivo finito y se aplica la escala browniana. El núcleo crudo con acceso en compactos y la entrada convergen conjuntamente, con independencia en el límite, usando las lecturas crudas en un conjunto denso. La salida en $j=\lfloor cS+bR_S y\rfloor$ es
$$
  \frac{h_j(S)+rj-Sv(r)}{aB_S}
  =\max_i\left\{f_S(x_i)+
      \frac{H_{0,S}(i,j)+r(j-i)-Sv(r)}{aB_S}\right\}.           \tag{V}
$$
La semilla inaccesible conserva $-\infty$. Por (609) con paso $1/B_S$ y (620), todos los orígenes óptimos para cualquier lista fija de destinos en un compacto están en $|x_i|\le L$ salvo probabilidad $\le C_p L^{-p}$ para todo $p$, con constante dependiente de la lista. La convergencia uniforme sobre el recorte y la densidad de la malla dan el máximo continuo y se quita el recorte por (G). Los incrementos de la salida tienen la ley de los incrementos de la entrada trasladada, por 007 y estacionariedad espacial, con a lo sumo una fila de error por el piso que desaparece por (607). Al pasar a listas y utilizar continuidad se obtiene la primera igualdad de (Est). Se conserva la ley conjunta de los incrementos de la salida entre sí, sin imponer que sean independientes de la entrada ni de la altura en cero.

### 3.2. Lema de cambio de deriva por las dos corrientes de borde

Probamos una observación que también sirve sin (Par). Sea $C$ un núcleo continuo de ley invariante bajo traslación espacial común. Para cada $k>0$ supongamos que, uniformemente en $y$ determinista,
$$
       |C(y;y)|+\left[\sup_x\{ C(x;y)+k|x-y|\}\right]_+
$$
está acotado en probabilidad. Suponemos la correspondiente cota superior simultánea para $y$ en compactos, con constante aleatoria finita. Basta (G). Sea $W_\chi=\sqrt\chi W$ independiente de $C$, con $\chi>0$. Si $C W_\chi$ reanclado es $W_\chi$ en ley, entonces para **cada** $u\in\mathbb R$
$$
 C(W_\chi+u\,{\rm id})-\big[C(W_\chi+u\,{\rm id})\big](0)
              \ \stackrel{\rm ley}=\ W_\chi+u\,{\rm id}.         \tag{D}
$$

En la ley inicial escribimos $g=W_\chi$, $Y=Cg$, $X(y)=Y(y)-g(y)$. Introducimos por separado dos densidades de media uno, una en la entrada y otra en la salida,
$$
    W_L(f)=\exp\left\{\frac u\chi[f(L)-f(-L)]
                                  -\frac{u^2L}{\chi}\right\},
       \qquad f=g,\ Y .
$$
Bajo la primera, $C$ conserva su ley independiente y $g$ recibe la deriva $u d_L(x)$ donde $d_L(x)=(-L)\vee(x\wedge L)$. Bajo la segunda, $Y-Y(0)$ recibe esa misma deriva. Las dos propiedades se comprueban inclinando las normales independientes de cualquier partición que contenga $-L,0,L$. No se supone independencia de $C$ e $Y$ en la segunda ley.

Bajo la primera ley, las corrientes $X(\pm L)$ son ajustadas uniformemente en $L$. En cada extremo basta la cota lineal con $k>|u|$, el origen igual al destino para el piso y la cota habitual de los incrementos brownianos por $Z(1+|x-y|)^{3/4}$ con ley uniforme del control al variar $y$. La deriva truncada es $|u|$-Lipschitz. En $|X(\pm L)|\le M$ se cumple
$$
           W_L(g)/W_L(Y)=
           \exp\{u[X(-L)-X(L)]/\chi\}\le e^{2|u|M/\chi}.
$$
Para cualquier función continua local $0\le F\le1$ del perfil reanclado se tiene por tanto, al enviar $L\to\infty$,
$$
 \mathbb EF(Y_u^\circ)\le e^{2|u|M/\chi}
          \mathbb EF(W_\chi+u\,{\rm id})+\epsilon(M),
             \qquad \epsilon(M)\to0 .                            \tag{Borde}
$$
Aquí $Y_u^\circ$ es el miembro izquierdo de (D). En la primera ley la convergencia local de las salidas se obtiene realizando $g=W_\chi+u d_L$ con la misma muestra para todo $L$ y recortando los orígenes para cada compacto por la cota lineal. En la segunda ley basta la convergencia local de la deriva. El error de (Borde) no depende del soporte de $F$.

La ley de $Y_u^\circ$ es estacionaria por traslaciones con reanclaje, por estacionariedad de $C$ y de los incrementos de la entrada independiente. Si $m$ es la media de $F$ bajo el browniano con deriva, tomemos $F_n$ promedio de $n$ traslaciones reancladas de $F$ en intervalos disjuntos. Bajo el browniano son pruebas independientes, de modo que $\mathbb E|F_n-m|\le n^{-1/2}$. Aplicando (Borde) a $|F_n-m|$ resulta
$$
      |\mathbb EF(Y_u^\circ)-m|
          \le e^{2|u|M/\chi}n^{-1/2}+\epsilon(M).
$$
Primero $n\to\infty$ y luego $M\to\infty$ prueban (D). El argumento evita estimar momentos de la exponencial de la corriente o independencia de los dos bordes.

### 3.3. Nivel absoluto

Por §3.1 y escala browniana los incrementos de $A_t\beta$, $A_t(x;y)=A(x,0;y,t)$, son brownianos para todo $t>0$. Aplicando §3.2 a cada $A_t$ y usando (G), vale (D) para cualquier deriva $v_0$ en estas coordenadas. Sea
$$
       m_t(v_0)=\mathbb E[A_t(\beta+v_0\,{\rm id})](0).
$$
La composición, la independencia de la losa siguiente y (D) dan $m_{s+t}(v_0)=m_s(v_0)+m_t(v_0)$. Se separa la altura en cero de la primera salida antes de promediar. Puede depender de los incrementos de esa salida.

Por (Par) completando el cuadrado,
$$
       |m_t(v_0)-v_0^2t/4|\le C t^{1/3}.
$$
En efecto el argumento principal es $v_0 x-x^2/t=v_0^2t/4-(x-v_0 t/2)^2/t$. Se toma $x=v_0t/2+t^{2/3}z$, se separa $\beta(v_0t/2)$ de media cero y se usa (G) alrededor del ancla $(v_0t^{1/3}/2,0)$ y la cota browniana en $z$. El piso se obtiene en $z=0$. La aditividad aplicada a $nt$ y luego $n\to\infty$ da $m_t(v_0)=v_0^2 t/4$. En $C_d$ corresponde $v_0=2u d^{-1/3}$ y se divide la altura por $d^{1/3}$. Esto prueba (Est).

**Atajo si ya se tiene (I) para precios móviles.** En vez de §§3.2–3.3, en (V) se toma en la entrada el equilibrio de precio $r'=r-2ua/(bB_S)$. La entrada centrada por $r$ tiene deriva $+2u$ en la escala $bR_S$. El cambio de centro transversal en $S$ es $O_u(R_S)$ por (Q). Los controles de acceso y localización valen ahora a $r'$ por §2 y (609). La salida en cero es uniformemente integrable por (609) y (607) al desplazar el ancla inicial en $O_u(R_S)$ sitios. Por (37) con igualdad, su media es
$$
 \frac{S[v(r')-v(r)]-(r'-r)\lfloor cS\rfloor}{aB_S}
      =a^{-1}Q_S(-2ua/b)+o(1)\longrightarrow u^2 .
$$
Este atajo es el del capítulo 74 de densidad fija, con las cotas de BD. La comparación de dos densidades de §3.2 permite prescindir del precio móvil en (I).

## 4. Tubos disjuntos con igualdad exacta de corrientes

Dados $d>0$, $D\ge1$ y una lista finita determinista de destinos $\mathcal Y$, necesitamos un acoplamiento independiente de $\beta$ de $C_d$ con datos $\xi_y$ tales que para grupos de centros separados entre sí por más de $2D$ haya independencia conjunta entre grupos. Con $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ se debe poder calcular $\widehat X(y)\in[-D,D]$ que cumpla
$$
 \mathbb P\{\widehat X(y)\ne(C_d\beta)(y)-\beta(y)\}
        \le C_j D^{-j}\qquad(y\in\mathcal Y,\ j>0).              \tag{Tubos}
$$
Las constantes deben ser uniformes en $d$, la posición y el tamaño de la lista. Basta una cota por destino, con un acoplamiento común a la lista.

Tomemos $D$ grande e $I_y=[y-D^{1/3},y+D^{1/3}]$. En la losa de duración física $S=dT$ guardamos para la copia de $y$ todas las marcas en el conjunto determinista
$$
           0<w\le S,\qquad |(i-cw)/(bR_S)-y|\le D .
$$
Se completa lo demás con relojes privados independientes, incluso fuera de la losa si se interpola allí. Cada copia es ordinaria. Las copias de los grupos requeridos son independientes porque se guardaron restricciones disjuntas del Poisson original. Para una ruta completamente en el tubo, incluyendo las dos caras de los saltos, el premio sólo usa las marcas guardadas. Esto incluye los saltos laterales al sonar el destino y los regresos a columnas ya usadas. La omisión de marcas exteriores no modifica la admisibilidad de una lista interior.

Hay un atajo propio de (655). Si un óptimo desde $x\in I_y$ hasta $y$ sale del tubo, el diámetro en la escala de 091 es al menos $bD-O(1/R_S)$. Anclando (655) en el destino, su premio normalizado por $aB_S$ vale a lo sumo $C V-k_0D$ con $k_0>0$ fijo. Por las normas de $V$, superar $-k_0 D/2$ con una ruta que sale cuesta $C_jD^{-j}$. Por otro lado, en la sección límite
$$
            \inf_{x\in I_y} C_d(x;y)
              \ge -D^{2/3}-Z(1+D^{1/3})^{1/4}
$$
por (G) anclada en $(y,y)$. La probabilidad de caer por debajo de $-k_0 D/3$ vale a lo sumo $C_jD^{-j}$. Con $D,y,d$ fijos se transfiere la cota de fallo en límite superior para el umbral $-k_0D/2$ por (657) y Portmanteau, con acceso simultáneo. El exponente $1/3$ del recorte interior se elige para que el coste parabólico sea $o(D)$. Con radio interior proporcional a $D$ la sola cota lineal (655) no bastaría.

Aplicando el argumento en el original y en la copia, las secciones crudas coinciden en todo $I_y$ salvo error de límite superior $\le C_jD^{-j}$ por destino. Extraemos conjuntamente las interpolaciones de la lista finita. Sus leyes marginales son las requeridas y la independencia de grupos pasa al límite. Por aproximación uniforme de los crudos, para cada $\epsilon>0$ el cerrado de distancia uniforme $\le\epsilon$ en $I_y$ tiene probabilidad límite al menos $1-C_jD^{-j}$. Reduciendo $\epsilon$ obtenemos igualdad exacta en esa ventana con la misma cota. Se puede repetir el razonamiento por destino en la misma extracción.

Ahora se toma $\beta$ independiente de todo el acoplamiento. Sea $\xi_y$ la sección de la copia. Se maximiza $\beta(x)-\beta(y)+\xi_y(x)$ en $I_y$ y se trunca a $[-D,D]$. Por (G) y la envolvente browniana, el radio y el módulo del máximo verdadero tienen momentos uniformes de todo orden. El error de restringir el radio a $D^{1/3}$ también satisface (Tubos), aumentando el orden de momento. Para $D$ acotado basta la variable cero con constantes mayores. La construcción vale incluso con $c=0$.

## 5. Comparación, referencia e identificación

El insumo abstracto es el **teorema de comparación de la auditoría de densidad fija**, en la versión de los capítulos 70–72 de la tabla. Allí, para dos campos continuos con las propiedades geométricas de §2, (Par) a todo $d>0$ y (Est),(Tubos) a $0<d\le1$, se demuestra la igualdad de leyes de la salida para cada entrada determinista real en una lista finita no vacía de puntos e inactiva fuera de ella. Se permiten premios de ambos signos. La igualdad es en $C_{\rm loc}(\mathbb R)$ a cada tiempo positivo. Es una dependencia matemática interna del proyecto, con prueba propia. Si se escribe el artículo de BD de modo independiente hay que incorporar la prueba abstracta o proporcionar una referencia verificable a ella.

| Archivo en auditoria_kpz/prueba | Huella | Parte usada |
|---|---|---|
| [70](../../avances/auditoria_kpz/prueba/70_interfaces.md) | 8ad3c73df092 | Hipótesis, cambio de pendiente, comparación con dos huecos |
| [71](../../avances/auditoria_kpz/prueba/71_barreras.md) | 4d98ca8502d9 | Lecturas y cota de las barreras |
| [72](../../avances/auditoria_kpz/prueba/72_transicion.md) | d8bd38640c61 | Sustitución, inversión y transición |
| [73](../../avances/auditoria_kpz/prueba/73_referencia.md) | 7310862c0d6d | Geometría e invariancia de la referencia |
| [74](../../avances/auditoria_kpz/prueba/74_osbd.md) | a6be33d5442d | Contraste de signos y ruta con precios móviles |
| [75](../../avances/auditoria_kpz/prueba/75_tubos.md) | b8f4c029dc71 | Sólo para los tubos de la referencia |

El [dictamen interno de densidad fija](../../avances/auditoria_kpz/DICTAMEN.md), huella 7e4c91d50e65, distingue la prueba matemática del arbitraje externo pendiente. En 70 el nivel absoluto se integra contra Lebesgue. La prueba de las derivadas de la media inclinada usa (Est) para todo $|u|\le1$, y la comparación de observaciones borelianas exige igualdad exacta en (Tubos). En 71 el coste por losa de duración $d$ sobre los tests promediados es $O(d^{6/5})$. Tras $O(1/d)$ sustituciones tiende a cero y se quitan los promedios. En 72 la inversión del par bajo la medida browniana con nivel Lebesgue se deduce de la comparación en ambos sentidos. En particular, a diferencia de la versión usada en [eje 290](../../eje/avances/290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) §§2–3, huella 4fbb36828459, **no se requiere (Adj) como hipótesis**. Tampoco se pide a BD equilibrio de la dinámica traspuesta, reflexión temporal, inversión estacionaria por TASEP o igualdad de leyes con una regla de pares. El símbolo de trasposición en las pruebas abstractas indica una acción determinista del núcleo.

### Fuentes primarias de la referencia

Contrasté directamente las siguientes versiones. Para $\mathcal L$ se emplean cuatro hechos.

* La [definición 10.1, el lema 10.2 y el teorema 10.9 de Dauvergne, Ortmann y Virág, v7](https://arxiv.org/pdf/1812.00309v7#page=53) proporcionan el campo continuo, independencia de losas, composición simultánea, simetrías y escala. Al subdividir en los extremos de cualquier familia finita de subintervalos y componer se obtiene independencia de las restricciones enteras. Los bordes compartidos se pueden recuperar por continuidad desde intervalos separados. La cizalla y la traslación común hacen estacionario en cada argumento el residuo parabólico de duración uno. Su supremo en el cuadrado unidad tiene todos los momentos por la [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58).
* El [teorema 2.1, parte de invariancia, de Busani, Seppäläinen y Sorensen, v8](https://arxiv.org/pdf/2203.13242v8#page=7) con los §§2.3–2.4 permite tomar la componente de índice cero de un horizonte estacionario independiente del paisaje. Es browniano de varianza 2 y su salida reanclada tiene la misma ley. El segundo requisito de (Est) sigue por §3.3 o por 73. La referencia no necesita atractivo del horizonte, unicidad de geodésicas ni una descripción simultánea del acoplamiento de distintas pendientes.
* Para (Tubos) de la referencia se usa el capítulo 75 con la [aproximación por última pasada browniana, teorema 1.5 de Dauvergne, Ortmann y Virág, v7](https://arxiv.org/pdf/1812.00309v7#page=7). Se necesita aproximación uniforme en probabilidad en compactos de las cuatro coordenadas. El argumento de los cinco premios de 75 prolonga antes y después la ruta para que todas las lecturas tengan duración entre uno y dos. La retención independiente se hace con **incrementos** en cada fila browniana. Esta vía suministra el acoplamiento de la referencia sin usar previamente la universalidad de BD ni la de ningún OSBD.
* Por los capítulos 70–72 las salidas de $A$ y de $\mathcal L$ coinciden en ley para cada dato finito. Para levantarlo al campo se usa la [fórmula (6) y el teorema 1.3 de Dauvergne y Zhang, v3](https://arxiv.org/pdf/2412.13032v3#page=4). Tomamos las entradas con soporte activo racional finito no vacío y alturas racionales y los tiempos racionales $s\le t$. El operador $K_{s,t}$ es la acción de $A$ y la identidad si los tiempos coinciden. Sus salidas satisfacen la condición (2) de ese trabajo por (G) y continuidad a tiempo positivo. Tienen las marginales del punto fijo KPZ, los operadores en intervalos disjuntos son independientes, $g\le K_{s,u}f$ implica $K_{u,t}g\le K_{s,t}f$ por composición y orden, y se conmuta con adición de constantes racionales. Así se obtienen todos los operadores en un mismo paisaje. Las espigas individuales recuperan el núcleo en las cuádruplas racionales y la continuidad determina su ley.

Se identifica por tanto todo límite y se obtiene (P) por ajuste. Las leyes de un solo punto de semilla y de plano, aun juntas, no serían suficientes para ese último teorema. No se atribuye a Dauvergne y Zhang la deducción desde el equilibrio, que usa el paso interno 70–72.

## 6. Observables en la vertical y sobre las características

Fijando la salida $j=\lfloor cT\rfloor$, con divisor $aB$ o el equivalente $\sigma T^{1/3}$ en la ruta clásica, se tiene
$$
 \begin{aligned}
 \frac{H^+_{0,T}(0,j)+rj-Tv(r)}{aB}
       &\Longrightarrow \mathcal L(0,0;0,1),\\
 \frac{W_T(r;j)-Tv(r)}{aB}
       &\Longrightarrow \sup_x\mathcal L(x,0;0,1),\\
 \frac{h_j(T)-h_0(0)+r j-Tv(r)}{aB}
       &\Longrightarrow \sup_x\{\beta(x)+\mathcal L(x,0;0,1)\}.
 \end{aligned}
$$
$W_T$ es la lectura desde $-ri$ más $rj$. La tercera entrada es de equilibrio y $\beta$ independiente del paisaje. Las dos últimas convergencias usan (609) para quitar el recorte en los orígenes, como en (V). En todas hay convergencia de momentos de cada orden finito por (622). En la primera el crudo sin piso coincide salvo probabilidad tendiente a cero, pero no se toman momentos de $-\infty$. En la vertical $r=c=0$ por simetría y diferenciabilidad de la forma, y la segunda lectura es el plano $B_T$ del proyecto, distinto de la notación $B_T(r)$ para la escala.

En la primera línea la ley es Tracy–Widom GUE por [Dauvergne, Ortmann y Virág, v7, definiciones 10.1 y 8.1 y teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15). En la segunda la ley es $2^{-2/3}{\rm TW}_{\rm GOE}$. En efecto la inversión espacio-temporal del **paisaje ya identificado** del lema 10.2 lleva la columna de origen variable a la sección de destino variable. Ésta es $\mathcal A_2(y)-y^2$ en la convención de [Matetski, Quastel y Remenik, v3, (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26) por la fórmula (6) antes citada. El [teorema 1 de Corwin, Quastel y Remenik, v4](https://arxiv.org/pdf/1106.2717v4#page=1) da la distribución de su máximo con argumento $4^{1/3}m$. En particular, en unidades clásicas,
$$
        T^{-2/3}\operatorname{Var}(B_T)
          \longrightarrow 2^{-4/3}\sigma(0)^2
                              \operatorname{Var}({\rm TW}_{\rm GOE}).
$$
Estas fuentes adicionales sólo se precisan para nombrar las leyes y la constante de varianza.

## 7. Adenda independiente. Una sola escala browniana fuerza la tangente cuadrática

Esta extensión permite obtener el paisaje en las unidades $aB,bR$ incluso si la etapa de curvatura clásica quedara pendiente. Sirven de contraste las notas de densidad fija [tangentes](../../avances/auditoria_kpz/alternativas/tangentes.md), §§1–3, huella 02e70f1ce944, y [paisaje propio](../../avances/auditoria_kpz/alternativas/paisaje_propio.md), §§1–3, huella 41f58ee4aa2c, y la candidata de BD [curvatura browniana](curvatura_browniana.md) §§4–7 y 12, huella 5a947aee0000. El paso que sigue evita comparar leyes de equilibrio en precios cercanos. Emplea el lema de §3.2 y las corrientes de tiempo largo y corto de un mismo límite.

**Hipótesis mínima de esta adenda.** Fijar una sucesión determinista de $r_T\in K$ y $T\to\infty$. En las unidades **sin** los factores $a,b$ supongamos únicamente
$$
 f_T(i/R)=\frac{h_i(0)-h_0(0)+r_T i}{B}
            \Longrightarrow W_\chi \quad\text{en }C_{\rm loc},
                    \qquad 0<\chi<\infty.                            \tag{I*}
$$
La ley sigue siendo de equilibrio ordinario en $r_T$. Basta esta convergencia en la sucesión designada. No se pide a otro precio, ni en una escala no comparable con $B^2$, ni con una tasa. Conservamos los insumos ya disponibles de BD de §1. Demostraremos (Q) en la sucesión y por tanto el paisaje en las unidades $aB,bR$ de §§2–5.

### 7.1. Límite de forma y campo sin identificar

En una subsucesión tomemos simultáneamente un límite $P$ de 091 §5 en unidades $B,R$, y $Q_T\to Q$ en $C^1_{\rm loc}$. Para el segundo ajuste,
$$
       Q_T'(z)=\frac{v'(r+z/B)-c}{U(r,1/B)} .
$$
Por (619), en cada compacto $|z|\le M$ los numeradores son $\le C_M U(r,1/B)$ en módulo. Las diferencias a distancia $\delta\le1$ cuestan $\le C_M\delta^\alpha U(r,1/B)$ aplicando (619) en el centro trasladado y luego incluyendo intervalos. Así hay compacidad y
$$
              Q(0)=Q'(0)=0,\qquad Q'(1)-Q'(-1)=1 .              \tag{N}
$$
También $B_T(r+z/B)\asymp_M B$. En efecto $U(r+z/B,1/B)\asymp_M U(r,1/B)$ por inclusión y duplicación en ambos sentidos, y la ecuación de escala permite constantes multiplicativas en el radio. Para $t>0$ fijo se tiene $B_{tT}(r+z/B)\asymp_{M,t} B$ por (654). Para $t\ge1$ basta en la cota superior $C_M t^\Theta B$, con $\Theta<1/2$.

Escribimos $P_t(x;y)=P(x,0;y,t)$. Antes de disponer de (Par), para cualesquiera $t>0,k>0$ fijos y todo compacto de destinos,
$$
       P_t(x;y)\le Z_{k,t}-k|x-y|,\qquad x\in\mathbb R,           \tag{L}
$$
con momentos de todo orden de la parte positiva del control. Para un solo destino son uniformes en la posición. Para verlo, en la lectura física $j=\lfloor ctT+Ry\rfloor$ se aplican por separado los centros $q=r\pm k/B$. La parte con el nuevo centro es a lo sumo la recta $[W_{tT}(q;j)-tTv(q)]/B$, con momentos por (609),(620) y los cocientes anteriores. El supremo en una ventana de destinos de radio $O(R)$ se controla directamente por (655) a precio $q$ en esa losa. El eje se mueve $O_{k,t}(R)$, por la cota para $Q_T'$, y basta usar la punta final como ancla. Al volver al centro original se suma $t Q_T(\pm k)\mp k(y-x)+O(k/R)$. Escogiendo el signo apropiado se obtiene (L) primero en compactos y luego en toda la recta por monotonía. En la diagonal hay piso de todos los momentos por (622). Por lo tanto se puede usar §3.2 ya en esta etapa.

### 7.2. Identidad exacta de la corriente inclinada

Para cada $t>0$ repetimos §3.1 con entrada (I*) y tiempo físico $tT$, manteniendo las unidades $B,R$. La localización de (609) vale con constante que puede depender de $t$. Para quitar el recorte en el límite basta (L). La ley final de incrementos a deriva cero es $W_\chi$, luego para cada $u$ fijo vale (D). Por tanto
$$
                M_t(u)=\mathbb E[P_t(W_\chi+u\,{\rm id})](0)
$$
es aditivo en $t$ por el argumento de §3.3. Probaremos
$$
                         M_t(u)=tQ(-u) .                         \tag{Flujo}
$$

Para esto no necesitamos una entrada estacionaria a precio trasladado. Usamos un browniano $W_\chi$ independiente, muestreado en $i/R$, sumado al precio lineal de deriva $u$ en la escala normalizada. Sea $V_T(t,u)$ el máximo con esa entrada en la losa de $tT$ desde las filas $i$ hasta $j=\lfloor ctT\rfloor$, con centro $r$ y divisor $B$. Sin el browniano el máximo vale exactamente
$$
 F_T(t,u)=
       \frac{W_{tT}(r-u/B;j)-tT v(r-u/B)}B
        +t Q_T(-u)+u\frac{j-ctT}{R}.                             \tag{A}
$$
Por (609),(620),(654) el primer sumando es de norma $p$ a lo sumo $C_{p,M}t^\Theta$ para $|u|\le M$, $t\ge1$. Para cada $0<t<1$ fijo también es acotado con constante dependiente de $t$. Se usan siempre límites $T\to\infty$ a $t$ fijo.

En particular $\mathbb E V_T(t,u)\to M_t(u)$ para $t,u$ fijos. En efecto, para cada origen $i$ el sumando sin browniano está acotado por $\max_{\pm} F_T(t,u\pm1)-|i|/R$. Al añadir el browniano la parte positiva del máximo tiene normas uniformes, y las ofertas exteriores a $|i|\le LR$ caen bajo un umbral que tiende a $-\infty$ en probabilidad al crecer $L$. Para el piso se usa el sitio inicial $i=j-\lfloor ctT\rfloor=0$, con (622) y acceso salvo fallo exponencial. En el fallo se usa la permanencia desde $j$ con cota inferior $-C_{u,t}(T+1)-|W_\chi(j/R)|$ para $T$ grande, de coste despreciable por Cauchy. Esto da recorte uniforme e integrabilidad uniforme y se pasa al límite sobre cada compacto por (657).

Para $t\ge1$,
$$
 \mathbb E F_T(t,u)
       \le\mathbb E V_T(t,u)
       \le\mathbb E\max_\pm F_T(t,u\pm t^{-1/2})+C_\chi\sqrt t .
$$
El piso se obtiene eligiendo un óptimo afín independiente del browniano. También basta Jensen sobre los orígenes accesibles, finitos casi seguramente. El techo usa
$\mathbb E\sup_x\{W_\chi(x)-|x|/\sqrt t\}=C_\chi\sqrt t$ por escala y la envolvente de crecimiento browniano. El primer término de (A) cuesta $O_u(t^\Theta)$ y la perturbación de $tQ_T$ cuesta $O_u(\sqrt t)$ por la cota uniforme de su derivada después de dividir por $t$. En el límite queda
$$
                    |M_t(u)-tQ(-u)|\le C_u\sqrt t\qquad(t\ge1).
$$
Aplicando esta desigualdad en $nt$, la aditividad y $n\to\infty$ prueban (Flujo) a todo $t>0$.

### 7.3. Positividad uniforme y regularidad en cada losa corta

Tomemos $t=2^{-m}$, $m\ge0$, y extraigamos por diagonalización los límites $\ell_t=\lim B_{tT}(r)/B$. En particular $\ell_1=1$ y $0<\ell_t\le C t^\theta$ por (654). En tiempo $t$ volvamos a sus unidades propias
$$
      K_t(x;y)=\ell_t^{-1}P_t(\ell_t^2 x;\ell_t^2 y),\qquad
      \phi_t(z)=\mathbb E[K_t(W_\chi+z\,{\rm id})](0).
$$
$K_t$ es límite de la sección física en unidades de $tT$. En consecuencia con constantes independientes del diádico, por (655),(622),
$$
       K_t(x;0)\le Z_t-k|x|,\qquad
       \|Z_t\|_p+\sum_{x\in\{-1,0,1\}}\|K_t(x;0)\|_p\le C_p,    \tag{U}
$$
para $k>0$ fijo. La primera cota se pasa primero en listas finitas densas y luego por continuidad y monotonía. La escala browniana y (Flujo) dan
$$
                t Q(-u)=\ell_t\,\phi_t(\ell_t u).               \tag{C}
$$
Afirmamos que en $|z|\le k/4$, con constantes uniformes,
$$
                  \|\phi_t\|_{C^3}\le C,\qquad
                       \phi_t''(0)\ge c_0>0 .                   \tag{R}
$$

Para la primera afirmación pongamos $g(x)=K_t(x;0)+W_\chi(x)$ y
$$
      \phi_{t,L}(z)=\mathbb E\sup_x\{g(x)+z d_L(x)\},
      \qquad d_L(x)=(-L)\vee(x\wedge L),\quad L\ge1 .
$$
Por (U), la cota browniana de crecimiento $3/4$ y el piso en cero, todos los ganadores para las derivas completas o truncadas en $|z|\le k/4$ están en un radio con momentos uniformes de todo orden. También los valores de los máximos tienen esas normas. La fórmula de inclinación gaussiana de §3.2 muestra que $\phi_{t,L}$ es suave. Para comparar $L$ y $2L$ se puede usar en ambas la densidad de la respectiva inclinación y restar el máximo sin deriva restringido a $|x|\le L$ antes de multiplicarlo por la densidad. Las dos contribuciones restringidas son la misma función de $z$. En cada resto, bajo la ley inclinada, la diferencia de máximos se anula salvo probabilidad $C_jL^{-j}$ para todo $j$. Las derivadas hasta orden tres de la densidad divididas por la densidad son polinomios en la normal centrada de los dos extremos y en la longitud, de normas a lo sumo polinómicas en $L$ bajo esa ley. Por Cauchy se obtiene $\|\phi_{t,2L}-\phi_{t,L}\|_{C^3}\le C_jL^{-j}$ para todo $j$. El caso $L=1$ tiene norma acotada por el mismo cálculo sin recorte. Sumando la serie diádica y usando que los valores convergen a $\phi_t$, se obtiene la primera mitad de (R).

Para la positividad bastan los dos puntos $-1,1$. Primero $\phi_{t,L}''(0)\ge\phi_{t,1}''(0)$. En efecto, si
$$
       J(s,w)=\sup_x\{g(x)+s d_1(x)+w[d_L(x)-d_1(x)]\},
$$
las dos funciones que multiplican los parámetros son crecientes en sentido amplio. Tanto para $z\ge0$ como para $z\le0$,
$$
                 J(z,z)+J(0,0)\ge J(z,0)+J(0,z).
$$
Basta evaluar el primer máximo de la izquierda en el mayor de los dos ganadores de la derecha si $z\ge0$, y en el menor si $z\le0$, dejando el otro para el segundo máximo. Sumando para $z$ y $-z$, por convexidad de $J(0,\cdot)$ se ve que la diferencia segunda simétrica de $J(z,z)$ domina la de $J(z,0)$. Se promedia y se pasa a derivadas en cero.

Sea $N=[W_\chi(1)-W_\chi(-1)]/2$ de varianza $\chi/2$. La proyección gaussiana da $W_\chi(x)=N d_1(x)+W_*(x)$ con $W_*$ independiente de $N$. Condicionalmente en $K_t,W_*$, sea
$$
        F(w)=\sup_x\{K_t(x;0)+W_*(x)+w d_1(x)\}.
$$
Es convexa y 1-Lipschitz. Con probabilidad $\ge1/2$ uniforme, $F(0)\le C_0$ y las dos ofertas de $x=\pm1$ en $w=0$ son $\ge-C_0$, por (U) y los momentos brownianos. Fijando $D_0>4C_0+1$, se tiene en este suceso $F(\pm D_0)\ge D_0-C_0$. Por las pendientes secantes, la segunda derivada como medida tiene masa al menos $2-4C_0/D_0>1$ en $[-D_0,D_0]$. Como $\phi_{t,1}(z)=\mathbb E F(N+z)$, su segunda derivada en cero es el promedio de esa medida integrada contra la densidad de $N$. Ésta tiene mínimo positivo en el intervalo fijado. Se puede derivar la convolución por la cota 2 de la masa total. Se obtiene el piso de (R) pasando $L$ a infinito.

### 7.4. Cuadraticidad en todas las ventanas

De (C) en $t=1$ resulta $Q\in C^3$ cerca de cero y $0<Q''(0)<\infty$. Derivando dos veces en cero para todos los diádicos se obtiene
$$
            \ell_t^3/t=Q''(0)/\phi_t''(0)\asymp1 .
$$
Por (N) y (C), $\phi_t(0)=\phi_t'(0)=0$. Para $|u|\le D$ fijo y $t$ suficientemente pequeño se aplica Taylor dentro de $|z|\le k/4$, con resto uniforme por (R). Entonces
$$
       Q(-u)=Q''(0)u^2/2+O_D(\ell_t^4/t)
             =Q''(0)u^2/2+O_D(\ell_t).
$$
Al tomar $t\downarrow0$ se obtiene una cuadrática exacta en toda la recta. Por (N), $Q''(0)=1/2$. Como toda subsucesión convergente tiene el mismo límite, esto da (Q), y (P) en unidades adaptadas se sigue de §§2–5. Los dos usos extremos de la duración son **posteriores** a la extracción de la ley del campo. En el largo se identifica su corriente con el límite de las secantes de BD, y en el corto se identifica esa función de las pendientes.

## 8. Qué información espacial bastaría

Para (I*) es suficiente comprobar la aproximación de **esperanzas de máximos sobre cada lista fija** en la escala $R=B_T^2$, permitiendo premios constantes. Más precisamente, dados $x_1,\ldots,x_m$ distintos y distintos de cero, $i_j=\lfloor R x_j\rfloor$ y $s_j,z$ reales, pedimos
$$
 \mathbb E\max\{z,\max_{j\le m}(f_T(i_j/R)-s_j)\}
   -\mathbb E\max\{z,\max_{j\le m}(W_\chi(x_j)-s_j)\}
                                  \longrightarrow0.             \tag{F}
$$
La oferta $z$ se lee en cero. Los umbrales y premios pueden fijarse antes de tomar el límite. Los premios físicos enteros aproximan los correspondientes premios reales con error a lo sumo $1/B$ en el valor normalizado. Si los máximos se dan con alturas sin centrar se agrega la compensación determinista $r i_j$ antes del redondeo.

En efecto los cocientes incrementales respecto de $z$ a ambos lados de cero encierran la probabilidad del ortante inferior con umbrales $s_j$. La variable $\max_j(W_\chi(x_j)-s_j)$ no tiene átomo en cero, pues cada coordenada es una normal no degenerada. Pasando al límite y reduciendo después el paso se recuperan las distribuciones conjuntas. Por (607) y traslación, la norma $p$ de un incremento entre sitios es $\le C_p\sqrt{|i-j|/R}$ en estas unidades. La interpolación lineal conserva la estimación con $C'_p|x-y|^{1/2}$ incluso debajo de la malla, al separar las dos fracciones extremas. Para $p>2$ esto da ajuste continuo. Véase también [browniano](browniano.md) §12, huella e841a324dc38, para el argumento cuantitativo.

Si sólo se tiene (F) con $\chi_T\in[d,C]$ en vez de una constante, basta extraer una subsucesión para el coeficiente. La conclusión para el paisaje vale en las unidades $b_T=(\chi_T/2)^{1/3}$, $a_T=b_T^2$ a lo largo de la sucesión completa por la unicidad del límite normalizado. En particular, si se demuestra (F) para todos los tiempos grandes en una pendiente fija, $B_{dT}/B_T\to d^{1/3}$ y $B_T=T^{1/3+o(1)}$ allí, por las razones de §2 y (654). Ni esta razón ni la existencia de la tangente normalizada en (Q) implican por sí solas la convergencia de $B_T/T^{1/3}$ a una constante positiva. La vía cuantitativa hacia $v''$ y $\chi$ clásicas sigue teniendo interés para las constantes absolutas y su continuidad.

**Alcance de la reducción.** La parte nueva de §§3.2 y 7 permite concentrar la investigación cualitativa en (F) a $r=0$ si se busca primero la ley límite del plano y la semilla vertical. El resultado sólo se extiende a un compacto por verificaciones uniformes o secuenciales en ese compacto. La reducción no da aquí (F), una tasa de convergencia al paisaje, convergencia de campos conjuntos en todas las velocidades, ni una afirmación sobre los precios críticos.

