# Coincidencia local de incrementos en las celdas activas

**13 de diciembre de 2026.** Una suma directa de errores de amplitud de las piezas de [83] no da una potencia decreciente. El problema para probar simultáneamente varias cajas con [29, (1)] es que los datos de la derecha y de la izquierda están emparejados. Controlamos cuándo se pueden unificar los incrementos por la izquierda en las regiones donde ese emparejamiento importa.

## 1. Marcas y rama común

Tomemos un paso interior de [83, (6)] y las notaciones de [83, (1), (7)–(8)]. Sea
$$
 (x_i,y_i)\in[-Lw_m,Lw_m]^2,\qquad 1\le i\le D
$$
una lista determinista. Escribamos $F_i=F_{x_i}$, $G_i=G_{y_i}$, $b_i=b_{x_i,y_i}$. Aquí $F_i$ es continuo y $G_i$ semicontinuo superior. Tomemos el conjunto compacto no vacío
$$
        E_i=\{v\in I:F_i(v)+G_i(v)\ge b_i-L^4s_d\}.
$$
Cubramos $I$ por celdas cerradas consecutivas $J$ de longitud $a_0=L^3w_d$, salvo un posible último resto de longitud menor. Usamos sus puntos medios $z=z_J$ y las ampliaciones $J^+=\{v\in I:\operatorname{dist}(v,J)\le2a_0\}$. Marcamos $i$ en $J$ si $E_i$ corta $J^+$. Todo esto se determina en las dos bandas exteriores sin leer la pieza a sustituir.

Para todo $\eta>0$ suficientemente chico hay un evento $\mathcal C$, medible en esas bandas exteriores, tal que
$$
 \begin{split}
   \Pr(\mathcal C^c)&\le C D H^{-1/2+1/100},\\
   \text{en }\mathcal C,\quad
   i,j\text{ marcados en }J&\ \Longrightarrow\
                  F_i-F_j\text{ es constante sobre }J.
 \end{split}                                                       \tag{1}
$$
Se puede tomar para $\mathcal C$ el evento de la segunda línea. Es medible por [29, §1], las pruebas de marca en cerrados y la continuidad de los $F_i$. La probabilidad incluye la selección de las celdas después de observar las bandas exteriores. El precio sólo crece linealmente con la longitud de la lista.

Pongamos
$$
        q=\lfloor m H^{-1/8}\rfloor,\qquad
        r=(d/q)^{1/3}\asymp H^{-7/24},\qquad
        w_d/w_q=r^2,\quad s_d/s_q=r.                             \tag{2}
$$
Para $m$ grande, $q\le\min(n,h)/2$. En una celda con $|z|\le L^6 w_m$, consideremos el perfil común de las últimas $q$ filas del prefijo desde una única entrada
$$
              A_J(v)=B_{n-q,q}(z-2L^5w_q,v).
$$
Basta estimar la probabilidad de que $i$ esté marcado y $F_i-A_J$ sea no constante en $J$. Por [83, (8)] salvo excepción arbitraria todas las celdas con marcas cumplen la restricción indicada sobre $z$. Para las celdas con esa restricción se tiene $[z-3w_q,z+3w_q]\subset I$.
## 2. Dos franjas exteriores de igual tamaño

Para $v\in[z-2w_q,z+2w_q]$ representamos $F_i(v)$ por composición a través del nivel $n-q$ y $G_i(v)$ a través del nivel $n+d+q$, restringiendo en ambos casos los desplazamientos de corte a $[z-L^5w_q,z+L^5w_q]$. Estas representaciones con pisos concuerdan con los perfiles originales en la ventana, simultáneamente, salvo excepción arbitraria. En efecto por [74, (4)] el costo geométrico desde $v$ en unidades $w_q$ está acotado por
$$
              C L + C L^6\,\frac{w_m q}{w_q \min(n,h)}
                         \le C L+C'L^6 H^{-1/96}.
$$
El primer término corresponde al desvío desde la interpolación y el segundo al desplazamiento interpolado. Las pendientes de las cajas originales son comparables a $\lambda$ y en todos los dominios recortados también, pues $L^6w_m=o(\lambda q)$. Se puede poner piso cero en crudo en las visitas por [74, (2)] y componer en la tangente propia de cada lado.

Trabajemos en los mismos dominios recortados **sin imponer la localización**. En las unidades $s_q,w_q$, con origen de desplazamientos en $z$, escribamos $T=[-2,2]$, $U=[-L^5,L^5]$, $J_0=(J-z)/w_q$, $J_1=(J^+-z)/w_q$. Son intervalos cerrados, $J_0\subset J_1\subset[-1/2,1/2]$ y $|J_1|\le5 L^3 r^2$ para $m$ grande. Condicionando en lo anterior a las últimas $q$ filas del prefijo y lo posterior a las primeras $q$ filas del sufijo, los perfiles recortados de $i$ tienen la representación en ley
$$
 \begin{split}
       F(t)&=\max_{u\in U}\{f(u)+P_q(u,t)\},\qquad
       A(t)=P_q(-2L^5,t),\\
       G(t)&=\max_{v\in U}\{D_q(t,v)+g_0(v)\},\qquad t\in T .
 \end{split}                                                       \tag{3}
$$
El perfil $A$ corresponde a $A_J$ en las mismas unidades. Los datos $f,g_0$ son los perfiles exteriores condicionados, semicontinuos superiores con máximo real sobre $U$. En $P_q$ se usa una única realización para $F,A$. El núcleo $D_q$ es el real con piso en la escala de $P_q$, independiente de los otros datos. Para acotar la probabilidad de §1 alcanza el evento
$$
 \mathcal B=\{F-A\ \text{no es constante en }J_0\},\qquad
 \mathcal M(c)=\{\max_{J_1}(F+G)\ge\max_T(F+G)-c\} ,
 \qquad \mathcal B\cap\mathcal M(L^4r).                           \tag{4}
$$
En efecto, si hay marca, el testigo de $E_i$ en $J^+$ cumple la condición de cercanía respecto de toda la ventana menor contenida en $I$. La reducción es una inclusión en el acierto. No se fija la posición del testigo.

Pongamos $c=L^4 r$. Fijada también la realización de la primera franja de (3), subimos $F$ en $2c$ sobre $J_1$, conservando la semicontinuidad superior. El aumento del máximo en $T$ es al menos $c$ en $\mathcal M(c)$ y a lo sumo $2c$ por el indicador de $\mathcal M(2c)$. La primera línea de [83, (2)] controla por $H^{-200}$ la diferencia de esperanzas del máximo con $D_q$ o con una segunda franja browniana independiente del mismo tamaño, tanto antes como después del cambio. Se usa [29, (1)] mandando el umbral a $-\infty$, con los perfiles extendidos por $-\infty$ en el resto de un intervalo común. Por ello
$$
 \Pr_{\rm real}(\mathcal B\cap\mathcal M(c))
            \le 2\,\Pr_{\rm br}(\mathcal B\cap\mathcal M(2c))
                           +2 H^{-200}/c .                       \tag{5}
$$
Se ha multiplicado por el indicador de $\mathcal B$ conocido en la primera franja antes de promediar en ella. La notación de ley en (5) se refiere sólo a la opción de la segunda franja. Los perfiles $f,g_0$ quedan fijados en ambas expresiones.
## 3. Aplicación de la estimación de contacto

Afirmamos, con un $B<\infty$ absoluto que puede aumentarse,
$$
             \Pr_{\rm br}(\mathcal B\cap\mathcal M(2c))
                                  \le C L^B r^4+ C H^{-200}.      \tag{6}
$$
El punto de medir $\mathcal B$ por constancia, en lugar de incluir directamente una segunda línea auxiliar, es que los eventos de (4) son funciones medibles **de los dos núcleos completos** en $[-2L^5,2L^5]^2$. Se puede usar la segunda línea de [83, (2)] en ambos y luego [82, (1)] en tamaños arbitrariamente grandes, por desigualdad triangular y ley producto. Así en (6) cuesta $O(H^{-200})$ reemplazar las franjas por $P_M,P'_M$ independientes, tan grande $M$ como se desee según todos los parámetros presentes. Los datos y las escalas de (4) quedan fijos.

Fijemos $N=\lceil\exp(L)\rceil$ para el uso de [30] y [31]. El parámetro $L$ es comparable a $\log(2+N)$, y para $m$ suficientemente grande según $\eta$ se tiene $N^{-1}\le r\le1$. Todas las ventanas, la tolerancia dividida por $r$ y la longitud de $J_1$ dividida por $r^2$ están acotadas por potencias fijas del logaritmo de $2+N$ con exponentes independientes de $\eta$. En la primera franja de tamaño $M$ se hace la transformación ordenada con origen en $-2L^5$ según [31, §1]. Su primera línea es precisamente $A$ para ese tamaño. Si $F-A$ no es constante sobre $J_0$, [31, (1)] da un punto allí en que $F=X_2$. Se toma donde se alcanza el supremo que hace aumentar la diferencia, usando continuidad. Si además se cumple $\mathcal M(2c)$, hay un punto $t$ de $J_1$ con la condición de máximo de [31, §1], ya que $[t-1,t+1]\subset T$. La segunda franja se lee en sentido opuesto por inversión de tiempos y filas. Se pueden tomar ventanas con margen al menos dos en [31] extendiendo el dominio de cálculo de las salidas hasta $[-4,4]$. La hipótesis de cercanía sólo se requiere en $[t-1,t+1]$.

Se aplica [31, (6)] en $J_1$ con esos dos puntos posiblemente distintos. Se obtiene $C L^B r^4$ para todo $M$ suficientemente grande según $N$ y los parámetros fijados. El exponente se elige con las potencias de las ventanas y las tolerancias recién especificadas y con el límite inferior $N^{-1}$, de modo que es independiente de $\eta$. Al regresar a $q$ resulta (6). Este paso respeta el orden de los límites en [31].

Finalmente hay a lo sumo $C L^{40}H^{2/3}$ celdas deterministas. Usamos (5)–(6) por cada una e índice, retiramos el condicionamiento y sumamos también los fallos de localización. Como $r\asymp H^{-7/24}$, el producto de las potencias de $H$ de la cuenta de celdas y de $r^4$ es $H^{-1/2}$. Eligiendo $\eta$ de modo que
$$
                        (B+100)\eta<1/100,                      \tag{7}
$$
se obtiene (1). El evento buscado no exige que haya pocas celdas activas. Exige la coincidencia exacta de incrementos en cada celda con varias marcas.
