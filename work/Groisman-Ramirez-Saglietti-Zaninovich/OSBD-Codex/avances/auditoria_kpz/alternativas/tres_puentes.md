# Tres puentes y tres acercamientos por parada armónica

Recalculamos el costo probabilístico de los acercamientos ordenados de líneas que aparece en los lemas 6.2–6.4 de [Agarwal, Sarkar y Virág, versión 1, §6](https://arxiv.org/pdf/2611.18360v1#page=27). No necesitamos integrar en las posiciones de los acercamientos. La aplicación a geodésicas requiere además las propiedades del paisaje extendido, el paso a los acercamientos y un control de la probabilidad de remuestreo de líneas.

## 1. Enunciado

Sean tres puentes brownianos independientes $X_1,X_2,X_3$ de varianza dos por unidad, en $[0,1]$, con niveles iniciales y finales estrictamente decrecientes en el índice. El diámetro de los tres niveles finales es $\le m$, con $m\ge1$. Escribamos $x=X_1-X_2$ e $y=X_2-X_3$.

Fijados $0<c<1/2$, $0<\eta<1$ y $0<\epsilon\le1$, pedimos que $x,y>0$ en todo el intervalo y que se cumplan en orden débil $j$ acercamientos, $1\le j\le3$, en $[c,1-c]$. Un acercamiento requiere que el hueco especificado sea $\le\epsilon$. Las letras especificadas son alternas, por ejemplo $x,y,x$ para $j=3$ si se empieza por $x$. La probabilidad es a lo sumo
$$
              C_{c,\eta}(1+m)^C\epsilon^{j-\eta}.
              \tag{Tres puentes}
$$
La constante en la potencia puede tomarse absoluta. La pérdida arbitraria se puede eliminar, como se precisa al final. Las afirmaciones valen a longitud fija distinta de uno cambiando las unidades.

## 2. Supervivencia hasta una unidad de tiempo

Empecemos con tres movimientos brownianos independientes de varianza dos y sin deriva. En los huecos el generador es
$$
              2(\partial_{xx}+\partial_{yy}-\partial_{xy}).
$$

Permitimos desde ahora derivas constantes de módulo a lo sumo uno por línea. Se añade al generador $\mu\partial_x+\nu\partial_y$ con $|\mu|,|\nu|\le2$. Denotemos el generador completo por $\mathcal G$.

La probabilidad de supervivencia del orden durante una unidad de tiempo, partiendo de $x,y>0$, se acota simultáneamente por
$$
            C x,\qquad C y,\qquad Cxy,\qquad Cxy(x+y).
 \tag{Supervivencia}
$$
Por reflexión la densidad de un hueco inicial $x$ de varianza cuatro sin deriva, sin llegar a cero y con altura final $a>0$, es la diferencia de las densidades normales de medias $x$ y $-x$. Para la deriva se multiplica por $\exp(\mu(a-x)/4-\mu^2/8)$ pues la ley de los puentes no cambia. Si $x\le1$, se usa el valor medio en la diferencia de las densidades y se integra. Resultan las dos primeras cotas. Para el tercer mayorante, condicionalmente a la segunda curva las probabilidades de mantenerla debajo de la primera y encima de la tercera se multiplican. Son respectivamente decreciente y creciente en esa curva. Por asociación del browniano se obtiene una cota por el producto de las esperanzas. En mallas finitas se generan los valores como sumas de incrementos independientes y se aplica la desigualdad de covarianza para funciones crecientes por inducción en el número de incrementos. Se pasa luego a la prueba de orden en un conjunto denso y a la unión de márgenes estrictos positivos.

Para el último mayorante basta $x+y\le1$, pues si $x+y>1$ se usa el de dos huecos. Se restan los niveles por traslación común para poner las tres alturas iniciales $a_i$ en $[0,1]$. La densidad de llegada sin colisiones en $b_1>b_2>b_3$ sin las derivas es el determinante de las tres columnas
$$
       f(a_j)=\left((4\pi)^{-1/2}\exp(-(b_i-a_j)^2/4)\right)_{i=1}^3 .
$$
La fórmula resulta por cancelación en la suma alternada usando la primera colisión como en la prueba de (Separación) de 72.


Por restas sucesivas de columnas se extrae $xy(x+y)$ y quedan las columnas $f(a_1), f[a_1,a_2], f[a_1,a_2,a_3]$ de diferencias divididas, salvo signo. Cada coordenada $i$ se acota por la máxima de las derivadas hasta orden dos, $\le C e^{-c b_i^2}$. El factor para poner las derivas es $\le C e^{C\sum_i|b_i|}$ por la razón de densidades de llegada. Integrando se completa la prueba.

## 3. Parada sucesiva

Si $\tau$ es la primera colisión, para tiempos de parada $S\le T$ acotados por 10 se tiene
$$
 \mathbb E[\mathbf1_{\{T<\tau\}} H(x(T),y(T))\mid\mathcal F_S]
       \le C\mathbf1_{\{S<\tau\}} H(x(S),y(S))
 \tag{Parada}
$$
para cualquiera de los dos polinomios
$$
                  H(x,y)=x,\qquad H(x,y)=y(2x+y)
$$
y los obtenidos al permutar $x,y$. El número 10 se puede reemplazar por cualquier constante.

Sin derivas los polinomios son armónicos. Con derivas, sea $\psi$ una función suave acotada en $[0,\infty)$ que coincide con la identidad en $[0,1]$ y es constante a partir de dos. Para $H=x$ usamos $\widetilde H=e^{-\lambda\psi(x)}H$ y para $H=y(2x+y)$ usamos $\widetilde H=e^{-\lambda\psi(y)}H$, con $\lambda=4$. Entonces
$$
 cH\le\widetilde H\le CH,\qquad
                \mathcal G\widetilde H\le C\widetilde H.
$$
En el primer caso, tras dividir por el factor exponencial, el término en la primera derivada de $H$ tiene coeficiente $\mu-4\lambda\psi'(x)$, no positivo para $x\le1$. Para $x\ge1$ la derivada está dominada por $H$.

 En el segundo caso el término que queda además de un múltiplo acotado de $H$ es
$$
 (\mu+2\lambda\psi'(y))2y+(\nu-4\lambda\psi'(y))2(x+y).
$$
Para $y\le1$ es no positivo. Para $y\ge1$ ambos gradientes están dominados por $C H$. Esto prueba la desigualdad. Por Itô, $e^{-Ct}\widetilde H$ parado al salir del cuadrante es una supermartingala no negativa, por localización y Fatou. Se puede descartar el valor a la salida, lo que da (Parada) al usar las dos comparaciones.

Consideremos ahora un intervalo de tiempo de longitud a lo sumo cuatro seguido de una unidad más. Los acercamientos se piden en el primer intervalo y la supervivencia hasta el final del segundo. Se tiene cota $C\epsilon^j$, cualquiera sea el punto inicial en el cuadrante. Tomamos las primeras llegadas sucesivas a las franjas cerradas, permitiendo igualdad de tiempos. Se pueden truncar todas al extremo del primer intervalo y conservar el indicador de haber alcanzado realmente cada franja. Las cotas al retroceder son las siguientes.

- Para un acercamiento en $x$ basta $C x\le C\epsilon$ por (Supervivencia) aplicada al llegar.
- Para $x,y$, una vez en $y\le\epsilon$ se usa $Cxy\le C\epsilon x$. Se retrocede a la primera llegada por (Parada) con $H=x$ y se usa $x\le\epsilon$.
- Para $x,y,x$, en la última llegada usamos
$$
          xy(x+y)\le\epsilon y(2x+y).
$$
  En la segunda llegada, por (Parada), basta evaluar $y(2x+y)\le\epsilon(2x+\epsilon)$. Se retrocede a la primera con (Parada) para $x$ y la cota trivial para la constante. Allí $2x+\epsilon\le3\epsilon$.

Se ha usado Markov fuerte sólo para cobrar la supervivencia final. En los demás pasos una llegada fallida aporta cero. Con la primera letra $y$ se intercambian los huecos.


## 4. Puentes y partición temporal

Sea $t\in[0,1)$ y $s=t/(1-t)$. El proceso
$$
                   \frac{X_i(t)}{1-t}
$$
tiene en parámetro $s$ ley de movimiento browniano de varianza dos, con inicio $X_i(0)$ y deriva $X_i(1)$. En efecto, la media es $X_i(0)+sX_i(1)$ y la covarianza a tiempos $s,s'$ es $2\min(s,s')$. Los tres procesos son independientes. Quitamos una deriva común, dejando módulos de las derivas a lo sumo $m$. El orden se conserva y en los tiempos de prueba las nuevas franjas son de ancho a lo sumo $\epsilon/c$. Esos tiempos quedan en $[0,1/c]$ y se exige supervivencia para todos los tiempos finitos en la nueva escala.

Dividimos este último intervalo, prolongándolo si hace falta, en piezas de largo $m^{-2}$. Enumeramos en orden no decreciente los índices de las piezas que contienen los $j$ acercamientos. Sólo hay $O_c(m^{2j})$ listas. En cada lista unimos las piezas ocupadas consecutivas en bloques y a cada bloque le agregamos una pieza por la derecha en la que sólo pedimos supervivencia. Los bloques así extendidos tienen interiores disjuntos, incluso si los separaba una única pieza vacía. Se conservan los acercamientos en el orden que tenían dentro de cada bloque original.

Tras el cambio de escala a una unidad por pieza, con factor $m$ en alturas, las derivas tienen módulo a lo sumo uno. Por §3, para un bloque con $j'$ acercamientos la probabilidad, dado su inicio ordenado, se acota por $C(m\epsilon/c)^{j'}$. El resultado es uniforme en ese inicio y es trivial cuando $m\epsilon/c>1$. Si se llega sin orden podemos asignar probabilidad cero. Por Markov a los tiempos de comienzo se multiplican los costos, descartando los requisitos superfluos entre bloques. Sumando las listas,
$$
              \mathbb P(\text{orden y acercamientos})
                          \le C_c m^{3j}\epsilon^j .
              \tag{Puentes exactos}
$$
Este es el refuerzo sin pérdida de (Tres puentes). También permite ubicaciones coincidentes de los tres acercamientos. No requiere cotas inferiores de los huecos iniciales o finales.

