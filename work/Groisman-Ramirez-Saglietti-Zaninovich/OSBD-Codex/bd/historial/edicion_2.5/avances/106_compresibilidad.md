# 106 · Ecuación de respuesta y compresibilidad estática

15 de diciembre de 2026, versión 1. BD bilateral clásico en $\mathbb Z$, relojes unitarios, equilibrio minimizante a pendiente $r$ en un compacto interior $K$. Usamos 001 v2 §§1–4, 007 v2 §§2–3, 013 v2 §1, 085 v1 §6 con 086 v1 §§2 y 13, 087 v1 §4 y 102–105 v1. Desarrollamos revisiones/browniano.md v1 §9.3 y revisiones/tasa_browniana.md (TB14). Antecedente de la aproximación exterior, ../eje/avances/356_tasa_de_potencia_para_el_perfil_y_la_varianza.md §§1–3 del 15 de diciembre. En el modelo presente la velocidad característica puede ser nula. Usamos el traslado espacial (747), sin dividir por esa velocidad.

## 1. Un coeficiente común

Sean $M_m(r)$ las masas de respuesta sin recorte de 102 para grupos de un sitio en $0,m$, sin premios. Hay $M_\infty(r)$ y $\kappa>0$ tales que para **todos** los grupos deterministas de 102 §1
$$
       |M-M_\infty(r)|\le C n^{-\kappa}.
 \tag{772}
$$
En efecto $m,2m$ y la potencia de dos más próxima por arriba a $m$ son tres distancias admisibles al parámetro común $n=m$ para $m\ge2$. En cada experimento el cociente de masas tras los recortes es $\lambda=(1+M+O(n^{-4}))/(1+O(n^{-4}))=1+M+O(n^{-4})$ por (749), (750) y (757). Por la primera de (763), reduciendo $\kappa$ si es necesario, las masas sin recorte difieren en a lo sumo $C m^{-\kappa}$. La suma sobre distancias diádicas converge con el mismo orden de resto. La comparación con la potencia de dos siguiente cubre toda distancia entera. Finalmente a parámetro $n$ se compara cualquier pareja de grupos con la simple a distancia $\lceil n\rceil$. La masa que se pasa al límite no depende de las constantes auxiliares del empalme.

Definimos
$$
                   \chi(r)=2M_\infty(r)-r^2 .
$$
Sean $X,Y$ los de (743). Para algún $0<d_0<1/6$ uniforme y toda función $\phi$ acotada y Lipschitz,
$$
 \begin{aligned}
 &\left|
  \int_{\mathbb R}\phi(t/\sqrt n)
           \mathbb E[(Y-t)^+-(X-t)^+]\,dt
         -\frac{\chi(r)}2\mathbb E\phi(X/\sqrt n)
             \right|\\
 &\hspace{30mm}
       \le C(\|\phi\|_\infty+\operatorname{Lip}(\phi))n^{-d_0}.
 \end{aligned}
 \tag{773}
$$
Para la prueba tomamos ambas normas del test acotadas por uno.

## 2. Proyección de la lectura

Sea $\Phi=\phi(X/\sqrt n)$. Bajo las dos medidas de (757) se puede reemplazar $\Phi$ por una misma función $\Phi_C$ del estado de índice cero, de módulo $\le1$, con coste en primera media $\le C n^{-1/6}$. Para construirla se suprimen los relojes de **toda la recta** durante la losa temporal de $U_C$, de largo $4S$ con $S=2^{j_+}\asymp n^{1/3}$. Se llevan las alturas de la cara inferior por espera hasta la superior y se usa desde allí el futuro conocido. El exterior contiene el perfil inferior con su ancla. Por tanto el test en esta lectura es una función del estado indicado.

Justifiquemos el coste sin condicionar estimaciones de conos en una celda seleccionada. El número de celdas candidatas es polinómico. Para todas ellas a la vez, los orígenes de los conos que desde las etiquetas llegan a la cara superior están en una caja polinómica salvo error menor que cualquier potencia inversa de $n$, por (562) y el corte de edad en 102 §5. En toda esa caja la ganancia en cada columna durante la losa es a lo sumo $C S$ salvo el mismo error. En efecto las listas hacia una columna se limitan a largo $C'S$ por (562), y la oscilación del perfil inferior en ese radio es $\le C''S$ por (72). Se aplican las cotas primero a celdas y columnas deterministas. El coste sigue siendo despreciable en (757) porque el volumen es polinómico y las densidades son $\le C(1+L)^2$. Fuera del fallo, por contracción del máximo ambas lecturas terminales cambian en $\le C S$, uniformemente en los premios, suficiente para la tesis.

La segunda cota de (763) aplicada a $\Phi_C$ y después esta aproximación dan
$$
               \mathsf M(\Phi)=\lambda\mathsf P(\Phi)
                                      +O(n^{-\kappa}+n^{-1/6}).
$$
Por Mecke, $\mathsf P(\Phi)=\mathbb E\Phi+O(n^{-1/3})$. Para verlo usemos la marca de separación en la imagen de (750). En el recorte de gradientes de 102 §5 las dos lecturas del fondo sin punto cambian en $\le C\log n$ al insertarla. La excepción en la medida de separación y el coste de restringir a $\mathcal V$ son $O(n^{-4})$. En la imagen completa la separación es única y la lectura ya tiene la ley ordinaria. Al restar la parte de separación se obtiene
$$
   \int_{\mathcal V}\mathbb E[H_k^\flat(u)\Phi]\,du
          = M_\infty(r)\mathbb E\Phi+O(n^{-\kappa}+n^{-1/6}),
 \tag{774}
$$
con la convención de suma sobre $k$.

Volvemos a (747) con $s=\sqrt n$. Primero se usa (755) para $z$ determinista. Se quitan las excepciones de volumen y filtros como en 104 §1.2, de coste $O(n^{-4})$ para este test. **Después** se sustituye $\phi((z+r)/\sqrt n)$ por $\Phi$, con error a lo sumo $C(L+|r|)/\sqrt n$ por (756) y la masa acotada. Por (774) y la corrección de área $r^2/2$ de (747), esto prueba (773). En particular la sustitución que requiere traslación de la ley de equilibrio precede a la multiplicación por un test que usa el perfil.


## 3. Varianza espacial y módulo del coeficiente

Para los gradientes estacionarios $\eta_i=h_{i-1}-h_i$ de media $r$ y $S_m^r=\sum_{i=1}^m(\eta_i-r)$ se tiene
$$
 \begin{aligned}
      \left|\frac1m\operatorname{Var}S_m^r-\chi(r)\right|
                         &\le C m^{-d_0},\\
       0<\chi_* \le\chi(r)&\le\chi^*<\infty,\qquad
                        \chi(-r)=\chi(r).
 \end{aligned}
 \tag{775}
$$
En las parejas simples, $\operatorname{Var}(X)=\operatorname{Var}S_m^r$ y $\operatorname{Var}(Y)=\operatorname{Var}S_{m+1}^r$. Como las medias son iguales, (747) y (772) dan para la diferencia de varianzas $2M_m(r)-r^2=\chi(r)+O(m^{-d_0})$. Se suma en $m$ usando (559) para las distancias iniciales. El techo de (775) es consecuencia de (559), el piso se sigue de (606) y la simetría de la reflexión de la regla y la ley minimizante.

La compresibilidad $\chi$ es localmente Hölder. Para dos pendientes a distancia $\delta\in(0,1/2)$ en el compacto, tomamos $m=\lfloor\delta^{-1}\rfloor$ y acoplamos los equilibrios en orden según 007 §§2–3. Las dos sumas centradas divididas por $\sqrt m$ difieren en primera norma en a lo sumo $2\delta\sqrt m$, por orden y medias, y tienen cuarta norma acotada por (559). Interpolación entre primera y cuarta norma y Cauchy dan diferencia de varianzas $\le C\delta^{1/6}$. Por (775),
$$
                |\chi(r)-\chi(r')|\le C_K |r-r'|^{d_0}.
 \tag{776}
$$
El exponente se puede mejorar con un corte. Para cada $\xi>0$ el reemplazo de los cuadrados por su truncación al nivel $m^{2\xi}$ cuesta $O_\xi(m^{-d_0})$ por (559). La función truncada tiene constante de Lipschitz $2m^\xi$. Equilibrando $m^{1/2+\xi}\delta$ con $m^{-d_0}$ se admite todo exponente menor que $2d_0/(1+2d_0)$.

También se identifica la suma simétrica de covarianzas. Para $m\ge2$ y $\gamma_j=\operatorname{Cov}(\eta_0,\eta_j)$, por estacionariedad y la diferencia entre varianzas consecutivas,
$$
      \left|\gamma_0+2\sum_{j=1}^m\gamma_j-\chi(r)\right|
                 =|2M_m(r)-r^2-\chi(r)|\le C m^{-d_0}.
 \tag{777}
$$
Se obtuvo convergencia de las sumas parciales sin usar sumabilidad absoluta ni una identificación de la curvatura en la vertical.
