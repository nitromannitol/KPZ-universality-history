# Dos grupos izquierdos en una malla común

**15 de diciembre de 2026. Objetivo A.** Restamos las expansiones en la raíz determinista para medir por separado la contribución de las últimas visitas. Sólo se requiere mejorar el cobro de la suma simple. En ella usamos el precio de soporte de [367] y una amplitud que corresponde al grupo añadido.

## 1. La diferencia que hay que estimar

En las condiciones de [367, §1] ponemos
$$
 \begin{aligned}
  &q_H=H/\ell,\quad Q_H=\min(1,q_H),\qquad
     P_R=\min(1,q_H(R/H)^{1/3}),\\
  &s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\qquad
                 b_0=\lceil\ell^\xi\rceil,\qquad 0<\xi<1/100 .
 \end{aligned}
$$
Si $H\le\ell$ usamos $b=B=b_0$ y todos los cargos nulos. Para $H>\ell$ tomamos $b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil$, $B=b+\lceil C(1+q_H)\rceil$ con $C$ suficientemente grande, los cargos de [126, §4] y la precisión de §2. Tomamos los dos pasos $d,e$ con las condiciones de [336, §1], en particular para algún $\eta>0$
$$
        \sqrt\ell\,\ell^\eta\le\min(d,e),\quad
        B\le\ell^{-\eta}\min(d,e),\quad
                 \max(d,e)\le s_m\ell^{-\eta}.
$$
Usamos
$$
 \begin{aligned}
      T_d&=b s_H/d^2\le1,\qquad T'_e=s_H/e^2,\qquad
      L_H=b^2Q_H^2/s_m,\qquad W_H=q_H Q_H H^{-1/3}b/s_H,\\
      \mathcal W&=W_H T_d+q_H H^{-1/3}
            \bigg[\frac b{s_m}
              \big\{(d/s_m)^4+(e/s_m)^4+T_d+T'_e\big\}\\
           &\hspace{43mm} +T'_e q_H(H^{-2/3}+1/s_H)
                                 +q_H H^{-1/3}/s_H\bigg].
 \end{aligned}
$$
Para todo entero fijo $n\ge2$ y $\epsilon>0$, con los costos y el signo de [117],
$$
 \boxed{\begin{aligned}
  &|\mathbb E\{\delta(A,J)-\delta(A^-,J)\}|\\
  &\quad\le C_{\epsilon,n}\ell^\epsilon\bigg[
      q_H\frac{b_0}{b}T_d\frac d{s_m}\big(P_R H^{-2/3}+1/s_H\big)\\
  &\qquad\quad + q_H T_d^2(Q_H H^{-2/3}+1/s_H)\\
  &\qquad\quad +L_H\big((d/s_m)^4+b/d+T_d^n\big)
                                      +\mathcal W\bigg].
 \end{aligned}}                                                    \tag{1}
$$
En la ley original el lado izquierdo es el módulo de la media de $\delta(A\setminus A^-,J\mid A^-)$ por [117]. La prueba mantiene la misma raíz y no condiciona en las omisiones.

## 2. Cargos y selección

En $H>\ell$ tomamos el mismo cargo $a$ para $A^-$ y $A$, redondeando $|A^-|v_2(\lambda)$ y el cargo de $J$ por su propia longitud. Las diferencias con los cargos por separado son $O(1)$ por $R\le\ell$ y $v_2=O(1/\ell)$. Por [138, §1] aplicado con pérdida menor que $\xi$ se verifican los mismos requisitos de [126, §1], también el de la frontera tras la banda libre. En la aplicación recíproca de [336] sigue el mismo ajuste $O(1)$ y se cubre con la misma holgura. En $H\le\ell$ se conservan los datos de [136]. Todos los desplazamientos de los grupos vacíos son cero.

Denotamos por $g^+=[C-C^+-a]_b$, $g^-=[C-C^--a]_b$ los desplazamientos en las primeras $f$ filas. Usamos las mismas particiones, indicadores de bondad, malla, $Q$ polilogarítmico, selectores y constantes de los corredores. Sea $W_j(g)$ el peso de [125, (3)] calculado con el valor en el nodo $j$ de la regla interior $g$. Para efectuar el cálculo de [156, §§2–3] usamos las particiones y la selección de [367], con $p_0=\max J-f+m$. Para $H>\ell$ se justifica como para $H\le\ell$ por [152, §2] con $p_0\asymp H$, según [367, §2]. El precio de $m$ satisface $m\le\ell^{6/5}$ y $m^3/H\ge\ell^{13/20}$. La invariancia de los indicadores en las fibras de cada índice admisible de una misma partición usa sólo la frontera $f$, los puntos de división exteriores al intervalo del nodo y los relojes de la cola. Las tres propiedades de [152, §2] bastan para todas las sustituciones de [156, (4)] como en [348, §5]. En particular al estimar un producto con la duración por [349] en el primer orden utilizamos la suma original, antes de seleccionar.

## 3. El peso de la suma simple

Para cualquier sumando seleccionado de orden uno, con los filtros deterministas y los indicadores $e_j^\circ$ de su partición, escribamos
$$
        U=\sum_{j\ \mathrm{admitido}} e_j^\circ
                         \{W_j(g^+)-W_j(g^-)\}.
$$
La suma puede restringirse a un intervalo de índices. Para cualquier $\alpha>0$ y las pérdidas de excepción arbitrarias del cálculo,
$$
 \begin{aligned}
           \Pr(U\ne0)&\le C_\alpha\ell^\alpha P_R ,\\
                  |U|&\le C_\alpha\ell^\alpha
                        \left(\frac{b_0}{b} T_d\frac d{s_m}+T_d^2\right)
                                  \quad\text{salvo fallo arbitrario}.
 \end{aligned}                                                     \tag{2}
$$
En efecto si $C^-(x_j)=C^+(x_j)$ los dos pagos son iguales y se cancela exactamente el peso por la fórmula de [125]. El primer renglón es [367, (1)].

Para el segundo, en el corredor ampliado usamos la regla
$$
                 g^\circ(z)=[g^+(z)-g^-(z)]_{b_0}.
$$
En la regularidad de [367, (2)] el recorte por $b_0$ no actúa en los nodos ensayados, ya que la truncación de cada desplazamiento en $[-b,b]$ es 1-Lipschitz. Usamos aquí ambos cargos iguales. Aun fuera de esa regularidad, la regla tiene módulo $\le b_0$, en todos los puntos es común en las fibras buenas de [125, §3] y es constante en cada intervalo donde $C-B_f>B$, en la notación de [124]. En efecto ambas reglas originales son funciones enteras de los déficits a tope $B$ y se aplica [124, §5]. Estas propiedades se usan con la definición recortada en todo el corredor, para cada nivel de [338], sin consultar la selección. La condición $B\le d\ell^{-\eta}$ permite la variante de [338, §1] con tope de déficit mayor que $2b_0$.

En los nodos interiores por [338, (3)], salvo fallo arbitrario,
$$
          W_j(g^+)-W_j(g^-)=W_j(g^\circ)+O(K b^2/d^2).
$$
La parte lineal tiene el mismo indicador de bondad y el mismo factor de curvatura discreta en los tres pesos. Por [156, §2] y la cardinalidad de las celdas seleccionadas el costo acumulado del error cuadrático es $\le C_\alpha\ell^\alpha T_d^2$, usando $w_H/d^2\ge1$. Para la suma de $W_j(g^\circ)$ aplicamos [346, (6)] con amplitud $b_0$, pues se conservan los márgenes. Las restricciones deterministas en cada celda dejan un número acotado de intervalos consecutivos, como en [338, §5]. El número de celdas tiene la cota de potencia arbitrariamente pequeña simultánea. El costo, salvo pérdidas arbitrarias, es
$$
                    \frac{b_0s_H}{d^2}
                      \left(\frac d{s_m}+\frac{b_0s_H}{d^2}\right).
$$
Se obtiene (2). Es importante conservar el peso original $U$ al aplicar la cota de soporte. La expansión lineal sólo se usó para su tope.

## 4. Sustituir en la media

En cada una de las dos expansiones de [156, §4] se pagan por separado los restos de [156, (5)–(6)] y la comparación inicial con el desplazamiento exacto. Cuestan en total, con las pérdidas de (1),
$$
                     C L_H\big((d/s_m)^4+b/d+T_d^n\big).
$$
En $H\le\ell$ se usan los sucesos de [136, §3] para cada una, y en $H>\ell$ los de [130, §6]. El cargo $e_1$ de $J$ y la lectura $2\Psi_0=D_J-e_1$ en la regularidad son los mismos, por [126, (4)]. Como en [156, §6] se retiran los términos constantes por (3)–(4) de esa nota. Se extrae la duración centrada con su coeficiente $\kappa_{\sqrt\lambda}p'(\lambda)$ de [348, (1)]. Su producto en orden uno se estima separadamente por [349, (1)] y a partir del segundo orden por [156, (7)]. Da precisamente el costo $\mathcal W$ de [350, (4)] hasta constante.

Resta el producto con la lectura
$$
           D_J-\mathbb E D_J
              -\kappa_{\sqrt\lambda}p'(\lambda)(V_J-\mathbb E V_J).
$$
Para el primer orden el coeficiente de $S_1\Psi_0$ es idéntico en las dos expansiones, por [156, (6)] a $r=0$. Se resta antes de acotar y se inserta en ambas la misma combinación de sumas seleccionadas de §3, por [156, (4)]. Para cada $U$ recortamos al tope del segundo renglón de (2) y dividimos por ese tope. Resulta un test de módulo $\le1$ que sólo lee hasta $f$ y desde $\max J+m+1$, con probabilidad de soporte acotada por el primer renglón de (2). En particular cumple ambos márgenes para [348, (1)] con $|J|\asymp H$. Aplicando esa estimación y $P_R\le Q_H$ se obtienen los dos primeros costos de (1). El recorte se hace a la función original, conservando su información. El error en media se absorbe por los momentos polinómicos, sin insertar sucesos de regularidad en el test.

Para las sumas de órdenes mayores se puede estimar por separado cada problema como en [350, §3]. Se usa [156, (2)] con $T_d^j\le T_d^2$ y la cota de soporte $C_\alpha\ell^\alpha Q_H$ de [348, §5] para $H\le\ell$, o uno en los otros tamaños. Aplicando de nuevo [348, (1)] basta el segundo costo de (1). Se eligen las pérdidas intermedias suficientemente pequeñas y los órdenes de fallo suficientemente grandes para los filtros y las uniones, en cantidad polinómica a $n$ fijo. Queda probado (1). $\square$
