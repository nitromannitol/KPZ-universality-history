# Revisión independiente de [238] · Transporte desde un corte común

**14 de diciembre de 2026. Dictamen favorable a (1)–(5).** Revisé [238](238_transporte_relativo_desde_un_corte_comun.md), versión 238d6d23b52ede92. Se conserva el factor $z=\sqrt{n/N}$ en el fallo y en los momentos, incluidos los tamaños acotados y la extensión a $1\le n\le AN$ con $A$ fijo. No encontré una brecha. Para cada $V$ de puntas deterministas la estimación de probabilidad es de intersección en la ley ordinaria. Los pares que se comparan en (1) sí pueden escogerse después de observar los relojes. El enunciado no necesita un minorante de $\Pr(V)$.

## 1. Ley, traslación temporal y orígenes

Usé el equilibrio bilateral de [219, §1](219_soportes_y_cuatro_esperas.md), con las dos pendientes sobre los mismos relojes. La construcción de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) y [212, §2](212_horizonte_estacionario_en_ventanas_polinomicas.md) da la independencia del par de perfiles de **gradientes** en un corte determinista respecto de los relojes futuros. Al trasladar el tiempo por $u_0$ se puede restar a cada altura su valor en $(0,u_0)$ en todas las consultas. La resta cambia $Z$ por una sola constante en toda la caja y, en particular, conserva $V$. Las alturas absolutas ancladas en $(0,0)$ no se incluyen entre los datos independientes de los relojes posteriores a $t_*$.

En [218, (3)](218_transporte_en_la_escala_de_euler.md) se usan $n_0=\lfloor N\rfloor$ e índices $-\sqrt{n_0/N},0$. Así se recuperan $r+\delta,r$ exactamente y $|c_+/c-1|\le C_\nu N^{-1/2}$. Con $B$ redondeado hacia arriba, $K=40Bn$ y $t_*=u_0-T$, los tiempos trasladados de la caja están en $[0,T/20]$. Para [226, (2)](226_puentes_y_localizacion_condicionada.md), 31a8734cf948851f, tenemos $W\ge m_0=1$, $A_0\le C_\nu$ por [227, (1)](227_bloque_corto_en_el_eje.md), cf15b28e0d68f1c8, y
$$
 \frac{DW}{K}=2(40B)^{-1/3} n^{-1/3+\epsilon/8},\qquad
 L\le 4Bn+DW+K/\sqrt N\le C_B n .
$$
La primera razón es $\le1/8$ para $n$ grande. Basta un grado fijo ampliado, por ejemplo $P=\nu+2$ para $K$ y uno mayor para los avances de orden $KN$ de la prueba de [226]. No se requiere una cota de $N$ por una potencia de $n$.

Si $n\le N$, en [228, §2](228_momentos_relativos.md), e43b28b87d36042f, se puede tomar $m=n$, $C_0=2B$. Sólo se usa el primer párrafo de ese apartado, que permite los parámetros anteriores de [226]. En cada aplicación se agregan a las consultas obligatorias los dos signos de las puntas de $V$ y los de **un** destino de malla. Sigue siendo una lista de longitud acotada, con el mismo intervalo de masa anterior determinado por las dos puntas de $V$. La unión cuesta
$$
                 C_h n^2 D^{-h}\sqrt{L/N}
                   \le C_h z n^{2-h\epsilon/8}.
$$
Se toma $h>8(p+2)/\epsilon$. Para $N<n\le AN$ se aplica [217, (1)](217_origen_corriente_y_varianza_en_ventanas.md) a cada consulta con $\ell_\pm=1/c_\pm\sim\ell$ y avance $c_\pm(u-t_*)\asymp_B n$. Trasladar la cota para el destino entero de [217] cuesta menos de una columna en el centro. Las normas del desvío son $O_h(n^{2/3})$ y la unión anterior sin el factor $z$ basta porque $z\ge1$. El cambio de centro al común cuesta $O_B(n/\sqrt N)=O_{A,B}(\sqrt n)$, absorbido en el radio $2DW$. Esto verifica (3).

Sean $k_x^+$ y $k_y^-$ orígenes hacia los testigos. En $V$ se cumple
$$
      Z_{k_x^+}(t_*)\le Z_x(s)<Z_y(t)\le Z_{k_y^-}(t_*)
$$
por [218, (6)]. En $G$ ambos índices caben en un intervalo determinista de longitud $O_B(n)$, tomando piso y techo de los extremos de los dos radios. Hay masa en $(k_x^+,k_y^-]$. El evento $U$ de masa en el intervalo mayor sólo lee gradientes de $t_*$ y tiene probabilidad $\le C z$ por [227], también si la longitud supera $N$. Para cualquier prueba $F$ que sólo consulte los relojes posteriores,
$$
           \Pr(V\cap F)\le \Pr(V\cap G^c)+\Pr(U)\Pr(F).
$$
Esto justifica conservar la rareza sin condicionar en el éxito de la localización.

## 2. Orden y premio en la malla

Se cumple $4DW/a=O_B(n^{-\epsilon/8})$. Para los puntos de malla separados en la coordenada $i-cu$ por al menos $a/2$, en el orden del enunciado, se tiene $k_i^-<k_j^+$ para $n$ grande. Luego
$$
         Z_i(u)\le Z_{k_i^-}(t_*)\le Z_{k_j^+}(t_*)\le Z_j(v).
$$
Al redondear $u$ hacia abajo y $v$ hacia arriba, la separación baja a lo sumo dos y queda $\ge a/2$ si inicialmente era $\ge a$. La primera lectura de $Z$ aumenta débilmente y la segunda disminuye débilmente por [218, §3]. El argumento funciona con tiempos negativos y con los dos lados de las marcas.

Para (4) escribí $\tau=u-t_*$, $K'=c\tau\in[40Bn,42Bn]$, $d=i-k$. Hay $O_B(n^2(1+a))=O_B(n^3)$ pruebas deterministas con $|d-K'|\le6a$. Para $n$ grande $d\in[K'/2,2K']$. La llegada inmediata usa $d$ esperas exponenciales de tasa uno y $\tau/d\ge\ell/2$, por lo que el fallo de acceso cuesta $O(e^{-c_1\ell n})$. En [217, (3)] se usa $H^+$ para los momentos y se vuelve a $H$ en el acceso. En [208, (6)](208_forma_dual_y_curvatura_media.md) el parámetro pequeño es $\max(c,d/\tau)\asymp\ell^{-1}$. El costo determinista, tras multiplicar por $\tau$, se acota por
$$
 C M(\sqrt d-\sqrt{K'})^2+C M K'\ell^{-2P-\gamma}
           \le C' M\left(a^2/K'+(K')^{1/3}\right)
$$
con $P>\nu+2$. Basta la estimación con resto aditivo, incluso para $d=K'$. Como $a^2/K'=O_B(n^{1/3+\epsilon/2})$, la unión de Markov cuesta $O_h(n^{3-h\epsilon/2})$. Eligiendo $h>2(p+3)/\epsilon$ y usando $U$ se obtiene el costo relativo.

El cambio al centro de [238] suma al premio centrado $(\delta/2)(d-K')$. Su módulo es $\le3\delta a\le C_A M n^{1/6+\epsilon/4}$, usando $\delta=\sqrt2 M/\sqrt N$. Para $|i-cu-j+cv|\le4a$, el origen de cualquiera de los dos ganadores está en la lista de (4) hacia ambas puntas porque $4a+2DW\le6a$. Para el mismo signo, la fórmula de máximo de $Y_i^\pm(u)$ suma al premio centrado de la semilla el término
$$
             h_k^\pm(t_*)-h_0^\pm(0)+\rho k-wt_* .
$$
Al tomar como competidor en la segunda punta el origen ganador de la primera se cancela ese término y se obtiene la cota superior de la diferencia. La inferior usa el otro origen. No se exige independencia del pasado dado $U$.

## 3. Tiempo continuo

Por Doob al Poisson compensado, con un orden par mayor que $h$, $\|P_{i,u}\|_h\le C_h M$ para $\ell\ge1$. En efecto el momento centrado de orden $2j$ de la cuenta final es un polinomio en $\ell$ de grado a lo sumo $j$ por la generadora $\exp(\ell(e^t-1-t))$. La unión de las colas a nivel $M n^{1/3}$ cuesta $C_h n^{2-h/3}$ y usa sólo los relojes de la caja. Se aplica la misma desigualdad con $U$.

Para $0\le d\le\ell$, el incremento de $Y_i^\pm$ desde $u$ es la cuenta compensada más $(1-w)d$ y un exceso no decreciente iniciado en cero. El exceso hasta $u+\ell$ se obtiene por resta. En particular, en toda muestra
$$
 \sup_{0\le d\le\ell}|Y_i^\pm(u+d)-Y_i^\pm(u)|
  \le |Y_i^\pm(u+\ell)-Y_i^\pm(u)|
             +2P_{i,u}+2\ell|1-w|.
$$
La última cantidad determinista es $O(M)$ por [208, (4)]. El par de extremos de la celda a columna fija tiene separación uno en la coordenada transportada. Para dos tiempos arbitrarios con separación trasladada $\le3a$, sus dos nodos inferiores de malla tienen separación $\le3a+1\le4a$. Esto da (1) con las excepciones ya contabilizadas. La desigualdad de oscilación incluye los límites por izquierda y casi seguramente no hay marcas en la malla. La medibilidad de los supremos se ve también subdividiendo cada columna en sus intervalos entre marcas, en número finito en la caja. Dentro de cada rectángulo temporal las alturas centradas son afines y las restricciones son lineales, con los bordes laterales admitidos.

## 4. Momentos sobre la intersección

Para una cola de $P_{i,u}/M$ de probabilidad ordinaria $\beta$ la tercera línea de [226, (2)] vale con $b=\beta$ por independencia del pasado en $t_*$. A orden uno y con $D\ge1$ da, junto con la cota ordinaria,
$$
 \Pr(V\cap\{P_{i,u}/M>t\})
  \le C z\sqrt\beta+\min(\beta,C z/N)
  \le C' z\sqrt\beta ,
$$
pues $N^{-1}\le z$. La integración usa un orden de cola mayor que $2h$ y prueba (5). En tamaños acotados se puede tomar $D=1$ y $K=C_Bn$ con $C_B$ suficientemente grande para $DW\le K/8$, conservando $L=O_B(n)$. Si $n>N$ basta el momento ordinario.

Para $\theta=r$ o $r+\delta$, escribo $R^\theta_{u_0}$ para el incremento de [228, (1)] trasladado y reanclado en $(0,u_0)$. Entonces
$$
 Y_i^\pm(u)=R^\theta_{u_0}(i,u-u_0)-R^\theta_{u_0}(0,-u_0)
                    +(\rho-\theta)i+(v(\theta)-w)u .
$$
Ambas consultas están en la caja trasladada. Las correcciones cuestan $O_B(\delta n)=O_{A,B}(M\sqrt n)$ por [218, (3)]. En $N<n\le AN$ sirve $m=\lfloor N\rfloor$ en [228] con $C_0=4AB$ para $N$ grande. Con $\Pr(V)\le C z$ esto da la estimación puntual de §5. Para $n$ acotado el costo de (1) se obtiene ya de $\Pr(V)$ aumentando la constante.

En toda muestra $L_n$ está acotado por dos veces el máximo absoluto de los $Y^\pm$ en la caja. La desigualdad de oscilación de §3 reduce el momento de orden $h$ sobre $V$ a la suma sobre $O_B(n^2)$ valores e intervalos de malla, con costo $C_h n^2 z(M\sqrt n)^h$. Si $F$ es el fallo de (1), Cauchy–Schwarz conserva los dos factores de rareza bajo la raíz,
$$
 \mathbb E[\mathbf1_{V\cap F}L_n^b]
 \le \Pr(V\cap F)^{1/2}
       \big(\mathbb E[\mathbf1_V L_n^{2b}]\big)^{1/2}
 \le C z M^b n^{1-p/2+b/2}.
$$
Para $p>2+b/3$ el exponente es menor que $b/3$. El complemento usa (1) y $\Pr(V)\le C z$. Queda (2).

Cotejé el [tomo IX, cap. 198 §§1–3](../../avances/objetivo_2/manuscrito_unidades.md), cbb0d2d5999dbbb7, y su [revisión §§6 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorable bajo las hipótesis interiores de esa línea. Aquí el control de semilla se prueba con [208] y [217] y el paso continuo con el exceso de [218]. La malla tiene paso $\ell$ aun si $\ell$ supera cualquier potencia fija de $n$. La prueba no depende de [237] ni de la constante relativa de presencia.
