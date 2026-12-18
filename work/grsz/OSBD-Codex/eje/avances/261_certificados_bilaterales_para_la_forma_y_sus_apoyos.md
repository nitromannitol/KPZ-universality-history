# Certificados bilaterales para la forma y sus apoyos

**14 de diciembre de 2026. Objetivo A.** Construimos intervalos computables a entrada fija. Se puede certificar el error de las sumas de [260] o escoger automáticamente un orden de truncamiento que alcance una tolerancia. Las cotas de validez de los intervalos no contienen constantes ni umbrales de las estimaciones asintóticas. La prueba de terminación y las cotas de tamaño de las cajas sí usan estimaciones previas.

## 1. Dos desigualdades explícitas

Sea $\lambda\ge4$ y $m\ge1$ entero. Ponemos $T=m\lambda$. Usamos semilla física $H(T,n)$ con $n$ avances desde fila cero, valor $-\infty$ si no hay acceso. En cambio $K_m^0$ exige visitas a las $m$ filas y tiene piso cero. Para $1<b\le2$, $1/2\le x\le2$ definimos
$$
        Z_T(b,x)=\sum_{n\ge0} x^n \mathbb E b^{H(T,n)},
                 \qquad b^{-\infty}=0.
$$
Se tiene el intervalo
$$
 \boxed{\displaystyle
 \frac{\mathbb E K_m^0(0,T)}m
          -\frac{6\cdot 2^m e^{-T/2}}m
 \ \le\ g(\lambda)\ \le\
       \frac{m^{-1}\log Z_T(b,x)-\log x}{\log b}.}                  \tag{1}
$$
Se puede intersectar con $[\lambda,a(\lambda)]$, por [56] y [67]. La cota sobre $Z_T$ que justifica su finitud figura en §2.

**Por debajo.** El tiempo $T_m$ de las primeras visitas de [56, §2] permite en [56, (1)] usar $\max(T,T_m)$ con parámetro $\lambda+\Delta$, donde $0\le m\Delta=\mathbb E(T_m-T)^+\le 2\cdot2^m e^{-T/2}$. El peso es al menos $K_m^0(0,T)$. La concavidad con $g(1+)\ge1$ y $g(\lambda)\le a(\lambda)$ da
$$
          g(\lambda+\Delta)-g(\lambda)
                \le \Delta\frac{a(\lambda)-1}{\lambda-1}\le3\Delta .
$$
Se concluye el primer lado. No se concatena un tramo inviable con premio cero.

**Por arriba.** Partimos una duración $jT$ en $j$ losas disjuntas de longitud $T$ y pedimos exactamente $jm$ avances de la semilla. Dada la lista de avances por losa, sus orígenes son deterministas. La composición exacta de semilla y la independencia temporal dan
$$
       x^{jm}\mathbb E b^{H(jT,jm)}
          \le [Z_T(b,x)]^j ,
$$
pues el máximo de los productos no negativos se acota por su suma sobre todas las listas. Las marcas en los tiempos deterministas de partición son nulas casi seguramente. Por [208, (2)], $H^+(jT,jm)/(jm)$ tiende a $g(\lambda)$ en probabilidad. Como el límite es positivo, para todo $0<\varepsilon<g(\lambda)$ la probabilidad de que el premio crudo supere $jm(g(\lambda)-\varepsilon)$ tiende a uno. En la cota anterior tomamos logaritmos, dividimos por $jm$, pasamos al límite y hacemos $\varepsilon\downarrow0$. Se obtiene (1) sin usar el logaritmo de un premio inviable. Los $m$ avances del exponente son la razón de direcciones $m/T=1/\lambda$ en la comparación de semilla. La primera cota de (1) utiliza separadamente $m$ visitas.

## 2. Sumas finitas con error explícito

Para $n\ge0$ hay a lo sumo $\binom{k}{n}$ listas de $k$ marcas de un camino de $n$ avances, según los pasos en que avanza. Para cada lista los índices de las marcas quedan fijados, y el número esperado de elecciones con esos índices y tiempos estrictamente crecientes es $T^k/k!$, por medidas factoriales. Se puede incluir la lista vacía para $n=0$. Por tanto
$$
    \mathbb E b^{H(T,n)}\le
      \sum_{k\ge n}\binom{k}{n}\frac{(bT)^k}{k!}
                         = e^{bT}\frac{(bT)^n}{n!}.
$$
Con $D=\lceil64T\rceil$ y $n>D$, el término ponderado se acota por $e^{2T}(4eT/n)^n\le 2^{-n}$, así la cola es $\le2^{-D}$.

Para $0\le n\le D$ basta leer las $n+1$ filas de la semilla. Dado su total de marcas $Y$ de media $\mu=(n+1)T$, la palabra se distribuye como en [259, §4]. Puede calcularse $H$ por el vector inicial $(0,-\infty,\ldots,-\infty)$ y la actualización $h_i\gets1+\max(h_i,h_{i-1})$, sin fila anterior a cero. Todos los puntajes finitos están entre cero e $Y$. Truncamos cada palabra en
$$
                         R_n=\lceil12\mu+8D\rceil .
$$
El término omitido, incluyendo $x^n$, es a lo sumo
$$
   2^D\,\mathbb E[b^Y{\bf1}_{Y>R_n}]
         \le 2^{D-R_n} e^{(2b-1)\mu}\le 2^{-7D}.
$$
Así para la suma calculada $Z_T^{\rm fin}$,
$$
       0\le Z_T-Z_T^{\rm fin}\le 2^{-D}+(D+1)2^{-7D}.              \tag{2}
$$
La cota superior en (1) se evalúa sumando ese resto al valor truncado. Para la cota inferior basta la media truncada de las visitas a $m$ filas, por ejemplo hasta el largo $\lceil4mT\rceil$, con coste en media $\le mT\exp((e-1)mT-\lceil4mT\rceil)$ por [259, (4)]. En estas evaluaciones cada palabra fija de largo $k$ sobre $l$ filas tiene probabilidad $e^{-lT} T^k/k!$. Para las visitas completas se puede usar la misma actualización que para semilla, ahora con las $m$ filas inicialmente en $-\infty$ y una fila ficticia de altura cero inmediatamente antes de la primera. El piso se aplica al final.

Para entradas racionales, las sumas, exponenciales y logaritmos de números positivos se pueden encerrar con extremos racionales de error arbitrario. Por ejemplo se usa Taylor con resto geométrico en la exponencial positiva, reduciendo el argumento si se desea, inversión para exponentes negativos y la serie de $2\operatorname{arctanh}((y-1)/(y+1))$ para $\log y$. Se redondea hacia afuera. Las duraciones computables de [260] se encierran igual a número de filas ya elegido, ajustando los cortes enteros por arriba. En la elección de $m(q)$ también se puede tomar la potencia de dos siguiente a una cota superior racional de $\ell^{3q/2}$ con error relativo menor que $1/2$, sin requerir decidir una igualdad de reales. Es una variante con la misma precisión asintótica. Si se desea certificar literalmente la elección diádica original con datos reales computables, se puede encerrar por intervalos el exponente antes de redondear hasta tener a lo sumo dos enteros posibles y tomar la envolvente de los dos intervalos de evaluación.

## 3. Elección de parámetros y cierre

En (1) elegimos
$$
 L=\lceil\sqrt{\lambda T}\rceil,\quad b=1+1/L,\quad
 \theta=\log b,\quad J=\lceil LT\rceil,\quad
                    x\in[1/2,2]\cap J^{-1}\mathbb Z .
$$
Usamos el mínimo de las cotas superiores obtenidas en la malla. El paso sólo requiere integrar una vez por $n$, pues los $x$ aparecen en un polinomio de coeficientes no negativos. Se pueden encerrar los extremos finales con sobrecosto $\le 1/m$ cada uno. Preferimos errores menores cuando se pida una tolerancia inferior.

Para $\lambda\ge4$ fija el ancho resultante tiende a cero cuando $m\to\infty$. Además para $\lambda\to\infty$ y $m\le\lambda^\nu$ de grado fijo, suficientemente grande,
$$
                         \text{ancho}\le
               C_\nu\,\frac{\lambda\log(2+m\lambda)}{\sqrt m}.      \tag{3}
$$
Esta última tasa sólo se usa para estimar cuánto hay que calcular. El certificado efectivo es (1)–(2).

Para la prueba, $B_m$ del §2 de [260] tiende a $g$ por [56]. En el rango polinómico $|g-B_m|\le C_\nu\sqrt\lambda\,m^{-2/3}$ por el argumento tras (6) de [260]. Así se controla el extremo inferior. Para el superior llamamos $\mathcal V(s)$ al flujo de [208, (1)], $W_T(s)$ a su máximo afín y $s_*$ a un apoyo dual en $1/\lambda$, con
$$
                   \lambda\mathcal V(s_*)-s_*=g(\lambda).
$$
El apoyo **no se usa en el algoritmo**. Existe por [208, (3)] y $|s_*|\le C\sqrt\lambda$ para $\lambda$ grande por (4) de esa nota. Para $\lambda$ fija basta que sea finito. En particular al crecer $m$ hay en la malla un $x$ con $s=\log(x)/\theta$ y $|s-s_*|\le 4/T$, por $\theta\ge1/(2L)$ y la proximidad de $e^{\theta s_*}$ a uno. Esta elección existe uniformemente para $m$ suficientemente grande cuando $\lambda\to\infty$.

Por traslación de cada término al mismo destino, $Z_T=\mathbb E\sum_{n\ge0}e^{\theta(H_{0,T}(-n,0)+sn)}$. El número de términos viables es $1+D_T$, con $D_T$ de ley Poisson de media $T$ por [208, §1]. Resulta
$$
  Z_T\le e^{\theta T\mathcal V(s)}\|1+D_T\|_2
    \left(\mathbb E e^{2\theta(W_T(s)-T\mathcal V(s))}\right)^{1/2}.
$$
Usamos [223, (2)], la cota (Gauss) de [C] con constantes absolutas y sin restricción de la pendiente, consultada allí. Se tiene $2\theta(1+|s|)\le C/\sqrt T$, con constante fija en el rango asintótico, o dependiente de $\lambda$ para una entrada fija. El último momento es $\le C'(1+T)$ para $T$ grande. En efecto para la parte positiva, cambiando a $y=(W_T-T\mathcal V)/((1+|s|)\sqrt T)$, basta integrar
$$
               C'(1+T)\int_0^\infty
                   \exp(Cy-b_1\min(y^2,\sqrt T y))\,dy
$$
con $b_1>0$ absoluto. El tramo hasta $\sqrt T$ es uniformemente integrable y el siguiente tiene fuerza de decaimiento al menos uno para $T$ grande. La acotación no requiere independencia del conteo de accesos y el máximo.

En la cota superior resulta por tanto
$$
 \frac{m^{-1}\log Z_T-\log x}{\theta}
   \le \lambda\mathcal V(s)-s+
               \frac{C\log(2+T)}{m\theta}
   \le g(\lambda)+\frac{4(1+\lambda)}{T}
                         + C'\frac{\lambda\log(2+T)}{\sqrt m}.
$$
Se usó que $\mathcal V$ es 1-Lipschitz. Puesto que $Z_T\ge1$ por la vertical en $n=0$, agregar la cota de error (2) al truncado cuesta a lo sumo ese mismo error dividido por $m\theta$. Así se obtienen la convergencia y (3). Sólo el cierre y la tasa usan la concentración externa de [223, §2]. Su revisión y procedencia constan en aquella nota. Las dos desigualdades de (1) y los errores numéricos de §2 se deducen de las fórmulas de volumen del eje y del conteo elemental.

## 4. Apoyos y tolerancias

Dados intervalos certificados $[l_y,u_y]$ para $g(y)$ en $y=\ell-h,\ell,\ell+h$, $\ell-h\ge4$, la concavidad da para **todo** apoyo
$$
            \frac{l_{\ell+h}-u_\ell}{h}
                  \le b_\ell\le
                         \frac{u_\ell-l_{\ell-h}}{h}.                \tag{4}
$$
A entrada fija $\ell>4$ se pueden hacer converger estos extremos al menor y al mayor de los apoyos, respectivamente, usando $h\downarrow0$ y anchos $o(h)$. La convergencia a un mismo valor a toda entrada fija es adicional si se invoca la diferenciabilidad interior en la línea superior. No hace falta para la afirmación al eje que sigue.

Para $q,p>0$ fijos se puede producir al acercarse al eje una caja certificada de anchos a lo sumo $\ell^{-q},\ell^{-p}$ para la forma y los apoyos. Para concretar, tomamos un entero $P>p+2$, $h=\ell^{-P}$ y calculamos los tres intervalos con anchos $\le\ell^{-Q}$ para un entero $Q>\max(q+1,P+p+2)$. Se duplica $m$ hasta alcanzar la tolerancia, con redondeos exteriores. Por (3) basta, para $\ell$ suficientemente grande, una altura $O(\ell^{2Q+3})$, de modo que todas las raíces, números de filas, listas de longitudes y cantidades de puntos de la malla son de grado polinómico fijo. Esto no acota por una potencia el número de palabras de cada longitud.

El ancho de (4) es a lo sumo la diferencia de las secantes exactas más $4\ell^{-Q}/h$. Cada secante exacta difiere de $b_\ell$ en $O(\ell^{-3/2}h)$ por [64, (2)] con $H>P+2$, en ambas orientaciones desde $\ell$. Allí $\ell^{1/2-2H}$ es menor que $h^2\ell^{-3/2}$. Esto prueba la afirmación, con margen de exponente. A $\ell$ dada el ancho se comprueba directamente. Si no alcanza, se puede informar el intervalo certificado disponible o refinar con $h$ decreciente y precisión de valor $o(h)$ según el primer párrafo. Para la forma sola la duplicación siempre termina para $\ell\ge4$.

Así, a una entrada determinada, se puede medir el error de $g_{[q]}$ y $\widehat b_{[q]}$ de [260] por la distancia máxima cruzada. Si $[a_0,a_1]$ encierra el aproximante y $[b_0,b_1]$ el valor o apoyo, se usa $\max(|a_0-b_1|,|a_1-b_0|)$. Si se desea una aproximación por grupos con errores $\le\ell^{-q},\ell^{-p}$, se usa [260] con $q'>\max(q,2p)$, con los truncamientos indicados allí y errores de redondeo menores, y se contrasta con intervalos de anchos $o(\ell^{-q}),o(\ell^{-p})$. Por [260, (2)] el ensayo tiene éxito para toda $\ell$ suficientemente grande. En cada verificación no se usa el valor de una constante implícita. También puede elegirse directamente el punto medio de cada intervalo certificado, con error a lo sumo la mitad del ancho.
