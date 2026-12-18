# OSBD a densidad fija · I. Equilibrio y presión

Cómo las respuestas a dos marcas consecutivas determinan la varianza del equilibrio, su límite browniano y el coeficiente cúbico de las presiones.

## Resultados del primer tomo

**Teorema de equilibrio.** Supongamos (CU) en un intervalo abierto $I$. En la ley ordinaria $\mu_\rho$ a tiempo fijo, con $S_n=h_0-h_n$, existe una función continua y positiva $\chi$ tal que
$$
  \chi(\rho)=\lim_{n\to\infty}\frac{\operatorname{Var}_{\mu_\rho}S_n}{n},
  \qquad v'(\rho)\chi(\rho)\ge v(\rho)+2d_K,\qquad d_K>0
$$
en cada compacto $K\Subset I$. Para $\rho_n\to\rho$ interior, el perfil linealmente interpolado en la malla $y=i/n$ cumple
$$
   \frac{h_i-h_0+\rho_n i}{\sqrt n}
      \quad\Longrightarrow\quad\sqrt{\chi(\rho)}B(y)
      \qquad\text{en }C_{\rm loc}(\mathbb R),
$$
donde la entrada tiene ley $\mu_{\rho_n}$ y $B$ es browniano bilateral estándar con ramas independientes. El error de la varianza por sitio y la distancia acotada Lipschitz a la ley browniana de varianza $\chi(\rho_n)$ en cada intervalo compacto son $O_{K,p}((\log(2+n))^{-p})$ para todo $p>0$. La constante para el perfil también depende del intervalo de observación.

**Teorema de la forma y de la presión.** En el mismo intervalo se tiene $v\in C^2(I)$ con $v''$ localmente acotada por arriba y separada de cero. Si $c=v'(\rho)$, entonces $g''(c)=-1/v''(\rho)$ y
$$
 \boxed{\displaystyle
  \lim_{b\downarrow0}\frac{P(b,\rho)-bv(\rho)}{b^3}
   =\lim_{b\downarrow0}\frac{L_c(b)-bg(c)}{b^3}
   =\frac{\chi(\rho)^2v''(\rho)}{24}.}
$$
Ambos límites son locales uniformes. El resultado vale en cada pendiente interior. Primero se demuestra una versión promediada que prescinde del desarrollo de segundo orden.

**Cómo leer estas afirmaciones.** El piso de varianza proviene de una identidad entera. La identificación de la varianza requiere comparar masas de contacto en escalas distintas. La ley gaussiana requiere además separar la respuesta local a una inserción del perfil visible a gran distancia. En particular, conocer la varianza no basta para determinar esa ley. Los capítulos 19 a 23 reúnen estos pasos. Los tres últimos estudian predicción espacial, desviaciones de la semilla y corrientes de equilibrio.
