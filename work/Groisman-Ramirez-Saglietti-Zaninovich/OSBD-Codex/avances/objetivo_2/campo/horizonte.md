# El lado anterior de una celda en la referencia

## 1. Ensayos con dos entradas

Aquí y en los dos capítulos siguientes $n\ge2$ es un parámetro, $\Lambda=\log(2+n)$ y $K$ representa cantidades acotadas por $C\Lambda^C$ que pueden cambiar entre fórmulas. Se fijan las potencias de las ventanas, de los umbrales y un $B>0$ con $n^{-B}\le r\le1$. Los costos llamados arbitrarios son $\le C_p n^{-p}$ para cualquier $p$ fijado antes de las constantes auxiliares. Cuando un argumento usa un número finito de estos costos o una unión de tamaño polinómico se escoge el exponente con margen. Los factores $K$ pueden depender de $p$. Esta convención coincide con [30 y 31 de la investigación del eje](../../../eje/avances/30_caras_brownianas.md). Aquí empezamos en el paisaje de duración uno.

Sea $P=R_1$ una hoja parabólica, $x_0$ una entrada puntual y
$$
          A(v)=P(x_0;v),\qquad
          F(v)=\sup_x\{f(x)+P(x;v)\}
$$
con $f$ determinista de máximo real sobre un compacto a la derecha de $x_0$, incluyendo eventualmente $x_0$. Se permiten valores $-\infty$. Podemos usar envolventes semicontinuas superiores en el compacto por continuidad de los precios. Las entradas y las ventanas de salidas a usar quedan en un intervalo $[-K_0,K_0]$. Los resultados se aplican asimismo al condicionar en datos que preservan la ley de la hoja y de los auxiliares independientes.

Escribimos $f_1\preceq f_2$ si $f_2-f_1$ es no decreciente en la ventana de comparación. Hay un acoplamiento, con fallo arbitrario, que satisface
$$
                       L\preceq A\preceq F\preceq U ,
 \tag{Emparedar}
$$
donde, como ley de incrementos,
$$
 \begin{aligned}
       L &= W_-,\qquad U=W_-+J,\qquad
       J(z)=\sup_{u\le z}(W_+(u)-W_-(u)).
 \end{aligned}
 \tag{ParHorizonte}
$$
Aquí $W_-,W_+$ son brownianos bilaterales independientes de varianza dos y derivas $-D,D$ con $D=K$ suficientemente grande. La relación $A\preceq F$ se tiene siempre. Usaremos en particular la independencia de los incrementos pasados de $U$ hasta $z$ respecto del par formado por
$$
       J(z)-W_+(z)+W_-(z),\qquad
       (W_\pm(z+v)-W_\pm(z):v\ge0).
 \tag{HuecoHorizonte}
$$
La primera variable es exponencial de parámetro $D$ e independiente de la segunda. El proceso $U$ tiene incrementos brownianos de deriva $D$ y varianza dos.

## 2. Verificación de las leyes

Se usa el horizonte estacionario de [Busani, Seppäläinen y Sorensen, teorema 2.1](https://arxiv.org/pdf/2203.13242) en su representación por último paso para dos derivas, como en [Dauvergne y Zhang, (16) y teorema 2.9](https://arxiv.org/pdf/2412.13032v3#page=15). Al evolucionar (ParHorizonte) por la misma hoja independiente y reanclar, se recupera la ley conjunta de incrementos. El movimiento inferior tiene deriva $-D$, con la convención de [horizonte del tomo II](../paisaje/horizonte.md). No se requiere una tasa de convergencia de los equilibrios simultáneos de OSBD.

Para la independencia de (HuecoHorizonte) damos el argumento de reversibilidad de [30, §2](../../../eje/avances/30_caras_brownianas.md). Sea $Z=W_+-W_-$, de deriva $2D$ y varianza cuatro. La brecha $Q=J-Z$ es la reflexión estacionaria de $-Z$ en cero. Su ley en cada punto es exponencial de parámetro $D$ por el máximo del movimiento de deriva $-2D$ en tiempo positivo, usando la martingala exponencial de parámetro $D$ en la primera llegada. La evolución de $Q$ hacia adelante usa sólo los incrementos futuros de $Z$ y su estado inicial. Es reversible pues el generador $2\partial_{xx}-2D\partial_x$ con borde de Neumann es simétrico para esa densidad. Para justificar el argumento de generador, el resolvente contra funciones suaves de soporte compacto a parámetro $\lambda>0$ se obtiene resolviendo
$$
    \lambda u-2u''+2D u'=f,\qquad u'(0)=0,\qquad u(+\infty)=0 .
$$
Basta resolver en la recta para una extensión de soporte compacto por convolución con las dos exponenciales decrecientes hacia sus respectivos infinitos, ajustadas para continuidad y salto de derivada $-1/2$ en cero. Se añade en la semirrecta la solución homogénea decreciente con coeficiente fijado por Neumann. Itô con descuento identifica el resolvente y la integración por partes entre dos soluciones da simetría. La unicidad de la transformada de Laplace la da para el semigrupo.

Por Tanaka y ocupación el incremento del regulador es, en probabilidad,
$$
          J(t)-J(s)=\lim_{\epsilon\downarrow0}
             \frac2\epsilon\int_s^t\mathbf1_{\{0\le Q(v)<\epsilon\}}\,dv .
$$
Es la mitad del tiempo local derecho y el tiempo en cero tiene medida nula. El funcional es simétrico en el sentido de lectura. Así el ruido reconstruido desde $z$ hacia atrás,
$$
                   Q(z)-Q(z-u)+J(z)-J(z-u),\qquad u\ge0,
$$
tiene la ley de $Z$ en tiempo positivo desde cero y es independiente de $Q(z)$, por reversibilidad. Es el incremento en $[z-u,z]$ de $2U-(W_++W_-)$. La suma $W_++W_-$ tiene incrementos independientes de $Z$ como proceso. Se recuperan la ley de incrementos de $U$ y la independencia del hueco. Los incrementos futuros originales son independientes de todo ese pasado. Es una afirmación conjunta de la representación, sin condicionar en el éxito de (Emparedar).


## 3. Localizar la pareja

Tomamos una pareja inicial de las dos entradas estacionarias, independiente de $P$, y llamamos $L,U$ a los perfiles resultantes tras aplicar $P$ a ambas y reanclar. Su ley es la anterior. Para los incrementos del perfil superior basta que en el destino extremo izquierdo su origen esté a la derecha de todas las entradas originales. Para el perfil inferior se usa el destino extremo derecho y un origen a la izquierda. Por la desigualdad cuadrangular, los orígenes extremos son monótonos. La misma desigualdad compara los incrementos a dos salidas usando un origen ganador de la salida izquierda para el perfil más alto en el orden de incrementos, y de la salida derecha para el más bajo. Esto prueba (Emparedar) una vez localizados esos dos orígenes. La desigualdad se obtiene también pasando desde los núcleos de OSBD a listas finitas y agotando por continuidad. La ley conjunta se puede ampliar con $W_\pm$ de la representación por desintegración.

Para localizar, sea $y$ el destino correspondiente. La entrada de signo positivo en ley marginal se escribe $W(x)+D x$ con $W$ browniano de varianza dos sin deriva. Restemos $W(y)+D y$. Tomemos $D_0\ge1+K_0$ polilogarítmico grande para tener fallo arbitrario en (TechoRecta) de [techos](../cuantitativo/techos.md), trasladando el centro a $y$. Por el máximo browniano, con ese costo
$$
         |W(x)-W(y)|\le C D_0^2+(k/2)D_0|x-y|\quad\text{para todo }x.
$$
Para $x\le K_0$ la suma con el precio y la deriva queda entonces $\le C' D_0^2+2D K_0$. En $x=y+D/2$ la suma es al menos $D^2/5$ salvo costo arbitrario por el incremento gaussiano y la ley del precio más la distancia al cuadrado, que tiene la cola de (CajaAiry) por cizalla. Tomamos $D$ múltiplo suficientemente grande de $D_0$. El caso negativo usa $x=y-D/2$. La existencia de ganadores sigue de la misma cota global, con parámetro aún mayor si hace falta y luego creciente.

## 4. Dos consecuencias

Sea $C(v)=\sup_w\{P'(v;w)+g(w)\}$ con otra hoja independiente $P'$ y datos compactos como antes, sin ordenar respecto de $x_0$. Para un $z$ fijo y a ambos lados en la ventana, salvo fallo arbitrario,
$$
       C(z-u)-C(z)\ge B^-(u),\qquad
       C(z+u)-C(z)\ge B^+(u),\qquad u\ge0,
 \tag{DosLados}
$$
con movimientos independientes de varianza dos y deriva $-D'$ para $D'=K$. En efecto por inversión y reflexión se aplica la misma comparación a la otra hoja, tomando los incrementos de $U$ hacia atrás y los de $L$ hacia adelante e intercambiando los dos lados al reflejar. La independencia resulta de (HuecoHorizonte). Son independientes de toda la primera hoja.

Para $B^-$ de ese tipo independiente de la primera cara, $0<l\le K_1 r^2$ y $\alpha>0$ constante con los intervalos indicados dentro de la ventana se cumple
$$
 \begin{split}
  \mathbb P\big\{&\sup_{0\le u\le\alpha}
       [F(z-u)-F(z)+B^-(u)]\le K_2 r,\\
       &(F-A)(z+l)>(F-A)(z)\big\}\le K r^2 .
 \end{split}
 \tag{CostoAnterior}
$$
Usamos (Emparedar) sin condicionar en su acierto. En la primera prueba se puede sustituir $F$ por $U$ para una condición necesaria. Esto cuesta en probabilidad $\le K r$ porque la suma resultante es browniana de varianza cuatro con deriva negativa de módulo $\le K$. En efecto se condiciona en la punta, usando la reflexión del puente desde cero al valor $b<h$ para un techo $h=K_2 r$. La probabilidad $1-\exp[-h(h-b)/(2\alpha)]$ se acota por $h(h-b)/(2\alpha)$ antes de integrar. Si $h>1$ basta uno. El aumento de $F-A$ exige que aumente $U-L$. Para ello el máximo de los incrementos futuros de $Z$ en $[z,z+l]$ debe superar $Q(z)$. La probabilidad es a lo sumo $D(C\sqrt l+2Dl)\le K r$ por la densidad de $Q(z)$, su independencia del futuro y el máximo browniano. Ambas condiciones necesarias son independientes por (HuecoHorizonte). Sumando el fallo arbitrario con exponente mayor que $2B$ se obtiene (CostoAnterior).

