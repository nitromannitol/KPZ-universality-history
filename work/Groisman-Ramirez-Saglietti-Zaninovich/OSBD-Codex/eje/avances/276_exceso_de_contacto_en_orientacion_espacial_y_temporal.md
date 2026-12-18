# Exceso de contacto en orientación espacial y temporal

**14 de diciembre de 2026. Objetivo B.** El contacto entre la altura tardía en una fila y una lectura anterior en esa misma fila admite el mismo control de exceso que para filas distintas en un corte. La masa de separación ya no es uno. La diferencia se compensa por una respuesta en la época de la segunda lectura.

## 1. Enunciado

En el equilibrio ordinario de [269] sea $\rho=r(c)$, $M=c^{-1/2}$ grande, $v=v(\rho)$. Fijemos dos puntas deterministas
$$
                  a=(x,t),\qquad b=(y,0),\qquad x\le y,\quad t\ge0,
                                                                    \tag{1}
$$
con traslación simultánea admisible. Se excluye la igualdad de las dos puntas. En $u<0$ tomamos la arista $i,j=i+1$ y $h^j,h^{ji},h^{ij},X,d,B,D$ de [254, §1], mirando estas dos puntas. En particular
$$
 \begin{aligned}
      X&=h^{ji}-h^j,\quad d=h^{ij}-h^{ji},\quad r_0=(d_b-d_a)^+,\\
      B&=\min(r_0,(X_a-X_b)^+),\qquad
      D=\sum_{q=0}^{r_0-1}\min(X_a,X_b+q).
 \end{aligned}
$$
Se integra con $d\lambda$ de [254] sobre todas las aristas y todo $u<0$. Usamos $E$ para la separación elegida, definida en §3. Sea $p$ la probabilidad de que el menor origen óptimo de $a$ en el corte cero sea $y$ y sea $R$ el aumento en $a$ por una única marca adicional de $y$ justo en cero. A tiempo cero se incluye esa marca en las alturas de prueba. Para $x<y$ se tiene $p=0,R=0$.

Entonces
$$
 \begin{gathered}
   B\ge E,\qquad \int B\,d\lambda=v-\mathbb E R,\qquad
   \int E\,d\lambda=1-p,\qquad \mathbb E R\ge p,\\
   0\le\int(B-E)\,d\lambda\le v-1,                                 \tag{2}\\
   \boxed{\displaystyle
   0\le\int D\,d\lambda\le C\exp\left(-d_*\frac{\log M}{\log\log M}\right)}
                                                                    \tag{3}
 \end{gathered}
$$
con $d_*>0$ independiente de las dos puntas y $M$ grande. En particular se retira la restricción de edad de [258, (2)] uniformemente en la separación de destinos simultáneos.

Para la identificación de la varianza por el resultado interior, con $\chi(\rho)=\lim_{n\to\infty}\operatorname{Var}(S_n)/n$, se obtiene
$$
       0\le c\chi(\rho)-v\le C\exp\left(-d_*\frac{\log M}{\log\log M}\right),
       \qquad \chi(r(c))\sim 1/c .                                \tag{4}
$$
(4) usa además [254, (2)], con las fuentes y alcance de esa nota. La prueba de (2)–(3) no requiere conocer la existencia del límite que define $\chi$.

## 2. La masa de $B$ y el borde anterior

Usamos la integración de dos inserciones de [269, §1], capítulo 09 de la auditoría interior. Para el cálculo de la masa también cotejamos (Unidad) de `../avances/auditoria_kpz/prueba/17_contactos.md`, 054ba929901b8b99, dictamen favorable `lecturas/flujo.md`, 9e7821466d55b431, leídos el 14 de diciembre. Esa fórmula trata destinos simultáneos. Damos el cálculo para (1) con prueba constante.

Al insertar una marca en $i,u$ escribimos $A^a_i,A^b_i$ para las dos respuestas desde una misma ancla anterior. El potencial a promediar y sumar en las filas es $P(A)=(A_b-A_a)^+$. En $u=-T$ su media total tiende a cero por [269, (3)] a puntas y precio fijos. Justo antes de cero la media total tiende a
$$
                        \mathbb E(f_y(0)-R)^+=v-\mathbb E R .
$$
Sólo la marca en $y$ afecta a $b$ en el límite. Por contracción $0\le R\le f_y(0)$. El paso al borde se justifica en los conos finitos de un horizonte acotado usando (3) de [269] para integrabilidad uniforme. Si $x=y$ y el camino elegido hacia $a$ usa el origen $y$ a tiempo cero, la marca eleva ese origen al menos en uno, dejando intacto el futuro. Así $R\ge1$ en ese evento y $\mathbb E R\ge p$.

Para precisar el integrando, escribamos $H=h^{ji}=h^i\vee h^j$ y $U=H-h^i$. La variación al mover la marca de prueba hacia delante por la arista en el fondo sin las dos marcas es
$$
             P(U+d)-P(U)-P(X+d)+P(X)
                       =P(d)-P(X+d)+P(X).
$$
En efecto, si $U_k>0$ para una coordenada, $d_k$ alcanza el techo común $(1+h'_i-h'_j)^+$ con $h'_i,h'_j$ las alturas tras las marcas simples. Esto da $P(U+d)=P(U)+P(d)$, considerando si son positivas ambas coordenadas de $U$, una o ninguna. La fórmula de variación sale por compensación de los dos órdenes, como en (Rutas) de 09. Sólo intervienen filas contiguas. En cada horizonte finito el paso de sumas e integrales es válido por las cotas de conos y (2)–(3) de [269] para las respuestas.

Se cumple $d_a>d_b\Rightarrow X_b=0$. Si $d_a>0$ y $X_b>0$, entonces hay acceso de $j$ a $a$ y de $i$ a $b$. La primera trayectoria a tiempo cero está en una fila $\le x\le y$. Por cruce e intercambio se tiene $1+P_j-P_i\le1+Q_j-Q_i$ con $P,Q$ los premios hacia $a,b$. De $X_b>0$ se sigue que la opción desde la altura $h'_i$ gana frente a $h^j$ en $b$. Así
$$
                 d_a\le(1+P_j-P_i)^+
                       \le(1+Q_j-Q_i)^+=d_b.
$$
En conclusión la variación es
$$
           (d_b-d_a)^++(X_b-X_a)^+-(X_b-X_a+d_b-d_a)^+=B .
$$
Integrando antes de cero y enviando $T\to\infty$ se obtiene la primera identidad integral de (2).

## 3. Separación y cobro del exceso

Elegimos los caminos por el predecesor izquierdo en los empates, como en [269, §2]. Sea $E$ la indicadora de que al añadir una sola marca de $j$ a tiempo $u<0$ los dos caminos elegidos pasan de estar juntos en $i$ a quedar en $i$ hacia $a$ y en $j$ hacia $b$. Para ver $B\ge E$ usamos (Borrar) de I.14 de densidad fija, versión de [254, §1], con el siguiente argumento determinista. En la separación, las alturas previas verifican $h_i\ge h_j$ y los valores con la marca son $h_i+P_i$, $1+h_i+Q_j$. Por el desempate,
$$
                           P_i\ge1+P_j,\qquad Q_i<1+Q_j.
$$
La segunda es estricta porque un empate permitiría el sitio izquierdo inmediatamente después de la marca en el camino elegido hacia $b$. Se admiten $P_j,Q_i=-\infty$. De ahí
$$
       X_a=f_i,\quad d_a=0,\quad X_b=(f_i-(1+Q_j-Q_i))^+\le f_i-1,
                         \qquad d_b=f_i-X_b .
$$
Por tanto $B=f_i-X_b\ge1$ y la presencia de las dos épocas no altera la conclusión.

A tiempo cero las filas elegidas son $I_x(t)\le x\le y$ e $y$. Cuando difieren, los caminos ordenados tienen una sola separación al leer hacia delante desde un origen común, por la regla coherente de desempate. Cuando coinciden no hay tal separación antes de cero. A precios fijos la coincidencia en el pasado remoto tiene probabilidad que tiende a uno. En efecto $I_x(t)$ tiene distancia a $y$ acotada en probabilidad por el cono a duración fija. Para todos los sitios en un intervalo fijo hasta $y$ se pide la coincidencia de sus orígenes elegidos a tiempo $-T$, de probabilidad tendiente a uno por [269, §2] y la unión en los vecinos. Se retira luego el intervalo. Esto no supone independencia de $I_x(t)$ y los caminos anteriores. Por Mecke y convergencia monótona resulta $\int E\,d\lambda=1-p$. Junto con §2 se obtiene (2).

La prueba de [254, (3)] se mantiene con (1). En efecto [254, (4)–(5)] sólo compara los valores terminales con los dos precios en la arista y usa integralidad. La palabra de [254, §3] ocurre íntegramente en la unidad anterior a $u<0$, con nuevo ensayo en $u-\tau/2$, también antes de ambos destinos. Impone $B=1$ y $E=0$ allí por $h_i<h_j$ en el nuevo ensayo. La contracción y la multiplicidad de [254, §4] no usan el orden de las épocas. Se puede hacer primero en $-N<u<0$ y ampliar el dominio de cobro de $B-E$ a todas las edades por positividad. Por (2) queda, con $k_i$ de [254] y todo entero $L\ge2$,
$$
              \int D{\bf1}_{\{f_i\le L,k_i\le L\}}\,d\lambda
                       \le(CL)^{CL}(v-1).
$$
El resto es $\le C e^{-dL}$ por [275, (2)], pues $D\le f_i^2{\bf1}_{\{X_a>0,\,d_b>d_a\}}$. Por [208, (4)] se tiene $v-1\sim1/M$. Tomando $L=\lfloor c_*\log M/\log\log M\rfloor$ con $c_*>0$ suficientemente chico, el primer costo es $O(M^{-1/2})$. Así se obtiene (3).

## 4. Escala de varianza

Para los destinos $(0,0),(n,0)$, $n\ge1$, el integrando $I$ de [254] satisface $I=D+B/2$, por lo que la masa $M_n(\rho)=\int I\,d\lambda$ cumple
$$
             v/2\le M_n(\rho)\le v/2+
                             C\exp(-d_*\log M/\log\log M).
$$
Bajo (VarianzaLibre) de III.101, versión 1c082de9ff1a19bb del tomo III de densidad fija con el estado de revisión precisado en [254, §1], $c\chi=2\lim_n M_n$ a cada precio fijo. Se deduce (4), en la convención de gradientes enteros y varianza por sitio. No se usó una tasa de convergencia uniforme de $M_n$ ni se pasó primero al límite de precio en una integral de edad acotada. La identificación interior es un insumo adicional en este último paso. $\square$
