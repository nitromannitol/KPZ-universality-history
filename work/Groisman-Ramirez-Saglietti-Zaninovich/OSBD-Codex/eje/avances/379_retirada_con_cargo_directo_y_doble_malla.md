# Retirada con cargo directo y doble malla

**15 de diciembre de 2026. Objetivo A.** En las restas de interacciones conservamos el ahorro de amplitud del tomo XIX en los nodos malos y el ahorro de soporte en la suma simple. A la vez quedan disponibles los dos pasos de la malla para el término de duración. Esto permite ensanchar el paso de la primera malla tanto al retirar grupos cortos como en un intervalo de alturas mayores.

## 1. Enunciado

Tomamos la raíz ordinaria y determinista de [367, §1], $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$. En la notación de esa sección sean $A^+=A$, $A^-$ obtenido quitando las últimas $R$ filas de $A$, y $J$ a la derecha, todos intervalos deterministas de longitudes entre $H/4$ y $H$. Usamos la misma frontera $f$ en los dos problemas, con al menos $m$ filas libres a cada lado, distancias a los extremos lejanos acotadas por $C_0 H$ y márgenes de proporción fija en la raíz. Ahora
$$
      \ell<H\le\ell^{17/10},\qquad
      \ell^{18/25}\le R\le H,\qquad
       \ell^{3/5}\le m\le\min(H/4,\ell^{6/5}).
$$
Se mantiene la convención de [117] en inviabilidad. Para $0<\xi<1/100$ y una constante $C$ suficientemente grande ponemos
$$
 \begin{gathered}
  q_h=h/\ell,\qquad s_h=\sqrt\ell\,h^{1/3},\qquad
  b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\quad B=b+\lceil C(1+q_H)\rceil,\\
  b_0=\lceil\ell^\xi(1+\sqrt{q_R})\rceil,\quad
     \theta=b_0/b,\qquad P_R=\min(1,q_H(R/H)^{1/3}).
 \end{gathered}
$$
Para algún $\eta>0$ los pasos $d,e$ cumplen
$$
  \ell^\eta\max(\sqrt\ell,B)\le\min(d,e)\le\max(d,e)
                  \le s_m\ell^{-\eta},\qquad T_d=b s_H/d^2\le1 .
$$
Sea $\mathcal W$ el precio de [368, §1] con $Q_H=1$, que incluye la duración a primer orden con los dos pasos y los órdenes siguientes con $d$. Para $n\ge2$ entero fijo y todo $\epsilon>0$ se tiene
$$
 \boxed{\begin{aligned}
 &|\mathbb E\{\delta(A^+,J)-\delta(A^-,J)\}|\\
 &\quad\le C_{\epsilon,n}\ell^\epsilon\bigg[
    q_H\theta T_d (d/s_m)(P_R H^{-2/3}+1/s_H)\\
 &\qquad\quad+q_H T_d^2(H^{-2/3}+1/s_H)\\
 &\qquad\quad+\theta\frac{b^2}{s_m}
              \{(d/s_m)^4+b/d+T_d^n\}+\mathcal W\bigg].
 \end{aligned}}                                                     \tag{1}
$$
Los pasos y parámetros son deterministas. Se fijan $\xi,\eta$ y los márgenes, de los que también pueden depender las constantes. La cota es uniforme en $H,R,m,d,e$ en esas condiciones. La novedad frente a [368, (1)] es el factor $\theta$ en la última línea y el alcance hasta $R>\ell$ con los desplazamientos de [126].

## 2. Amplitud en todo el corredor

Para $A^-$ y $J$ usamos los cargos enteros de [126, §4] redondeando su longitud por $v_2(\lambda)$. Para $A^+$ usamos el cargo de $A^-$ si $R\le\ell$ y el de su propia longitud en otro caso. Denotamos por $a^\pm$ los dos primeros cargos correspondientes a la izquierda. El costo adicional de igualar cargos donde se hace es $O(1)$ pues $v_2(\lambda)=O(\ell^{-1})$. Por [138, §1] con $\zeta=1/4$ valen las condiciones de [126] y [336] en ambas orientaciones con pérdida auxiliar menor que $\xi$. Empleamos los desplazamientos **originales**
$$
       g^\pm(z)=[C_f(z)-C^\pm(z)-a^\pm]_b
$$
con la proyección de [126, §2]. Afirmamos que salvo fallo de potencia arbitraria
$$
     |g^+(z)-g^-(z)|\le b_0
         \quad\text{en todo el corredor ampliado de [126, §2]}.    \tag{2}
$$

Sea $z$ uno de esos extremos, con cualquiera de los lados. El prefijo de $f$ filas y duración $z$ tiene pendiente $\lambda_z$ con $|\lambda_z-\lambda|/\ell\le K M^{-1/3}$, con $K$ polilogarítmico. Su óptimo con cualquiera de los dos requisitos tiene déficit frente al libre a lo sumo $C'\ell^{7/10}$ por [138, (1)] con pérdida pequeña. En ambos óptimos consideramos la caja de las $R$ filas de la punta entre sus propios cortes. Por [08, (2)] su pendiente $\mu$ cumple
$$
       \frac{|\mu-\lambda|}{\ell}
       \le K(M^{-1/3}+R^{-1/3})+
                   C''\sqrt{\ell^{7/10}/(\sqrt\ell R)} .
$$
Aquí basta el presupuesto original porque $R\ge\ell^{18/25}$, de modo que también el último término tiende a cero. Los óptimos y las cajas pueden ser elegidos con los relojes. Se usan simultáneamente [08] y [138] en la ventana de grado fijo con un compacto de pendientes algo mayor.

Imponer las $R$ visitas entre los cortes del óptimo de $-$ acota por arriba el incremento de costo. Liberarlas entre los cortes del de $+$ lo acota por abajo. En los dos casos se usa el costo de todas las visitas en la caja local. Esto se debe a la optimalidad entre los propios cortes y a que el resto de las exigencias es idéntico. Cada uno de los dos costos es, para $0<\alpha<\xi/2$,
$$
              Rv_2(\lambda)+O(C_\alpha K\ell^\alpha(1+\sqrt{q_R})).
$$
En efecto [138, (1)] se aplica a $\mu$ y el módulo del centro cuesta $O(q_R|\mu-\lambda|/\ell)$ por [138, §1]. Para ese término usamos $q_R R^{-1/3}\le\sqrt{q_R}$, $R\le M$ y
$$
      q_R\sqrt{\ell^{7/10}/(\sqrt\ell R)}
                          =\sqrt{q_R}\,\ell^{-2/5}.
$$
La diferencia de cargos es $Rv_2(\lambda)+O(1)$. Por la contracción de la proyección obtenemos (2), sin exigir que $C_f(z)$ forme parte de un máximo de la raíz.

## 3. Precios que llevan la razón de amplitudes

Se eligen los mismos nodos, particiones, corredores, indicadores $\beta_j$ y selectores de [368, §2] en las dos expansiones, con las pérdidas y los órdenes de excepción que allí se permiten. En particular $p_0=\max J-f+m\asymp H$ para las sumas con el residuo. Estas elecciones entran en [152, §§1–2], con $H\le\ell^{2-1/4}$ y $m^3/H\ge\ell^{1/10}$. En los extremos auxiliares de la malla se ponen ambos desplazamientos en cero. Sean $W_j^\pm$ los pesos de [125, (3)]. Para la estimación de sus diferencias en momentos introducimos únicamente como regla auxiliar
$$
              g^\sharp=g^-+[g^+-g^-]_{b_0}.
$$
Es entera, de módulo $\le b$ al quedar entre ambos desplazamientos y común en las fibras buenas de [125, §3]. Es una función de los déficits a tope $B$ de las dos familias de requisitos por [126, §2]. Por tanto [373, (5)] se aplica a la diferencia de los pesos de $g^\sharp$ y $g^-$, usando esta vez el tope de déficit $B\le d\ell^{-\eta}$ en la ley de las fibras. En detalle, en el soporte del peso el reparto binomial está a distancia $\le3Qd$ del centro y la diferencia de cocientes y de los factores $\psi$ cuesta $K b_0/d$. Un índice simple en la expansión de paridad tiene media de potencia arbitrariamente pequeña condicionando en el exterior del tubo, y los otros productos se acotan por ese nuevo tope como en [125, §3]. En particular para todo intervalo de índices con los filtros deterministas de [156, §2] se dispone del análogo de [373, (5)].

Por (2) son los propios pesos los que cumplen simultáneamente los topes de las sumas resultantes salvo fallo arbitrario. No se condiciona en (2) al calcular momentos. Por [373, (6)] se tienen las cotas $C_\alpha\ell^\alpha T_d^j$ y $C_\alpha\ell^\alpha\theta T_d^j$ para la suma seleccionada de orden $j$ y para la diferencia seleccionada, respectivamente. Allí sólo se interpolan los polinomios en los pesos en un número fijo de parámetros después de controlar sumas simples y de cuadrados. La regla auxiliar no participa en las identidades de medias.

El mismo acoplamiento de modificaciones de los nodos por listas anidadas de [373, §4] da [373, (7)] sobre (2). En efecto se usan los desplazamientos de ambos signos en los nodos del mismo segmento y la diferencia en un intervalo está entre las de sus puntas. Para la lectura de $C_f-g^\pm$ se tiene también diferencia $\le b_0$ pues sólo se usan cortes relevantes de ese corredor, por [126, (4)]. Las detecciones de [126, §2] llevan los mismos eventos $\mathcal E,\mathcal Z$ para ambos signos, a precio
$$
       \Pr(\mathcal E)\le K b/s_m,\qquad
       \Pr(\mathcal E\cap\mathcal Z)
                        \le K(b/s_m)(d/s_m)^4
$$
por [130, §6]. Cada problema usa su propio $g^\pm$ en la aproximación de la lectura por todos los nodos modificados. Al restar los errores de esa aproximación, que requieren $\mathcal E\cap\mathcal Z$, la amplitud se reduce a $2b_0$ por (2) y por el acoplamiento.

Estamos así en la resta de [373, §5]. Se aplica [156, (3)–(6)] antes de truncar por los topes de las sumas seleccionadas. Para el producto de una suma seleccionada de orden $j$ y una diferencia de lecturas en un nodo, al restar signos se paga $C_\alpha\ell^\alpha b_0 T_d^j$, desarrollando la diferencia en cualquiera de sus dos factores. Se necesita $\mathcal E$, y si interviene $1-\beta_k$ en el nodo de lectura $k$ también $\mathcal Z$ salvo fallo arbitrario. El factor de vecino cuesta además $K b/d$, pues por (2) la diferencia del propio vecino cuesta $K b_0/d$. Usando la cuenta de [373, §4] de nodos con cortes relevantes, los errores de aproximación, nodo malo, vecino y resto al orden $n$ quedan cubiertos por
$$
          C_{\epsilon,n}\ell^\epsilon \theta\frac{b^2}{s_m}
                     \{(d/s_m)^4+b/d+T_d^n\}.
$$
Los topes de [125] y los momentos de las marcas son polinómicos, suficientes para pagar todas las excepciones en las medias.

## 4. Residuo y duración

Para la media del enunciado queda por estimar, por [156, (6)] y [373, §5],
$$
        \sum_{j=1}^n(-1)^{j-1}
                       \mathbb E[(S_j^+-S_j^-)\,2\Phi(C_f)].
$$
La lectura $2\Phi(C_f)$ es la misma de [368, §4]. Se retira la constante y se separa la duración de la canónica de últimos cruces en $J$, con coeficiente $\kappa_{\sqrt\lambda}p'(\lambda)$ como allí.

En el orden uno se tiene [368, (2)] con nuestros $b_0,P_R$. Si $R\ge\ell$ o $H\ge\ell^{23/20}$ se tiene $P_R=1$ por $R\ge\ell^{18/25}$. En otro caso es justamente [367, (1)] aplicado a los cargos comunes. En ambos casos se usa (2) de esta nota y la regla $[g^+-g^-]_{b_0}$ en el argumento de [368, §3]. Es una regla interior en todo el corredor, con invariancia y constancia para brecha $>B$ por [124, §5] y [126, §2]. Los márgenes de [338, §1] y [346, (6)] se cumplen. La diferencia original de los pesos se conserva al acotar la probabilidad de soporte del test. Se aplica [348, (1)] a la suma seleccionada recortada con ese tope. Los selectores mantienen los dos exteriores a distancia $\ge m$ de $J$ por la elección de $p_0$. En órdenes desde dos basta la suma de los dos costos individuales con $T_d^j\le T_d^2$, como en [368, §4]. Éstas son las dos primeras líneas de costos de (1).

Finalmente para la duración se aplica a cada signo [349, (1)] desde la suma original de primer orden antes de la selección, y [156, (7)] desde el segundo orden. Esto es posible porque en la identidad de [156] se mantuvieron los desplazamientos directos, de modo que [336, §1] vale también en este uso recíproco. La amplitud auxiliar de los pesos nunca se impuso al dato del otro lado. Con $|\kappa_{\sqrt\lambda}p'(\lambda)|w_H\le C q_H H^{-1/3}$ queda el precio completo $\mathcal W$, lo que termina la prueba. $\square$
