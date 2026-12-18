# Diferencia a todos los órdenes de la malla

**15 de diciembre de 2026. Objetivo A.** Se extiende la resta de [368] a los términos con nodos malos, productos de pesos y vecinos. Para ello se acercan los pagos en la entrada a la banda antes de mover el perfil. La comparación se hace en la ley ordinaria. No hay que conservar una cota de regularidad en los ambientes de todas las fibras.

## 1. Dos intervalos que difieren en una punta

Usamos los datos de [340, §4] y [152, §1] en la raíz de $M$ filas deterministas de Poisson independientes de tasa uno y tiempo $M\lambda$, $\lambda\asymp\ell$, con
$$
 \ell<H\le\min(\ell^3,M\ell^{-c_2}),\quad
 \ell^{c_1}\le m\le H/4,\quad
 q_h=h/\ell,\quad B_h=1+\sqrt{q_h},\quad s_h=\sqrt\ell h^{1/3}.
$$
Los exponentes del grado y los márgenes son fijos. La frontera $f$ separa $A,J$ con al menos $m$ filas libres a cada lado y $\max J-f\le C_0H$. Los intervalos $A^+=A$, $A^-$ obtenido retirando las últimas $R$ filas de $A$ y $J$ son deterministas de tamaños en $[H/4,H]$. Suponemos $R\ge\ell$. Se mantienen los márgenes de proporción fija de la raíz, en particular en $k=f-m$ y $f+m$. Sean
$$
 \begin{gathered}
 b=\lceil\ell^\xi B_H\rceil,\quad b_0=\lceil\ell^\xi B_R\rceil,
 \qquad B=b+\lceil C(1+q_H)\rceil=o(s_M),\qquad \theta=b_0/b,\\
 2b\le d\ell^{-\eta},\qquad d\le s_m\ell^{-\eta},\qquad
          T_d=b s_H/d^2\le1,\qquad L_H=b^2/s_m ,
 \end{gathered}
$$
con $\eta,\xi>0$ fijos, $C$ suficientemente grande. Para cualquier entero fijo $n\ge1$ y todo $\epsilon>0$ se tiene
$$
 \boxed{\begin{aligned}
   &|\mathbb E(\delta(A^+,J)-\delta(A^-,J))|\\
   &\ \le C_{\epsilon,n}\ell^\epsilon\bigg[
        \theta T_d q_H (H^{-2/3}+1/s_H)
       +\theta L_H\big((d/s_m)^4+b/d+T_d^n\big)
       +q_H H^{-1/3}b/s_H\bigg].
 \end{aligned}}                                                    \tag{1}
$$
La convención de inviabilidad es la de [117]. El último término, el de duración, no recibe el factor $\theta$. La cota de la suma simple usa la diferencia con amplitud $b_0$ y no requiere [346].

## 2. Centrado de la punta en la entrada

Redondeamos los cargos $a^\pm,e$ de $A^\pm,J$ como en [340, §4], usando sus propias longitudes por $v(\lambda)=\lambda+2\sqrt\lambda-g(\lambda)$. Escribimos $D^\pm_k(s)$ para los costos con esas exigencias en el prefijo hasta $k$ con extremo $s$, y $C_k,F_k$ para el libre hasta allí y el sufijo. Afirmamos simultáneamente, salvo fallo de potencia arbitraria, que
$$
 C_k(s)+F_k(s)\ge L-50B
   \quad\Longrightarrow\quad
 |D^+_k(s)-D^-_k(s)-(a^+-a^-)|\le b_0 ,                          \tag{2}
$$
donde $L$ es el libre de la raíz. Las posiciones pueden ser elegidas después de ver todos los relojes.

En efecto la pendiente $\lambda_s=s/k$ tiene error relativo $\le K M^{-1/3}$ por [08, (2)], donde $K$ admite factores polilogarítmicos variables. Los óptimos restringidos de ambos problemas a ese extremo tienen déficit libre en ese prefijo $\le C' q_H+C_\alpha\ell^\alpha B_H$ por [340, (1)] con $\alpha>0$ arbitrariamente pequeño. Consideremos en cada uno los cortes antes y después del intervalo de $R$ filas de la punta que se añade. Para controlar su pendiente reoptimizamos por separado las dos partes del intervalo impuesto, manteniendo sus tres cortes. Éste es el paso que evita emplear $q_H$ como presupuesto local en el tramo de altura $R$.

Sea $h=|A^-|\asymp H$. En cualquiera de los dos problemas denotemos por $\mu_-$ y $\mu$ las pendientes en los tramos de $h$ y $R$ filas. La primera ya es comparable por el presupuesto inicial y [08, (2)] pues $q_H/(\sqrt\ell h)\le C\ell^{-3/2}$. Sea $a_1$ el déficit libre de la cadena después de reoptimizar libremente sólo el tramo de $h$ filas. El peso recuperado es el costo local de todas sus visitas, por sustitución entre los propios cortes. Ahora $|\mu_--\lambda_s|/\ell\le K h^{-1/3}+C\sqrt{a_1/(\sqrt\ell h)}$ por [08, (2)] en la cadena mejorada. Restando los centros de [340, (1)] y usando el módulo de $v$ de esa nota obtenemos
$$
 \begin{aligned}
   a_1&\le C q_R+C_\alpha K\ell^\alpha B_H+
                       C q_H\sqrt{a_1/(\sqrt\ell H)}\\
       &\le C q_R+C_\alpha K\ell^\alpha B_H+a_1/2+C'q_H\ell^{-3/2}.
 \end{aligned}
$$
Se usó $q_H H^{-1/3}\le B_H$ y $q_H\ell^{-3/2}\le B_H$ para $H\le\ell^3$. Como $B_H\le 1+\ell$ y $R\ge\ell$, resulta $a_1/(\sqrt\ell R)=o(1)$ para $\alpha<1/4$. Así $\mu$ es comparable por [08, (2)].

En el problema $+$ se reoptimiza ahora también el segundo tramo. En el problema $-$ ya era libre. El déficit $a_2$ después de estas operaciones cumple
$$
          a_2\le C_\alpha K\ell^\alpha B_H+
               C q_H\sqrt{a_2/(\sqrt\ell H)}
                + C q_R\sqrt{a_2/(\sqrt\ell R)} .
$$
En efecto ambos tramos tienen los mismos cortes y por [08, (2)] se miden sus errores de pendiente con $a_2$. En el caso $+$ se resta también el centro del costo local de las $R$ visitas y en el caso $-$ no hay cargo por ellas. Los términos con raíz se absorben igual que antes y dan $a_2\le C'_\alpha K\ell^\alpha B_H$. Se concluye en los dos problemas que
$$
 q_R |\mu-\lambda|/\ell
  \le C K q_R(R^{-1/3}+M^{-1/3})
           + C_\alpha K q_R\sqrt{\ell^\alpha B_H/(\sqrt\ell R)}
  \le C'_\alpha K\ell^\alpha B_R.
$$
Para el último término basta $\sqrt{B_H/\ell^{3/2}}\le C$.

Al imponer la punta dentro de los cortes del óptimo de $-$ obtenemos una cota superior de $D^+_k-D^-_k$ por el costo local de las $R$ visitas. Al liberarla en los cortes del óptimo de $+$ obtenemos la cota inferior por ese costo en los otros cortes. Ambos costos son $R v(\lambda)+O(C_\alpha K\ell^\alpha B_R)$ por [340, (1)]. Se usó esta estimación simultánea en la ventana de grado fijo de la raíz, con ambos lados de los cortes y compactos de pendientes ampliados. Tomando $\alpha<\xi/2$ y absorbiendo los redondeos se sigue (2).

## 3. Los dos pagos

Usamos [248, §2]. En todo tiempo de entrada $s$ ponemos
$$
 \begin{aligned}
 E^\pm(s)&=b+[D_k^\pm(s)-a^\pm]_b,\qquad
         [z]_a=\max(-a,\min(z,a)),\\
 \bar E^-(s)&=E^-(s),\qquad
 \bar E^+(s)=E^-(s)+[E^+(s)-E^-(s)]_{b_0}.
 \end{aligned}
$$
Se usan los topes incluso en inviabilidad. Son enteros en $[0,2b]$ legibles hasta $k$. Por (2) y la contracción al truncar, $\bar E^+=E^+$ en todos los cortes ensayados en (2). Propagamos los dos pagos modificados por la banda libre. Para $u(s,t)=C_f(t)-C_k(s)-L_{k+1:f}(s,t)$ denotamos por
$$
             g^\pm(t)=\min_{s\le t}\{u(s,t)+\bar E^\pm(s)\}-b
$$
los desplazamientos. Su módulo es $\le b$ y **en toda realización**
$$
                        |g^+(t)-g^-(t)|\le b_0 .                  \tag{3}
$$
En un corte relevante $t$, esto es $C_f(t)+F_f(t)\ge L-20b$, los minimizadores de la propagación con pago original o modificado tienen $u(s,t)\le2b$, comparando con una opción libre. Luego cumplen la premisa de (2). Así el uso de $\bar E^+$ no altera el valor allí y, por [248, (3)] con [340, §4], los desplazamientos coinciden allí con los costos reales menos sus cargos. El enunciado de [248, (2)] para cada problema se usa además para descartar óptimos con requisitos que no sean relevantes, como en [248, §3, punto 1].

Las aplicaciones de [124, §5] y [125] se conservan para estos pagos. Los relojes hasta $k$ son invariantes en toda fibra buena de [125, §3], por lo que los dos pagos de entrada son comunes en todos los tiempos. Por [124] con tope $2b$, ambos $g$ son invariantes en la fibra y constantes en cualquier intervalo donde la brecha duplicada exceda $2b$. Se puede usar la misma malla y la misma noción de nodo bueno, con los mismos indicadores $\beta_j$ de [156, §2]. El funcional $\Phi$ de [126, §2] se toma común para los requisitos $\varnothing,J$ en la derecha con cargos $0,e$. La lectura $2\Phi(C_f)$ es $D_J-e$ en la regularidad. El suceso $\mathcal E$ de [126, §2] detecta cualquier cambio de $\Phi$ ante dos perturbaciones del perfil de módulo $\le b$. Sus cotas aquí son, con $\mathcal Z$ la existencia de un nodo malo cuyo intervalo contiene un corte relevante,
$$
  \Pr(\mathcal E)\le K b/s_m,\qquad
  \Pr(\mathcal Z\cap\mathcal E)\le K(b/s_m)(d/s_m)^4              \tag{4}
$$
por [130, §6] y [340, §4]. Ambos sucesos se definen sobre la misma raíz original.

## 4. Diferencias de pesos y de lecturas

Escribimos $W_j^\pm$ para [125, (3)] con $g^\pm(x_j)$. A todo orden entero fijo $p\ge1$,
$$
  |W_j^+-W_j^-|\le K b_0/d,\qquad
 \mathbb E\left|\sum_{j\in I}(W_j^+-W_j^-)\right|^{2p}
                   \le K_p |I|^p (b_0/d)^{2p}                     \tag{5}
$$
para todo conjunto determinista no vacío de índices. En el soporte de cualquiera de los dos términos se tiene $|a_j-n_j/2|\le3Qd$, en la notación de [125]. Los cocientes sucesivos de masas de la binomial difieren de uno en $\le K/d$ y las masas relativas al índice inicial se mantienen acotadas para cambios de índice de módulo $\le b$. Con el módulo $1/(Qd)$ de $\psi$ esto da (5) para un peso por (3). En el cálculo de momentos por paridades de [125, §3] cada diferencia tiene media condicional de potencia arbitrariamente pequeña y las demás a distancia al menos dos son invariantes en su tubo. Se usa el nuevo tope en los productos sin índices simples. Esto prueba (5).

Para $j\ge0$ denotamos por $S_j^\pm$ las sumas sin vecinos de [156, §2] y usamos tildes para las sumas seleccionadas de esa sección, con las mismas particiones, filtros y selectores para ambos signos. Para $0\le j\le n$, simultáneamente en los intervalos $I$ y las selecciones, salvo fallo arbitrario,
$$
 \begin{aligned}
       |\widetilde S_j^\pm(I)|&\le C_{\alpha,n}\ell^\alpha T_d^j,\\
       |\widetilde S_j^+(I)-\widetilde S_j^-(I)|
                    &\le C_{\alpha,n}\ell^\alpha\theta T_d^j .
 \end{aligned}                                                      \tag{6}
$$
La primera cota es [156, (2)]. Para la segunda reemplazamos cada peso en la suma filtrada por
$$
                 W_i^-+u\,(W_i^+-W_i^-)/\theta,\qquad 0\le u\le1.
$$
Para cualquier $u$ fijo se dispone de los mismos topes de peso, suma simple y suma de cuadrados por (5), [125, (5)] y el argumento de [156, §2]. En particular primero se controla cada segmento con los filtros deterministas antes de sumar sobre las celdas seleccionadas. Se aplica la inducción determinista de [156, §2] para el polinomio de grado a lo sumo $j$ resultante en $j+1$ puntos fijos distintos de $[0,1]$. Su derivada en ese intervalo está acotada por la misma cantidad a constante dependiente de $j$, por interpolación. Se compara $u=0$ con $u=\theta$. Para $j=0$ la diferencia es cero.

En las medias auxiliares $\Psi_j^\pm$ de [125, §2] acoplamos las modificaciones de cada intervalo. Para cada cuenta final menor que la original retenemos el comienzo de una misma permutación uniforme de los puntos antiguos. Para aumentarla anexamos el comienzo de una lista independiente de uniformes. Entre intervalos se usan auxiliares independientes. Con cuentas viables, los dos conjuntos finales en cada intervalo son anidados. La diferencia de los perfiles dentro del intervalo es por ello monótona entre las diferencias en los nodos. En un mismo segmento inicial modificado con los dos signos, esas diferencias son de módulo $\le b_0$ por (3). También se cumple al comparar los perfiles finales con todos los nodos modificados en ambos signos. Por el módulo de $\Phi$ respecto de la norma uniforme, en la regularidad
$$
          |\Psi_j^+-\Psi_j^-|\le b_0,\qquad
            |\Delta_j^+-\Delta_j^-|\le2b_0,\qquad
                    \Delta_j^\pm=\Psi_{j-1}^\pm-\Psi_j^\pm.        \tag{7}
$$
Se conserva además la detección de [156, §4]. Cualquier $\Delta_j^\pm\ne0$ requiere $\mathcal E$ y un corte relevante en $I_j$, acoplando las modificaciones con y sin ese nodo idénticamente fuera de $I_j$. Hay a lo sumo $\ell^{\alpha'}$ índices con tales cortes para todo $\alpha'>0$ salvo fallo arbitrario. Si también $1-\beta_j\ne0$, se exige $\mathcal Z$ por la elección de $Q$.

## 5. Resta de las dos expansiones

En la regularidad de las comparaciones,
$$
   \delta(A^\pm,J)/2=\Phi(C_f)-\Phi(C_f-g^\pm).
$$
Según [126, §3], fuera de $\mathcal Z\cap\mathcal E$ la última lectura coincide con $\Psi_N^\pm$ por constancia de los desplazamientos en los intervalos buenos o por la detección a derecha. Al restar los dos errores la amplitud es $\le2b_0$ por (3) y (7). Pagando (4), el costo al sustituir la mitad de la media de la diferencia en (1) por $R_0^+-R_0^-$ es $\le K\theta L_H(d/s_m)^4$, donde
$$
             R_j^\pm=\mathbb E\sum_k S_j^\pm(k+2:)\Delta_k^\pm .
$$
El índice $k$ en estas sumas recorre nodos. Las excepciones de potencia arbitraria se omiten en las cotas de media que siguen.

Usamos [156, (3)–(4)] por separado para cada signo. Se pueden insertar las mismas selecciones en todas las lecturas allí listadas, incluida la que lleva $1-\beta_k$. La prueba exige que los filtros se mantengan en las fibras buenas y que al faltar el selector del nodo no pueda cambiar la lectura al moverlo. Aquí se aplican [152, §2] y la invariancia de §3, con los márgenes extendidos en [340, §4]. Los dos funcionales usan el mismo corredor de cortes relevantes. Por (6) y (7), tras la selección se tiene
$$
 \left|\widetilde S_j^+(k+2:)\Delta_k^+
              -\widetilde S_j^-(k+2:)\Delta_k^-\right|
                  \le C_{\alpha,n}\ell^\alpha b_0 T_d^j .
$$
Basta expandir la diferencia de productos y usar $|\Delta_k^\pm|\le 2b$. La cuenta de índices de §4 y (4) dan, para $0\le j\le n$ y pérdidas auxiliares pequeñas, los precios siguientes.

* Para $R_j^+-R_j^-$ se obtiene $C_{\alpha,n}\ell^\alpha\theta T_d^j L_H$.
* En la misma diferencia con el factor común $1-\beta_k$ dentro de la suma el precio lleva además $(d/s_m)^4$.
* Para la diferencia de los dos términos de vecino en [156, (6)], los que llevan $S_j(k+3:)W_{k+1}\Delta_k$, el primer precio lleva además $b/d$. En efecto $|W_{k+1}^\pm|\le K b/d$ y su diferencia cuesta $K b_0/d$ por (5). Sólo se selecciona la suma desde $k+3$.

En la parte con $\beta_k$ se usa en cada signo la identidad [156, (6)] antes de poner selectores. Al iterar $n$ veces y restar, los tres precios anteriores, la sustitución inicial y $T_d\le1$ dan el segundo término de (1). Queda la combinación alternada de las diferencias
$$
                   \mathbb E[(S_j^+-S_j^-)\Phi(C_f)],
                        \qquad 1\le j\le n .
$$
Por [156, (3)–(4)] se retiran las constantes en la lectura con error arbitrario. Para el residuo de [155, (1)] con [340, §3] se usan (6) y el truncamiento del test seleccionado al propio tope, conservando las lecturas hasta $f$ y desde $\max J+1$. Esto da el precio
$$
        C_{\alpha,n}\ell^\alpha\theta T_d^j q_H(H^{-2/3}+1/s_H).
$$
Para el producto con la duración centrada se paga cada signo por separado mediante [156, (7)] con $Q_H=1$ y $|p'(\lambda)|w_H\le C q_H H^{-1/3}$. La prueba de esa nota sólo utiliza el tope $b$, la identidad de cambio de un nodo y las lecturas libres a la derecha con el mismo último cruce. Da $C_{\alpha,n}\ell^\alpha T_d^{j-1} q_H H^{-1/3} b/s_H$. Las uniones y la cantidad de términos tienen grado fijo al fijar $n$. Tomando las pérdidas menores que $\epsilon$ y absorbiendo las excepciones por los momentos del total de marcas y los topes polinómicos obtenemos (1). $\square$
