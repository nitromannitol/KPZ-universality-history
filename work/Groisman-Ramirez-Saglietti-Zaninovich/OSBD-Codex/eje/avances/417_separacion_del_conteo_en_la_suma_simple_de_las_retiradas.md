# Separación del conteo en la suma simple de las retiradas

**15 de diciembre de 2026. Objetivo A.** Aplicamos [415] al conteo menos su tangente y conservamos para la otra parte del costo los precios de soporte y amplitud de la suma seleccionada a la escala del grupo completo. Las dos operaciones de selección se separan en la media.

## 1. Resultado

Usamos las convenciones de [412, §§1–4] para las interacciones de (5) de esa nota. La raíz determinista tiene $M=\lceil\ell^{120}\rceil$ filas ordinarias de Poisson de tasa uno, tiempo $M\lambda$, $\lambda\asymp\ell$, márgenes macroscópicos y la anulación de [117]. Sean $s_h=\sqrt\ell h^{1/3}$, $q_h=h/\ell$, $Q_H=\min(1,q_H)$,
$$
       T_d=b s_H/d^2,\quad L_H=b^2 Q_H^2/s_m,\quad z_R=(R/H)^{1/3}.
$$
Los grupos $A^+,A^-,J$ tienen tamaños entre $H/4$ y $H$ y la distancia total a $f$ es $O(H)$, con $m$ filas libres a cada lado. En los alejados se usa sólo $A=A^+$, $J$. En las restas se quitan las últimas $R$ filas al pasar de $A^+$ a $A^-$, $m\asymp R$, $m\le R$, $f-\max A^+=O(R)$. Conservamos los márgenes de malla y los demás requisitos de **las respectivas notas** siguientes, sin imponer los cortes específicos en $x,Y$ ni el valor de $\Gamma$ de [412].

* Cortas con $H\le\ell$ según [410, §1], cortas con $H>\ell$ según [389, §1] y [416, §1]. Usamos los mismos cargos en ambos signos a la izquierda y $b_0=b$ si $H\le\ell$, el $b_0$ de [389] si $H>\ell$.
* Medias según [379, §1] con los cargos de [379, §2] y el $b_0$ de esa nota.
* Alejadas con $H\le\ell$ según [348, §5] y con $H>\ell$ según [340, §4]. En la segunda situación se usan los pagos de entrada de [248, §2]. Tomamos $b_0=b$ en ambas.

Sea $\theta=b_0/b$ y $\mathcal D$ la interacción $\delta(A,J)$ en una alejada, la resta $\delta(A^+,J)-\delta(A^-,J)$ en las demás clases. Se pide $T_d\le1$ y $d\ge\sqrt\ell\,\ell^\eta$ para $\eta>0$ fijo. Para $n\ge2$ entero fijo y todo $\epsilon>0$ vale
$$
 \boxed{\begin{aligned}
 |\mathbb E\mathcal D|\le C_{\epsilon,n}\ell^\epsilon\bigg[
     &q_H\mathfrak p\frac{b_0}{s_m}m^{-2/3}
         + q_H T_d\frac d{s_m}\frac{P_2}{s_H}\\
     &+q_H T_d^2\big(Q_H H^{-2/3}+1/s_H\big)
                           +\mathcal M+\mathcal V\bigg].
 \end{aligned}}                                                       \tag{1}
$$
$\mathcal V$ es cualquier cota admisible para la duración de todos los órdenes, incluyendo su coeficiente como en [410, (2)]. En particular se admiten [412, §4] y (6) de allí siempre que se verifiquen los márgenes de cada nota citada ahí. Sea $Z(P)=\widetilde Z_H(P)$ de [390, (3)].

| Clase | $\mathfrak p$ | $P_2$ | $\theta_1$ |
|---|---|---|---|
| Corta, $H\le\ell$ | $q_R$ | $z_R Z(q_H z_R)$ | $q_R/Q_H$ |
| Corta, $H>\ell$ | $q_R$ | $\theta\min(1,z_R(1+q_H z_R))$ | $\theta q_R$ |
| Media | $1$ | $\theta$ | $\theta$ |
| Alejada, $H\le\ell$ | $q_H$ | $Z(q_H)$ | $1$ |
| Alejada, $H>\ell$ | $1$ | $1$ | $1$ |

El precio de malla usado es
$$
       \mathcal M=L_H\{\theta_1((d/s_m)^4+b/d)+\theta T_d^n\}.      \tag{2}
$$

## 2. Separar las variables antes de seleccionar

En [156, §§4–6] y las extensiones de §1 se llega, para cada signo, a las medias de las sumas de orden $j$ multiplicadas por $2\Phi(C_f)$. Esta lectura coincide con $D_J-e$ salvo fallo arbitrario, donde $e$ es el cargo derecho. Los factores polinómicos en los cambios por excepciones se pagan con momentos del total de marcas. En la diferencia de dos interacciones se usa la misma lectura y se restan las sumas. Los costos anteriores a este paso siguen siendo (2). En las cortas esto usa [410, (2)] o [389, (1)] y [409, (1)], con $R\le\ell$ en ambos casos. La media usa [379, (1)] y las alejadas usan [348, (7)] y [340, (4)]. El precio del término de resto en las cortas no recibe $q_R/Q_H$.

En los órdenes $j\ge2$ se paga por signo manteniendo la duración aparte. Para $H\le\ell$ se usa [348, §5]. Para la alejada de $H>\ell$ se usa [340, §4] y para las cortas de $H>\ell$ y medias, con cargos de $v_2$ y desplazamientos directos, se usan [156, §§2 y 6] con [155, (1)] como en [379, §4] y [389, §4]. Esto da el término en $q_H T_d^2$ de (1), pues $T_d\le1$. En el orden uno sea $S$ la suma completa de [415], con $g^-=0$ en las alejadas. Escribimos $D=\sqrt\lambda$, $p=(1+D)^{-2}$ y usamos la descomposición exacta
$$
    D_J=\kappa_D X_J+Y_J+\kappa_D p |J|
                     +\kappa_D p'(\lambda)(V_J-\lambda|J|),
 \quad
    \begin{cases}
       X_J=N_J-p|J|-p'(\lambda)(V_J-\lambda|J|),\\
       Y_J=D_J-\kappa_D N_J .
    \end{cases}                                                       \tag{3}
$$
Aquí $N_J,V_J$ usan la misma canónica libre de últimos cruces. Se retiran las constantes por [125, (4)] y se deja intacta la lectura de duración, con el recorte de [134, §2] salvo excepciones. La identidad se evalúa con la suma completa, antes de recortarla.

## 3. El conteo con piezas de tamaños variables

Aplicamos [415] a $S X_J$. Los desplazamientos en las cortas con $H\le\ell$ y las alejadas de ese rango cumplen las condiciones de [338, §1] por [124, §5] con cargos nulos y $b_0=b$. En las cortas con $H>\ell$ rige [389, §2] para el tope de la diferencia, por el argumento de imponer todas las visitas en la punta entre los cortes del óptimo en el corredor ampliado. Para las medias se usa [379, (2)]. En ambos casos rigen las reglas de [126, §2] y [124] con el tope $B$ dentro de los márgenes de $d$. En las alejadas con $H>\ell$ los pagos de entrada de [248] verifican las mismas condiciones de invariancia y constancia con tope $2b$ por [340, §4]. Se usa cualquier margen común menor en [415].

Falta verificar la hipótesis de omisión de [415] en tres casos. Para la alejada con $H\le\ell$ y desplazamiento no nulo, todo óptimo libre del prefijo omite alguna de las filas de $A$. Tiene déficit local cero en cualquier subbanda entre sus cortes. Se toma $R_0=|A|$ y se mayora por $H$. En las cortas el conjunto de $R_0=R$ filas es la punta retirada. En cualquier nodo $x$ con $g^+(x)\ne g^-(x)$, por igualdad de los cargos todo óptimo con $A^-$ hasta $x$ omite una de esas filas. Por [340, (1)] su déficit en el prefijo es $\le\ell^{9/20}$, pues $H\le\ell^{7/5}$ y la pendiente del prefijo es comparable. Las regularidades se toman simultáneas con pérdida suficientemente pequeña. Esto es $o(a)$ para todo $a$ de [415, §2]. La banda de $9r$ filas centrada en la omisión, $r=\lceil(a/\sqrt\ell)^3\rceil$, cabe en el prefijo pues $r/m$ pierde una potencia. Por [08, (2)] su duración entre los cortes del óptimo es comparable a $9r\lambda$, usando $s_r\asymp a$ y los márgenes de potencia, y $9r\le\ell$. Como en [409, §2] el déficit local no excede el costo de exigir todas las visitas en esa banda manteniendo los cortes. Por [340, (1)] cuesta $\le\ell^\zeta$ para todo $\zeta>0$ fijo aun si la banda toca $A^-$. Esto verifica la hipótesis en cada escala necesaria. No se utilizó la ley de un prefijo elegido por el óptimo sin antes hacer simultáneas las cotas.

Por [415, (1)] y $|\kappa_D|\le C$ de [03], la primera contribución de (3) da el primer término de (1) y otro cubierto por el tercero, dado que $\theta\mathfrak p\le Q_H$.

## 4. La diferencia entre costo y conteo

Para $Y_J$ en (3), con test $Z_0$ de módulo $\le1$ sobre las dos caras exteriores de [348, §1] y $P=\Pr(Z_0\ne0)$,
$$
   |\mathbb E Z_0(Y_J-\mathbb E Y_J)|
       \le C_\epsilon\ell^\epsilon(q_H/s_H)
           \begin{cases}
              Z(P),&H\le\ell,\\
              1,&H>\ell .
           \end{cases}                                               \tag{4}
$$
Para $H>\ell$ se suma [151, (3)] por las piezas de [348, §4] a retardo comparable con su tamaño $h$. La suma de $q_h/s_h$ está dominada por $C q_H/s_H$ y se puede tomar también el test uno para centrar. Se agrega [155, (4)] con [340, §3]. Para $H\le\ell$ se toman precisamente las estimaciones para $D_J-\sum c_i$ y $\sum(c_i-\kappa_D\mathbf1_{O_i})$ en [372, §4] y [390, §2]. El término de [348, (6)] que se agrega en esas notas para el conteo no interviene en (4). Se permite reemplazar $|J|$ por $H$ en las cotas por comparabilidad, alterando sólo la constante.

Para multiplicar por $Y_J$ se introduce la selección usual de [156, §§2–3] con $p_0=\max J-f+m$. Para la alejada de $H>\ell$ se amplía en $m$ el retiro de [340, §4] si es necesario. La prueba de [152, §2] conserva sus tres propiedades porque $p_0\asymp H$, $b=o(s_m)$, $H/M$ pierde una potencia y sólo se consulta el libre al construir el selector. No se requiere la cota de soporte de [339] en esa clase. En efecto [156, (4)] lo permite para $D_J-e$ y las constantes. También para $N_J$ se aplica [156, (3)] con la lectura por el último máximo en $f$ y la canónica del sufijo. Tiene módulo $\le H$. Si falta un selector del nodo no hay corte relevante en su intervalo y la modificación en ese solo nodo conserva el último máximo y la canónica heredada del sufijo, por [134, §2]. Esto permite la misma inserción y por tanto la de $Y_J$. El test seleccionado usa sólo los relojes hasta $f$ y desde $\max J+m+1$, y se puede centrar la lectura por la media de potencia arbitraria de la suma seleccionada. No se conservó en este paso ningún filtro de las piezas de [415].

Cada suma de orden uno de esta selección se trunca a un tope que, a pérdidas arbitrarias, tiene la forma
$$
                 T_d(d/s_m) F_2+T_d^2 .
$$
Se pagan las excepciones por momentos. Los factores en (4) tras dividir el test por el tope son los siguientes.

* En las cortas de $H\le\ell$, por [410, §§3–4] se usa $F_2=z_R$ y el soporte tiene probabilidad $\le C_\beta\ell^\beta q_H z_R$ para cualquier $\beta>0$.
* En las alejadas del mismo rango se usan $F_2=1$ y probabilidad $\le C_\beta\ell^\beta q_H$ por [348, §5] y [346, (6)].
* En las otras tres clases basta $F_2=P_2$, sin usar el soporte. Rigen [416, (2)] para las cortas, [379, §4] con [368, (2)] para las medias y [346, (6)] con [340, §4] para las alejadas.

En los dos primeros casos se usa la monotonía de $Z$, absorbiendo la pérdida $\ell^\beta$ con $\beta$ suficientemente pequeño respecto de $\epsilon$, y para el término en $T_d^2$ basta $Z(P)\le C$. Así (4) da el segundo término de (1) y el resto queda cubierto por el tercero. Junto a §3 se obtiene la afirmación. $\square$
