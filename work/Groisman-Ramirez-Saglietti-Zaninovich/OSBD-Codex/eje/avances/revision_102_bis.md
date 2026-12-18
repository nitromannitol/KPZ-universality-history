# Segunda revisión de la isometría de [102] y del costo frente al libre

**13 de diciembre de 2026. Dictamen favorable.** La demostración de [102, §2](102_separacion_en_franjas_cortas.md) vale para una y dos trayectorias, incluidas entradas y salidas repetidas. Verifiqué la convención de índices y la ley requerida contra [28, §1](manuscrito_eje.md#capitulo-28) y [102, §2](manuscrito_eje.md#capitulo-102) de la versión integrada. Los enunciados cuantitativos de [«El costo frente al libre»](portada_eje.md#el-costo-frente-al-libre) concuerdan con las estimaciones citadas. En el resumen de la prueba conviene restringir expresamente la implicación que deduce separación de la ausencia de marcas comunes. Detallo esa salvedad en el §4.

## 1. Índices, cortes y transformación

En [102] el índice físico $k$ aumenta de $1$ a $d$. Le corresponde la línea $d+1-k$ de [28]. Por tanto en el salto físico de $k$ a $k+1$ se pasa de la línea $r+1$ a la $r$, con $r=d-k$. En el par $(f,g)$ de [102], $f$ tiene índice $r$ y $g$ índice $r+1$. Se recorre primero $g$ y después $f$. La posición de una línea en el par se fija por su índice, incluso antes de aplicar la transformación y en tiempos en que se invierte el orden de sus valores.

Se parte de $B_j(a+t)-B_j(a)$ para $t\ge0$. El anclaje conserva todos los incrementos que se usan. Para la raíz $e_r-e_{r+1}$ en la cámara decreciente, el mínimo acumulado de $f-g$ es $-M$, con $M(t)=\max_{[0,t]}(g-f)$. Así la operación de [28, §1] da exactamente $(f+M,g-M)$. Cada paso conserva el anclaje y la suma de las coordenadas. La palabra de transposiciones adyacentes que invierte el orden es reducida cuando tiene $d(d-1)/2$ letras, el número de inversiones de esa permutación. Leer una palabra reducida en sentido inverso también representa la inversión total porque es su propia inversa. La ley browniana que se utiliza aquí es la de [BBO, Teo. 5.6] en la formulación de [28, §1], restituyendo la componente diagonal independiente si se proyectó al hiperplano de suma cero. La identidad de máximos se comprueba directamente antes de invocar esa ley.

Los cortes admisibles forman un compacto no vacío. Para dos trayectorias basta saltar al entrar hasta las líneas $1$ y $2$, respectivamente, y completar el último salto de la segunda en su salida. Todas las desigualdades entre coordenadas de una tabla se conservan al tomar mínimos y máximos coordenados con otra tabla admisible. Para los dos maximizadores de la izquierda de [102, (1)] se obtienen así los extremos de la derecha. En cada corte se permutan los dos valores evaluados, conservando su suma. También se conserva la duración total. Esto da el signo de (1), sin restricción adicional en los empates.

## 2. Invariancia para una operación

Puesto $h=g-f$, el peso local con salto en $z\in[x,y]$ es
$$
     g(z)-g(x)+f(y)-f(z)=f(y)-g(x)+h(z).
$$
Tras la operación el término exterior gana $M(x)+M(y)$ y el interior cambia a $h(z)-2M(z)$. Aquí $M$ se calcula desde el origen de la transformación, aun cuando $x>0$. Si $M(x)=M(y)$ es constante en el tramo. Si $M(x)<M(y)$ se tiene $\max_{[x,y]}h=M(y)$ y
$$
             h(z)-2M(z)\le -M(z)\le -M(x).
$$
En el primer contacto con $M(x)$ desde $x$ se alcanza la última cota, incluido el contacto en $x$. Esto demuestra la identidad escalar, también para intervalos nulos.

Para el salto entre las filas físicas $k,k+1$ fijé los cortes exteriores y escribí
$$
        x_i=u_{i,k-1},\qquad z_i=u_{i,k},\qquad y_i=u_{i,k+1}.
$$
Las puntas están ordenadas en cada extremo por las condiciones de la tabla, incluidas las puntas globales. El conjunto factible de los dos saltos es exactamente
$$
  x_1\le z_1\le\min(y_1,x_2),\qquad
  \max(x_2,y_1)\le z_2\le y_2.
$$
En particular no queda una restricción conjunta que impida maximizar separadamente. Si $y_1\le x_2$ se suman $F(x_1,y_1)$ y $F(x_2,y_2)$. Si $x_2\le y_1$, la primera trayectoria recorre $f$ y la segunda $g$ en $[x_2,y_1]$. Se suma
$$
  F(x_1,x_2)+(f+g)(y_1)-(f+g)(x_2)+F(y_1,y_2).
$$
Las dos expresiones coinciden en la frontera y son invariantes por la identidad escalar y la conservación de $f+g$. La factibilidad exterior es independiente de los valores de las líneas. Maximizar sobre los cortes fijados prueba la invariancia para una operación y por composición para todo el producto de [28]. Basta la invariancia del valor, aunque cambien los maximizadores.

## 3. Entradas idénticas

En el conjunto ordenado, con $Z_j(a)=0$, el peso desde $a$ hasta $y_i$ es
$$
     Z_1(y_i)-\sum_{k=1}^{d-1}
                  (Z_{d-k}-Z_{d-k+1})(u_{i,k}).
$$
Cada término de la pérdida es no negativo y los saltos simultáneos conservan todos los sumandos. Las entradas comunes fuerzan $u_{1,1}=a$. La última condición de separación exige $u_{2,d-1}\ge y_1$. La pérdida total es por tanto al menos el mínimo de $Z_1-Z_2$ en $[y_1,y_2]$.

Se alcanza poniendo $u_{1,k}=a$ para $1\le k<d$, $u_{2,k}=a$ para $1\le k<d-1$ y $u_{2,d-1}$ en un minimizador. Esto incluye $d=2$ y el caso $y_1=y_2=y$, que da $Z_1(y)+Z_2(y)$. Para una sola trayectoria bastan los saltos iniciales. Así queda [102, (2)] sin acudir a una convención externa de continuidad de los caminos en la entrada. Las desigualdades entre cortes permiten precisamente los recorridos testigo.

## 4. Introducción y tabla de costos

Los resultados se leen en una caja determinista con los mismos relojes de Poisson independientes de tasa uno, piso cero para las visitas y OSBD, perfiles admisibles y $\nu\ge1$ fijo. Contrasté la tabla con los enunciados de los capítulos correspondientes.

* [92, (1)] y [94, (1)] dan ambos signos para $2\le m\le\ell^\nu$, incluso si el perfil se elige mediblemente con los relojes. La exclusión de $m=1$ es correcta.
* [99, (2)] da la esperanza de $\Sigma$ hasta $m=\ell^2$ con la potencia $1/1000$. Para evitar que se herede de [103, §1] su rango más corto, conviene definir $\Sigma$ directamente como la suma de los costos de las llegadas buenas de tamaño dos de [97, §5] en la región de [99, §1], sobre la canónica de [97, §1]. Se usa una selección determinada entre posibles empates. El aislamiento por sí solo no define las llegadas buenas.
* En el rango corto, las dos partes positivas de [103, (1)] tienen exponentes $1/250$ y $1/30000$. Su suma da la cota de la tabla para $V$ y para $H_G$, con el mismo exponente menor. Esto compara el costo aleatorio con $\Sigma$ en esos relojes. El paso de $\Sigma$ a su media sólo se hace para calcular la esperanza.

**Precisión de alcance.** La frase «La ausencia de marcas comunes exige una separación entre dos competidoras» omite el control de los déficits y la excepción de [102, §1]. En [103, §4] se paga por separado la contribución de $L-V>b$, con $b=\sqrt\ell\,\ell^{1/5000}$, por [103, (5)]. En $L-V\le b$ las dos cadenas tienen déficit a lo sumo $b<B_0$. Sólo entonces, en el acierto simultáneo de [102], la falta de una marca común en alguno de los dos grupos de [103, §3] fuerza cortes separados. [101, (2)] controla esa separación junto con la omisión. Esta restricción debe acompañar la explicación introductoria. La prueba de [103] ya la respeta. También es correcto distinguir los tramos entre marcas, que pueden solaparse, de las ventanas disjuntas donde se cobra la pérdida.

## 5. Forma, pendiente y cambio de centro

En [103, §5], con $m=\lfloor\ell^{3/2+1/10000}\rfloor$ y $\gamma=1/2-1/100000$, [67, (1)] y [72, (1)] dan error por fila $O(\ell^{-1-17/300000})$. Es menor que el de [103, (2)] por fila. La constante positiva $\kappa$ y el exponente $\xi=1/30000$ de (F) coinciden con [103, (2)–(3)].

Para $v=a_0-g$, al quitar la tangente de $a_0$ en [64, (2)] queda $v(\ell+h)-v(\ell)-(\beta-b_\ell)h$ dentro del valor absoluto. Con $H=2$, [72, (1)] y $h=\ell^{1/2-\xi/2}$, la división por $h$ da
$$
 |\beta-b_\ell|\le C_\gamma\big(
 \ell^{-2}+\ell^{-3/2-\xi/2}
 +\ell^{-1-\gamma-\xi/2}+\ell^{-4-\gamma+\xi/2}\big).
$$
Los dos primeros términos proceden de evaluar [103, (3)] en los dos puntos. Tomar $0<1/2-\gamma<\xi/2-\xi'$ da la pendiente de (F) uniformemente en el apoyo elegido, sin derivar el resto.

Bajo las hipótesis de (TW), $\sqrt t\,k^{-1/6}=\sqrt\ell\,k^{1/3}$. El nuevo centro resta en esas unidades
$$
  (\kappa+O(\ell^{-\xi}))\frac{k^{2/3}}{\ell^{3/2}}
     =(\kappa+O(\ell^{-\xi}))(k/t^{9/13})^{13/6}.
$$
Esto da el traslado negativo y la divergencia anunciada porque la altura normalizada con su centro original está acotada en probabilidad. Bajo las de (DL), el cambio del campo es
$$
  -K v(\ell)(t-s)/\sigma+(b_\ell-\beta)\tau(y-x)/\sigma .
$$
Para $\rho=K^{2/3}/\ell^{3/2}$ acotado, el término de pendiente es $O(\sqrt\rho\,\ell^{-1/4-\xi'})=o(1)$ en cada compacto. El otro aporta $-\kappa d^{13/6}(t-s)$ en el límite, simultáneamente en los perfiles. Conviene explicitar que se mantienen las hipótesis de (TW) y (DL), en particular el crecimiento de $k$ o $K$ aun si $d=0$. No encuentro un error de signo, potencia o uniformidad en esas consecuencias.
