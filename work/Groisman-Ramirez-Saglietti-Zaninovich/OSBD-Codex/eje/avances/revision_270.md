# Revisión adversarial de los dos signos espaciales

**14 de diciembre de 2026. Dictamen favorable.** Revisé [270](270_dos_signos_espaciales_por_entrada_desde_una_fila.md), SHA-256 abreviado cb8d5c8ffd249c16. Se justifican (1), la localización desde (2) para **todos** los óptimos, (3) y (4) en los rangos indicados. Tomé [269, (1)–(2)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md), cbc8c04d04311e8d, como entrada. Ya está disponible el [dictamen favorable](revision_269.md) sobre esa versión. No encontré una corrección matemática necesaria.

## 1. Ley y dependencias

Se trabaja en la recta con gradientes enteros $\eta_i=h_{i-1}-h_i$ en equilibrio ordinario de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104. En cada corte determinista los gradientes son independientes del futuro de los relojes. Conviene mantener una sola ancla para comparar tiempos. Si se fija $h_0(0)=0$, la altura absoluta a tiempo $-T$ puede involucrar el futuro, pero los incrementos espaciales y las comparaciones de orígenes en ese corte son invariantes por suma de una constante común. Para cada $i,s,t$ deterministas con $s<t$, la corriente $h_i(t)-h_i(s)$ tiene la ley de $h_0(t-s)-h_0(0)$ por estacionariedad y evolución con los relojes futuros.

Con la regla de [59, §§1–2](59_transferencia_osbd.md), ee11e302642973a4, la marca del avance pertenece a la fila de llegada. En la convención de [208, §§1–2](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, el máximo afín trasladado es
$$
 W_u^{(n)}(z)=\max_{a\ge0,\ a\in\mathbb Z}
               \{H_{-u,0}(n-a,n)+za\}.
$$
El precio multiplica el **desplazamiento**. Si se arranca de $h_i(-u)=-zi$, hay que sumar $zn$ a la altura final para obtener este máximo. El premio de semilla es crudo y vale $-\infty$ sin acceso. El alcance hacia atrás tiene ley de Poisson de media $u$, por lo que hay finitos orígenes viables y se alcanza el máximo con cualquiera de las entradas usadas. Esto vale simultáneamente para los cortes finitos de cada ensayo.

Se toma de [269] la cota temporal de todos los órdenes y la exponencial uniforme de $1+\eta_i^+$. La parte negativa del gradiente intervino allí a orden cuatro fijo. No se vuelve a pedir a orden creciente. En la auditoría de densidad fija cotejé [(Entrada), cap. 11](../../avances/auditoria_kpz/prueba/11_momentos.md), 0f729054bc455110, y el [dictamen N039](../../avances/auditoria_kpz/lecturas/secantes.md), c8ccf52a4b2cf049. La única adaptación directa de ese paso en [270, §4] es determinista y se verifica abajo. La localización del capítulo 11, la estimación de sus fallos por Hölder y sus constantes para compactos interiores quedan fuera de la prueba.

## 2. El signo superior y la cota afín

Fijemos $B\ge1$. Sean $M=c^{-1/2}$ grande y $L=x+\log(2+M+n)$, $x\ge1$. El suceso de que algún $\eta_i^+$ entre $1$ y $n$ exceda $a_B L$ tiene probabilidad $\le Cn e^{-d a_B L}\le Ce^{-BL}$ si $d a_B\ge B+1$. Como $S_n=\sum_{i=1}^n\eta_i$, para $n\le C_1M^2L$ basta observar que
$$
 \frac{n(a_BL+2M)}{M^2\sqrt n}
        \le \sqrt{C_1}\,(a_BL^{3/2}/M+2\sqrt L).
$$
Se puede elegir primero $C_1$ a partir del siguiente régimen y después la constante global de (3).

Para $n>C_1M^2L$, $t=M^2n$, la trayectoria desde $(0,-t)$ da $h_n(0)\ge h_0(-t)+H_{-t,0}(0,n)$. Por $j=v(r)$ y $G(c)=j-rc$ queda
$$
 S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
$$
A orden $p_*=\lceil(B+2)L\rceil$ la norma de la corriente centrada es $\le C_B\sqrt t\,L^{11/2}$ por [269, (1)], pues $\log(2+t+p_*+M)\le C_B L$. Con umbral $\mathrm e$ veces esa cota, el fallo es $\le e^{-p_*}$.

Usamos [223, (3)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, con su [revisión, §1](revision_223.md). En el [tomo III de densidad fija, cap. 61 §2](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, la desigualdad (Erosion) precede a la reducción de $b_0$ según un compacto de direcciones. Véanse las [verificaciones §§9 y 37](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3. Se puede usar $b_0$ absoluto y no hay que imponer aquí la potencia mínima de [223, (1)]. Con $z=(B+2)L$ y $p=C_{\rm er}\sqrt{t(\log(\mathrm e+t)+z)}$,
$$
 \frac zt\le \frac{B+2}{C_1M^4},\qquad
 \frac pn\le C_B M\sqrt{L/n}\le C_B/\sqrt{C_1}.
$$
Así $z\le b_0 t$ y $p\le n/2$ para $C_1$ suficiente. Queda $d'=(n-p/2)/(t-p)\in[c/2,2c]\subset(0,1)$. La cota inferior finita garantiza acceso y, por [208, (3)–(4)], cada apoyo de $G$ en el intervalo tiene módulo $\le CM$. Al trasladar la erosión se paga
$$
 tG(c)-(t-p)G(d')
 \le p|G(c)|+CM(t-p)|c-d'|
 =p|G(c)|+CMp|1/2-c|\le C_B M^2\sqrt n\sqrt L .
$$
Se usó que $G$ está acotada. Esto completa (3), con la falla de acceso incluida y sin condicionar la corriente.

Para (4) cotejé [267, §1](267_martingala_inversa_y_certificado_de_la_forma.md), 751f46097f96af2e, y su [dictamen](revision_267.md). El signo explícito del apoyo ahora en §2 no interviene en la desigualdad de §1. Esta usa sólo la primera media del máximo afín a cada precio fijo y la martingala inversa. El lado derecho es explícito a cualquier duración positiva. Por traslación se aplica a $W_u^{(n)}$. Con $0\le v(z)\le2$, $0<\alpha\le1$, el logaritmo del momento exponencial centrado es a lo sumo $2\mathrm e^2 u\alpha^2$. Para $\alpha=\min(1,\sqrt{L/u})$ se cumplen $u\alpha^2\le L$ y $\alpha(\sqrt{uL}+L)\ge L$. Sirve tomar $C_B\ge B+2\mathrm e^2$. No aparece una pérdida adicional $1+|z|$.

## 3. Localización con empates y elección de constantes

Por [208, (4)–(5)], $r=-M+O(M^{-2})$, $j=1+1/M+O(M^{-4})$ y $v(2r)=1+1/(2M)+O(M^{-4})$. En la última expresión se aplicó (5) a $m=-2r$, que puede ser real. En consecuencia $j-v(2r)\ge1/(3M)$ y $|r|\le2M$ para $M$ suficientemente grande. El precio doble tiene velocidad estrictamente menor.

Fijamos $B=100$ y obtenemos cotas comunes bajo la restricción provisional $1\le C_0\le M$. Se tiene
$$
 T\le 1+M^3 n+M^5 L^{12}\le C e^{17L}.
$$
Así $\log(2+T+M+\lceil100L\rceil)\le CL$ con $C$ independiente de $C_0$. Las $n$ cotas de (3) en $-T$ se trasladan con $x_l=L-\log(2+M+l)\ge1$ para $1\le l\le n$. Para $l=0$ la comparación es determinista. En las corrientes de las filas $n$ y $0$ se usa [269, (1)] a orden $\lceil100 L\rceil$, umbral $C\sqrt T L^6$ por la misma cuenta de §2, incluido el aumento del umbral por $\mathrm e$. El caso de duración cero es trivial. El fallo de cada una de estas cotas y de (4) es $\le Ce^{-100L}$. Su suma, sobre $O(n+T+1)$ pruebas, es $\le Ce^{-4L}$ con constantes comunes. Los relojes pueden ser los mismos en todas las pruebas.

Supongamos que un óptimo parte de $n-l\ge0$. Por orientación $0\le l\le n$. Usando el puntaje inicial y después el de las marcas se obtiene
$$
 \begin{aligned}
 h_n(0)-h_n(-T)
 &\le rl+CM^2\sqrt n\,L^6+W_T^{(n)}(2r)-2rl\\
 &\le Tv(2r)+2Mn+C(\sqrt T+M^2\sqrt n)L^6 .
 \end{aligned}
$$
Aunque $r<0$, al descontar $2rl$ de la cota afín queda un costo positivo $-rl$, pagado por $2Mn$. Por la cota inferior temporal, dividiendo por $T/M$ esto obligaría a
$$
 \frac13\le\frac{2}{C_0}
       +\frac{C}{\sqrt{C_0} M}
       +\frac{C}{2C_0}.
$$
Para el segundo sumando se usa $T\ge C_0 M^4 L^{12}$ y para el tercero $n+M^2 L^{12}\ge2M\sqrt n L^6$. Se elige ahora $C_0$ absoluto para obtener contradicción y finalmente se eleva el umbral de $M$ hasta incluir $M\ge C_0$. El techo entero de (2) respeta todas estas desigualdades. El argumento excluye la mera existencia de un óptimo de ese tipo, incluidos los empatados con uno de origen negativo.

## 4. Entrada, unión y normas

Toda trayectoria óptima restante cruza $0\to1$ porque $n\ge1$ y los pasos son unitarios. Casi seguramente no hay marcas simultáneas ni en los cortes enteros usados. Si la marca está en $-u$ y $l=\lfloor u\rfloor$, $m=l+1$, entonces $-T\le-m<-u\le-l$. El puntaje anterior a la transición, incluido el valor del perfil inicial, se acota por $h_0(-l)$ por evolución y monotonía temporal. Desde $-m$ se puede esperar en cero y comenzar a cobrar en la transición. Esto usa la posibilidad de omitir marcas de [59, §2]. La parte restante cobra a lo sumo $H_{-m,0}(0,n)$, que a su vez es $\le W_m^{(n)}(r)-rn$. La marca de la fila uno se cuenta una sola vez y se cobran exactamente $n$ avances en esa comparación. Se obtiene
$$
 rn-S_n\le
 \big[h_0(-l)-h_0(0)+jl\big]+
 \big[W_m^{(n)}(r)-jm\big]+j(m-l).
$$
El costo de redondear es $+j$. Las cotas de §3 ya valen en la lista entera completa. Por tanto no se pide la ley de los relojes condicionada a la marca de entrada ni al suceso de localización. Además,
$$
 j+C\sqrt T L^6+C(\sqrt{TL}+L)
 \le C'\sqrt T L^6
 \le C''(M\sqrt n L^6+M^2L^{12})
 \le C''' M^2\sqrt n L^{12}.
$$
Esto cubre incluso $n=1$ y $x$ arbitrariamente grande. La cola negativa de una suma espacial no se usó para probar su propia localización.

Para todos los prefijos de longitud $a\le n$ se usa el mismo $L$ mediante $x_a=L-\log(2+M+a)$. El corte de (2) puede variar determinísticamente con $a$. Uniendo los dos signos y después las longitudes cuesta $\le Cne^{-4L}\le Ce^{-x}$. El análogo con extremo derecho fijo se obtiene trasladando cada ensayo de longitud $a$ antes de la unión, sin reversibilidad del equilibrio. Si $D=\log(2+M+n)$ y $E$ es exponencial de media uno, eligiendo $C'\ge1$ con $Ce^{-C'}\le1$ y tomando $x=C'+y$ para $y\ge0$, el máximo dividido por $C''M^2\sqrt n$ queda dominado en ley por $(D+C'+E)^{12}$. La norma se acota por $(D+C'+\|E\|_{12q})^{12}\le C(D+q)^{12}$, también a órdenes reales. Esto prueba (1).

Como control adicional enumeré en memoria las 5461 palabras de hasta seis marcas en las filas $-1,0,1,2$ con exterior izquierdo vacío. Usé $n=2$, $r=-2$, tres intervalos unitarios y todas las divisiones consecutivas, incluidas las partes vacías. Los perfiles iniciales en ese orden fueron $(0,0,0,0)$, $(0,1,2,3)$, $(10,1,3,-1)$, $(2,1,0,0)$ y $(4,0,2,4)$. Evalué la actualización directa, las cuatro entradas de semilla y las dos entradas afines. Entre 703905 casos hubo 68460 con origen óptimo exclusivamente negativo y 20792 con empate entre el origen negativo y alguno no negativo. Se verificó la comparación a precio doble para cada óptimo no negativo. También examiné las 447830 marcas de entrada con continuación viable a la fila dos, cobrando el mejor prefijo en cero y el mejor sufijo desde uno. Las 185177 que permitían alcanzar el óptimo cumplieron la comparación centrada de entrada. Este control finito sólo comprueba las convenciones de signos y cortes en esos ejemplos.

**Alcance.** Las constantes son comunes en $M$ grande, $n\ge1$ y $q\ge2$ sin relación de potencias. El enunciado atañe a la ley ordinaria y a extremos deterministas con el máximo espacial indicado. El control de origen es para el corte prescrito en (2). La prueba no cubre por sí sola supremos sobre tiempos o precios continuos, muestreo por masa o por evento, ni un equivalente de la varianza espacial en volumen infinito.
