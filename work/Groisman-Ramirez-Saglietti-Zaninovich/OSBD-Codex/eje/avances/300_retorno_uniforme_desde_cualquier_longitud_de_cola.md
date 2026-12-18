# Retorno uniforme desde cualquier longitud de cola

**14 de diciembre de 2026. Objetivo A.** Extendemos [295] con la misma ganancia de potencia, sin pérdida en la longitud inicial de ninguna de las dos colas. Esto permitirá aplicar una expansión en norma de operadores a [299].

## 1. La ley ordinaria en tres letras

Empezamos con $(i,j)=(m,0)$, $m\ge0$ entero, en [294, §2] antes de transformar. Escribimos
$$
 d_t^{(m)}(i,l)=\Pr\{\text{supervivencia},\ i(t)=i,\ j(t)=l\}.
$$
En las siguientes sumas $c,w,a,b,h$ son enteros con
$$
                    0\le h\le w\le b\le c,\qquad 0\le a\le m .
$$
Definimos $\beta=c-b,\ \alpha=m-a$. Con $p_t,S$ como en [297],
$$
 \boxed{\begin{aligned}
 d_t^{(m)}(i,l)
   & =\sum q^{w-h}p_{\mu t}(c+a)p_{\mu t}(b)p_t(h)S(a+\beta,b,h),\\
 l&=\min(c-w,\alpha+\beta),\qquad
 i=\alpha+\beta-l+w-h .
 \end{aligned}}                                                  \tag{1}
$$
La segunda línea restringe la suma.

En efecto, en los términos de [297, §3] la supervivencia equivale a
$$
     L_{N,P}(t)=P(t)=c,\qquad L_{E,N,P}(t)\le c+m .
$$
Tras invertir tiempo y alfabeto las formas en orden $P,N,E$ son
$$
                   (c),\qquad(c,w),\qquad(c+a,b,h)
$$
por entrelazamiento. Así $N(t)=w$, $E(t)=a+b+h-w$. Necesitamos además que $L_{E,N}(t)=a+b$ en la palabra original. Damos la justificación porque aquí se restringe a las dos **últimas** letras del alfabeto invertido.

La lectura por filas del tableau de inserción, de abajo arriba y dentro de cada fila de izquierda a derecha, conserva la mayor longitud débilmente creciente después de suprimir las letras inferiores a un umbral. Para verlo, las transformaciones locales
$$
      X Z Y\longleftrightarrow Z X Y\quad (X\le Y<Z),\qquad
      Y X Z\longleftrightarrow Y Z X\quad (X<Y\le Z)
$$
preservan esa longitud. Si las tres letras quedan, el único par que puede perderse es $X,Z$. Se sustituye por $X,Y$ en el primer caso o por $Y,Z$ en el segundo, respetando los vecinos. Al suprimir alguna letra inferior al umbral, las letras restantes están en el mismo orden. Para una fila $u Z v$ en la que se inserta $X$, con $Z$ la primera mayor, la palabra $u Z v X$ se transforma en $u Z X v$ por la segunda regla, moviendo $X$ hacia atrás a través de $v$ con la letra precedente como apoyo. Luego se obtiene $Z u X v$ por la primera regla. Es la fila nueva precedida por la letra expulsada. Iterando por las filas se obtiene la lectura anunciada al agregar cada letra de la palabra.

En nuestro caso las filas, en ese orden y omitiendo $P$, se leen como
$$
                       E^h N^w E^{b-w} E^a .
$$
Como $h\le w$, la mayor longitud es $b+a$, lo pedido. Por la fórmula de reflexión en [297, §3], $j(t)=c-\max(w,a+b-m)$ e $i(t)=m+c-j(t)-E(t)$. Esto da las restricciones de (1). Cada sucesión admisible de formas determina el tableau de inserción, y el número de registros se calcula por [69, §2]. Tras extraer las tres masas con argumentos $c+a,b,h$ queda el factor $\mu^{h-w}$ y el cociente de ganchos de la partición $(c+a,b,h)$, exactamente $S(a+\beta,b,h)$. Esto demuestra (1), también en $m=0$.

## 2. Mayorantes con y sin cola corta

Para $t\ge1$, $x\in[0,1]$, todos los enteros $m,l,s\ge0$, se tiene
$$
 \begin{aligned}
 \sum_{i\ge0}\frac{1+i}{1+m} d_t^{(m)}(i,l)
        &\le C(1+l)^C t^{-3/2},\\
 \sum_{0\le i\le s}\frac{1+i}{1+m} d_t^{(m)}(i,l)
        &\le C(1+l)^C(1+s)^2 t^{-5/2}(1+x^2t).
 \end{aligned}                                                   \tag{2}
$$
Todas las sumas son sobre probabilidades ordinarias con el peso explícito. Usaremos $z=x\sqrt t$, $r=l-\beta\ge0$ y $D=b-h\ge0$. Sumamos sobre $0\le\beta\le l$, absorbiendo pérdidas polinomiales en $1+l$. En la fórmula (1) se requiere $\alpha\ge r,\ b-w\ge r$ y al menos una igualdad.

Podemos suponer $b\ge t/2$. En caso contrario la masa $p_{\mu t}(b)$ suma exponencialmente poco. Más precisamente, en la primera alternativa $\alpha=r$ hay un solo $a$ y a lo sumo $b+1$ valores de $w$, en la segunda $b-w=r$ hay un solo $w$ y se puede sumar $p_{\mu t}(b+\beta+a)$ sobre $a$ por uno. Basta $S\le1$ y $(1+i)/(1+m)\le 1+l+b$. Para $b\ge t/2$ tenemos
$$
 S(a+\beta,b,h)\le C t^{-3}(1+a+\beta)
                              (2+a+\beta+D)(1+D).                   \tag{3}
$$
En sumas contra $p_{\mu t}(b)p_t(h)$ los momentos de $1+D$ tienen escala $\sqrt t(1+z)$ y los de $1+|b-\mu t|$ escala $\sqrt t$. Se entiende que se suman sólo términos con $h\le b$.

**Primera alternativa.** Si $\alpha=r$ entonces $i=w-h$, $a=m-r$. El cociente $(1+a+\beta)/(1+m)$ es $\le1+l$. Para $j=0,1$ usamos
$$
 (1+a+\beta)^j p_{\mu t}(b+\beta+a)
     \le C t^{-1/2}\big(\sqrt t+|b-\mu t|\big)^j .                 \tag{4}
$$
Se sigue de la cota local de Poisson y $\sup_d |d-\mu t|p_{\mu t}(d)\le C$, por Stirling y las colas. Para $i\le s$ basta $\sum_{i=0}^s(1+i)q^i\le(1+s)^2$. Sustituyendo en (3) y promediando queda $C(1+l)^C(1+s)^2 t^{-5/2}(1+z)^2$. Para todos los $i$ se usa la cota $(1+D)^2$ en esa suma si $z\le1$ y $4/x^2$ si $z>1$. Resulta la primera línea de (2).

**Segunda alternativa.** Si $b-w=r,\ \alpha>r$ entonces $w-h=D-r$ e $i=m-a-r+D-r$. Para $i\le s$ sólo hay $s+1$ valores posibles de $a$ a $b,h,\beta$ fijos. Se usa otra vez $(1+a+\beta)/(1+m)\le1+l$, ahora con $1+i\le1+s$, junto con (4). Esto da la segunda línea de (2).

Para todos los $i$ necesitamos la ganancia de $q^{D-r}$. Para cada $0\le v\le4$,
$$
 \sum_{b,h:\ D\ge r}p_{\mu t}(b)p_t(h)\,
     q^{D-r}(1+D+|b-\mu t|)^v
                \le C(1+l)^C t^{v/2}.                             \tag{5}
$$
Si $z\le1$ esto se sigue por momentos. Si $z>1$ y $r\ge xt/4$, basta $z\le4l$. En el resto, cuando $D<xt/2$ se usa la desviación de orden $xt$ respecto de la media de la diferencia con probabilidad $\le C e^{-c_0 z^2}$ y Cauchy–Schwarz. Cuando $D\ge xt/2$ el peso es $\le e^{-c_1 x^2t}$. Ambas ganancias absorben cualquier potencia fija de $1+z$.

Si $m\le\sqrt t$, en (3) sumamos $1+a+\beta$ sobre $a\le m$ por $C(1+l)(1+m)^2$ y pagamos la masa con argumento $b+\beta+a$ por $C/\sqrt t$. Usando $(1+i)/(1+m)\le1+D/(1+m)$ y (5) queda como cota
$$
   C(1+l)^C t^{-7/2}(1+m)^2 t(1+\sqrt t/(1+m))
                        \le C'(1+l)^C t^{-3/2}.
$$
Si $m>\sqrt t$, sumamos esa masa con las potencias $j=0,1,2$ de $1+a+\beta$ por $C(\sqrt t+|b-\mu t|)^j$ por momentos. El cociente de pesos es $\le1+D/\sqrt t$ y (5) da nuevamente $C(1+l)^C t^{-3/2}$. Esto completa (2).

## 3. Dependencia lineal en el nivel bajo

La primera cota de (2) admite $C(1+l)$ en lugar de $C(1+l)^C$ cuando $l\le\sqrt t$. En efecto $r\le m$ en las dos alternativas. Por tanto sólo hay $1+\min(m,l)$ posibles $\beta$. En (5) el polinomio en $1+l$ se puede quitar, pues si $r\ge xt/4$ basta $z\le4r/\sqrt t\le4$. Para cada $\beta$ fijo en la primera alternativa usamos $(1+a+\beta)/(1+m)\le1+l/(1+m)$, sin más pérdidas por $\beta$ en (4). En la segunda para $m>\sqrt t$ los momentos en la suma sobre $a$ son uniformes en $\beta$. Para $m\le\sqrt t$ se usa $1+a+\beta\le(1+m)(1+l/(1+m))$ en el primer factor y $2+a+\beta+D\le C\sqrt t+D$ en el segundo. No hay otra pérdida por $\beta$ y el costo total admisible es
$$
                  (1+\min(m,l))(1+l/(1+m))\le 2(1+l).
$$
El término $b<t/2$ es exponencialmente pequeño aun con pérdidas polinomiales en $1+l$. Esto demuestra el refinamiento.

## 4. Una cola vacía y regularidad del núcleo alto

Sea ahora $j(0)=0,\ i(0)=m\ge0,\ y(0)=n\ge0$ cualesquiera, con las cuatro letras de [294] y la ley transformada. Para $t\ge1$,
$$
 \boxed{\displaystyle
 \Pr\{j(t)\le k,\ i(t)y(t)=0\}
        \le C(1+k)^C t^{-3/2}(t^{-1/16}+x^{1/8}).}                \tag{6}
$$
En efecto por (2) el caso $i(t)\le\lceil12s\rceil$ con $s=\min(t^{1/4},x^{-1/2})$ cuesta a lo sumo $C(1+k)^C t^{-3/2}(t^{-1/2}+x)$, usando $H_q(i,l)\le(1+i)(1+l)^2$ y dividiendo por $1+m$. Para $t\ge4$ y el resto aplicamos [295, §3] con ese mismo cambio de peso inicial. Si el sufijo de longitud $s$ cuenta más de $10s$ letras entre las tres primeras, la primera línea de (2) a tiempo $t-s$ y la cola de Poisson dan $C(1+k)^C t^{-3/2} e^{-c_0s}$, pues el número de letras acota el cambio de cada coordenada. En otro caso $i$ permanece positiva en el sufijo. El nivel a tiempo $t-s$ es $l+N_s-P_s$ para $j(t)=l\le k$, y vale a lo sumo $k+10t^{1/4}$. Podemos suponer $k+10t^{1/4}\le\sqrt{t-s}$, pues si falla se tiene $t\le C(1+k)^C$ y basta aumentar el polinomio de (6). Por §3 la cota a cada $l$ es
$$
 C(1+k)^C t^{-3/2}
 \mathbb E\left[(1+l+|N_s-P_s|)
        {\bf1}_{\{P_v\le N_v+l,\ N'_v\le P_v,\ 0\le v\le s\}}\right].
$$
Las letras de la esperanza se leen desde el final con su ley ordinaria. La cota es uniforme en $n$ porque $y(t)=0$ implica la condición sobre $N'_v$ sin requerir el dato de $y(t-s)$. La expectativa cuesta $C(1+l)^2s^{-1/4}$ por las dos monotonías opuestas y Hölder de [295, §3]. Resulta (6).

Sea $K(t,x)$ el núcleo alto completo en $\mathcal S$ de [299] a duración $t$ y $G(x)$ su integral. Usamos la norma
$$
            \|P\|_h=\sup_z h(z)^{-1}\sum_{z'}|P(z,z')|h(z').
$$
Entonces existe $G_1^{\rm der}$, la integral de $\partial_x K(t,0)$ convergente en esa norma, tal que
$$
              \|G(x)-G(0)-xG_1^{\rm der}\|_h\le C x^{1+1/16}.
                                                                    \tag{7}
$$
La afirmación incluye cada bloque de [299], con los pesos restringidos correspondientes.

En efecto $H_q(i,0)=1+i$ y (6) da para $t\ge1$
$$
            \|K(t,x)\|_h\le Ct^{-3/2}(t^{-1/16}+x^{1/8}).
$$
En una fila, cada trayectoria con peso $h(z')/h(z)$ se diferencia a tiempo fijo por la densidad de las dos letras con tasa $\mu$. En orden $b=1,2$ se paga a lo sumo $C_b(\sqrt t+|P(t)+E(t)-2\mu t|)^b$ por trayectoria. Como el peso es $\le 1+N(t)$, el momento $p$ de ese costo contra la ley ordinaria ponderada sin restricciones es a lo sumo $C_p t^{bp/2+1}$. Para $x\sqrt t\le1$ por Hölder con $p=256$,
$$
   \|\partial_x^b K(t,x)\|_h
          \le C t^{b/2+1/p-(25/16)(1-1/p)}
          \le C t^{-3/2-1/32+b/2}.
$$
La diferenciación a tiempo fijo en norma se justifica por dominación uniforme en el estado inicial por momentos exponenciales de las cuentas. En $t\le1$ todas estas normas son acotadas. Taylor hasta $x^{-2}$ con la última cota y los dos controles de cola después de ese punto dan (7), pues la cola de $K$ cuesta $O(x^{1+1/8})$ y la de $x\partial_x K(t,0)$ cuesta $O(x^{1+1/16})$. $\square$
