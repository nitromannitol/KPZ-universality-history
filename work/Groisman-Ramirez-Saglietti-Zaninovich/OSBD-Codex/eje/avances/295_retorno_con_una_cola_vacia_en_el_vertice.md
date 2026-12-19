# Retorno con una cola vacía en el vértice

**14 de diciembre de 2026. Objetivo A.** El costo de un retorno a un nivel bajo de la brecha por sí solo admite una cota inversa de raíz del horizonte. Para diferenciar las probabilidades en el vértice de [294] usamos la condición de que una de las colas esté vacía en ese retorno.

## 1. Afirmaciones en un semieje

Usamos las cuatro letras de [294, §2], con $i_0=j_0=0$, cuarto reloj denotado por $N'$ y $y_0\ge0$ arbitrario. Escribimos $x=\mu-1\in[0,1]$, $q=1/\mu$ y $H_q$ para [294, (3)]. La ley de las tres primeras letras es la transformada (4) de ese capítulo, también cuando $x=0$. Para $k\ge0$ entero y $t\ge1$,
$$
 \begin{aligned}
  \Pr\{j(t)\le k\}&\le C(1+k)^C t^{-3/2},\\
  \Pr\{j(t)\le k,\ i(t)y(t)=0\}
        &\le C(1+k)^C t^{-3/2}(t^{-1/16}+x^{1/8}).                 \tag{1}
 \end{aligned}
$$
En particular para $u\ge1$,
$$
   \boxed{\displaystyle
    \Pr\{\exists t\ge u:j(t)\le k,\ i(t)y(t)=0\}
           \le C(1+k)^C u^{-1/2}(u^{-1/16}+x^{1/8}).}              \tag{2}
$$
Se incluyen ambos lados de cada marca. Sin exigir cola vacía vale la cota sin el último paréntesis. Las constantes no dependen de $x,y_0,k,t,u$.

## 2. Densidad al final de un prefijo

Sea $p_s(m)=e^{-s}s^m/m!$ para enteros $m\ge0$. Bajo la ley de las tres letras, para $i,j\ge0$,
$$
 \begin{aligned}
  d_t(i,j)&=\frac{\Pr\{i(t)=i,\ j(t)=j\}}{H_q(i,j)}\\
   &= q^i\sum_{a\ge i+j} p_{\mu t}(a)p_{\mu t}(a-j)
          \sum_{w=0}^{a-i-j} p_t(w)
    \frac{(j+1)(a-j-w+1)(a-w+2)}{(a+1)(a+2)(a-j+1)}.               \tag{3}
 \end{aligned}
$$
Para comprobarlo quitamos la transformación y retenemos la supervivencia. Es [03, (1)] con totales de $P,E,N$ iguales a $a,a-i-j,w+i$. El máximo en $E,N$ vale $a-j$, pues el exceso de éste sobre $E$ es $i$. Al dividir el conteo $F(a,a-j,w)$ por el multinomial con los totales originales, los factoriales restantes convierten las últimas dos masas de Poisson en las de parámetros $\mu t,t$ en $a-j,w$ con factor $\mu^{-i}$. La fracción de (3) está entre cero y uno por la fórmula de trayectorias ordenadas con totales $a,a-j,w$.

Para $t\ge1$ se sigue, con $L$ fijo arbitrario y $r_+=\max(r,0)$,
$$
 \begin{aligned}
 d_t(i,j)
   &\le C_L (1+j)q^i t^{-5/2}(1+x^2t)
          \left(1+\frac{(i+j-xt)_+}{\sqrt t}\right)^{-L},\\
 \sum_{i\ge0}(1+i)d_t(i,j)&\le C(1+j)t^{-3/2}.                     \tag{4}
 \end{aligned}
$$
En efecto se mayora $p_{\mu t}(a-j)$ por $C/\sqrt t$. Para $a-j\ge t/2$ el denominador es $\ge d t^3$ y el numerador $\le C(1+j)(1+|a-w|)^2$. En la suma de dos Poisson independientes $a,w$ de medias $\mu t,t$ con $a-w\ge i+j$ se usan los momentos de todo orden de $(a-w-xt)/\sqrt t$, uniformes para $t\ge1$. Así se obtiene el factor de cola y se paga a lo sumo $C_L t(1+x^2t)$ antes de ese factor. Para $a-j<t/2$ usamos $p_{\mu t}(a-j)\le C e^{-dt}$ y la cota uno de la fracción, manteniendo el mismo control de cola mediante $a-w\ge i+j$. Es la primera estimación. Si $x\sqrt t\le1$, al sumar con $1+i$ el factor de cola cuesta $O(t)$ con $L>2$. Si $x\sqrt t>1$ basta $\sum_{i\ge0}(1+i)q^i=(1-q)^{-2}\le4/x^2$. Esto prueba la segunda.

Puesto que $H_q(i,j)\le C(1+j)^2(1+i)$, se deduce la primera línea de (1) y también
$$
   \Pr\{j(t)\le k,\ i(t)\le m\}
        \le C(1+k)^C t^{-3/2}(1+m)^2(t^{-1}+x^2).                  \tag{5}
$$
Se usó la primera línea de (4) para la segunda cota.

## 3. Dos órdenes opuestos al leer el sufijo

Para $t\ge4$ tomamos $s=\min(t^{1/4},x^{-1/2})$, con el segundo valor infinito si $x=0$. Entonces $1\le s\le t/2$. Usando (5) para $m=\lceil12s\rceil$ queda un costo además de $C(1+k)^C t^{-3/2}$ de a lo sumo $C(t^{-1/2}+x)$. Falta $i(t)>12s$, $j(t)\le k$ e $y(t)=0$.

Leemos las letras del sufijo de longitud $s$ con su ley ordinaria. Las probabilidades en $t-s$ se ponderan por $1/H_q$ y en $t$ por $H_q$, además del indicador de supervivencia del sufijo, por (4) de [294]. En particular, escribiendo $m_*$ para el total de las tres primeras letras del sufijo, si $m_*>10s$ usamos
$$
    j(t-s)\le k+m_*,\qquad
      H_q(i(t),j(t))\le C(1+k)^2(1+i(t-s))(1+m_*).
$$
Para un sufijo fijado, sumando sobre los estados iniciales con esos requisitos, la segunda línea de (4) da a lo sumo $C(1+k)^C(1+m_*)^C t^{-3/2}$. Aquí se puede ignorar la condición sobre $y$ y sumar su ley condicional en $t-s$. El prefactor $t^{-3/2}$ se conserva aunque $s$ no crezca con $t$. Como $m_*$ es Poisson de media $\le5s$, se paga a lo sumo $C(1+k)^C t^{-3/2} e^{-ds}$ en este caso.

Con $m_*\le10s$ la coordenada $i$ permanece positiva en todo el sufijo. Cada aumento de $j$ viene de $P$ y toda disminución de $N$. Denotemos ahora por $P_v,N_v,N'_v$ los totales en las últimas $v$ unidades, $0\le v\le s$. Para $j(t)=l\le k$ son necesarias las condiciones
$$
       j(t-s)=l+N_s-P_s,\qquad
       P_v\le N_v+l,\qquad N'_v\le P_v
                         \quad\text{para todo }0\le v\le s.        \tag{6}
$$
La primera desigualdad es la supervivencia al invertir los últimos $v$ tiempos. La segunda viene de $y(t)=0$, pues sólo se puede disminuir esa cola en $P$. Ambas se expresan sin el valor de $y(t-s)$. Como $i(t)>12s$, se tiene $i(t-s)\ge i(t)-10s\ge i(t)/6$. Pagamos el peso final por $C(1+k)^2(1+i(t-s))$. Sumando sobre $i(t-s)$ por la segunda línea de (4), la contribución a cada $l$ queda acotada por $C(1+k)^2 t^{-3/2}$ por
$$
       \mathbb E\left[(1+l+|N_s-P_s|)
           {\bf1}_{\{P_v\le N_v+l,\ N'_v\le P_v,\ 0\le v\le s\}}\right] . \tag{7}
$$
La esperanza aquí es para los tres Poisson ordinarios indicados de tasas $\mu,1,1$ en el orden $P,N,N'$.

Las probabilidades de las dos condiciones se multiplican como mayorante. En efecto dadas las cuentas de $P$ las probabilidades condicionales son una decreciente y otra creciente al agregar puntos. En una malla finita de $v$ esto se ve con los incrementos independientes de $P$ y la desigualdad para funciones de monotonía opuesta, que se prueba en una variable por copia independiente y en varias por inducción y condicionamiento. Se toman mallas diádicas crecientes que incluyan el extremo final y se usa continuidad lateral de las trayectorias. La primera probabilidad es a lo sumo $C(1+l)/\sqrt s$ comparando $P$ por debajo con tasa uno y aplicando reflexión. La segunda es $\le C/\sqrt s+xs$ por comparación con el mismo cambio de tasa y una unión sobre la posible marca extra. Como $x\le s^{-2}$ basta $C/\sqrt s$ en ella.

El factor anterior al indicador en (7) tiene cuarta norma a lo sumo $C(1+l)\sqrt s$ por los momentos de Poisson y $xs\le1$. Hölder da una cota $C(1+l)^2s^{-1/4}$ para (7). Tras sumar en $l\le k$, y usar $s^{-1/4}\le t^{-1/16}+x^{1/8}$, se obtiene la segunda línea de (1). El tramo $1\le t\le4$ se absorbe en la constante.

## 4. Paso a todos los tiempos tardíos

El proceso de tres letras transformado y cuarto reloj independiente tiene tiempo de espera exponencial de parámetro $2\mu+2\le6$, en todo estado. Si se visita el conjunto de (1) en $[u,\infty)$, en el primer acceso a partir de $u$ hay probabilidad condicional al menos $e^{-6}$ de permanecer en él una unidad entera. Las observaciones inmediatamente anteriores a los saltos están incluidas por constancia entre marcas, salvo un salto exactamente en $u$, de probabilidad cero. Por tanto basta multiplicar por $e^6$ la integral de la cota de tiempo fijo desde $u$. Esto da (2) y la variante sin exigir vaciado. En particular $j(t)\to\infty$ casi seguramente también con $\mu=1$. $\square$
