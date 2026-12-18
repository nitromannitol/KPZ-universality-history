# Revisión adversarial de [198] · Repulsión condicional en puentes de muchas líneas

**14 de diciembre de 2026. Dictamen favorable a (2)–(8) y a la cota de aceptación.** Revisé [198](198_repulsion_condicional_en_puentes_de_muchas_lineas.md), versión ad21855bb91d. Se puede tomar $C_A=3A+49$ en (2) para $L$ suficientemente grande según $A,P$. No encontré una laguna. La prueba usa errores absolutos en la aproximación de los determinantes, incluso si una de las dos mitades tiene probabilidad de orden muy pequeña.

## 1. Orden estricto y determinante

Tomemos procesos de Poisson de tasa uno desde las posiciones $p_a$. Al desarrollar el determinante de sus transiciones se suman las asignaciones $a\mapsto q_{\pi(a)}$ con signos. En el primer encuentro se conservan las trayectorias hasta el instante de igualdad inclusive y se permutan las dos etiquetas en todos los saltos estrictamente posteriores. El instante y el par del primer encuentro quedan intactos. Es una involución que invierte el signo y conserva la medida, pues para la superposición con tiempos de salto ordenados cada sucesión dada de etiquetas tiene la misma densidad. La cancelación se hace antes de dividir por la probabilidad de las puntas. Los saltos son unitarios, sin simultaneidades casi seguramente. Sólo la asignación identidad puede quedar sin encuentro. Al dividir por su probabilidad se cancelan $\exp(-jT)$ y la potencia $T^{\sum_a(q_a-p_a)}$, comunes a las asignaciones posibles. Esto da (3) con valor cero para cada entrada de transición imposible.

Fijado el vector central $v$ de los puentes sin condicionar al orden ni al piso, en cada línea los tiempos de salto en las dos mitades son muestras uniformes independientes en los respectivos intervalos, con cuentas ya fijadas. También subsiste la independencia entre líneas. Así, escribiendo $P_o$ para la probabilidad del orden en el intervalo entero,
$$
    P_o=\sum_{v_1>\cdots>v_j,\ x\le v\le y}p(v)\,R(x,v)R(v,y).
$$
La condición de orden en el propio corte se impone en el índice de suma. No hay salto en ese tiempo determinista casi seguramente.

## 2. Aproximación uniforme del cociente

Sea $M=\mu T\in[U/2,4U]$. Cada factorial tiene argumento $M+\sqrt M\,d$, con $d=\beta_b-\alpha_a$ de módulo a lo sumo $2L^B$. Todos esos argumentos son positivos y comparables con $M$ para $L$ suficientemente grande según $B$. Al desarrollar Stirling en ese intervalo se obtiene
$$
 \log(1/(M+\sqrt M\,d)!)
  = M-(M+1/2)\log M-\tfrac12\log(2\pi)
    -\sqrt M\,d\log M-\tfrac12d^2
    +O((1+|d|^3)/\sqrt M).
$$
La variación del término con medio logaritmo cabe en el error. En cada cociente de productos, permutado respecto del diagonal, la parte constante y la lineal se cancelan. La cuadrática da
$$
  -\tfrac12\sum_a[(\beta_{\pi(a)}-\alpha_a)^2-(\beta_a-\alpha_a)^2]
    =\sum_a\alpha_a(\beta_{\pi(a)}-\beta_a)\le0
$$
por el mismo orden de ambos vectores. La perturbación total del exponente es a lo sumo $\eta=Cj(1+L^{3B})/\sqrt U=o(1)$, por lo que el error absoluto del cociente es $\le 2\eta$. Aun con los $j!$ términos, el logaritmo de la cota del error es a lo sumo
$$
  -\tfrac12L^{12}+3L^3\log L+O_B(1+\log L)\le -L^{11}.
$$
Queda (4), sin cota inferior sobre brechas centrales ni dependencia de la posición absoluta de los vectores.

## 3. Fórmula positiva, volumen y cambio de brecha

Al extraer $\exp(\alpha_j\beta_b)$ de cada columna y tomar las diferencias indicadas en §3 de [198], el desarrollo por la entrada final tiene signo positivo. Cada entrada de la nueva submatriz es
$$
 (\alpha_a-\alpha_j)\int_{\beta_{i+1}}^{\beta_i}
                          \exp((\alpha_a-\alpha_j)v_i)\,dv_i .
$$
Los factores por fila eliminan exactamente $\Delta(\alpha)/\Delta(\alpha_{<j})$. La multilinealidad por columnas y la extracción de $\exp(-\alpha_j v_i)$ en cada una dan (5) sin factor combinatorio. En el arreglo intercalado, si $u^{(j)}=\beta$ y $u^{(a)}$ es la fila de tamaño $a$, el peso de $\alpha_a$ es
$$
 w_a=u^{(a)}_a+\sum_{i<a}(u^{(a)}_i-u^{(a-1)}_i).
$$
Está entre el menor y el mayor elemento de la fila de tamaño $a$, por intercalado. La medida de integración es independiente de $\alpha$.

Para (6), en la porción elegida de esa integral cada coordenada de una fila se obtiene de la correspondiente de la anterior restando entre cero y $\delta/(4j)$. La desviación acumulada respecto a $\beta_i$ es $\le\delta/4$, así que las brechas siguen siendo $\ge3\delta/4$ y las elecciones de la fila siguiente se pueden hacer en todo el producto de intervalos. La fórmula para $w_a$ da incluso $|w_a-\beta_a|\le\delta/2$. El costo en el exponente normalizado es $\le j L^B\delta/2\le1$. Con $m=j(j-1)/2$ se obtiene
$$
 R_0\ge \exp(-1)\,\delta^m(\delta/(4j))^m,\qquad
 -\log R_0\le 1+2m(P+1)L+m\log(4j)\le L^{15/2}
$$
para $L$ grande según $P,B$. La primera potencia de $\delta$ proviene de $\Delta(\alpha)$ y la segunda del volumen.

Para (7), al subir las primeras $i$ coordenadas, el cociente de Vandermondes original sobre nuevo es
$$
 \prod_{a\le i<c}\frac{\alpha_a-\alpha_c}{\alpha_a-\alpha_c+b}
 \le\frac{\alpha_i-\alpha_{i+1}}{\alpha_i-\alpha_{i+1}+b}.
$$
En la integral normalizada el logaritmo del cambio del integrando es $b\sum_{a\le i}(w_a-\beta_a)$, acotado en módulo por $2jb L^B$. La positividad permite comparar las integrales. Trasponer el determinante da la misma desigualdad para un desplazamiento del segundo vector. Este cálculo no usa (6).

## 4. Aceptación y piso

Por (1), $N_a=y_a-x_a$ está entre $U/2$ y $5U$ para $L$ grande. Con $T=2U$, $z=x_1$, los módulos normalizados son $\le 2L^A$ y las brechas son $\ge\exp(-PL)/2\ge\delta$. Por (4) y (6),
$$
 P_o\ge \exp(-L^{15/2})-\exp(-L^{11})
       \ge\tfrac12\exp(-L^{15/2}).
$$

En la primera mitad del intervalo unitario la martingala de (8) termina en $2C(1/2)-N$, de generatriz exponencial $(\cosh\theta)^N\le\exp(N\theta^2/2)$. Su módulo domina $|C(v)-Nv|$. La desigualdad maximal para ambas exponenciales con $\theta=b/N$ cuesta $2\exp(-b^2/(2N))$. Se puede pasar de mallas densas al supremo con umbrales que suben a $b$. Al invertir el tiempo se usan los límites laterales del proceso de cuenta, que dan la misma cota para el supremo. Se obtiene (8) con $c=1/2$.

Tocar o atravesar cualquier piso admisible requiere una desviación de la última línea de al menos $L^6\sqrt U$ respecto de su interpolante. Antes de condicionar cuesta a lo sumo $4\exp(-L^{12}/10)$ usando $N_j\le5U$. Por resta la aceptación es $\ge P_o/2\ge\exp(-L^8)$. Esta comparación también sirve para el piso ausente y no exige independencia entre el orden y la desviación.

## 5. Desplazamiento y tercera potencia

Sea $B=A+10$, $b_*=\lfloor\sqrt U L^{-B-6}\rfloor$. La ventana central de [198, §5] tiene fallo libre $\le Cj\exp(-cL^{12})$ por (8). Dentro de ella, para $b_*\le b\le2b_*$ y $v'_a=v_a+b{\bf1}_{\{a\le i\}}$, cada cuenta de media trayectoria es $N_a/2+O(L^6\sqrt U)$, incluso tras el desplazamiento. Todas son $\ge U/8$ para $L$ grande. El orden estricto se conserva, pues sólo aumenta la brecha elegida. Para la cuenta $k$ de una línea el cociente binomial de la masa en $k$ sobre la de $k+1$ es $(k+1)/(N_a-k)$. El módulo de su logaritmo en todos los pasos es $O(L^6/\sqrt U)$. El costo acumulado en logaritmo es $O(j b_* L^6/\sqrt U)=O(L^{3-B})$, suficiente para $p(v)\le C p(v')$.

Los vectores reescalados de las dos mitades son, por pares sucesivos,
$$
 \frac{x-x_1}{\sqrt{\mu U}},\qquad
 \frac{v-x_1-\mu U}{\sqrt{\mu U}},\qquad
 \frac{y-x_1-2\mu U}{\sqrt{\mu U}},
$$
con las restas escalares en todas las entradas. Sus módulos y los del vector central trasladado están acotados por $C(L^A+L^6)\le L^B$. El cambio central en las primeras $i$ posiciones es $b/\sqrt{\mu U}$ y el costo exponencial de (7) tiene logaritmo $O(j L^{-6})=O(L^{-3})$. Si $g=v_i-v_{i+1}\in[1,l]$ y $l\le b_*$, en cada mitad el cociente relevante de brechas es $g/(g+b)\le l/b_*$. Por (4) y (7) cada probabilidad de orden original es a lo sumo $C(l/b_*)$ veces la desplazada más $C\exp(-L^{11})$. Al multiplicar, los términos de error siguen costando $C\exp(-L^{11})$ porque las probabilidades exactas no superan uno.

Se multiplica por $p(v)$ y se usa la comparación binomial sólo en el término principal. Para $v'$ fijo hay a lo sumo $\lfloor l\rfloor$ preimágenes entre todos los desplazamientos, porque $g$ determina $b=v'_i-v'_{i+1}-g$ y éste determina $v$. Al promediar sobre $b_*+1$ enteros aparece la tercera potencia. Se puede sumar sobre todos los $v'$ admisibles, incluidos los que hayan salido de la ventana. El término principal queda acotado por $C(l/b_*)^3 P_o$ por la suma de §1. El error absoluto se suma con $\sum_v p(v)\le1$, sin un factor de cardinal de la ventana.

En el numerador se descartó el piso. Al dividir, el término principal conserva su cota salvo factor dos y los errores suman a lo sumo
$$
 C\exp(L^8)\big(\exp(-L^{11})+j\exp(-cL^{12})\big)\le\exp(-L^9).
$$
Como $b_*\ge\tfrac12\sqrt U L^{-B-6}$, la potencia $3(B+6)+1=3A+49$ absorbe las constantes y permite también la cota trivial para $l>b_*$. El umbral de $L$ puede depender de $P$, sobre todo en (6). El exponente final es independiente de $P$. La cota es uniforme para cada índice de brecha fijado y para los datos condicionantes que cumplan las hipótesis.

## 6. Comprobación finita separada

En memoria y con aritmética racional contrasté (3) con el conteo recursivo de palabras de etiquetas de saltos que mantienen el orden en cada prefijo. En cada paso se incrementa una coordenada que aún está por debajo de su meta y que tras el salto mantiene el orden estricto. Se divide el recuento por el multinomial sin restricciones. También verifiqué la suma por el corte central de §1 para $2\le j\le4$, $x$ decreciente en $\{0,\ldots,4\}$, $y$ decreciente en $\{0,\ldots,7\}$ y $x\le y$. Hubo 914 pares y 15 384 vectores centrales admisibles sumando esos pares, sin discrepancias. La justificación uniforme es la de §§1–5.
