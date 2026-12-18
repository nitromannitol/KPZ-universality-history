# Dos perfiles geométricos y sus sitios ocupados en el modelo libre

**14 de diciembre de 2026.** Construcción auxiliar para la escala de un sitio. Usamos el libre de [231, §2], ahora en toda la recta. Los aumentos de columna son gratuitos y no consumen tiempo. La prueba es independiente de las estimaciones de equilibrio de OSBD.

## 1. Resultado

Escribimos $\mathcal G(a)$ para la geométrica de media $a>0$ en $\{0,1,\ldots\}$, de razón $z_a=a/(1+a)$. Dados $0<a<b$, sean $(A_i),(B_i)$ dos listas independientes en $\mathbb Z$, cada una de variables independientes de leyes $\mathcal G(a),\mathcal G(b)$, respectivamente. Escribimos $\bar A,\bar B$ para sus primitivas con valor cero en cero y $\nabla f_i=f_i-f_{i-1}$. Para una fila $C$ no negativa definimos
$$
        T_C f(j)=\sup_{i\le j}\left\{f(i)+\sum_{h=i}^j C_h\right\}.
$$
Tomamos la pareja
$$
                  f^+=\bar A,\qquad f^-=T_A\bar B.                \tag{1}
$$
Se admite reanclar cada altura. El supremo es un máximo finito por las derivas estrictamente ordenadas en $-\infty$.

Propagamos ambos perfiles por los mismos Poisson unitarios independientes de las entradas e independientes entre columnas. Se suma al precio de partida el máximo número de marcas que se puede cobrar en orden temporal con índices no decrecientes, entre las columnas de partida y llegada incluidas, en la duración dada.

* En todo tiempo determinista finito se conserva la ley conjunta de los gradientes de (1). Cada marginal es producto de geométricas, de medias $a,b$ respectivamente.
* La diferencia de gradientes $\xi_i=\nabla f_i^--\nabla f_i^+$ es no negativa. En un corte determinista
$$
   p_*=\Pr(\xi_i>0)=\frac{b-a}{1+b},\qquad
   \mathcal L(\xi_i\mid \xi_i>0)=\mathcal L(1+Y),\quad Y\sim\mathcal G(b).
                                                                    \tag{2}
$$
* Condicional a que cero esté ocupado, los sitios ocupados constituyen una renovación bilateral con distancias independientes de ley
$$
              \inf\left\{j\ge1:\sum_{h=1}^j(B_h-A_{h-1})>0\right\} \tag{3}
$$
calculada en las listas originales sin condicionar. Sus masas son independientes con la ley de (2) e independientes de las distancias. En el corte ordinario, dado todo el conjunto de sitios ocupados, las masas en los sitios ocupados tienen ley producto de marginal $1+Y$ como en (2).

El símbolo $+$ designa el de menor aumento de altura por columna. Esto concuerda con el signo de la mayor pendiente de OSBD al usar $\eta_i=h_{i-1}-h_i$. La afirmación de renovación concierne al **libre**.

## 2. Una fila y el intercambio de dos filas

Supongamos que $C$ es una fila independiente de $A$ con ley producto de marginal $\mathcal G(c)$, $0<c<a$. Ponemos
$$
 I_i=T_C\bar A(i)-\bar A(i),\qquad
 D_i=\nabla(T_C\bar A)_i,\qquad R_i=\min(I_{i-1},A_i).
$$
En un paso de la recurrencia del máximo,
$$
 D_i=C_i+(A_i-I_{i-1})^+,\qquad I_i=C_i+(I_{i-1}-A_i)^+.
                                                                    \tag{4}
$$
El mapa de $(A_i,C_i,I_{i-1})$ a $(D_i,R_i,I_i)$ es su propio inverso. Se conservan $A_i-I_{i-1}=D_i-I_i$ y $C_i+I_{i-1}=R_i+I_i$. Por tanto preserva el producto de geométricas de razones $z_a,z_c,z_c/z_a$ en ese orden.

Para comprobar la ley de $I$, empezamos en $-L-1$ con una variable de la tercera ley independiente de ambas filas. La recurrencia da esa misma ley en cada índice posterior. A índice $i$ fijo, al enviar $L$ a infinito la contribución de la condición inicial desaparece en probabilidad, pues se le suma $\sum_{h=-L}^i(C_h-A_h)$ que tiende a $-\infty$. El máximo de los demás términos crece hasta la expresión de $I_i$ por el supremo. Así $I_i$ tiene la tercera ley y por su fórmula depende sólo de entradas hasta $i$. Aplicando el paso a cualquier segmento finito desde su extremo izquierdo, las listas $D,R$ son independientes, con las leyes producto de $A,C$.

Afirmamos además la identidad determinista
$$
                    T_C T_A f=T_D T_R f .                         \tag{5}
$$
Para un origen $i$ y destino $j\ge i$, el precio de las dos filas en la izquierda es la suma de ambas en $[i,j]$ menos
$$
        m_j=\min_{i\le k\le j}\bigg\{\sum_{h=i}^{k-1}C_h+
                                                 \sum_{h=k+1}^j A_h\bigg\}.
$$
La suma total es la misma para $R,D$ por (4). Con $C[i,j]=\sum_{h=i}^j C_h$ y notación análoga, tenemos $m_i=0$ y $m_{j+1}=\min(m_j+A_{j+1},C[i,j])$. Para el otro par hay que sustituir $A_{j+1}$ por $\min(A_{j+1},I_j)$ y $C[i,j]$ por $D[i,j]$. Basta
$$
             \min(m_j+I_j,D[i,j])=C[i,j].
$$
En efecto $D\ge C$ y
$$
 C[i,j]-m_j=\max_{i\le k\le j}\{C[k,j]-A[k+1,j]\}\le I_j
$$
por (4). Si algún $D_h>C_h$ en el intervalo, $I_h=C_h$, de modo que el máximo truncado ya da $I_j$ por la recurrencia desde $h$. Si no, $D[i,j]=C[i,j]$. Esto prueba la identidad por inducción y después (5) tomando supremos.

La segunda marginal de (1) tiene la ley anunciada por el cálculo de una fila aplicado a $B,A$ en lugar de $A,C$. Si $C$ es independiente del par $(A,B)$, las primitivas de la pareja después de esa fila son, salvo constantes,
$$
                     \bar D,\qquad T_D(T_R\bar B).
$$
Los gradientes de $T_R\bar B$ tienen la ley de $B$ y son independientes de $D$. Se recupera (1). Este argumento para el cambio de filas tiene como antecedente el entrelazamiento exponencial de [Fan y Seppäläinen, §5.4, (5.8)](https://arxiv.org/pdf/1808.09069). Aquí todos los cálculos para la versión geométrica y el orden de los índices son directos.

## 3. Evolución de Poisson

Fijemos duración $t>0$. Usamos $m$ filas nuevas independientes, de razón $p=t/m<z_a$, para propagar la pareja con los mismos operadores. Los gradientes son estacionarios por §2. Para un rectángulo fijo de columnas, se pueden acoplar las filas con los Poisson en $m$ intervalos iguales de duración $t/m$. La probabilidad de que en una celda el número geométrico difiera del conteo Poisson es $O(p^2)$ por comparación en cero, uno y la cola restante. Se usa un acoplamiento independiente por celda. Con probabilidad tendiente a uno hay acuerdo en todo el rectángulo y cada intervalo contiene a lo sumo una marca contando todas sus columnas. Entonces coinciden todos los precios entre columnas de ese rectángulo por la descripción mediante cadenas. Para filas discretas se pueden cobrar todos los pesos de una misma fila en orden espacial creciente.

Verificamos el recorte de orígenes para un destino $j$ fijo. Por la ley fuerte, para ambos perfiles y con probabilidad tendiente a uno cuando $d_0\to\infty$,
$$
             f(j-d)-f(j)\le-ad/2\qquad(d\ge d_0).
$$
No se necesita independencia entre esos sucesos. En las filas, para alcanzar $k=\lceil ad/2\rceil$ cobros desde $j-d$, debe existir una lista no decreciente de $k$ columnas y otra de $k$ filas que los realicen. Admitiendo repeticiones en una celda, la probabilidad para dos listas fijas es $p^k$ por la cola geométrica. Así la probabilidad de algún éxito es a lo sumo
$$
     {d+k\choose k}{m+k-1\choose k}p^k
                  \le \big[e^2(1+d/k)(t/k+t/m)\big]^k .
$$
La cota es sumable en $d$ con cola uniforme para $m$ grande a $a,t$ fijos. Para los Poisson se tiene la misma conclusión pasando al límite para cada $d$ por la comparación en rectángulo fijo. Eso prueba también existencia de máximos y finitud de las familias de orígenes ganadores. Comparar con quedarse en $j$ permite el recorte. Se concluye la igualdad de leyes sobre toda lista finita de gradientes y por tanto en toda la recta.

En particular para cada corte intermedio determinista los gradientes de un perfil tienen ley producto e independencia de los Poisson futuros. Podemos usar varios cortes a la vez por unión de excepciones, sin independencia entre cortes. La composición a través de un corte resulta de concatenar cadenas. Si hay saltos gratuitos en el corte, cada columna intermedia compatible puede usarse como columna de corte.

## 4. Las marcas de una renovación

Con $Q_i=T_A\bar B(i)-\bar B(i)$ se tiene
$$
     \xi_i=(B_i-Q_{i-1})^+,\qquad Q_i=A_i+(Q_{i-1}-B_i)^+ .
$$
En presencia, dado el pasado de las filas hasta $i-1$, $B_i-Q_{i-1}$ tiene por falta de memoria la ley de $1+Y$. Las variables $A_i$ y las filas posteriores quedan con sus leyes independientes originales. Por $\mathbb E\xi_i=b-a$ sigue (2). Tras ese éxito $Q_i=A_i$. Hasta el próximo éxito, el exceso se calcula acumulando los $A$ anteriores y restando los $B$ nuevos, de donde (3). Su finitud sigue de la ley fuerte. Aplicando de nuevo el cálculo en el índice de éxito por partición en sus valores, las distancias hacia la derecha son independientes, las masas también y ambas listas son independientes entre sí. La masa inicial es independiente del futuro y del pasado condicionales a la ocupación, porque al revelar el exceso se usa la misma ley cualquiera que sea el pasado.

Para justificar la afirmación bilateral, los sitios ocupados son infinitos en ambos sentidos casi seguramente por ergodicidad espacial de las dos filas y (2). Sean $J_1,J_{-1}$ los vecinos ocupados del cero en el condicionamiento por presencia y $\theta_j$ la traslación del origen a $j$. Por estacionariedad, para cada prueba acotada $\varphi$ del proceso marcado,
$$
 \sum_{k\ge1}\mathbb E[\mathbf1_{\{\xi_0>0,J_1=k\}}\varphi(\theta_k\xi)]
     =\sum_{k\ge1}\mathbb E[\mathbf1_{\{\xi_0>0,J_{-1}=-k\}}\varphi(\xi)] .
$$
Luego la ley por sitio ocupado es invariante por traslado al siguiente. Se obtiene la independencia bilateral trasladando cualquier bloque finito de índices al semieje positivo. Para la ley ordinaria se particiona según el último sitio ocupado $\le0$. Al trasladarlo al origen la restricción restante sólo concierne a la distancia siguiente. La afirmación condicional sobre las masas se sigue primero para cilindros y después para la lista entera.
