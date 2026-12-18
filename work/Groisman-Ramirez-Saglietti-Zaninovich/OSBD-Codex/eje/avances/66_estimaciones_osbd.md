# Tasa puntual para OSBD y comparación cuantitativa con perfiles en dos extremos

**13 de diciembre de 2026.** Se deduce una comparación con el núcleo browniano del mismo tamaño y una tasa de convergencia a Tracy–Widom GUE para la altura original. Las estimaciones distinguen el uso de perfiles de OSBD en las columnas, que sí se pueden escoger con los relojes, del uso de datos para probar la ley del núcleo.

## 1. Ley puntual

Fijemos $\nu\ge1$ y $0<\gamma<1/500$. Sean $1\le d\le \ell^\nu$ entero, $\ell$ suficientemente grande y $0.95\ell\le\lambda\le1.05\ell$. Usamos los relojes y la convención de [59, §1]. Con $s_d=\sqrt\lambda d^{1/3}$, sea
$$
    X_G=\frac{\max(0,h_G(d\lambda,d))-d g(\lambda)}{s_d},
       \qquad Z\sim {\rm TW}_{\rm GUE}.
$$
El perfil $S\le G\le F$ puede depender de los relojes en forma medible. Entonces
$$
  \sup_v|\Pr(X_G\le v)-\Pr(Z\le v)|
              \le C_{\nu,\gamma}(\ell^{-\gamma/2}+d^{-2/3}),    \tag{1}
$$
$$
  \sup_v|\mathbb E(X_G-v)_+-\mathbb E(Z-v)_+|
              \le C_{\nu,\gamma}(\ell^{-\gamma}+d^{-2/3}).      \tag{2}
$$
La primera estimación vale también para la altura cruda admitiendo $-\infty$. En (2) se incluye la diferencia de medias por paso al límite. Para todo $p\ge1$ fijo se tiene además
$$
 \begin{split}
 |\mathbb E(\pm X_G)_+^p-\mathbb E(\pm Z)_+^p|
                 &\le C_{\nu,\gamma,p}(\ell^{-\gamma}+d^{-2/3}),\\
 W_p^p(\operatorname{Ley}(X_G),\operatorname{Ley}(Z))
                 &\le C_{\nu,\gamma,p}(\ell^{-\gamma/2}+d^{-2/3}),
 \end{split}                                                       \tag{3}
$$
donde $W_p$ es la distancia de Wasserstein en la recta. Se mantienen ambos signos en la primera línea. Las constantes son uniformes en la selección del perfil. Por ejemplo para $d=k=t^{a+o(1)}$, $\ell=\lambda=t/k$ y $0<a<1$ fijo, la distancia de (1) es $O(t^{-\delta})$ para todo
$$
                      \delta<\min\{(1-a)/1000,\ 2a/3\}.
$$
Se elige primero un grado fijo $\nu>a/(1-a)$ al menos uno y luego $\gamma$ suficientemente próximo a $1/500$. Estas son cotas superiores, sin pretensión de optimalidad.

## 2. Una franja con extremos variables

Fijemos $R\ge1$, y en $[-R,R]^2$ usemos dos tiempos físicos
$$
                  u=w_d x,\qquad v=d\lambda+w_d y,\qquad
                                  w_d=2\lambda d^{2/3}.
$$
Se supone $d\ge d_R$ con $d_R$ una constante suficientemente grande para que todas las duraciones estén entre $d\lambda/2$ y $2d\lambda$ y se pueda aplicar [63, §1] en la cubierta unitaria. Se permite también el dominio reducido a $(0,0)$ para **cualquier** $d\ge1$. Usamos $d$ columnas consecutivas a partir de un índice determinista. Se pueden trasladar todos los tiempos por un origen determinista.

Sea $H(x,y)$ la altura cruda de OSBD en esa caja, con perfil $G_{x,y}$ entre semilla y plano. Se permiten las convenciones de puntas de [61, §1] y perturbaciones de ambos tiempos de módulo a lo sumo $B\log(2+\ell)$ con $B$ fijo. Se dejan los argumentos nominales en el centro. Definimos
$$
          Q(x,y)=\frac{\max(0,H(x,y))-d g(\lambda)
                            -b_\lambda w_d(y-x)}{s_d},
                  \qquad b_\lambda\in\partial^+g(\lambda)
$$
con elección determinista. Sean $f_1,f_2$ perfiles semicontinuos superiores con máximos reales como en [29, §1], en las coordenadas de las puntas. Escribamos
$$
       M_Q=\sup_{x,y}(f_1(x)+Q(x,y)+f_2(y)),\qquad
       M_P=f_1\star P_d\star f_2 .
$$
Se toma el supremo porque las elecciones en la caja pueden romper la semicontinuidad. Para $H$ se permiten selecciones conjuntamente borelianas de las convenciones, perturbaciones y $G_{x,y}$, incluso según los relojes. Los supremos se toman en la compleción, como en [58, §5]. Las dos funciones de prueba $f_1,f_2$ son deterministas. Entonces, con constantes que pueden depender de $\nu,\gamma,R,B$,
$$
  \sup_z|\mathbb E(M_Q-z)_+-\mathbb E(M_P-z)_+|
                                          \le C\ell^{-\gamma},  \tag{4}
$$
$$
  \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|     \le C\ell^{-\gamma/2}.
                                                                    \tag{5}
$$
En (4) se incluye de nuevo la diferencia de medias y en (5) se puede usar la versión cruda. También se admite condicionar en datos con respecto a los cuales se mantiene la ley de los relojes y de la referencia, usando perfiles de prueba y umbrales medibles en esos datos. No se necesita independencia entre los dos perfiles. Si sus máximos aleatorios no son integrables, antes de promediar (4) se resta $(\max f_1+\max f_2-z)_+$ a los dos integrandos. La diferencia en cada prueba queda entonces dominada en módulo por la norma del núcleo correspondiente, sin tener que restar dos esperanzas infinitas.

Por ejemplo, fijado $f_1$, para cualquier lista finita de salidas $y_i$ en el dominio y umbrales $z_i$, las probabilidades de las restricciones simultáneas
$$
               \sup_x(f_1(x)+Q(x,y_i))\le z_i
                               \qquad\text{para todo }i
$$
y de sus análogas brownianas difieren en $\le C\ell^{-\gamma/2}$ sin depender de la longitud de la lista. Se usa $f_2(y_i)=-z_i$ y $-\infty$ en el resto, conservando el menor umbral en caso de repetición. Se trata de un perfil de prueba común a las salidas. La comparación no identifica directamente los rectángulos de distribución para varias entradas distintas.

## 3. Demostración de la comparación

Tomemos un grado fijo $N>\nu$ tan grande que
$$
             \frac{\max(\nu,1)}{2000(N+3)}<1/500-\gamma .
$$
Se usa [60, (1)] con parámetro de altura $N$ y por tanto [55] para $N+3$. Se tiene $\widetilde e_d\le C\ell^{-\gamma}$ para todas las alturas consideradas. En la ventana de §2, el reemplazo de $\mathcal Z_{d,\lambda}(v-u)$ por $d g(\lambda)+b_\lambda w_d(y-x)$ cuesta en unidades $s_d$ a lo sumo $C_R\ell^{-\gamma}$. Para $d<m_0$ los coeficientes originales son los de la tangente browniana por la extensión de [57, §1].

En altura $d\ge m_0$, se usa [55, (1)] en el intervalo de longitud $2R$ o en el punto, con ley real de visitas a todas las filas y el piso negativo de aquella nota. La comparación de [55] da la cota de (4) antes del cambio de centro. Aplicar piso cero al peso de visitas crudo en lugar de aquel piso cuesta en esperanza de la norma uniforme menos que cualquier potencia de $\ell^{-1}$, por [44, §2] y el tamaño polinómico del piso. Para pasar de las visitas a $H$ usamos [61, (1) y §6] en toda la ventana, con el piso cero aplicado a ambos. La esperanza del supremo de la diferencia normalizada es a lo sumo
$$
              C\log(2+\ell)/s_d=O(\ell^{-\gamma}).
$$
En efecto la prueba de momentos de [61, §6] sólo requiere aquí que filas y tiempos pertenezcan a una ventana polinómica y que la duración por fila sea comparable con $\ell$. En cada realización, maximizar contra los perfiles y tomar la parte positiva sobre un umbral son operaciones 1-Lipschitz. Queda (4) en ese rango, con todas las selecciones permitidas.

En altura $d<m_0$, se hace el mismo cambio de centro y la misma comparación con $H$ desde las visitas. Para estas últimas se aplica el acoplamiento de [44, (4)–(4a)] en el intervalo abarcador, de longitud $O_R(d\ell)$. El error uniforme en las unidades indicadas es, salvo fallo arbitrario,
$$
          C_A(d\ell^{31/100}+d^2\log(2+\ell))/s_d
                                      =O(\ell^{-\gamma}).
$$
En los fallos los supremos tienen momentos segundos a lo sumo polinómicos antes de maximizar contra perfiles, por la cuenta total y las oscilaciones de los movimientos en el intervalo abarcador. Por Cauchy–Schwarz el mismo error se obtiene en media. Esto concluye la prueba de (4). Los argumentos de condicionamiento usan los dos encierros gráficos de [61] para $H$, de modo que no exigen construir una ley condicional de la selección con propiedades adicionales.
Por [63, (1)], $M_P$ tiene densidad acotada uniformemente con constante según $R$. En el punto único para los $d$ menores que el umbral absoluto de [63] se proyectan todos los movimientos sobre la coordenada gaussiana $d^{-1/2}\sum_j (B_j(1)-B_j(0))$. Cada trayectoria de $P_d(0,0)$ recibe ese desplazamiento multiplicado por $d^{-1/3}$ y el residuo es independiente. Se añade así una constante fija para esos tamaños. Por [29, (4)] en los dos sentidos, el lado izquierdo de (5) es $\le C(u+\ell^{-\gamma}/u)$ para todo $u>0$. Basta $u=\ell^{-\gamma/2}$. En el acierto de [61] todos los pesos son positivos simultáneamente, de modo que (5) admite el cambio a los crudos, con costo menor que toda potencia prefijada.

## 4. Tasa puntual, momentos y transporte

Para $Y_d=P_d(0,0)$ se tiene [65, (1)]. Por tanto las distribuciones acumuladas de $Y_d,Z$ difieren uniformemente en $O(d^{-2/3})$. La misma cota vale en la prueba de (2), pues se puede restar $(0-v)_+$ al integrando y el módulo restante es $\le |x|$. También vale para los momentos de cualquier potencia positiva fija de cualquiera de las partes. Por (4)–(5) en el dominio puntual se deducen (1)–(2).

Todos los momentos fijos de $X_G,Y_d$ están acotados uniformemente. Para $Y_d$ basta [DOV, Teo. 2.5]. Para $X_G$ se usa [55, §1, parte 3] en el punto, [60, (1)] y [61, §6] con el mismo cambio de piso de §3. En alturas $d<m_0$ se usa el acoplamiento de §3 en el punto, con momentos de orden mayor para los fallos. Los costos polinómicos en los fallos se absorben eligiendo la potencia de excepción según el momento pedido. Las constantes son uniformes en el perfil, incluso para $d$ que no tiende a infinito.

Para probar la primera línea de (3), elijamos $\gamma<\gamma'<1/500$ y usemos (4) con $\gamma'$ para $X_G,Y_d$. Con signo menos se escribe $(-x-v)_+=(x+v)_+-(x+v)$ y se usa la cota de medias. Para $p=1$ esto basta. Para $p>1$ integramos los ensayos usando
$$
                    x_+^p=p(p-1)\int_0^\infty
                                      v^{p-2}(x-v)_+\,dv.
$$
Hasta $L=\ell^\eta$ con $\eta>0$ tan chico que $\eta(p-1)<\gamma'-\gamma$, el error es $O_p(L^{p-1}\ell^{-\gamma'})$. El resto es $O_q(L^{p-q})$ para cualquier $q>p$ por los momentos. Eligiendo $q$ grande se obtiene el error de (3) entre $X_G,Y_d$ y luego la comparación con $Z$ como al comienzo del apartado.

Para la segunda línea usamos el acoplamiento de cuantiles de dos leyes de funciones de distribución $F_1,F_2$. Su costo de potencia $p$ es a lo sumo
$$
               p\,2^{p-1}\int_{\mathbb R}
                            |v|^{p-1}|F_1(v)-F_2(v)|\,dv .
$$
En efecto la integral de $|v|^{p-1}$ entre dos puntos de distancia $a$ es mínima en el intervalo centrado en cero, donde vale $a^p/(p\,2^{p-1})$. La probabilidad de separar los dos cuantiles al nivel $v$ es $|F_1(v)-F_2(v)|$ usando el mismo uniforme. Para $X_G,Y_d$ se aplica (5) con $\gamma'$ hasta $|v|\le L=\ell^\eta$ con $\eta p<(\gamma'-\gamma)/2$ y se usan momentos suficientemente altos afuera. Para $Y_d,Z$ la integral vale $O_p(d^{-2/3})$ por [65, (1)], integrando por cada lado hacia la cola correspondiente. Por la desigualdad triangular en el integrando queda (3). Ninguna conclusión de momentos aquí elimina el piso cero en perfiles arbitrarios, como muestra [60, §3].

## 5. Centro por dos medias del plano de OSBD

Sea $m_d=\mathbb E Y_d$. Definamos para $V>0$
$$
 \begin{split}
    D_d(V)&=\mathbb E h_F(V,d)
                  -V-\sqrt V(2\sqrt d+d^{-1/6}m_d),\\
    A_d^F&=\lambda+2\sqrt\lambda+D_d(d\lambda)/d,\\
    B_d^F&=1+\lambda^{-1/2}
               +\frac{D_d(d\lambda+w_d)-D_d(d\lambda)}{w_d}.
 \end{split}
$$
Para todo $1\le d\le\ell^\nu$ se cumple
$$
     d|A_d^F-g(\lambda)|+w_d|B_d^F-b_\lambda|
                          \le C_{\nu,\gamma}s_d\ell^{-\gamma}.   \tag{6}
$$
El segundo sumando de la definición de $D_d$ junto con el tercero es el negativo de la media de la referencia cruda con deriva uno. Para $d\ge m_0$ se aplican [55, (3)–(4)] y [60, (1)]. El cambio de la media de visitas con piso cero a la del plano en ambas duraciones cuesta $O(\log(2+\ell))$ por [61, (1) y §6]. Para $1\le d<m_0$ se usan (4) y (4a) de [44] en ambas duraciones, que están entre $d\lambda$ y $3d\lambda$. La media de visitas con piso cero difiere de la de la referencia en $\le C(d\ell^{31/100}+d^2\log(2+\ell))$ por el argumento de §3. Se usa de nuevo [61] y el hecho de que [60, (1)] compara directamente con los coeficientes brownianos en estas alturas. Esto prueba (6).

En las estimaciones de esta nota se puede reemplazar $g(\lambda),b_\lambda$ por $A_d^F,B_d^F$ en los centros. Para (3) se puede repetir la prueba con las mismas cotas de momentos. En el campo de [59] se toma $\lambda=\ell$ y $d=\lfloor K\rfloor$, con lo que el cambio determinista del centro en unidades $\sigma$ es $O_{\mathcal C,\nu,\gamma}(\ell^{-\gamma})$ en todo compacto. La receta usa dos cajas finitas para cualquier altura y evita la elección de una pendiente de apoyo. En la ley puntual basta una caja, pues $d A_d^F=\mathbb E h_F(d\lambda,d)-s_d m_d$. Puede sustituirse ahí $m_d$ por $\mathbb E Z$ con error normalizado $O(d^{-2/3})$ por [65, (1)] y con las mismas cotas de (1)–(3), usando la densidad acotada de $Z$ para (1).
