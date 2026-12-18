# Máximo de la corriente frente a pagos a tiempos arbitrarios

**15 de diciembre de 2026. Objetivo B.** Conservamos la curvatura del máximo suavizado durante el intercambio. Su costo se absorbe al variar la tasa de varianza de un proceso auxiliar.

## 1. Resultado

En el equilibrio ordinario de precio $r(c)$, $M=c^{-1/2}$ grande, escribamos $j=v(r(c))$, $K=\lceil(\log M)^{500}\rceil$ y $Y(t)=h_x(t)-h_x(0)-jt$ en una fila fija. Sean $0=t_0<t_1<\cdots<t_m=S$ tiempos físicos arbitrarios y $g_i\in\mathbb R\cup\{-\infty\}$ pagos, al menos uno finito, todos deterministas. Si $B$ es browniano estándar,
$$
 \boxed{\begin{aligned}
  &\left|\mathbb E\max_i\{Y(t_i)+g_i\}
             -\mathbb E\max_i\{B(t_i)+g_i\}\right|\\
  &\hspace{9mm}\le C\left(M\log(m+2)+\sqrt S\,K^{1500}/M\right)
                                  +m S\,\mathcal E .
 \end{aligned}}                                                    \tag{1}
$$
Aquí $\mathcal E=C\exp[-d(\log M)^{101}]$ con constantes positivas que pueden cambiar. En particular el último error se absorbe para $m,S$ de crecimiento polinómico en $M$ con exponente fijo. No hay dependencia del rango de los pagos ni de la separación mínima de los tiempos. Se puede trasladar la fila y el tiempo inicial y restar a cada proceso su propio valor en otra época fija del intervalo, pues éste tiene media cero. La prueba se apoya en [363, (2)].

## 2. La suma de las derivadas mixtas

Tomemos $a=(x,t)$ y $\mathcal B$ como en [277, §1] con lecturas anteriores a $t$, y $h$ las alturas en esas coordenadas y en $a$. Dados coeficientes deterministas no negativos $d_k$, $k\in\{a\}\cup\mathcal B$, con suma positiva, consideramos
$$
 \begin{aligned}
 \beta&=M^{-1},\qquad F(h)=\beta^{-1}\log\sum_k d_k e^{\beta h_k},
       &P_k&=\partial_k F=\frac{d_k e^{\beta h_k}}{\sum_l d_l e^{\beta h_l}},\\
 \phi(h)&=F(h+e_a)-F(h),&\Psi_b(h)&=P_a(h)P_b(h).
 \end{aligned}
$$
Los pesos $\Psi_b$ satisfacen [363, (1)] con $C_0=4$. Además $0\le\phi\le1$, $\phi$ es invariante por traslación y
$$
 \partial_b\phi(h)=-\beta\int_0^1\Psi_b(h+v e_a)\,dv,\qquad
               F_{aa}(h)=\beta\sum_{b\in\mathcal B}\Psi_b(h).
                                                                    \tag{2}
$$
Se incluyen coeficientes nulos, aun si una de las dos clases tiene peso total cero.

Para $f_a=1+\eta_x(t)^+$ afirmamos
$$
 \begin{aligned}
  0&\le\mathbb E\left[\sum_{l=0}^{f_a-1}\phi(h+l e_a)-j\phi(h)\right]\\
   &\le C(K^{1500}/M)\,\mathbb E F_{aa}(h)
                              +|\mathcal B|\,\mathcal E .           \tag{3}
 \end{aligned}
$$
Aplicamos [277, §§2–4] hasta antes de sustituir las derivadas por sus cotas uniformes. La identidad de los bordes es la misma por acotación e invariancia, y la variación tiene el signo indicado por (2).

Para hacer preciso el cobro local, en una arista $i,i+1$ sea $J=f_i+f_{i+1}$ en las alturas previas a las marcas. Todas las configuraciones donde se evalúa $\phi$ en los dos recorridos de [277, §3] están a distancia $\le C J$ en norma uniforme de la lectura $h$ del fondo ordinario. En efecto una marca simple cambia cada coordenada en a lo sumo su actividad, por contracción. En orden $i+1,i$ se tiene el máximo de las dos respuestas simples. En orden $i,i+1$, el incremento en $i+1$ respecto del fondo es a lo sumo $f_{i+1}+f_i$, por la regla de máximo en esa misma marca. Las capas sumadas se mantienen entre los extremos de las respuestas y las coordenadas ya retiradas no cambian.

En cada nivel se cambia una a una cada coordenada $b$ activa en el mismo sentido entre $C_b(z)$ y $Q_b(z)$ de aquella prueba. La suma de las distancias para esa coordenada es $D_{ab}$. Las lecturas intermedias también están a distancia $\le C J$. Si $J\le K$, por (2) y la desigualdad de cocientes de los pesos, válida también para argumentos reales, cada unidad cuesta $\le C\beta\Psi_b(h)$. Para $J>K$ basta $\beta$ por unidad. El costo total de esa cola por $b$ es $\le C\beta e^{-dK}$ por [275, (2)] ya que $D_{ab}\le J^2$ y requiere $X_a>0,\ d_b>d_a$ en su notación. La integración para $b$ termina en la época propia de $b$. Por la primera cota de [363, (2)] el costo completo por $b$ en las aristas es
$$
          \le C\beta(K^{1500}/M)\mathbb E\Psi_b(h)+\mathcal E .
$$

Cuando se pasa la lectura $b$ en [277, §4] la respuesta de la marca correspondiente en cada coordenada es a lo sumo $f_b$. En las dos lecturas de cada capa las posiciones están a distancia $\le f_b$ de $h$ y la suma de desplazamientos cobrable es $\le f_b(f_b-1)/2$. Cortando en $f_b=K$ y aplicando la segunda cota de [363, (2)] y la cola de [269, (2)] se obtiene el mismo costo. Sumamos sobre $b$ usando (2). Esto prueba (3) con el promedio de la segunda derivada.

## 3. Elección de las dos varianzas

Para $\gamma>0$ completamos después de $t$ la trayectoria centrada con incrementos independientes de $\sqrt\gamma B$. Más precisamente, con $t_{i-1}<t<t_i$ el vector en que se evalúa el máximo tiene coordenadas
$$
 \begin{cases}
      h_x(t_k)-j t_k+g_k,&k<i,\\
      h_x(t)-jt+\sqrt\gamma(B(t_k)-B(t))+g_k,&k\ge i.
 \end{cases}
$$
Se aplica el máximo suavizado $\beta^{-1}\log\sum_k\exp(\beta\,\cdot)$ y al resultado se resta $h_x(0)$. Con los incrementos futuros fijos, antes de esa resta se obtiene exactamente un $F$ de §2, agrupando los coeficientes de todas las lecturas futuras en $d_a$. Las otras lecturas son las de $t_0,\ldots,t_{i-1}$. El browniano es independiente de **todo** el equilibrio y sus relojes.

La derivada de la esperanza respecto de $t$ en el intervalo, en sentido integrado, es
$$
       \mathbb E\left[
         \sum_{l=0}^{f_a-1}\phi(h+l e_a)
                          -j F_a(h)-\frac\gamma2 F_{aa}(h)\right].   \tag{4}
$$
En efecto el primer término es la compensación de las marcas de la fila, como en [278, §3]. Para los otros dos términos se fija el argumento de altura sin centrar y se promedia el primer incremento normal posterior, de varianza $\gamma(t_i-t)$, común a las lecturas futuras, dejando iguales los incrementos siguientes. La traslación $-jt$ y la derivación del núcleo gaussiano dan los términos escritos. El promedio en el ruido precede a esta derivación. Las derivadas espaciales de primer y segundo orden son acotadas, los aumentos por marcas son integrables y la función crece a lo sumo linealmente en las alturas finitas para pagos dados. Esta cuenta justifica la integración por tramos también hasta los cortes por continuidad de la esperanza, pues no hay marcas en ellos casi seguramente. Puede anclarse la altura en cero para este cálculo, ya que la resta exterior conserva todas las diferencias. Para (3) se usa la lectura desde un ancla anterior como en [277].

Por (2) al trasladar en $e_a$ una distancia entre cero y uno, $F_{aa}$ cambia por un factor entre $e^{-4/M}$ y $e^{4/M}$, con ceros conservados. Así
$$
       j(\phi-F_a)=(j/2+O(M^{-1}))F_{aa}.
$$
Por (3) condicionado en el ruido y $F_{aa}\ge0$, con una constante absoluta suficientemente grande, tomando
$$
                  \gamma_\pm=j\pm C_*K^{1500}/M
$$
la derivada (4) es $\le m\mathcal E$ para $\gamma_+$ y $\ge-m\mathcal E$ para $\gamma_-$. Ambas tasas son positivas para $M$ grande. Al integrar se acota la esperanza del máximo suavizado de la corriente por las dos brownianas con esos errores acumulados. Los máximos exactos y los suavizados difieren a lo sumo en $\beta^{-1}\log(m+1)$. Por $j=1+O(1/M)$ de [208, (4)], el costo de pasar de cada tasa a uno usando el mismo browniano es a lo sumo
$$
          |\sqrt{\gamma_\pm}-1|\,\mathbb E\sup_{0\le u\le S}|B(u)|
                              \le C \sqrt S\,K^{1500}/M .
$$
Esto prueba (1). $\square$
