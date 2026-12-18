# Extinción efectiva de la respuesta y dos máximos al mover el corte

**Resultados parciales bajo (CU).** Usamos la ley ordinaria de equilibrio de pendiente $s$, con uniformidad en cada compacto interior. Primero damos una cota de potencia para la extinción de [predicción del bit](prediccion_bit.md) §9. Permite detener (DeslizarActividad) a tiempo polinómico en la separación con un resto acotado. Después damos una desigualdad determinista para marcas reales y explicamos qué produce la inserción ordenada de dos marcas a la vez. La comparación entre la inserción doble y el conteo en marcas reales se demuestra en [Objetivo](objetivo.md) §79. Los §§5–6 de esta nota intervienen en la eliminación de los logaritmos en §81 de esa prueba.

## 1. Una unidad de tiempo para aplicar Mecke

A tiempo cero añadimos una marca en la fila cero y denotamos por $U_x(t)$ la diferencia entre la altura modificada y la ordinaria en $(x,t)$. Las anclas son comunes al principio del ensayo, sin volver a fijarlas hasta el final. Escribimos $M(t)=\max_x U_x(t)$. Entonces
$$
                \boxed{\mathbb E M(t)\le C (1+t)^{-1/5}.}
                \tag{ExtincionEfectiva}
$$

**Prueba.** En una actualización en $i$, la diferencia nueva está entre las dos diferencias anteriores en $i-1,i$. El cono desde la marca es finito a tiempo finito. Así $M$ es no creciente y está acotado por $f(\eta_0(0-))=1+\eta_0(0-)^+$. Para $t\ge3$ ponemos $u=t-1$. Por monotonía, estacionariedad y Mecke en la fila cero,
$$
 \mathbb E M(t)
 \le \int_u^{u+1}\mathbb E M(w)\,dw
 =\mathbb E\sum_{v\in N_0\cap[-1,0]} D_v ,
 \qquad
 D_v=\max_x\big[h_x(u;N)-h_x(u;N-\delta_{(0,v)})\big] .
$$
En la suma el proceso $N$ es ordinario. Se puede fijar la entrada a tiempo $-1$, independiente de los relojes futuros. Al retirar una marca se conserva esa entrada. Para cada $v$ se tiene $D_v\le f(\eta_0(v-))$ por el mismo argumento de las diferencias.

Si $D_v>0$, existe al menos un destino para el cual todo óptimo ordinario debe cobrar la marca retirada. De lo contrario un óptimo seguiría siendo admisible con el mismo premio. En particular la trayectoria elegida desempatando hacia el vecino izquierdo pasa por la fila cero al tiempo $v$ y por alguna fila $a\ge0$ al tiempo cero. Su tramo desde ese corte tiene el antepasado elegido $a$ al usar el perfil ordinario $h(0)$ y el mismo desempate en las marcas posteriores. Por lo tanto la fila $a$ tiene algún descendiente en tiempo $u$.

Sea $l=\lceil\log t\rceil$. La probabilidad de que alguna ruta desde la fila cero a tiempo $v\in[-1,0]$ pueda exceder la fila $l$ al tiempo cero es a lo sumo $\mathbb P(\operatorname{Pois}(1)>l)$, pues se puede esperar desde $-1$ y usar la cadena de primeras marcas en las filas $1,2,\ldots$. En el complemento basta la unión sobre $0\le a\le l$. Con la pendiente fija y $p=2$, (DensidadMonge) de [objetivo](objetivo.md) §22 da
$$
 \mathbb P\{\exists v\in N_0\cap[-1,0]: D_v>0\}
       \le \mathbb P(\operatorname{Pois}(1)>l) + C(l+1)u^{-1/4}.
$$
No se condiciona la ley de supervivencia en los relojes anteriores.

Por [F] (EspP) ya con $p=2$ y por Mecke,
$$
 \mathbb E\sum_{v\in N_0\cap[-1,0]} f(\eta_0(v-))^{20}
                   =\mathbb E f(\eta_0(0))^{20}\le C .
$$
La suma de las amplitudes tiene décima norma acotada. Basta multiplicar el máximo de ellas por el conteo, usando Cauchy y la cota anterior. Hölder con exponente diez en esa suma y el evento de supervivencia prueba (ExtincionEfectiva), ya que $9/40>1/5$. Para tiempos acotados basta el momento inicial. $\square$

## 2. Un promedio espacial para el resto del corte

Para $n\ge1$, sean $F=h_0(0),\ G=h_n(0),\ Q=F-G-sn$ como en [predicción del bit](prediccion_bit.md) §§8–9. Escribimos $L_y=L_{-T}^{h_y(0)}$ para la suma en todas las filas de las respuestas a una inserción en $-T$. Sea $P_{-T}$ el potencial de §8.3 de esa referencia. Se cumple
$$
   \boxed{\displaystyle
    |\mathbb E[Q L_0]|+\mathbb E|P_{-T}|\le C(1+n)^{-1},
             \qquad T\ge (1+n)^{60}.}
   \tag{RestoActividad}
$$
Aquí el subíndice de $L_y$ es espacial. Para evitar una confusión, $L_0$ en esta sección se refiere al corte $-T$, no al corte terminal.

**Prueba.** Escribamos $A_i^y$ para la respuesta hacia $(y,0)$ de la inserción en $(i,-T)$. Sea $D(y)=\sum_i|A_i^y-A_i^0|$. Por (DosDestinosMarca) y (ExtincionEfectiva),
$$
        \|D(y)\|_1\le 2|y|\,\mathbb E M(T)\le C |y| T^{-1/5}.
$$
Para recordar la primera desigualdad, cada nivel positivo entero del campo $U$ sigue formando un intervalo porque en una marca sólo se puede conservar el indicador anterior o copiar el de la izquierda. La variación total es $2M$. Por traslación de cada inserción al origen se paga como máximo $|y|$ veces la variación total media. En cuarta norma basta $D(y)\le L_y+L_0$ y (MomentosCorte) de la referencia. Interpolando,
$$
       \|L_y-L_0\|_2\le \|D(y)\|_2\le C(|y|T^{-1/5})^{1/3}.
$$
Como $|\Psi(a,b)|\le C(a+b)|a-b|$ en el cuadrante positivo, por Cauchy
$$
              \mathbb E|P_{-T}|
                  \le C\|L_0+L_n\|_2\,\|D(n)\|_2
                  \le C(nT^{-1/5})^{1/3}.
$$

Tomemos $m=(1+n)^6$ y $Q_y=h_y(0)-h_{y+n}(0)-sn$. Por traslación y la cota anterior,
$$
 \begin{aligned}
  \mathbb E[Q L_0]&=\frac1m\sum_{y=1}^m\mathbb E[Q_y L_y],\\
  |\mathbb E[Q L_0]|&\le
       \|L_0\|_2\left\|\frac1m\sum_{y=1}^m Q_y\right\|_2
                +C n^{2/3}(m T^{-1/5})^{1/3}.
 \end{aligned}
$$
Aquí $\|Q_y\|_2\le Cn^{2/3}$ por [F] (EspP) con $p=2$. Por la misma cota
$$
 \left\|\frac1m\sum_{y=1}^m Q_y\right\|_2
   \le\frac1m\sum_{k=1}^n
          \left\|\sum_{y=1}^m(\eta_{y+k}(0)-s)\right\|_2
   \le C n m^{-1/3}.
$$
Sustituyendo $m,T$ resulta (RestoActividad). La prueba evita una tasa para la convergencia de la proyección de $Q$ sobre los relojes recientes. $\square$

Por (IntercambiarMarca) y la cancelación en (DeslizarActividad), la integral del lado derecho de (DeslizarActividad) sobre $[-T,0]$ difiere de $C_n+\mathbb E f(\eta_0)^2/2$ en a lo sumo $C/(1+n)$. La identidad es en la ley ordinaria. El único uso arriba de momentos de la suma sobre inserciones es (MomentosCorte), que emplea la potencia previa de [G] a través de (CandidatosConPeso).

## 3. Dos máximos no decrecientes

Consideremos una trayectoria de alturas enteras en cualquier losa finita, con dos destinos $0,n$ al final y alturas terminales $F,G$. Sea $v$ un corte. Escribimos $B_i^F,B_i^G$ para los **premios futuros sin centrar** desde la fila $i$ en el corte a esos destinos, con valor $-\infty$ sin acceso. En la notación de [predicción del bit](prediccion_bit.md) §8.3 se suman por tanto $F,G$ a los respectivos $B$. Fijemos un entero $\ell$, que puede elegirse en función de la realización si se mantiene fijo mientras se mueve el corte. En los sitios $i\le n$ usamos los conjuntos
$$
 {\cal L}_\ell=\{i:B_i^F+\ell\ge B_i^G\},
 \qquad
 {\cal R}_\ell=\{i:B_i^F+\ell<B_i^G\}.
$$
Son un intervalo izquierdo y uno derecho. En efecto los accesos a $G$ forman un intervalo que termina en $n$. Si $i<j$ con $i\in{\cal R}_\ell$ y $j\in{\cal L}_\ell$, se tendrían los accesos cruzados y, por intercambio de colas,
$$
                  B_i^F+B_j^G\ge B_j^F+B_i^G,
$$
contrario a las comparaciones del nivel. En la convención de $\cal L$ se incluyen los sitios desde los cuales no hay ninguno de los dos accesos.

Si $h$ es la altura al corte, ponemos
$$
     L_\ell(v)=\max_{i\in{\cal L}_\ell}(h_i+B_i^F),
     \qquad
     R_\ell(v)=\max_{j\in{\cal R}_\ell}(h_j+B_j^G).
$$
Admitimos máximo $-\infty$. Entonces
$$
  \boxed{\displaystyle
       L_\ell(v),\ R_\ell(v)
        \ \text{son no decrecientes al avanzar }v .}
       \tag{MaximosNivel}
$$
En particular están acotados superiormente por $F,G$, respectivamente.

**Prueba.** Se cruza una marca en $j=i+1\le n$. Antes de la marca se usan las alturas $h_i,h_j$ y después las alturas $h_i,1+\max(h_i,h_j)$. Los premios futuros $B$ sin tilde en las fórmulas siguientes corresponden a después de la marca. Los de antes son
$$
    \widetilde B_i^A=\max(B_i^A,1+B_j^A),\qquad
    \widetilde B_j^A=1+B_j^A
           \qquad(A=F,G).
$$
Ninguna otra fila cambia. Si después ambas filas son del mismo lado, antes también lo eran y el máximo de los dos puntajes del lado se conserva. Si después $i\in{\cal L}_\ell$, $j\in{\cal R}_\ell$, hay dos casos.

* Si $i$ ya era del lado izquierdo, entonces $\widetilde B_i^F=B_i^F$. En efecto el valor $1+B_j^F$ por sí solo no compensa $1+B_j^G$ con el suplemento $\ell$. Por tanto $L_\ell$ se conserva. El valor de la fila $j$ a la derecha sólo puede aumentar.
* Si $i$ era del lado derecho, entonces $\widetilde B_i^G=1+B_j^G$, pues $B_i^G\le B_i^F+\ell$. El máximo de las dos filas a la derecha antes de la marca es el valor en $j$ después. Por tanto $R_\ell$ se conserva y la izquierda incorpora un candidato nuevo.

Las marcas a la derecha de $n$ son irrelevantes. En una losa de Poisson basta trabajar en el cono finito de los dos destinos. El mismo razonamiento funciona con una cantidad finita de marcas artificiales ordenadas. $\square$

Para un nivel dado, a cada aumento estricto de $L_\ell$ en una marca $v$ con valor posterior finito asociamos la lista de enteros
$$
        F-L_\ell(v)\ \le k < F-L_\ell(v-).
$$
Si el valor anterior es $-\infty$, la lista contiene todos los enteros por encima de su extremo inferior, incluyéndolo. Las listas de las distintas marcas son disjuntas por (MaximosNivel). Para toda sucesión sumable $w_k\ge0$,
$$
     \sum_{v:\ L_\ell(v)>L_\ell(v-)}
         \ \sum_{F-L_\ell(v)\le k<F-L_\ell(v-)}w_k
                       \le \sum_{k\ge0}w_k .
     \tag{ListasNivel}
$$
El nivel $\ell=G-F-1$ resulta útil porque lo determina la misma pareja terminal para todos los cortes. En ese caso $R_\ell=G$ en todo corte, ya que cualquier ganador de $G$ tiene $B_i^G-B_i^F\ge G-F$ si hay acceso a ambos destinos.

## 4. El nivel de una palabra de sólo dos marcas

Fijemos $j=i+1$. Usemos $h$ antes de la palabra y $B$ después de ella, sin centrar. Las alturas $F,G$ sin prima corresponden a omitir la palabra. Sean $H_k=1+\max(h_{k-1},h_k)$ y
$$
 a_A=H_i+B_i^A-A,\qquad b_A=H_j+B_j^A-A
              \qquad(A=F,G),\qquad \tau=1+H_i-H_j .
$$
Como en [predicción del bit](prediccion_bit.md) §8.3, escribimos
$$
 x=b_F^+-a_F^+,\qquad
 d=(\tau+b_F-\max(0,a_F,b_F))^+,\qquad
 e=(\tau+b_G-\max(0,a_G,b_G))^+ .
$$
Si la contribución a (DeslizarActividad) es positiva se tiene $x<0$ y $e>d$. En particular $a_F>0$, $B_i^F,B_j^G$ son finitos y $H_i>h_j$. Insertemos la palabra $i,j$ en ese orden sin otras marcas intermedias. Los nuevos premios finales son
$$
       F'=H_i+B_i^F+d,\qquad G'=1+H_i+B_j^G,
       \qquad d=(1+B_j^F-B_i^F)^+ .
$$
En efecto para el primer destino gana $i$ entre las inserciones simples y la pareja da el suplemento $d$. Para el segundo gana estrictamente la opción que va de $i$ a $j$.

**Proposición.** Con el nivel fijo $\ell=G'-F'-1$, al cruzar la segunda marca $j$ resulta
$$
 \boxed{\displaystyle
       F'-L_\ell(v)=d,\qquad
       F'-L_\ell(v-)\ge d+a_F .}
       \tag{NivelPareja}
$$
Aquí $v-$ indica el corte inmediatamente después de la primera marca y $v$ el posterior a la segunda. La lista de (ListasNivel) incluye los $a_F$ enteros $d,\ldots,d+a_F-1$. Se pueden omitir las $d$ marcas adicionales de [predicción del bit](prediccion_bit.md) §10 para este conteo.

**Prueba.** Después de la segunda marca,
$$
       B_i^G+\!H_i\le G'-e,\qquad
       B_j^F+1+H_i\le F'.
$$
La primera se debe a $G'=G+\max(0,a_G,b_G)+e$ y la segunda a la fórmula de $d$. Por ello
$$
      B_i^G\le B_i^F+G'-F'+d-e\le B_i^F+\ell ,
      \qquad B_j^G>B_j^F+\ell .
$$
Antes de la segunda marca se tiene
$$
     \widetilde B_i^G=1+B_j^G=G'-H_i,\qquad
     \widetilde B_i^F=B_i^F+d=F'-H_i.
$$
Así $i$ pasa de la derecha a la izquierda. El máximo izquierdo anterior considera sólo filas $k<i$, cuyas alturas al corte y premios posteriores a la palabra no se modificaron. Es a lo sumo $F$. El posterior incorpora $H_i+B_i^F=F+a_F>F$ y ningún otro candidato. Esto da (NivelPareja), incluidos los casos en que falta alguno de los accesos cruzados. $\square$

**Alcance.** (ListasNivel) es una cota determinista en un mismo ambiente. (NivelPareja) la activa en el ambiente modificado por la palabra. La suma de ensayos de inserción en distintos tiempos usa, a priori, ambientes modificados diferentes. No se identifica esa suma con la de (ListasNivel) sin una comparación de leyes.

## 5. Orden de los encuentros en una losa sin aumentos

**Lema determinista.** En una losa $[u,v]$ y al nivel fijo $\ell$, supongamos que $L_\ell,R_\ell$ son finitos en el corte final y no aumentaron durante la losa. Escribamos $L,R$ para esos valores constantes. Hay trayectorias $P_L,P_R$ desde sendos orígenes $a,b$ en el corte $u$ que realizan esos máximos en todos los cortes, en los lados respectivos. Sus prefijos son óptimos para la altura ordinaria. Se las puede tomar como los tramos de cualesquiera óptimos hacia $F,G$ desde dos orígenes que realizan los respectivos máximos al inicio de la losa.

Sea $\chi$ cualquier trayectoria que realice la altura ordinaria en algún sitio al final de la losa, con el perfil $h(u)$ como entrada. Para $A=L,R$, sea $E_A$ el conjunto de instantes de encuentro de $P_A$ con $\chi$ en la losa. Si una marca está presente, se distinguen el instante inmediatamente anterior y el inmediatamente posterior, en ese orden. Entonces
$$
 \boxed{\begin{aligned}
      R-L\le\ell \quad&\Longrightarrow\quad
        t_L<t_R\quad\text{para todo }(t_L,t_R)\in E_L\times E_R,\\
      R-L>\ell \quad&\Longrightarrow\quad
        t_R<t_L\quad\text{para todo }(t_L,t_R)\in E_L\times E_R.
 \end{aligned}}
 \tag{OrdenEncuentros}
$$
Así, para cualquier partición en dos subintervalos consecutivos de duraciones positivas, al menos uno de los dos caminos evita a $\chi$ en un subintervalo entero. Las duraciones pueden ser desiguales y el punto de corte puede incluirse en ambos subintervalos. En particular no hay costo por escoger un óptimo auxiliar usando toda la realización.

**Prueba.** Elijamos $a\in{\cal L}_\ell(u)$ y $b\in{\cal R}_\ell(u)$ que realizan $L,R$, y óptimos desde ellos a los destinos correspondientes. El primero permanece a la izquierda. Si en un corte intermedio pasase por un sitio $k$ del lado derecho, la misma ruta hasta $k$ y la continuación óptima de allí a $G$ darían $B_a^G(u)>B_a^F(u)+\ell$. El segundo permanece a la derecha porque un sitio izquierdo permitiría del mismo modo $B_b^G(u)\le B_b^F(u)+\ell$. En particular los dos caminos no se encuentran. En cada corte el prefijo del primero debe llevar la altura ordinaria en su sitio. Cualquier mejora aumentaría $L_\ell$ en ese corte, contra la hipótesis. La misma prueba se aplica al segundo. También todo prefijo de $\chi$ realiza la altura ordinaria por optimalidad.

Si $t_L\le t_R$, seguimos $P_L$ desde $a$ hasta el encuentro, luego $\chi$ hasta el encuentro con $P_R$, y finalmente $P_R$ hasta $G$. En cada empalme la altura acumulada de los dos prefijos coincide con la altura ordinaria. Por tanto
$$
       R\le h_a(u)+B_a^G(u)
          \le h_a(u)+B_a^F(u)+\ell=L+\ell .
$$
Si $t_R\le t_L$, el empalme contrario lleva desde $b$ hasta $F$ y da
$$
       L\le h_b(u)+B_b^F(u)
          < h_b(u)+B_b^G(u)-\ell=R-\ell .
$$
Esto prueba (OrdenEncuentros), incluso cuando algún acceso cruzado falta porque el propio empalme produciría tal acceso. Para la consecuencia sobre subintervalos, si ambos caminos tocasen a $\chi$ en ambos, se obtendrían las dos orientaciones incompatibles. $\square$

El lema concluye que uno de los caminos es disjunto de $\chi$ en la parte indicada. Por sí solo no asegura que sea disjunto de una banda que contenga a $\chi$.

## 6. Tiempo pasado en un tubo angosto prefijado

**Lema bajo la potencia $p=11/4$.** Trabajamos en la recta con relojes ordinarios de tasa uno en una losa de duración $S\ge1$. Tomemos $s$ en un compacto interior $K$ con potencia de presión $11/4$ localmente uniforme, disponible bajo (CU) por [objetivo](objetivo.md) §§79–80. Fijemos un conjunto medible determinista $\mathcal T\subset\mathbb Z\times[0,S]$ con a lo sumo $S^{1/20}$ sitios en cada sección temporal y una lista determinista $D$ de a lo sumo $S^2$ destinos en el corte final. Para un camino $\pi$ que parte de $x$ y termina en $y$ escribimos $H(\pi)$ para su número de cobros y
$$
       Z(\pi)=H(\pi)+s(y-x)-S v(s),\qquad
       U(\pi)=\int_0^S\mathbf1_{\{(\pi(u),u)\in\mathcal T\}}\,du .
$$
No fijamos la posición de entrada. Para todo $m>0$,
$$
 \boxed{\displaystyle
  \mathbb P\left\{\exists\pi:\ y\in D,\quad
               Z(\pi)\ge-S^{2/5},\quad U(\pi)\ge S/2\right\}
                 \le C_{K,m} S^{-m}.}
 \tag{TuboPrefijado}
$$
No se exige regularidad en el desplazamiento de las secciones del tubo. Se admiten constantes fijas en los límites del número de sitios, del número de destinos y del déficit, y cualquier fracción positiva fija en vez de $1/2$.

**Prueba.** Sea $V$ el volumen de $\mathcal T$ para conteo por Lebesgue. Sumamos en $\mathcal T$ un proceso independiente de tasa $\lambda=S^{-11/20}$. La ley de los relojes aumentados tiene densidad $D_+=e^{-\lambda V}(1+\lambda)^{N(\mathcal T)}$ respecto de la ley ordinaria, con
$$
                \mathbb E D_+^2=e^{\lambda^2 V}
                    \le \exp(S^{-1/20}).
$$
En el suceso considerado se fija un camino testigo usando los relojes iniciales. Se puede tomar el primero en un orden medible de listas, pues los conos hacia la lista finita de destinos son casi seguramente finitos. Condicionalmente en esos relojes, la cantidad de puntos nuevos en su fila ocupada tiene ley de Poisson de media $\lambda U(\pi)\ge S^{9/20}/2$. Se cobran todos sin alterar ningún avance del camino. Para $S$ grande con probabilidad condicional al menos $1/2$ hay $S^{9/20}/4$ o más. En ese caso el nuevo premio centrado es al menos $S^{9/20}/8$.

Para el máximo con entrada lineal corregido en el destino $y$, $W_S^y(s)=\max_x\{H_{0,S}(x,y)+s(y-x)\}$, por [A] (Sand) con $\theta=S^{-4/11}$,
$$
    \mathbb E\exp\{\theta (W_S^y(s)-S v(s))\}
        \le \exp\{S\Delta_\theta(s)\}\le C_K .
$$
En la ley ordinaria, por unión sobre $D$ y Markov,
$$
       \mathbb P\left\{\max_{y\in D} W_S^y(s)
                     \ge S v(s)+ S^{9/20}/8\right\}
               \le C_K S^2\exp(-S^{19/220}/8).
$$
El exponente positivo es $9/20-4/11$. Cauchy con la densidad $D_+$ da una cota menor que cualquier potencia para este último suceso en la ley aumentada. Por la ganancia condicional, el suceso de (TuboPrefijado) cuesta a lo sumo el doble de esa cota. Los cambios por constantes fijas sólo modifican los factores numéricos. $\square$

### 6.1. Uso con un tubo elegido a partir de un óptimo

Fijemos la entrada y los datos exteriores a la losa, independientes de sus relojes. Elijamos un óptimo $\chi$ hacia un destino fijo mediante un desempate entre certificados que no dependa de los relojes ajenos al certificado. Un certificado especifica las marcas cobradas en orden y la elección de predecesor en cada una. Una trayectoria puede omitir puntos de su propia fila cuando no avanza. En un máximo se incluyen todos los puntos cobrables sin modificar la trayectoria. Basta ordenar los empates por una regla determinista sobre las listas, por ejemplo por el orden lexicográfico de sus datos. El cono finito y la lista vacía para la trayectoria vertical sin cobros permiten hacer la selección de forma medible.

Condicionalmente en el certificado elegido, cualquier prueba creciente sobre los relojes **restantes** tiene probabilidad a lo sumo la que tiene con relojes frescos sobre toda la losa. La prueba puede depender del certificado, que se deja fijo en esa comparación. Para justificarlo se integra la lista elegida por Mecke múltiple, separando su longitud, sus filas y las decisiones en cada paso. Fijada la lista insertada, el suceso de que sea la elegida es decreciente en los puntos restantes. En efecto un rival de mejor premio o de igual premio y desempate preferente conserva su certificado al agregar puntos. Por Harris el producto de la indicadora de selección y la indicadora de la prueba creciente tiene esperanza acotada por el producto de sus medias. La comparación se integra sobre listas y da la cota condicional para casi todo certificado. Harris se puede aplicar en la losa numerable tomando conteos en refinamientos finitos de celdas. Para una función creciente, la esperanza condicional dados los conteos es creciente en ellos por acoplamiento de los puntos uniformes dentro de cada celda. Se pasa al límite por convergencia de martingalas.

En particular (TuboPrefijado) sigue siendo válido para la búsqueda de una trayectoria que **no usa marcas de $\chi$** en la losa considerada, con tubo y destinos elegidos en función del certificado de $\chi$ y de los datos exteriores. Basta usar como prueba en los relojes restantes la existencia de una lista que certifique las cotas y la ocupación del tubo. Es creciente, pues los puntos adicionales se pueden omitir. Si sólo se requiere disyunción en un subintervalo determinista, se aplica el lema a la trayectoria restringida a ese subintervalo, tomando allí $S$ como duración y exigiendo allí las cotas de premio, lista y ocupación. La comparación de Harris se hace con el certificado de toda la losa. No se está condicionando adicionalmente en que la trayectoria rival sea óptima ni en un suceso de buen comportamiento de los relojes restantes.
