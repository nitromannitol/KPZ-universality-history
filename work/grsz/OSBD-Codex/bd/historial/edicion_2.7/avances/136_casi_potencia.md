# 136 · Casi una potencia antes del control uniforme de contactos

15 de diciembre de 2026, versión 1. BD bilateral, adhesión lateral clásica, Poisson unitarios en $\mathbb Z$, regresos con los mismos relojes. Usamos [001] v2 §§1–4, [002] v2 §§1–4, [010] v2 §1, [082] v1 §7 sólo hasta (524), [132], [134] y [135] v1. El argumento retoma [133] sin (515) ni (525), con la selección propuesta en prueba_kpz/fuentes/antes_de_activar.md. El último control de [135] requerido es (987). Las pruebas de primera norma de (524) y de comparación entre dos puntas están también en los capítulos 05–07 v1 de la reconstrucción. No empleamos el control espacial sin logaritmos ni la activación de [086].

Para el modelo desde el plano $B_T=h_0(T)$, y para $p$ en cualquier compacto interior de precios, antes de activar contactos se obtiene, con $d_1,d_2>0$ y $L,T$ suficientemente grandes,
$$
 \begin{aligned}
    U_p(L)&=|\{x:|x|<1,\ |R(x)-p|\le e^{-L}\}|
                       \le \exp(-d_1 L/\log L),\\
    \operatorname{Var}(B_T)&\le C T\exp(-d_2\log T/\log\log T).
 \end{aligned}
 \tag{990}
$$
La segunda conclusión aún tiene un exponente de mejora que tiende a cero. Lo nuevo es pagar una anchura angular que puede ser mucho menor que cualquier potencia inversa de $L$, antes de los resultados de [085] §6 y [087] §4.

## 1. Selección anidada

Si la primera desigualdad falla, hay $L\to\infty$ y precios $p$ en el compacto con $b=(-\log U_p(L))^+=o(L/\log L)$. Las elecciones siguientes se hacen antes de mirar los relojes. Tomemos
$$
       \varepsilon=\sqrt{(1+b)\log L/L}=o(1)
$$
y un máximo de $\exp(\varepsilon l/\log L)U_p(l)$ en $[0,L]$. Existe por semicontinuidad superior, ya que la condición sobre las pendientes es cerrada y las velocidades se integran en un intervalo de longitud dos. Denotemos la posición elegida por $l$. Comparar con el valor en $L$ y usar $U_p\le2$ da $l/L\to1$. Sean $\beta=e^{-l}$, $2a=U_p(l)$, $d$ centro del intervalo, $e_\sigma=d+\sigma a$ para $\sigma=\pm1$. Como en [133] todas las direcciones de esta banda pertenecen a un mismo compacto interior y
$$
 \begin{aligned}
   &-\log a\le b+\log2,\qquad
     U_p(l-w)\le 2a\exp(\varepsilon w/\log L)\qquad(0\le w\le l),\\
   &0\le v(p)-g(x)-px\le2\beta a\qquad(e_-\le x\le e_+) .
 \end{aligned}
 \tag{991}
$$
La última línea se integra desde un apoyo bajo el precio $p$.


Pongamos $S=\beta^{-2}a^{-1}L^{-20}$, $s_-=SL^{-100}$. Para $S^{1/2}\le s\le S$ definimos
$$
        b_s=S/s,\qquad
        h_s=L^2/\sqrt{as},\qquad
        \eta_s=L^6 b_s^{1/8}/\sqrt{as}.
$$
Se tiene $\log S\sim2L$, $\beta\ll h_s\ll\eta_s\le e^{-l/3}$ pues $\eta_s=\beta L^{16} b_s^{5/8}$ y $b_s\le S^{1/2}$. A cualquier precio en $[p-2\eta_s,p+2\eta_s]$ todo apoyo dista de $d$ a lo sumo $C a b_s^{1/32}$ por (991) con $w=\log(2\eta_s/\beta)$. El intervalo correspondiente contiene la banda original. Por tanto para $r=p,p\pm\eta_s$, con paso $h_s$ y referencia $d$, la cantidad $D$ de [135] es $\le C h_s a b_s^{1/32}$.

Aplicamos (979), (982) y (987) con horizonte $s$ y orden $\lceil L\rceil$. Para toda duración $u\le s$, a sitio determinista $z$, se tiene
$$
 \begin{aligned}
  |W_u(r;z)-uv(r)|&\le C L^2\sqrt{as}\,b_s^{1/32},\\
  |z-i-du|&\le C as\, b_s^{1/32}
                      \quad\text{para todo origen óptimo }i .
 \end{aligned}
 \tag{992}
$$
El fallo puede ser $\le S^{-M}$ con $M$ fijo arbitrario al escoger $C=C_M$. Aquí $A^2\le C L^3$, por lo que $A^2/h_s\le C L\sqrt{as}$. Las dos estimaciones valen para cada una de las losas prescritas, y para un número polinómico en $S$ de ensayos aun después de unión. Cuando $s\in[s_-,S]$ también admitimos en (992) $r=p\pm\kappa$, con $\kappa=\beta L^{90}$, pues en toda la banda ampliada de radio $2\kappa$ vale $U_p(l-\log(2\kappa/\beta))\le(1+o(1))2a$ por (991). En particular
$$
       v(p+\sigma\kappa)-v(p)-\sigma\kappa e_\sigma
                                       \le o(\kappa a) .
 \tag{993}
$$


## 2. Pasar el piso a la semilla

Para $S^{1/2}\le s\le S$, $n$ entero con $|n-ds|\le as/2+2$, probaremos con fallo $\le S^{-M}$ que hay acceso y
$$
       H_{0,s}(0,n)+pn-s v(p)
                         \ge-C_M L^6\sqrt{as}\, b_s^{5/32}.
 \tag{994}
$$
Basta trasladar el fallo y agrandar $C_M$ tras un número fijo de pruebas o un número polinómico con la potencia de fallo aumentada.

Sea $\tau$ la última marca de $n$ antes del final. Podemos exigir $\tau\ge s-C_M L$. Invertimos el ambiente anterior a esa marca y reflejamos el espacio. Sea $\widehat H$ el núcleo de duración $\tau$ en ese ambiente. Condicionalmente a $\tau$ los relojes son ordinarios. Por (54),
$$
       H_{0,s}(i,n)=\max_{|z+i|\le1}
                 \{\widehat H(-n,z)+\mathbf1_{\{z=-i\}}\}.
 \tag{995}
$$
Denotemos por $\widehat W$ las lecturas afines en ese mismo ambiente. La semilla de $-n$ llega a cero con el fallo admitido por el margen del compacto. Además, para $\sigma=\pm1$,
$$
  \tau\{v(p+\sigma\eta_s)-v(p)\}-\sigma\eta_s n
                 \ge \eta_s(a s/2-C'_M L)-2\beta a\tau .
$$
En efecto se evalúa a dirección $e_\sigma$ en (991). Esto domina estrictamente dos veces la tolerancia de (992) pues $\eta_s as=L^6 b_s^{1/8}\sqrt{as}$. De aquí en la recta de precio $p+\eta_s$ todo ganador hacia cero parte a izquierda de $-n$ y en la de precio $p-\eta_s$ a derecha. Si el desplazamiento no excediera $n$ en el primer caso, su oferta no superaría $\widehat W_\tau(p;0)+\eta_s n$, y lo mismo con signo opuesto para el otro.


Para $z>0$ usemos $r=p-\eta_s$ y el cruce con su ganadora hacia cero, que empieza a derecha de la semilla. Para $z<0$ tomemos $r=p+\eta_s$ y la orientación contraria. Se obtiene incluso sin exigir acceso adicional
$$
    \widehat H(-n,z)-\widehat H(-n,0)+p z
                 \le \widehat W_\tau(r;z)-\widehat W_\tau(r;0)+\eta_s |z|.
$$
Por (975), a ambos precios el primer término de diferencia a derecha está acotado en módulo por $C_M L^{3/2}\sqrt{as\,b_s^{1/32}}$ simultáneamente hasta radio $C'_M as\, b_s^{1/32}$, salvo el fallo fijado. Estas pruebas en el ambiente invertido se hicieron condicionalmente a $\tau$, con radio prefijado, y se reúnen con las del original sin pedir independencia entre ambos.

En la losa original tomemos ahora cualquier origen ganador $i$ hacia $n$ desde la recta de precio $p$. Por (992) para $u=s$, $|i|+1$ está bajo ese radio al elegir $C'_M$ suficientemente grande. En (995) la corrección $-pi$ puede cambiarse por $pz$ a coste acotado. Para la lectura desde cero tenemos la oferta $\widehat H(-n,0)+1$. Por tanto
$$
   W_s(p;n)-\{H_{0,s}(0,n)+pn\}
        \le C+C_M L^{3/2}\sqrt{as\,b_s^{1/32}}+C'_M\eta_s as\, b_s^{1/32}.
$$
Con (992) esto prueba (994).


## 3. Crecimiento del defecto

Usamos $D(s,n)=(s v(p)-pn-H^+_{0,s}(0,n))^+$ y $F(t)=1+\sup \mathbb E D(s,n)$ sobre $s\le t$ en la banda de (994), como en [132] §1. En $s\in[S^{1/2},S]$ la cota para $\mathbb E D(s,n)$ es $C L^6\sqrt{as}\,b_s^{5/32}$ por (994) y el coste determinista $\le C(1+s)$ en el fallo. Para $1\le s\le S^{1/2}$ tenemos el techo $C\sqrt{sL}+C\beta a s$ por (10) y (991), con el redondeo a coste acotado por Lipschitz de $g$ en compactos y la cota cruda a duración acotada.

Sólo al tiempo $S$ usamos el piso. Para algún entero $k$ entre $N=\lceil S^8\rceil$ y $2N-1$,
$$
          m_p((k+1)S)-m_p(kS)-S v(p)\le1
$$
por telescopía, pues el coste medio en esos índices es $\le C\sqrt{NS\log(2NS)}/N$ por (9). Sean $n_\pm$ los enteros más próximos a $(d\pm a/2)S$. En la evolución desde la recta leemos
$$
         Y_n=h_n((k+1)S)-h_0(kS)+pn-Sv(p).
$$
Su media es $\le1$ y $\mathbb E Y_n^-\le F(S)+C$ para ambos $n$ por la oferta desde cero en esa última losa. En fallo de acceso usamos la espera desde el destino y el coste de primera media polinómico por el cono, independiente del fallo exponencial. La diferencia de las dos lecturas tiene norma uno $\ge c\sqrt{aS}/L$ por (524), ya que $aS+O(1)$ está entre $\ell((k+1)S)^3$ y $c_0 ((k+1)S)^{1/6}$ para $S$ grande, con $\ell(x)=\log(2+x)$. Así
$$
                         F(S)\ge c'\sqrt{aS}/L .
 \tag{996}
$$


Elijamos $t,n$ con $1\le t\le S$, $|n-dt|\le at/2+2$, de modo que $\mathbb E D(t,n)/t^{1/4}$ esté al menos a la mitad del supremo hasta $S$. El cociente es $\ge c\sqrt a S^{1/4}/L$ por (996). Para $s\le S^{1/2}$ el techo anterior dividido por $s^{1/4}$ es a lo sumo $C S^{1/8}\sqrt L+C\beta a S^{3/8}$, despreciable en esas unidades por (991). Para $S^{1/2}\le s\le s_-$ el cociente es a lo sumo
$$
           C L^6 \sqrt a S^{1/4}(s/S)^{3/32}
              \le C L^{6-300/32}\sqrt a S^{1/4}.
$$
Entonces $s_-\le t\le S$, se cumple (957) de [132] con $\gamma=1/4$ y, para $Q=F(t)$,
$$
          Q\ge c\sqrt{at}/L,\qquad
             \beta at/Q\le C L^{-9},\qquad at\longrightarrow\infty.
 \tag{997}
$$
La comparación del supremo se aplica también a todos los tiempos $s\le t$, absorbiendo las duraciones $<1$ por el crecimiento del cociente elegido.

## 4. Franjas de seguimiento y de reserva

En las losas de duración $\le t$ de [132], a los tres precios $p,p\pm\kappa$, los premios corregidos $P+r\Delta X-v(r)\Delta t$ de las listas son $\le A=C L^{24}\sqrt{at}$ para todos los prefijos y sufijos con fallo conjunto de orden $t^{-4}$. Como en [133] §3 se consideran sólo $O(t^3)$ losas deterministas y posiciones en $[-100t^5,100t^5]$, se amplían las piezas por espera hasta malla exterior de paso uno con los bordes y se aplica (992) en todos los destinos con horizonte $t$ y $b_t\le L^{100}$. La misma tolerancia sirve en (994) para $t/K$ con cualquier $K$ fijo, pues $6+500/32<24$ y los factores fijos se absorben a $t$ grande. Así $A/(\kappa at)\le C L^{24+60-90}\to0$ en todo el rango.

Para cualquiera de los dos extremos $e_\sigma$ y $t/10\le s\le t$ tomemos $N=\lceil t^3\rceil$ losas de duración $s$. Desde cero hasta el sitio más próximo a $e_\sigma Ns$ se logra precio corregido a $p$
$$
             Z\ge-2\beta a Ns-C\sqrt{Ns\log(Ns)}-C=-o(NQ)
$$
salvo fallo $o(1)$, por (10), (991) y (997). Las posiciones permanecen en la caja anterior por el cono. Por (964) aplicado con (993) el error sumado de seguimiento es
$$
         \sum_k D_k\le4N A/\kappa+o(Nas)-2Z/\kappa+1=o(Nat).
$$
En efecto $\beta/\kappa\to0$ y $\sqrt{Ns\log(Ns)}/N=O(t^{-1}\sqrt{\log t})=o(A)$. Queda (958).

En la reserva con $K\ge2$ fijo y $s=t/K$, los desplazamientos redondeados pertenecen a la banda con tolerancia $as/2+2$. Por (994) se gana al menos $-A$ con la corrección de $p$. Para una óptima cualquiera se usan en cada corte el techo a precio $p+\sigma\kappa$ en el prefijo y el de $p$ en el resto. Por (993) el desvío respecto del eje de velocidad $d$ es a lo sumo $as+o(as)+3A/\kappa\le2as$. Así la reserva en (959) con $C_0=2$ conserva la óptima y el acceso salvo fallo $O(t^{-4})$, pagado con $O(t)$ en el déficit. Se contradice la proposición de [132] §1 y queda la primera línea de (990).

## 5. Salida temporal

En todo compacto de precios interiores las velocidades de apoyo son únicas y $c(p)=v'(p)$ es continua por la primera línea. En [135] con $q=p$ y $c=c(p)$ se tiene $D\le h U_p(\log(1/h))$. Para $h=T^{-1/2}\exp(\delta\log T/\log\log T)$ y $0<\delta<d_1/10$, esa anchura es $\le\exp(-3\delta\log T/\log\log T)$ para $T$ grande. A orden fijo (979) y (987) dan
$$
   \|W_T(p;0)-Tv(p)\|_m
          \le C_m\sqrt T\exp\{-\delta\log T/(2\log\log T)\}
 \tag{998}
$$
para todo $m\ge1$. En particular queda la segunda línea de (990) en el plano, todavía sin el uso de los contactos uniformes.

