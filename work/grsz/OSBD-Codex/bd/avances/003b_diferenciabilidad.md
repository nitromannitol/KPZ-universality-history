# 003b · Diferenciabilidad interior por selección del primer cruce

14 de diciembre de 2026, versión 2. Ley, notación y modelo de 003 v1 §§1–6. La mejora de usar el primer tubo exitoso con un solo conector proviene de la revisión independiente de 003. Se conservan las demostraciones de 001 y 002 v2. No se supone que $g$ sea no constante.

## 1. Masa en la corona

En un compacto interior sean $a=\mu(B(c,\rho^{1000}))$ y $b=\mu(B(c,\rho)\setminus B(c,\rho^{1000}))$. Para $\rho$ suficientemente pequeño existe una constante uniforme $\epsilon_0>0$ tal que
$$
        a\ge\rho^{1/10000}\quad\Longrightarrow\quad
                b\ge \min(\epsilon_0,a^{12}).
 \tag{13b}
$$
Si no, existe una sucesión $\rho\downarrow0$ con $a\ge\rho^{1/10000}$, $b\to0$, $b\le a^{12}$. Pongamos
$$
 m=\max(\rho^{1/10000},b^{1/12})\le a,\qquad p=m^{21/2} .
$$
Conservamos en 003 las escalas de direcciones $\rho,d_0=\rho^{1000}$ y todos los rangos de $s,n$. La pérdida en (15) pasa a ser $m^{12}z$.

En (16) afirmamos ahora la cota $p$ para cada signo. Si un cruce tuviese probabilidad mayor, se lo traslada al intervalo $[0,n]$ en $M=\lceil\rho^{-1/10}\rceil$ tubos disjuntos con centros transversales a distancia $\le1$ de $-\xi 30 k s$, $1\le k\le M$. El destino final es el entero más próximo a $c(n+d)$, $d=\rho^{-2}s$. Sea $K$ el primer índice exitoso, con cero si todos fallan. Por independencia, $Mp\ge\rho^{-1/10+21/20000}$ y la cola geométrica,
$$
 \mathbb P(K=0)\le \exp(-\rho^{-1/20}),\qquad
                       \mathbb E K\le p^{-1}.
$$
Al conectar las posibles salidas con el destino en la losa de duración $d$, el desplazamiento transversal tiene signo $\xi$ y módulo $\le Cks$ en el tubo $k$. Su cociente por $d$ es $\le\rho$. Se pide un error respecto a la forma de a lo sumo $ms/4000$ en todos los conectores, con fallo menor que toda potencia de $\rho$ por (10) y $m\ge\rho^{1/10000}$. En el éxito el conector seleccionado cuesta por (15) a lo sumo $ms/4000+Cm^{12}K s$ en el premio corregido. Se conserva el origen libre. La media de la segunda pérdida es $\le Cm^{3/2}s=o(ms)$. En el fallo queda disponible la permanencia desde el destino. El error de (14) es $O((n+d)d_0)=o(ms)$, mientras el exceso del cruce supera $ms/1000$. Esto contradice la cota de la media afín a tiempo $n+d$. Usar aquí un número de tubos que dependiese sólo de $m$ no garantizaría que la probabilidad de no encontrar ningún cruce pagase el costo $O(n+d)$ en el fallo.

## 2. Resto de la prueba y módulo

En 003 §3 la cota tras el cambio de intensidad pasa a $C\sqrt p$ y tiende a cero. La velocidad de crecimiento mínima de $s$ y las cotas de acceso no cambian. En §4 se usa $J=\lceil1.02\log_2(1/m)\rceil$, que tiende a infinito y es a lo sumo el valor original. En (20) la unión de fallos sigue siendo $o(1)$, la pérdida de extensión es $o(ms)$ por $2^{-J}\le m^{1.02}$ y $s^{-1/10}\le C\rho^2$, y el último costo de unión es $O(2^{10J}p)=O(m^{3/10})$. En §§5–6 sólo se exigía que $q_0$ fuese fijo, (19) costara $o(1)$ y $\sigma s$ divergiera. La misma contradicción prueba (13b).

Para un átomo interior la masa de la corona tiende a cero mientras $a$ se mantiene positiva. Así no hay átomos, $g$ es de clase $C^1$ en $(-1,1)$ y $R=-g'$. Sea $\rho_{j+1}=\rho_j^{1000}$ con $\rho_0$ pequeño fijo y $M_j=\mu(B(c,\rho_j))$. Por acotación de la masa en el compacto ampliado, o bien $M_{j+1}<\rho_j^{1/10000}$ o bien $M_j-M_{j+1}\ge d M_{j+1}^{12}$ con $d>0$ uniforme. Se sigue por inducción $M_j\le C(j+1)^{-1/11}$. En efecto tomando $\gamma=1/11$, basta que $C(j+2)^{-\gamma}$ domine la primera alternativa y que $d C^{12}(j+2)^{-1-\gamma}\ge C[(j+1)^{-\gamma}-(j+2)^{-\gamma}]$, posible con $C$ grande. Eligiendo el mayor $j$ con $\rho_j\ge |x-y|$ obtenemos en compactos interiores
$$
 |g'(x)-g'(y)|\le
 C\big[\log\log(\mathrm e^{\mathrm e}+1/|x-y|)\big]^{-1/11}
 \quad (x\ne y).
 \tag{13c}
$$
Esto no prueba la concavidad estricta, la diferenciabilidad de $v$ ni la existencia de una pendiente no nula.
