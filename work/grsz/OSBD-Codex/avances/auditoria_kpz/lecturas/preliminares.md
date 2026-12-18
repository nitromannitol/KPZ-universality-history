# Segunda lectura interna de III.61–71

14 de diciembre de 2026, Santiago de Chile. Lectura adversarial independiente de las notas y de sus fuentes, sin consultar dictámenes. Los números de línea se refieren a los originales de `avances/objetivo_2/forma/` salvo indicación contraria. El apéndice identifica las versiones y la correspondencia con `manuscrito_forma.md`.

**Dictamen.** Verifiqué las implicaciones de III.61–71 bajo los resultados de III.53–60 y los insumos de [A] especificados más abajo. Ninguna de estas implicaciones requiere (CU), (IB), la cota cúbica de presión ni el paisaje. El ahorro logarítmico de presión de III.64 queda en una rama prescindible. La salida hacia III.72–79 está en §9. En §10 dejo separada una variante candidata que permite abreviar todavía más la demostración. El dictamen sobre los originales no depende de ella.

**Alcance.** Relojes de Poisson independientes de tasa uno. Cortes y sitios de lectura deterministas, con la ley ordinaria estacionaria bilateral de densidad determinista $r$, perfil anterior independiente de los relojes siguientes. Las pendientes múltiples se acoplan ordenadamente en los mismos relojes, salvo que se pida expresamente muestrear dos entradas independientes en un corte. Los resultados son uniformes al variar $r$ en cada compacto de $(-\infty,r_*)$, permitiendo una ampliación fija para las comparaciones. Esto no exige un único evento simultáneo para todas las pendientes. Usamos $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$, $j=v(r)$, $c=v'(r)$, $R(c)=-g'(c)=r$, $g(c)=j-rc$, $S_n=h_0-h_n$. El premio $H$ vale $-\infty$ sin acceso. En los momentos $H^+$ toma allí valor cero y en la transformada a parámetro positivo la contribución es cero. No se reemplaza la corriente por un Poisson. Las inserciones se integran por Mecke y los resultados vuelven a la ley ordinaria.

| III | Insumo efectivo | Conclusión verificada en esta lectura |
|---|---|---|
| 61 | [A] §§2–3, III.53 §1 | Concentración afín bilateral, control puntual inicial |
| 62 | 61, III.57–60, apoyos únicos | Módulo logarítmico de $v'$ |
| 63 | 61–62, identificación de [A] §3 | Encaje con testigos locales, colas, localización |
| 64 | 63, martingala de III.58 | Varianza de la martingala, presión $O(b^2/\log(1/b))$ |
| 65 | 63, martingala de III.58 y Monge | $\lambda_1(t)\lesssim(1+t)^{-1/9}$, extinción en media |
| 66 | 61, 63, 65, intercambio a corte finito | $\operatorname{Var} S_n\lesssim n^{3/2}\log^{3/2}(2+n)$ |
| 67 | 63, 65–66, acoplamiento ordenado | Flujo de pares, $R$ localmente Hölder de orden $1/33$ |
| 68 | 63, 65–66 | Olvido en un sitio y separación de una actividad remota |
| 69 | 63, 65, 68 y cálculo local de 66 | Corriente centrada de orden $\sqrt{1+t}\log^{3/2}(2+t)$ en cada norma fija |
| 70 | 61, 63, 69 | Máximo espacial centrado de orden $\sqrt n\log^{3/2}(2+n)$ |
| 71 | 63, 70, identidad y barreras de 67 | Coalescencia de bloques, olvido mejorado, secantes separadas por $d h^2\log^{-6}(2/h)$ |

## 1. Qué se usa de las fuentes anteriores

En [A] 79–105 basta el cono hacia atrás de alcance $D_t\sim\mathrm{Pois}(t)$, el máximo de cobros $M_t$ con $\mathbb P(M_t\ge k)\le(2t)^k/k!$, la superaditividad y la ley de grandes números de $W_t$. Las cotas $v(r)\ge1+r^+$ y la Lipschitzianidad de constante uno dan coercividad en compactos interiores y $J(r)=v(r)-r/2\asymp1+|r|$, incluso $J\ge1$. En [A] 107–133 y III.53 (`cruces.md` 25–41), el sorteo entre desplazamientos extremos a duración fija da una media prescrita. La corrección en la losa restante tiene margen de acceso a velocidad menor que uno. Primero se elige una vecindad de cada velocidad y luego un subcubrimiento finito. Así se obtiene el fallo exponencial uniforme para una tolerancia macroscópica fija que necesita la base de 61.

De [A] 170–224 y III.57 (`limite_colas.md` 18–28) se usan la minimización del costo $1+(1-c)\eta^++c\eta^-$, la unicidad de la ley de densidad determinista y el acoplamiento ordenado. Para la convergencia de promedios temporales desde la recta entera redondeada con fase uniforme, el costo medio tiende a $g(c)$ porque el error de altura frente a la recta es a lo sumo uno. Da ajuste coordenada a coordenada. Feller por el cono y Fatou dan un límite estacionario de costo $\le g(c)$, y Jensen sobre la entrada da la desigualdad opuesta. La densidad de Birkhoff se conserva por la ecuación de bordes y la integrabilidad de la corriente. Al desintegrar, cada componente de densidad fija minimiza y su densidad debe ser $r$ por unicidad del apoyo. Éste es el paso que permite usar la unicidad para identificar todo límite de Cesàro. La mera conservación de la media no bastaría. La ordenación en el acoplamiento común se obtiene por ausencia de cancelaciones, ya que dos discrepancias opuestas en un cilindro dado admiten una lista finita de marcas que las hace cancelar.

De III.57, 59–73, uso como hipótesis el piso $\mathbb E|J_0(t)-jt|\gtrsim\sqrt t$ para $t$ grande, uniforme pues $j$ queda en un compacto de $(1,\infty)$. De III.60, `concavidad.md` 3–9 y 60–62, uso los homeomorfismos inversos $v',R$. Las construcciones de III.58–60 adaptadas a velocidades móviles se controlan de nuevo en §3. Las identidades de intercambio son finitas y se reconstruyen en §§6–7. [F] (EspP), [G] (Pol), [I] (Vacio) y la parte del tomo I que usa (CU) no entran. [I] 1538–1575 y 2130–2161 fija la convención de origen ordinario para la consecuencia de 70. [A] 436–490 distingue la entrada temporal de equilibrio de su lectura en Palm. En 70 sólo se usa un tramo finito de la representación por primera llegada.

## 2. III.61, `puntual.md` 3–56

Contrasté [C] 62–187 y 189–303. Con $a=(1+|r|)^{-1}$ y $\lambda=ar$, la altura escalada parte de $-\lambda i$. La discrepancia absoluta por sitio frente a un equilibrio fijo escalado por $a$ decrece por compensación de transferencias y retenciones monótonas. De ahí $a\le m'(s)=\mathbb E(a+\eta_0(s)^+)\le a+|\lambda|+2a\mathbb E_\mu|\eta_0|$, con $m(s)=\mathbb E aW_s(r)$ y $\eta$ escalada en la igualdad. La continuidad a tiempos acotados se domina con el cono.

Para la esperanza $V_s(A)$ del máximo contra esa entrada evolucionada, los incrementos inversos satisfacen $0\le p_i\le m'(s)$ y $\sum p_i=\partial_s V_s$, actualizando la fila $i$ en la representación directa. La cuerda de la exponencial en $[0,m'(s)]$ da $\mathcal L e^{\theta V_s}\le c_s\partial_s e^{\theta V_s}$ para ambos signos, con $c_s=(e^{\theta m'(s)}-1)/(\theta m'(s))$. El parámetro $s(u)$ que termina en cero cumple $s'(u)=-c_{s(u)}$, de modo que $|s(0)-t|\le C|\theta|t$ para $|\theta|$ chico. Localizar y usar Fatou da $\log\mathbb E e^{\theta(aW_t-m(t))}\le C\theta^2t$. Por superaditividad $m(t)\le atv(r)$, lo que basta para el signo superior. La suma de los momentos de las opciones es submultiplicativa y supera al momento del máximo. Por Jensen en múltiplos de $t$, está entre $e^{\theta atv(r)}$ y $(1+Dt)\mathbb E e^{\theta aW_t}+e^{-t}$ para $0<\theta\le\theta_0$ y $D$ grande. La cola se paga con $(1+M_t)e^{\theta M_t}\mathbf1_{\{M_t>Dt\}}$. Elegir $\theta$ proporcional a $\sqrt{\log(\mathrm e+t)/t}$ da sesgo $O(\sqrt{t\log(\mathrm e+t)})$ y por Chernoff la cola bilateral escalada $C(1+t)e^{-d\min(y^2/t,y)}$.

El paso crítico a desplazamiento fijo es el de 43–55. En la notación de la nota, $A=\tau+e$, $B=2t/3-C_0\delta_{2t/3}$. Sobre el evento de las rectas simultáneas,
$$
 H_\tau(k)\le G(A,k+e/2)
$$
para **todo** $k$ viable, pues se minimiza la cota superior en todos los precios. En los dos desplazamientos activos $q_\pm$ que encierran $q_*$ hay igualdad con $W_\tau(r)-r q_\pm$ en el miembro izquierdo. El mínimo del máximo de rectas se alcanza incluso si $q_*$ es el mayor desplazamiento viable. Elegir el activo $q$ más cercano da $y=q_*+(A/B)(q_*-q)\in[q_-,q_+]$ por $A/B\le1$. La concavidad da $G(A,y+e/2)\ge W_\tau(r)-ry$, forzando $n-q-C_0\delta_{2t/3}/2\in[0,B]$. Se habilita así el único subproblema. La pérdida frente a $tv(r)-rn$ al concatenar es a lo sumo
$$
 [C_0\delta_{2t/3}+(1+2B/A)e]J(r)\le C_0\delta_tJ(r)
$$
pues $B/A\le2$ y $C_0(1-\sqrt{2/3})\ge5K_0/\sqrt3$ basta para este margen.

En el último nivel $t\in[(200/3)C_0^2L^2,100C_0^2L^2]$, con $L^2=\log(\mathrm e+T)+u$. En el rango admisible $n/t\in[1/20,19/20]$ la erosión resta al menos $t/10$. La malla de $\lambda$ de paso $T^{-2}$ se usa antes de elegir ningún extremo aleatorio, en todos los destinos y niveles. El máximo escalado es $2M_\tau$-Lipschitz en $\lambda$. La unión cuesta $O(e^{-u})$ eligiendo primero $K_0$, luego $C_0$ y al final el coeficiente superior de $u/T$. Se obtiene $C(1+T)e^{-d z^2/T}$ para $H$ con $z\le T$ en compactos interiores. En $H^+$ se usa la cota en $T$ hasta $C T$ y la cola de $M_T$ después. Esto verifica la norma de (ControlInicial) y conserva la posibilidad de cuantificar el orden del momento en III.75.

## 3. III.62, `modulo_v.md` 14–139

Rehice el argumento de contradicción cuidando los anchos que decrecen. Con $A=\sqrt H$, los anillos de razón $e^A$ entre $e^{-H}$ y $e^{-H/2}$ tienen variación total de $v'$ a lo sumo uno. Para una pareja $\sigma,d=e^A\sigma$ el incremento exterior es $\le3/A$. El ancho interior $w=b-a$ satisface $H^{-1/1000}\le w=o(1)$. En la ventana $e^{-3A/4}\le\sigma\sqrt T\le e^{-A/4}$ se tiene $\log T\asymp H$, $d\sqrt T\ge e^{A/4}$. Sobre $[a,b]$ el defecto de apoyo cuesta como máximo $\sigma$ por Lipschitz. En los dos extremos la pérdida adicional al precio exterior es $\le 3d/A$, sin necesidad de signo inferior.

1. En 47–74, $D(T)=w^2\vee\sup_{s\le T}(s/T)^\nu F(s)$ con $\nu=1/16$ y $F$ de norma cuarta normalizada. La malla de `conectores.md` 49–58 en duración $L\ge T^{1/2}$ llega hasta $l_k\asymp L^{1/4}$. Tanto el ancho inicial como el paso llevan un factor $w$, de modo que hay $O(2^k)$ parejas por nivel uniformemente y el redondeo es absorbible. El costo en unidades $D(T)\sqrt L(T/L)^\nu$ suma $\sum_k O(2^{-k(1/4-\nu)})$. El resto $O(L^{1/4})$ se absorbe por $D(T)\ge w^2$. Toda conexión se exige simultáneamente con fallo $O(e^{-d_0 L^{1/4}})$.
2. En 78–100, para $L\ge\beta T$, las $O(1/w)$ prolongaciones a destino fijo y (Techo) de `conectores.md` 18–36 dan cola $Cw^{-1}e^{-d_0w^4 x}$ para el exceso positivo normalizado $Y$ en una ventana de longitud $\le2L$. Sirve $\lambda=c_1 w^4$ con $\mathbb E e^{2\lambda Y}\le C/w$. La ventana de prolongación de duración $\alpha L$, $\alpha=w^{12}$, aloja $\gtrsim w\alpha/\eta=w^{-87}$ tiras independientes de radio $2\eta L$, $\eta=w^{100}$. Los sucesos de caminos contenidos consultan sólo los puntos en las tiras. El fallo de la prolongación a tolerancia fija es $O_\epsilon(\alpha^{2-4\nu})+O(e^{-d_0(\alpha L)^{1/4}})=o(w^4)$. En cambio (Techo) deja probabilidad de fallo $\ge c_\epsilon w^4$ en el destino común. Si una tira excede $\epsilon$ con probabilidad $p$, resulta $(1-p)^M\ge c'_\epsilon w^4$, luego $p=O_\epsilon(w^{87}\log(1/w))$. Por Cauchy–Schwarz el aporte excepcional a $\mathbb E e^{\lambda Y}$ es $O_\epsilon(w^{43}\sqrt{\log(1/w)})=o(\lambda)$. En la parte restante se usa $e^{\lambda\epsilon}$ y se deja $\epsilon\downarrow0$.
3. En 104–114 se hacen crecer las $N$ losas **después** de fijar cada elemento de la sucesión. Para $\mu=H^{-1/3}$ y $M=\lceil8/\mu\rceil$ partes por losa, el costo logarítmico por losa de fijar extremos y subconjuntos es $\le M\log(C(1+L/M))$. Lo domina $c_1d^2\mu^2L$ por el margen exponencial de la ventana. A precio $r+\xi d$ en las partes con $\xi(\Delta i-el)>0$, la suma de los desvíos de ese signo queda $\le3\mu NL/32$ usando $3/A\le\mu/32$, $2\sigma\le d\mu/32$ y un camino a $\lfloor eNL\rfloor$ con $Z\ge-2\sigma NL$. El signo opuesto cuesta lo mismo más uno, y los interiores sólo $L/M$ por losa por monotonía. El conteo con centros que sólo se mueven al perder la tolerancia (`velocidades.md` 55–60) da tasa $O((\mu/\eta)\log(\eta/\mu))=o(w^4)$, pues $\mu/\eta\le H^{-7/30}$. También $(\mu/\eta)\log(1/w)=o(w^4)$. Si una tira de radio $4\eta L$ fallara con probabilidad $\ge p_0>0$, las de radio $2\eta L$ fallarían al menos así por traslación entera. En cada lista fija hay $\ge p_0N/2$ fallos salvo costo $e^{-c_{p_0}N}$. En las excepciones se paga el exceso de una ventana de llegada, sin restricción al origen. La suma de excesos sobrepasa $\epsilon p_0N/8$ con probabilidad $\le e^{-\lambda\epsilon p_0N/16}$. Se admite la unión sobre listas y excepciones. Queda una pérdida que contradice $\sigma\sqrt L=o(D(T))$.
4. En 118–120, las dos piezas largas del trazado de `concavidad.md` 21–32 tienen longitudes $\ge t/8$ para $\alpha<1/16$, pues el intervalo central ocupa sólo la mitad de $[a,b]$. Las cuatro piezas cortas cuestan $O_{\beta_0}(\alpha^{1/2-\nu})$ en cuarta norma normalizada para $t\ge\beta_0 T$. Al partir $T$ en $k$ tramos enteros en filas, proporcionales en tiempo, los cocientes de dirección se conservan aun en el borde del intervalo central. Por independencia los mixtos de la cuarta potencia se anulan al límite con $k$ fijo. Los puros cuestan $k^{-1+4\nu}$ y la falta de acceso $O_k(T^2 w^{-8}e^{-d_kT})$. Con $k\to\infty$ resulta $F(T)=o(D(T))$.
5. En 125–139, si $F(t)>2w^2$ en la ventana reducida, un casi máximo $T\le t$ satisface $\log(t/T)=O(\log H)$ por $F(T)\le C\sqrt H$ y $w\ge H^{-1/1000}$. Sigue en la ventana grande y $(T/t)^\nu D(T)\le D(t)$ contradice la mejora. Para $m/t$ en el intervalo central, $h_0(t)-h_{-m}(0)+rm-jt$ es centrada y su parte negativa cuesta $O(w^2\sqrt t)$, incluido $O(te^{-d_0t})$ por independencia del fallo. A $\sigma\sqrt{t_0}=e^{-A/2}$ se fija $n=\lfloor c_0t_0\rfloor$. A $t_1=4n/w$, dos desplazamientos separados por $n$ quedan en el intervalo central y $\log(t_1/t_0)=O(\log H)$. Restar a destino común cuesta $O(w^2\sqrt{t_1})$ para $S_n-rn$. Volver a $t_0$ da $O(w^{3/2}\sqrt{t_0})$ para la corriente, incompatible con el piso de III.57.

## 4. III.63, `encaje.md` 7–120

La inversión de (ModuloV) da $R(x+l)-R(x)\ge e^{-C l^{-1000}}$. Integrando $v'(s_2-y)-v'(s_1+y)$ hasta la mínima de las dos longitudes correspondientes a los cuartos exteriores en velocidad, se obtiene (JensenMin). Por tanto para $r_k^\pm=R(c\pm\delta/(k+1))$ el logaritmo de la pérdida recíproca es $O(\delta^{-1000}(k+2)^{2000})$, sumable con $2^{-k}$ como piden [C] 423–448 y [E] 189–204. Aquí se usa la separación de **precios dados los cambios de velocidad**.

Para comparar horizontes $s\le S$, si el desplazamiento de la losa final es $m$, al precio bajo $u_0$ su pago con precio es $\ge s v(u_0)-2\epsilon s$ usando el máximo total y el de la losa anterior en todas las filas posibles. El precio $z=R(v'(u_0)+l/4)$ da
$$
 m/s\le\frac{v(z)-v(u_0)}{z-u_0}+\frac{3\epsilon}{z-u_0}
 \le v'(u_0)+l/3
$$
para $\epsilon=e^{-C_1 l^{-1000}}$ suficientemente chico. Al precio alto el argumento se invierte. La diferencia de desplazamientos excede $sl/4$, así los dos óptimos dirigidos a $0,n$ se encuentran y el intercambio conserva ambas entradas en la suma, aun para horizontes distintos. La cola de 61 y el cono dan $C(1+S)^2\exp(-d s^2e^{-C l^{-1000}}/S)$, incluyendo $S-s<1$ por el cono a tiempo uno. Ésta es la variante efectiva de [C] 457–469.

Para $T_k=T^{(3/2)^k}$ y $l_k=\delta/((k+1)(k+2))$ se puede imponer $C l_k^{-1000}\le\log T_k/12$ para **todos** los $k$ si $T\ge\exp(C_0\delta^{-1000})$. También $n\le\delta T/10\le T_k l_k/4$. El exponente resulta $\gtrsim T_k^{5/12}$ antes de absorber polinomios. Las pruebas hasta el nivel $J-1$ y las rectas en $T$ dependen de los relojes posteriores al corte $-T_J$. Si la lectura remota parte de una recta redondeada en $-U$, $U\in[T_m,T_{m+1}]$, $m\ge J$, el fallo entre las rectas a error dos **sin** esas primeras fallas cuesta $\le\sum_{k\ge J}Ce^{-dT_k^{1/3}}$. El error dos proviene de un error de altura a cada punta. Promediar en $U$ da en $-T_J$ el límite de §1, independiente del futuro. Truncar el cono y usar convergencia en variación total en el conjunto discreto de gradientes finitos conserva la desigualdad conjunta. Dejar $J\to\infty$ demuestra la cobertura salvo nulo en la propia realización. La comparación terminal dependiente de $U$ se usa sólo en probabilidad y no se incorpora a los testigos locales.

Con $\delta$ fija y $T=C_\delta(n+z+1)$, tomar $T_k=T a_k$ con $a_k=C_*^{(3/2)^k-1}$. Entonces $T_k^2/T_{k+1}=T C_*^{-1/2}a_k^{1/2}$, y la pérdida en el exponente es como máximo $(C_*a_k)^{1/12}$. Queda un costo $\le C_\delta e^{-d_\delta T a_k^{1/3}}$, en duración $T a_{k+1}$. Las colas afines en dos puntas dan (LateralesExp) y, con $n=1$, (GradExp) y sus testigos. La potencia en la duración relativa disponible para 64 es $(1/3)/(3/2)=2/9$.

En (OrigenLog), para $m>(c+2\delta)T$ el competidor $m_0=\lfloor(c+\delta)T\rfloor$ usa el mismo apoyo $z=R(c+\delta)$ que se emplea para el incremento de entrada. El premio de marcas se acota con $z'=R(c+3\delta/2)$. La diferencia total queda $\le-\delta T(z'-z)/2+O(T^{3/4})$, por la cota de secante en $z'$. A la izquierda se usan los precios menores y el redondeo superior. El margen es $\gtrsim T^{7/8}$ aumentando $C_2$. Con horizonte de comparación $40T/\delta$, el costo por punta es $C(1+40T/\delta)e^{-d\delta\sqrt T}$ y $\delta\gtrsim(\log T)^{-1/1000}$. El resto cuesta a lo sumo $Ce^{-dT^{1/3}}$ tras las uniones. Para (BandaLog) un subcamino hacia el destino, con la entrada estacionaria de su corte, pierde a lo sumo la pérdida total. Lecturas enteras desde $\sqrt T$ más el propio $T$ y monotonía dan fallo $Ce^{-dT^{1/8}}$ para pérdida $T^{3/8}$. Empezando en $\lceil\delta T\rceil$ con $\delta=(2C_2/\log T)^{1/1000}$ se mantiene el radio y se consigue fallo $Ce^{-dT^{1/4}}$.

## 5. III.64–65, presión, densidad y extinción

**La martingala indispensable.** [B] 49–75, III.58 16–36, `subcuadratica.md` 34–43 y `densidad.md` 17–32. Para toda lista determinista finita viable $A$, $V(A)=\mathbb E_{\mu_r}\max_i(A_i+h_i)$ con $h_0=0$. En la representación directa, el incremento de esa esperanza al anteponer una marca en $i$ es $p_i\ge0$. La deriva media del máximo por estacionariedad vale $j$, luego $\sum p_i=j$ para toda lista. Al revelar el futuro en orden inverso,
$$
 M_s=V(A_s)-V(A)-js,\qquad
 \log\mathbb E e^{\theta M_s}\le s(e^{\theta j}-1-\theta j)
$$
para $\theta$ real. Basta la cuerda de $e^{\theta x}-1-\theta x$ en $[0,j]$ y localización por el cono. La isometría para integrales compensadas se obtiene primero en funciones escalonadas predecibles por varianza e independencia de incrementos y luego por aproximación cuadrática. Aquí la tasa de cuadrados es $\le j^2$. Estas conclusiones se mantienen condicionalmente en una lista inicial independiente de la losa.

**Rama prescindible de III.64.** `subcuadratica.md` 12–30, 49–97, contrastada con [E] 206–284 y 320–435. Para $B_D=1+N_D+\sup|\eta_i(u-)|$, la prueba de un exceso en una celda sólo consulta el comienzo y los instantes anteriores a marcas de $i,i-1$ con ambos valores locales. El valor posterior está acotado por la suma de módulos anteriores más uno. Mecke preserva la cota de las pruebas predecibles. Agrupar por duración diádica $R$ da
$$
 B_D^p\le C_p\left(1+\sum_R R^p\mathbf1_{E_R(D)}\right),\quad
 \mathbb P(E_R(D))\le Ce^{-d R^{2/9}},
$$
con alcance $O(R)$. De $C R^2 m$ celdas activas de una cadena se extraen $m$ independientes por separación de cajas. El costo de las listas débiles de ambas coordenadas es $\le[C(1+L/m)^2]^m$. Con $P_0>p+3$ y $m=\lceil L/R^{P_0}\rceil$ hasta $R\le L^{1/P_0}$, se paga $O(L\sum_R R^{p+2-P_0})$. Los fallos son menores que cualquier potencia inversa al separar $R\le L^{1/(2P_0)}$ de los $R$ mayores. Para $R$ acotado basta el largo de la cadena, y para $R>L^{1/P_0}$ se une sobre toda la caja. Esto admite además pesos locales con momentos de todo orden y alcance fijo.

Al invertir un bit y promediar sobre la misma entrada, se cuentan por simetría sólo pérdidas. Exigen que un óptimo escogido cobre en la celda. Suprimir la celda domina la pérdida por $B_D^2$ por contracción. El número $K_D$ de bits relevantes tiene momentos de todo orden, por distancia al borde del cuantil Poisson y por la separación mínima en tres celdas vecinas, cuya cola condicional a $m$ puntos es $\le2m^2 2^{-q}$ para separación $2^{-q}$. Así el costo de ambos órdenes uno y dos se paga por $K_D^2+B_D^8$ sobre una cadena. Las cajas alrededor de los destinos son polinómicamente muchas y el exceso de radio $mL$ desde $m\ge3$ cuesta $C L^K e^{-d m L}$, que absorbe por Cauchy los momentos crudos de sus sumas. Resulta energía total $O_K(L)$.

Para la influencia de una celda vaciada se integra su tasa de cero a uno. La densidad relativa es $\le\mathrm e$ y el costo condicional de una inserción con la tasa original es $p_i$ por cancelación de la misma deriva futura. Sumando una banda temporal se obtiene $\le\mathrm e j$. Para dos soportes vecinos, si el vecino derecho del ganador suena en la unidad siguiente, el máximo trasladado alcanza al original. De ahí $(1-e^{-1})\mathbb E(G-G')^+\le j$, y $\mathbb E(G-G')=r$ por traslación. Promediar $m=\lfloor L^{1/4}\rfloor$ traslaciones cuesta $O(m^{2/3}L^{2/3})$ en error cuadrático por interpolación entre normas uno y cuatro. Para la media $f$ resultan $\sum\|\partial_e f\|_1^2\le C_K L/m$ y $\sum\|\partial_e f\|_2^2\le C_K L$. En Walsh la diferencia por inversión lleva factor dos. La cota sobre niveles $1,\dots,q$ es $C_K3^q L/\sqrt m$ por hipercontractividad de parámetro $1/\sqrt3$, que aquí se deduce de $\mathbb E(a+\epsilon b/\sqrt3)^4\le(a^2+b^2)^2$ e inducción por triangular en $L^2$. El resto cuesta $O_K(L/q)$. Elegir $q=\lfloor\log m/(4\log 3)\rfloor$ para $L$ grande da (VarInterior) para $M_L$.

Con $L=\lceil b^{-1}\rceil$ y $t=L^4$, Taylor de la exponencial y la sexta norma de la martingala dan por losa $O(b^2L/\log L+b^3L^{3/2})$. En la concatenación se controla la lista **antes** de revelar la losa siguiente. La restricción final de alcance $\le2t$ implica las anteriores. Se elimina la última restricción a cada paso manteniendo la del comienzo de esa losa, lo que conserva la cota condicional. En el fallo final Cauchy y la exponencial a parámetro múltiplo de $b$ absorben $1+D_t$ con probabilidad de cola Poisson. La suma de momentos de los candidatos es submultiplicativa y supera al momento del máximo, que es supermultiplicativo. Se obtiene $\Delta_b(r)\le C b^2/\log L+t^{-1}\log(2t+2)$. Para $L_c$ basta [A] 1247–1256 por concatenación, o usar límites superior e inferior. El término $bg(c)$ se resta por $j-rc=g(c)$.

El antecedente de esta técnica es [Benjamini, Kalai y Schramm, §§3–4, versión 5](https://arxiv.org/pdf/math/0203262v5#page=5), comprobado en la fuente. Allí se desplaza aleatoriamente el par de extremos en percolación de primer paso y se usa la desigualdad (13) en Walsh. Aquí se promedian traslaciones deterministas y se demuestra el caso de la desigualdad que se necesita.

**III.65.** `densidad.md` 5–13, 17–95. La regla común en empates ordena los orígenes y da coalescencia persistente al retroceder. Asignar cada origen con descendencia al último destino de su intervalo da la igualdad de intensidades por traslación. $p_k^y$ domina la probabilidad condicional de que $k$ gane para $y$, porque insertar en un ganador aumenta el máximo al menos una unidad. La diferencia $V(A^0_s)-V(A^1_s)$ es la proyección de $\eta_1(0)$, ya que el ancla del corte se cancela. Por la isometría,
$$
 \int_0^\infty E(s)\,ds\le\operatorname{Var}\eta_1,\qquad
 E(s)=\mathbb E\sum_k(p_k^0-p_k^1)^2 .
$$
En una franja interior de velocidades el número medio de aristas estrictas por destino está acotado. Para verlo se suma Monge en rectángulos de lados $O(s)$ de separaciones estrictamente interiores, usando un número fijo de subfranjas. El fallo de acceso cuesta $O(s^2e^{-ds})$, y en el éxito las diferencias enteras no negativas telescopan a cuatro esquinas de premio medio en módulo $O(s)$. Se divide por $\asymp s$ destinos.

Para cambios $k=I_y<I_{y+1}\le k+R$ en la franja con accesos, la desigualdad estricta en uno de los dos extremos por desempate fuerza una arista estricta entre los orígenes. La probabilidad condicional $q_k^y$ está acotada por $a_{ky}p_k^y$ con $a_{ky}$ la detección de esa arista en $R$ posiciones, y $\sum_y q_k^y\le1$ al condicionar la lista completa. Se pierde $1/R$ por $\mathbb E(I_{y+1}-I_y)=1$ y $Ce^{-ds^{1/4}}$ por localización y acceso. Como $\mathbb E\sum_y a_{0y}=\mathbb E\sum_k a_{k0}\le CR$, separar los $k$ con más de $B$ detecciones cuesta $CR/B$ mediante $\sum_y q_k^y\le1$. Reemplazar $p_k^0$ por su media en $L$ destinos cuesta $C\sqrt R\,L\sqrt{E(s)}$ por Cauchy y telescopía, y la media restante cuesta $\le jB/L$ por traslación. Con $B=R^2,L=R^3$ y promedio en $[t/2,t]$ resulta $C/R+C R^{7/2}/\sqrt t+Ce^{-dt^{1/4}}$. Vale $R=\lceil t^{1/9}\rceil$.

**Extinción, líneas 97–104.** Para una inserción el máximo de su respuesta no aumenta. Promediar la inserción en $[-1,0]$ con lectura en $t-1$ y aplicar Mecke lleva a pérdidas por borrar cada marca real. Una pérdida positiva obliga al óptimo ordinario elegido a cobrarla. A tiempo cero pasa por una de $O(1+\log t)$ filas, salvo cola de $\mathrm{Pois}(1)$ sobre $\log t$. Esa fila tiene descendencia en $t-1$. La unión se hace antes de condicionar en trayectorias. Hölder con la décima norma de la suma de amplitudes en la unidad, finita por (GradExp) y Mecke, da $O((1+t)^{-1/12})$ porque $(9/10)/9>1/12$. Se verifica así la versión que reemplaza `avances/extincion_marca.md` 5–37, donde figuraban otros insumos y otro exponente.

Para $A_i^y$ respuesta de una inserción en $i$ a antigüedad $T$ dirigida a $y$, $L_y=\sum_i A_i^y$, quedan también
$$
 \mathbb E[L_y\mid\text{relojes posteriores al corte}]=j,\qquad
 \|L_y\|_q\le C_q(1+T),\qquad
 \mathbb E\sum_i |A_i^y-A_i^{y'}|\le C|y-y'|(1+T)^{-1/12}. \tag{1}
$$
La primera es $\sum p_i=j$. La segunda usa la triangular condicional a la lista de orígenes viables independiente de la entrada. Para la tercera cada nivel positivo de la respuesta a una sola marca sigue siendo un intervalo, pues en cada actualización su indicador se conserva o copia el izquierdo. La variación total en espacio es dos veces el máximo. Por traslación se suma sobre los sitios de inserción y luego se telescopa entre destinos. Esto deja disponible el insumo de III.90 7–16 sin (CU).

## 6. III.66–68, dos bloques, flujo y separación

**III.66, `dos_bloques.md` 13–52.** Contrasté `avances/prediccion_bit.md` 503–596, `avances/prueba_objetivo.md` 139–232 y 398–495. Sólo se mueve la marca entre $-T$ y cero. Sea $Q=F-G-rm$ con destinos espaciales $0,m$ y $C_m=\mathbb E Qf_0$. Entre filas $i,l=i+1$ escribo $x=A_l^F-A_i^F$, $y=A_l^G-A_i^G$, $d,e$ para las ventajas en los dos destinos del orden $i,l$ frente al opuesto. Al mover la prueba en tiempo creciente por una marca real de $i$ el cambio de la respuesta a $F$ es $d$, y ante una de $l$ es $-d$. En cada caso hay que multiplicar por $Q$ **incluyendo la marca real**. Al aplicar Mecke quedan $d(y-x)$ y, para el potencial $\Psi(a,b)=(b^2-a^2-((b-a)^+)^2)/2$, la diferencia
$$
 \mathcal D\Psi=\Psi(x^++d,y^++e)-\Psi(x^+,y^+)
 -\Psi(x^-+d,y^-+e)+\Psi(x^-,y^-).
$$
Con $z_*=e-d$, la resta $d(y-x)-\mathcal D\Psi$ es la integral de $-y+(y^+-x^++z)^+-(y^--x^-+z)^+$ entre $0,z_*$. Si $z_*>0$ entonces $x\le0$, pues $x>0$ fuerza la ventaja máxima $d=(1+b_i'-b_l')^+$, con $b_i',b_l'$ alturas actualizadas individuales. Si $z_*<0$, $y>0$ es imposible por la misma razón y $y<0$ daría accesos cruzados de $l$ a $F$ y de $i$ a $G$ porque $d>0$. Monge impondría $d\le e$ como en `poisson.md` 63–77. Así $y=0$. La integral se reduce a
$$
 I_{FG}=\int_0^{(e-d)^+}\min(x^-,y^-+z)\,dz .
$$
En el extremo terminal el potencial suma $-f_0^2/2$. Con $M=\mathbb E f_0^2$, $P_{-T}=\sum_i\Psi(A_i^F,A_i^G)$, se obtiene exactamente
$$
 C_m+M/2=\int_{-T}^0\mathbb E\sum_i I_{FG}\,du+\mathbb E[Q L_0-P_{-T}].
$$
El cálculo es integrable a $m,T$ fijos por la cola factorial del cono con dos avances gratuitos y las amplitudes de (GradExp). La fórmula para una o dos marcas reales se obtiene en una caja finita condicionando el número de puntos, cancelando los factores $n$ o $n(n-1)$ contra $n!$ en la densidad de Poisson. Se extiende por Tonelli o integrabilidad absoluta. No se toma el horizonte infinito de §9 de la fuente.

Por el conteo de §7 de esta lectura sin peso, la integral cuesta $O(\log^3(2+T))$ para $m\le T$. En los dos conos las amplitudes se truncan a $C\log(2+T)$ con fallo de cualquier orden fijo. Entonces $|P_{-T}|\le C\log(2+T)(L_0+L_m)$ y en fallo basta $C(L_0+L_m)^2$ con (1). Resulta (RestoLibre). La disminución respecto de la prueba anterior consiste en retener explícitamente $\mathbb E Q L_0$.

**Cancelación, líneas 56–85.** Con $a_j=\operatorname{Cov}(f_0,\eta_j)$, el generador aplicado a $\eta_0\eta_j$, $j\ge2$, da $a_{j+1}-a_{-j}=a_j-a_{1-j}$. La constante vale cero por promedios espaciales deterministas en $L^2$. En $\eta_0^2$ resulta $a_0-a_1=M$. Para los pesos $w=+1,-1$ en las dos mitades de largo $n$, $\Gamma(k)=\sum_i w_i w_{i+k}$ y $b_j=\Gamma(j)+\Gamma(j-1)$, $j\ge1$, se sigue
$$
 \mathbb E XY=M\Gamma(0)+\sum_{j\ge1}b_j a_j,\qquad
 \sum b_j=0,\quad\sum|b_j|=O(n^2),\quad\sum|b_{j+1}-b_j|=O(n).
$$
Aquí $X,Y$ son las sumas ponderadas de $f_i-j$ y $T_i=\eta_i-r$, respectivamente, con $j=v(r)$ en el centrado. La suma por partes deja $O(n\log^3(2+T))$ más $\mathbb E L_0\sum_j b_j T_j$. Con $T=(2+n)^{200}$ se promedia esta última expresión sobre $1\le y\le m=(2+n)^5$. Sustituir $L_y$ por $L_0$ con (1) cuesta $C n^2mT^{-1/12}\log T$ cuando los gradientes de la ventana son $O(\log T)$. En el fallo de probabilidad $O(T^{-20})$ se usan dos normas cuartas y la raíz de la probabilidad, a costo $O(n^2T^{-9})$. Por $\sum b_j=0$ sólo quedan los bordes de $\sum_{y=1}^m(T_{j+y}-T_y)$ y el costo es $O(n^3\log T/m)$ con $\mathbb E L_0=j$. Se obtiene (ActividadDos).

**Evolución, líneas 89–127.** Para $k=\lfloor ct\rfloor$, $Z_i=h_i(t)-h_{i-k}(0)-jt+rk$ es centrada con primera norma $O(\sqrt{(1+t)\log(2+t)})$ por la parte negativa y 61. Luego $J_i(t)-jt=\sum_{l<k,\ l\ge0} T_{i-l}(0)+Z_i$ y $T_i(t)=T_{i-k}(0)+Z_{i-1}-Z_i$. En $D(t)=\int_0^t(X-cY)$ las sumas iniciales se cancelan salvo la fracción del último paso. La compensación de corrientes cuesta $O(\sqrt{nt})$ en segunda norma. Los $Z$ de las dos expresiones cuestan en primera norma $O((n+t)\sqrt{(1+t)\log(2+t)})$ usando la variación de $w$. Quedan $\sup_{t\le n}\mathbb E|D(t)|\lesssim n^{3/2}\sqrt{\log(2+n)}$ y $\sup_{t\le n}\|D(t)\|_2\lesssim n^2$ por la cota cruda. En el producto $DY$, truncar $Y/n,\mathcal L Y$ a $C\log(2+n)$ es válido por Jensen y (GradExp). El término martingala tiene media cero por momentos locales. Al dividir por $n$ se obtiene $|\mathbb E(X-cY)Y|\lesssim n^{3/2}\log^{3/2}(2+n)$. Como $c$ está separado de cero, (ActividadDos) da esa misma cota para $\mathbb E Y^2=4V_n-V_{2n}$, $V_n=\operatorname{Var}S_n$. El límite $V_m/m^2\to0$ se necesita sólo punto a punto por densidad determinista e integrabilidad uniforme. La suma de la telescopía diádica está acotada uniformemente por una serie con factor $2^{-k/2}(1+k)^{3/2}$. Así se evita en particular la estimación bajo (CU) de `prueba_objetivo.md` 532–548.

**III.67, `adelantar.md` 7–67.** Para $\rho_1<\rho_2<\rho_3$, sean $\alpha=\rho_2-\rho_1$, $\beta=\rho_3-\rho_2$ y $u_a,u_b$ las dos pendientes secantes sucesivas de $v$. Las discrepancias son $a_i=\eta_i^2-\eta_i^1$ y $b_i=\eta_i^3-\eta_i^2$, con transferencias $A_i=f_i^2-f_i^1$ y $B_i=f_i^3-f_i^2$, donde los superíndices aquí indican perfiles. Las etiquetas se definen con $K_i^a=h_i^1-h_i^2$, $K_i^b=h_i^2-h_i^3$. Cuando $A_i>0$, $B_i=b_i$. Las etiquetas de cada clase se ordenan por los intervalos enteros $(K_{i-1},K_i]$ de las diferencias de alturas. Salen primero las mayores y una unidad $b$ precede a toda $a$ en el mismo sitio. Cada par puede ser adelantado una vez, al llegar $b$ al sitio que ya contiene $a$. El conteo instantáneo es $B_i a_{i+1}$. En el argumento de área de 26–28, la convergencia uniforme en rectángulos se obtiene por monotonía en las dos variables y malla finita a pendientes fijas. Las etiquetas en la caja quedan en $O_{\mathbb P}(N)$ por las fronteras. El jacobiano absoluto es $u_b-u_a$, y el paso a medias es válido por momentos locales y (GradExp).

Hay una comprobación más corta de la identidad de [A] 236–266 disponible después de 63. Definir $C_k=\mathbb E[B_0 a_k]$, $D_k=\mathbb E[b_0 A_k]$. El generador en $b_0 a_k$ da, para $k\ge2$,
$$
 C_{k+1}-D_k=C_k-D_{k-1}.
$$
En $k=1$ aparece el término del reloj común $-\mathbb E B_0 A_0$ en $0=C_2-C_1+D_0-D_1-\mathbb E B_0A_0$. Como $D_0=\mathbb E B_0 A_0$, resulta $C_1=C_2-D_1$. Promediar la constante en $k$ y usar las densidades deterministas en $L^2$ da
$$
 \mathbb E B_0a_1=\alpha\mathbb E B_0-\beta\mathbb E A_0=\alpha\beta(u_b-u_a).
$$
No se necesita tasa de convergencia de esos promedios ni mezcla entre especies.

Si $0,2n$ comparten antepasado $z$ para la pendiente intermedia, comparar los dos óptimos con los otros dos perfiles da $K^a_0(0)\ge K^a_z(-T)$ y $K^b_{2n}(0)\le K^b_z(-T)$. Por ello cada $a$ del bloque final empezó a la derecha de $z$ y cada $b$ a su izquierda o en $z$. Los pares con $a$ en la primera mitad y $b$ en la segunda se adelantaron en la losa. Se asignan al destino final de la $a$, conservando la intensidad media por traslación y Tonelli. Con $h=\min(\alpha,\beta)$,
$$
 \mathbb E\mathbf1_{\mathcal H}a((0,n])b((n,2n])\le nT\alpha\beta(u_b-u_a).
 \tag{2}
$$
La intersección de conteos suficientes y antepasado común tiene probabilidad $\ge1/2$ para $n=\lceil C h^{-4}\log^3(2/h)\rceil$, $T=C'n^9$, por 66 y 65. Da $u_b-u_a\ge n/(8T)\gtrsim h^{32}\log^{-24}(2/h)$. La conclusión inicial para $R$ se sigue por el punto medio. Más adelante sólo se necesita (2).

**III.68, `acoplar.md` 7–32.** En dos copias inicialmente independientes con los mismos relojes, fuera de un fallo de costo $C m s^{-1/9}$ cada perfil tiene un origen común en $0,\ldots,m$ para sus propios destinos. Los dos orígenes pueden ser distintos. Monge ordena la diferencia de las dos filas de premios en esa ventana, de modo que sumar módulos de discrepancias equivale a tomar el módulo de la suma. Por traslación, 66 y Hölder de orden cuatro en el fallo, resulta
$$
 \mathbb E|\eta_0^1(s)-\eta_0^2(s)|
 \le C m^{-1/4}\log^{3/4}(2+m)+C(ms^{-1/9})^{3/4}
 \lesssim s^{-1/60}
$$
con $m=\lceil s^{1/12}\rceil$. Si la entrada conjunta carece de invariancia espacial, una tercera copia independiente permite aplicar la desigualdad a dos pares producto. A distancia $D$, para $0\le t\le D/10$, se repone en $-D/10$ una entrada independiente y se refrescan los relojes no positivos. El campo de alturas relativas original a la izquierda usa sólo su entrada y esos relojes originales. La copia remota es independiente de él. La comparación con la copia de todos los relojes comunes falla exponencialmente poco por el cono desde $D,D-1$. Así se obtiene (FilaLejana) sin afirmar independencia de los gradientes originales.

## 7. III.69, `momentos_tiempo.md` 14–153

Éste es el paso que más expuesto queda a cambiar indebidamente de ley. Comprobé el intercambio por capas contra `avances/objetivo_2/contactos.md` 63–114 y `poisson.md` 51–83. El tomo I toma (CU) como marco y destinos espaciales a un mismo tiempo. Aquí se necesita sólo el cálculo finito siguiente.

**Los bordes, líneas 14–70.** Sean $Y=F-G-jt$, $F=h_0(t)$, $G=h_0(0)$, $R=h_D(t)$, $D=\lceil(2+t)^{1000(p+1)}\rceil$, $T=D^{100}$ y $p\ge2$ par. El ancla precede a $-T-1$. Para $a=F,R$ se suma sobre filas de inserción y se toma esperanza del potencial
$$
 \mathcal P_a(h,A)=\int_0^{A_a}\phi\big(Y+(A_F-w)^+-(A_G-w)^+\big)\,dw,
 \qquad \phi(y)=y^{p-1}.
$$
Denoto esta media por $K_a(u)$. Las alturas directas son las del ambiente original. El extremo $K_F(t)$ integra $\phi(Y+w)$ hasta $f_0(t)$ y $K_R(t)=\mathbb E f_D(t)\phi(Y)$. El cruce de cero cambia la respuesta a $G$ sólo en la fila cero. Este error y el del extremo $F$ se pagan por $C_p\mathbb E f^2(|Y|+2f)^{p-2}$ en sus respectivas lecturas. Se tiene $\|Y\|_a\le C_a(1+t)$ por Hölder entre conteo y amplitudes de cada unidad y Mecke. En $R$, (FilaLejana) y Hölder con dos normas cuartas dan error $C_p(1+t)^{p-1}D^{-1/120}$ al reemplazar $f_D$ por $j$ en la media.

En $-T$ los dos potenciales comparten el integrando y sólo difieren en sus límites de integración. Por (1), el costo truncado es a lo sumo
$$
 [C(1+t)b^2]^{p-1} C D(T+t)^{-1/12},\qquad b=\lceil C'_p\log(2+T)\rceil .
$$
Aquí se truncan las amplitudes de los conos en el corte y de la corriente a $b$, y su conteo a $C(1+t)b$. El fallo cuesta $\le T^{-20p}$ por el cono, Mecke, (GradExp) y Chernoff. Se usa (1) con las sumas crudas y Hölder en esa excepción. Así el costo total es $O_p(1)$. Sería insuficiente acotar por separado los dos potenciales sólo por el primer momento de $L$.

**Intercambio, líneas 74–104.** Con $l=i+1$, $H=h^{li}=h^i\vee h^l$, $U=H-h^i$, $X=H-h^l$ y $d=h^{il}-H$, la arista aporta
$$
 \mathcal P_a(H-U,U+d)-\mathcal P_a(H-U,U)
 -\mathcal P_a(H-X,X+d)+\mathcal P_a(H-X,X).
$$
Es Mecke para una marca, distinguiendo cuál fila recibe la real. Si $U_k>0$ la opción de la fila derecha gana estrictamente y $d_k=(1+b_i'-b_l')^+$ es el máximo posible en todas las coordenadas. Por ello las capas de $U+d$ recorren primero $U$ y luego $d$. El primer par se vuelve $\mathcal P_a(H,d)$. En cada altura $H_a+z$ de la coordenada que paga, $-X_a<z<d_a$, los valores en $k$ descontando $H_k$ son
$$
 C_k(z)=
 \begin{cases}\max(-X_k,z)&z<0,\\ (d_k-d_a+z)^+&z>0,\end{cases}
 \qquad A_k(z)=\max(-X_k,d_k-d_a+z).
$$
Si $d_k\ge d_a$ la diferencia $A_k-C_k$ es positiva o nula y su integral vale $I_{ak}=\int_0^{d_k-d_a}\min(X_a,X_k+s)\,ds$. Si $d_k<d_a$, las dos longitudes para $s\in(0,d_a-d_k)$ son $\min(X_a,(X_k-s)^+)$ y $\min(s,X_k)$. Suman $\min(X_k,X_a+s)$, dando $I_{ka}$ para $C_k-A_k$. Se toma $I_{ak}=0$ cuando $d_k\le d_a$. El valor absoluto del cambio se acota por
$$
 (p-1)(|Y|+2m_i)^{p-2}\sum_{k\in\{F,G\},\,k\ne a}(I_{ak}+I_{ka}),
 \qquad m_i=f_i+f_l .
$$
Esto admite tiempos distintos sin imponer un signo espacial entre ellos. En $0<u<t$ sólo puede quedar el par $F,R$, que exige $i\le0$ y al menos $D-i-1$ avances hacia el destino derecho. La cola factorial prevista por el cono absorbe la suma e integral aun con los momentos crudos.

**Conteo de niveles con el peso en la ley correcta, líneas 109–137.** Para un par ordenado $a,k$, la cantidad
$$
 \mathcal M(w)=\max\{h_s(w)+P_s^a(w): P_s^a(w)>-\infty,\quad
 P_s^k(w)<P_s^a(w)+h_k-h_a\}
$$
es no decreciente hasta el primero de ambos tiempos. Una continuación óptima a $a$ que perdiera la desigualdad permitiría una continuación hacia $k$ que ya la invalidaba en el corte anterior. Puede faltar el acceso a $k$.

Si $I_{ak}>0$, $X_a>0$ y $d_k>d_a$. En el ambiente con marcas sucesivas $i,l$ los valores son $h'_a=b_i'+P_i^a+d_a$, $h'_k=1+b_i'+P_l^k$. Antes de la segunda hay igualdad en la prueba de $i$, al ser sus premios $P_i^a+d_a$ y $1+P_l^k$. Después $b_i'+P_i^k\le h'_k-d_k<h'_k-d_a$ vuelve estricta la comparación. La fila $l$ no califica en ninguno de los dos cortes pues $1+b_i'+P_l^a\le h'_a$ y hacia atrás gana un paso en ambos premios finitos. Las demás filas tienen puntaje $\le h_a$. Se atraviesan al menos $X_a$ niveles enteros del intervalo $[h'_a-2b,h'_a]$ si $m_i\le b$, y $I_{ak}\le b X_a$.

Se trunca a $b$ también la cantidad de antecesoras en $(u-1,u)$ por cadenas de filas a distancia $\le1$ hasta $(i,u)$. La cola es $\le Ce^{-d b}$ por la unión de cadenas de $\lfloor b/10\rfloor$ marcas de costo $3^{\lfloor b/10\rfloor}/\lfloor b/10\rfloor!$ y el conteo Poisson en la banda restante. La contracción afín de esas marcas por $b/(b+1)$ desde $u-1$ conserva todos los órdenes vecinos, ya que una vecina anterior de una movida también se mueve. Se recupera exactamente el conjunto al repetir la búsqueda. Basta condicionar en el exterior y los conteos de las $2b+3$ filas pertinentes. En cada simplex la densidad de tiempos ordenados es constante. Por inyectividad el costo es $\le(1+1/b)^b\le\mathrm e$ sin multiplicar por el número de órdenes.

Queda un hueco de longitud $1/(b+1)$ en $i-1,i,l$. La primera marca se sitúa uniforme en ese hueco y conmuta con las intermedias. La segunda queda en $l,u$. Cuando $u<0$, los tres destinos están después de la contracción y, antes de añadir el par, conservan sus valores. Con el par, $|Y'-Y|\le2b$. Se cambia el peso al de la **nueva** realización antes de soltar restricciones. Por Mecke de pares, cada segunda marca real tiene como primera sólo la última anterior de $i$. En esa misma realización, para el mismo par de destinos, todos los saltos utilizan el mismo $h'_k-h'_a$ y el mismo $Y'$. Cruzan en total a lo sumo $2b+1$ niveles de la banda terminal. Para todo $q\ge0$ el costo truncado es por tanto
$$
 \int_{-T}^0 \mathbb E\sum_i I_{ak}\mathbf1_{\{m_i,k_i\le b\}}
       (|Y|+2m_i)^q\,du
 \ \le\ \mathrm e\, b(b+1)(2b+1)\,\mathbb E(|Y|+4b)^q , \tag{3}
$$
con $k_i$ el número de antecesoras. Esto explica por qué no aparece una esperanza de Palm de la corriente. En 66 se toma $q=0$ y basta truncar $f_i$ porque $d_a,d_k,X_a\le f_i$. Fuera del truncamiento, $I_{ak}\le m_i^2$, Hölder y (GradExp) dan $O_p(1)$ al integrar sobre volumen $O((T+t+D)^2)$ y aumentar $C'_p$. Más a la izquierda basta la cola factorial de acceso. El argumento de 66 tiene análogamente volumen $O(T^2)$.

**Inducción, líneas 141–153.** Para $\ell_t=\log(2+t)$, usando $q=p-2$ en (3) se obtiene
$$
 |\mathbb E(f_0(t)-j)Y^{p-1}|
 \le C_p\ell_t^3\big(\mathbb E|Y|^{p-2}+\ell_t^{p-2}\big).
$$
En el generador de $\mathbb E Y^p$ la primera potencia de $f_0$ da $p$ veces esa expresión con signo. El resto se domina por $C_p f_0^2(|Y|+f_0)^{p-2}$ en esperanza y se trunca como en los bordes. La fórmula integrada es válida por compensación local y momentos crudos. Desde $p=2$ la cota por inducción es $C_p(1+t)^{p/2}\ell_t^{3p/2}$. Las normas intermedias se obtienen aumentando al siguiente par.

El antecedente citado en `prediccion_bit.md` 501 es [Gu, Quastel y Xian, teoremas 2.1 y 2.3, versión 1](https://arxiv.org/pdf/2611.33444v1#page=6). Comprobé que allí se trata la identidad de covarianza para recompensa plana y la integración por partes del punto fijo KPZ. Es motivación histórica. Aquí la prueba emplea sólo la cuenta de Poisson anterior.

## 8. III.70–71, máximos espaciales y umbrales enteros

**III.70, `momentos_espacio.md` 14–63.** A $t=n/c$, en acceso, $S_n-rn\le h_0(0)-h_0(-t)-jt+tg(c)-H_{-t,0}(0,n)$. Se controla el signo positivo por 69 y 61. En el otro signo se elige $D$ entero fijo con $D(c-2\delta)>1$ en el compacto. Por (OrigenLog) a tolerancia fija, salvo costo $Ce^{-dn^{1/4}}$ todo óptimo a $(n,0)$ desde $-Dn$ empieza en fila negativa. Si entra en uno a tiempo $-u$, se prolonga la fila cero hacia atrás hasta $-m$, $m=\lfloor u\rfloor+1$. La altura antes de pasar es $\le h_0(-m+1)$ y el premio desde el paso inclusive es $\le W_m^{(n)}(r)-rn$. De ahí
$$
 rn-S_n\le j+\max_{0\le l\le Dn}|h_0(-l)-h_0(0)+jl|
 +\max_{1\le m\le Dn}(W_m^{(n)}(r)-jm)^+ .
$$
El máximo afín cuesta $O_q(\sqrt{n\log(2+n)})$ por Chernoff y unión, y el temporal $O_q(\sqrt n\log^{3/2}(2+n))$ por descomposición diádica en incrementos, de razón $2^{-1/2+1/p}$ con $p>\max(q,2)$. En ambos fallos basta $\|S_n-rn\|_{2q}\lesssim_q n$ y Hölder. El mismo encadenamiento espacial da el máximo de (EspacioLibre). Si dos perfiles ordenados coinciden en los primeros $n$ gradientes, alguna suma se aparta de su centro al menos $\delta n/2$. Markov y suma diádica desde $\delta^{-2}\log^3(2+1/\delta)$ con orden $q>2p$ dan (VacioLibre), todavía con tres logaritmos en la longitud.

**III.71, `umbral.md` 20–50.** Para cada $m$ y nivel entero $l$, la proyección de $\mathbf1_{\{S_m>l\}}$ en los últimos $s$ relojes es una martingala acotada. Su salto potencial $g_{il}$ es el cambio medio al actualizar el sitio $i$ en la entrada independiente de la lista. En horizonte finito las listas sólo cambian dentro de dos conos finitos. La diferencia entre la martingala centrada y la integral compensada de esos saltos es una martingala continua de variación finita, luego constante. Así $\int_u^\infty E_l(s)\,ds\le R_l(u)$ con $E_l=\mathbb E\sum_i g_{il}^2$ y $R_l$ la esperanza de la varianza condicional. No se requiere agotar la información del equilibrio en el pasado.

En la unión de los dos soportes, $d_i=P_i-Q_i$ es no creciente, admitiendo ambos infinitos por Monge. Si $d_i>l$, actualizar sólo puede encender el indicador, y si $d_i\le l$ sólo puede apagarlo. Para el mínimo, $I_0=k<I_m=b$, $S_m=l$ implican $d_k>l\ge d_b$, y actualizar $k$ enciende el indicador incluso si también mejora el segundo premio. Para el máximo se usa $S_m=l+1$. El desempate en el primer destino fuerza $d_b\le l$ por integralidad y se tiene $d_k>l$. Actualizar $b$ apaga el indicador. Con $b-k\le R$ las filas a actualizar están entre las $R$ últimas posiciones enteras del lado izquierdo del umbral o las $R$ primeras del derecho, según la regla. La lista es medible en los relojes y $l$. El signo fijo permite acotar la probabilidad condicional por la suma de $|g_{il}|$ en esa lista. Usar $\mathbb E(I_m-I_0)=m$, Cauchy y la monotonía de $\lambda_m$ al promediar en $[t/2,t]$ da
$$
 \lambda_m(t)\le m/R+\sqrt{2R/t}\sum_{l\in\mathbb Z}\sqrt{R_l(t/2)} . \tag{4}
$$
La cola de orden cuatro de 70 da suma de raíces $O(b_m)$ con $b_m=\sqrt m\log^{3/2}(2+m)$. Optimizar con $R=\lceil(m^2t/b_m^2)^{1/3}\rceil$ y usar la cota uno a tiempos chicos da $\lambda_m(t)\lesssim(m^2\log^3(2+m)/(1+t))^{1/3}$.

**Mejora y secantes, líneas 52–94.** Para $m=1$, $\sum_l R_l(s)=\frac12\mathbb E|\eta_1^1-\eta_1^2|$ por dos entradas independientes condicionales a los relojes. Si $\lambda_1(s)\lesssim (1+s)^{-a}$, una ventana de $n=\lceil(1+s)^a\rceil$ se parte por cambios de antepasado, dejando los índices de cruce como bloques unitarios. El número $K$ de piezas cumple $\mathbb E K\le1+4n\lambda_1(s)$. Monge da discrepancia total $\le2B\sqrt{nK}$ con $B$ el máximo de las sumas centradas en módulo divididas por la raíz de su longitud en todos los subintervalos de ambas copias. Se tiene $\|B\|_2\lesssim_\epsilon n^\epsilon$ por unión a orden alto en 70. Tras dividir por $n$, el olvido es $O_\epsilon((1+s)^{-a/2+\epsilon})$. Cortando la suma de raíces en $C\log(2+s)$ y pagando el resto por (GradExp), se obtiene $O_\epsilon((1+s)^{-a/4+\epsilon})$. En (4) el exponente mejora a cualquiera menor que $(1+a/2)/3$. El punto fijo es $2/5$, que se alcanza sólo con pérdida arbitraria.

Para (2) ahora bastan $n=\lceil C h^{-2}\log^3(2/h)\rceil$ y $T=C'n^2\log^3(2+n)$. El control de las cuatro sumas usa 70, y la coalescencia se aplica directamente a $m=2n$ sin unión de pares. Se recuperan $u_b-u_a\gtrsim h^2\log^{-6}(2/h)$ y $|R(x)-R(y)|\lesssim\sqrt\delta\log^3(2/\delta)$, $\delta=|x-y|$, tomando el punto medio en pendiente y separando $h\le\sqrt\delta$ del caso restante. Sólo es una cota unilateral. En particular no afirma $w_h(r)\asymp h$.

## 9. Salida mínima y orden lógico

Para **III.72–74** se puede adelantar la prueba incluso antes de 63. En `oscilacion.md` 3–27, 41–57 bastan la martingala de §5 con su cota exponencial para listas arbitrarias, el primer momento local del gradiente, el cono, la independencia y la inversión de listas. La última se verifica invirtiendo la lista de cobros, cambiando el signo de las filas y permitiendo omisiones verticales. Los dos posibles destinos invertidos provienen del primer cobro en $i$ o $i+1$. En `ventanas.md` 34–45 y 65–101 basta añadir (ControlInicial) y el argumento de abanico de 62 §2, que requiere $w,D(T)$ mayores que toda potencia inversa de $T$. En `estirado.md` 20, 53–55, 64–84 se usan además la ley de grandes números de la semilla, el conteo de centros de 59, el trazado de seis piezas y el piso de III.57. No aparece la conclusión de 62. Si se verifica III.72–74 por esta vía, su módulo implica directamente (ModuloV) y puede omitirse el resto de 62. Esto identifica las entradas de esos capítulos, sin emitir aquí un dictamen sobre toda su demostración.

Para **III.75–79** la versión suficiente de este bloque incluye las siguientes piezas.

- (ControlInicial) con cola hasta $z=t$ y (GradExp) con los testigos de 63, no sólo los momentos marginales. Se necesita también el encaje por Cesàro y la localización (OrigenLog) con $\delta$ fija para 70.
- (1), (FilaLejana), los cálculos a horizonte finito por capas y (3) **sin separar** los sumandos del peso antes de tomar la potencia. `orden.md` 18–46 cuantifica los órdenes y `difusivo.md` 23–57 vuelve al mismo intercambio con el control más fino de aristas. La fórmula de actividad de III.66 y las cotas finales de 67 no son hipótesis para el intercambio.
- (EspacioLibre), (4) y (2) dan (SecantesUmbral). En `testigos.md` 72–83 basta en particular $v'(z+\Delta)-v'(z)\ge d\Delta^3$ localmente, pues $\Delta^2/\log^6(2/\Delta)\gtrsim\Delta^3$. En `bandas.md` se necesita también el módulo más fuerte de III.74. El segundo exponente de coalescencia $2/5-\epsilon$ no interviene aquí.

**Simplificación que ya se deduce de los originales.** Adelantar (4) a continuación de 63 con $m=1$. Su prueba para esa fila no usa 70 y $\sum_l\sqrt{R_l(u)}\le C$ directamente por (GradExp). Con $R=\lceil t^{1/3}\rceil$ se tiene $\lambda_1(t)\lesssim(1+t)^{-1/3}$ desde el principio. Por tanto pueden omitirse la cuenta de aristas de 65 §§1–3 y su exponente $1/9$, manteniendo la regla de desempate, el transporte de intensidad, (1) y 65 §4. La ruta de los originales se cierra con 66 y 68 antes de 69, y con sólo (2) de 67 al llegar a 71. La rama de presión 64 completa se reduce al párrafo de martingala en §5.

## 10. Variante candidata para prescindir de III.66 y de la mezcla previa a III.69

Esta reducción es nueva en la presente lectura y queda para segunda comprobación. No se presupone en el dictamen. Reutiliza (1), (3), (4) para $m=1$, y sólo la ley de grandes números temporal de [A] y (GradExp). La idea es comparar actividades en la misma fila a dos tiempos. Primero se cierra el segundo momento mediante una diferencia diádica de covarianzas. Luego el promedio de las actividades en un intervalo pasado largo reemplaza a la actividad en una fila lejana.

Sea $Y_t=h_0(t)-h_0(0)-jt$ y $f(s)=f_0(s)$. Tomemos $p\ge2$ par, $n=2+t+p$, $D=\lceil n^{1000(p+1)}\rceil$, $T=D^{100}$, $b=\lceil C_*p\log T\rceil$. Propongo el siguiente lema cuantitativo, con $C,C_*$ locales independientes de $p,t$,
$$
 \left|\mathbb E\big[(f(t)-f(z))Y_t^{p-1}\big]\right|
 \le C+C p b^3\,\mathbb E(|Y_t|+4b)^{p-2}
 \quad\text{para } -D\le z<0,\quad
 \text{y también para } z=2t,\ p=2,\ t>0. \tag{5}
$$

**Comparación inicial.** Reemplazar $R$ en §7 por $h_0(z)$ y seguir cada $K_a$ sólo hasta su propio tiempo terminal. Dados dos destinos en la fila cero a tiempos $s_1<s_2$ y una inserción en $-T<s_1$, sea $A_i^x(s_1)$ la respuesta en la fila $x$ al tiempo anterior. La continuación a $s_2$ da
$$
 |A_i^0(s_2)-A_i^0(s_1)|
 \le\sum_{k=1}^{D_{s_2-s_1}}
 |A_i^{-k}(s_1)-A_i^{1-k}(s_1)|.
$$
En efecto la diferencia de máximos en el segundo destino está entre las respuestas extremas en su cono del primer corte. El alcance a la derecha de la fórmula es el número de avances hacia atrás en la losa posterior, independiente de las respuestas en $s_1$. Al sumar sobre $i$ y promediar, (1) da $C(s_2-s_1)(1+T+s_1)^{-1/12}$. Para la pareja $t,z$ esto es $\le C D(T-D)^{-1/12}$. Así, al principio la diferencia de los potenciales en §7 cuesta en la parte truncada
$$
 [C(1+t)b^2]^{p-1} C D(T-D)^{-1/12}\le C.
$$
En la excepción se tiene $\|Y_t\|_a\le C a^2(1+t)$ por Hölder y Mecke en cada unidad y $\|L_y\|_a\le C a(1+T+t+D+a)$ por el cono condicional. Los truncamientos de §7 tienen fallo $\le T^{-50p}$ aumentando $C_*$, suficiente por Cauchy con una segunda norma $\le(Cp^2 T)^p$. Las absorciones son uniformes, pues $b\le C p^2\log n$, $D\ge n^{1000(p+1)}$.

**Comparación terminal y áreas.** Para $z<0$, $K_R(z)$ difiere de $\mathbb E f(z)Y_t^{p-1}$ en a lo sumo $C p\mathbb E f(z)^2(|Y_t|+2f(z))^{p-2}$, ya que una marca terminal en $R$ puede alterar también $F,G$ dentro de esa amplitud. El borde en $t$ y el cruce en cero de $K_F$ tienen el mismo tipo de costo. Entre cero y $t$ sólo $F$ contribuye a su propio potencial, por lo que no hay área. En las áreas de $K_R$ el corte está antes de $z$, y en las de $K_F$ antes de cero. En cada caso la contracción de §7 precede a los dos tiempos de $Y_t$ y a los del par contado. Por ello (3) es válida con el mismo peso. Cuando $z=2t$, $p=2$, también hay un cruce de $t$ por $K_R$ y áreas con $F,R$ en $(0,t)$. Los bordes cuestan $O(\mathbb E f^2)$. En esas áreas el peso de (3) es **uno**. Una contracción que atraviese cero no altera las alturas del par $F,R$ antes de añadir las dos marcas, y el cambio posible de $G$ carece de efecto en la cota de área. Para $u>t$ no queda área. Ésta es la razón para restringir la elección futura al segundo momento. En todos los casos la parte descartada por $m_i>b$ o $k_i>b$ cuesta $O(1)$ con la segunda norma $\le(Cp^2(1+t))^p$ del peso por $m_i^2$, la cola $Ce^{-d b}$ y el volumen $O(T^2)$, más la cola del cono. El cálculo prueba (5) con un número fijo de pares.

**Segundo momento.** Escribir $C_t=\mathbb E f(t)Y_t$. Por estacionariedad $\mathbb E f(2t)Y_t=C_{2t}-C_t$. De (5) para $p=2$ resulta $|2C_t-C_{2t}|\le C\log^3(2+t)$. Para cada pendiente, $C_s/s\to0$ por la ley de grandes números para la corriente y la cota cruda de cuarta norma, con Cauchy. Así
$$
 |C_t|\le\sum_{k\ge0}2^{-k-1}C\log^3(2+2^kt)\le C'\log^3(2+t).
$$
El uso del límite es puntual y la cota final uniforme. El generador da $(\mathbb E Y_t^2)'=2C_t+\mathbb E f^2$ casi en todas partes, luego $\|Y_t\|_2\le C\sqrt{1+t}\log^{3/2}(2+t)$.

**Órdenes mayores.** El compensador de la corriente en $[-D,0]$ y la estimación precedente dan
$$
 \left\|\frac1D\int_{-D}^0(f(z)-j)\,dz\right\|_2
 \le C D^{-1/2}\log^{3/2}(2+D).
$$
La martingala compensada tiene varianza $D\mathbb E f^2$. Al promediar (5) en $z$ el error al sustituir la actividad promediada por $j$ queda acotado por $C D^{-1/2}\log^{3/2}(2+D)[Cp^2(1+t)]^{p-1}\le C$. El resto del generador y la truncación dan
$$
 m_p'(t)\le C p^2 b^3\big(m_{p-2}(t)+(8pb)^{p-2}\big),\qquad m_p(t)=\mathbb E|Y_t|^p ,
$$
usando $(x+4b)^{p-2}\le\mathrm e x^{p-2}+(8pb)^{p-2}$ para $x\ge0$. Integrar por inducción con $C_0p^4\log^{3/2} n$ mayor que $8pb$ y $(2C p^2 b^3)^{1/2}$ da la versión de orden explícito de III.75 para la corriente. Se sigue 70 sin 66 ni 68. La comparación de 68, si se desea después para III.79, se recupera usando 70 en vez de 66. Alternativamente el mismo promedio con $z<0$ permite aplicar el argumento de `difusivo.md` 29–53 una vez disponible el control uniforme de contactos a dos tiempos.

**Opción que cambia sólo el segundo momento.** También se puede detener la variante justo al obtener $\|Y_t\|_2$. En III.70 se usa entonces el máximo temporal con orden dos, pagando un factor $\log(2+n)$ adicional por los niveles diádicos. En cada nivel la segunda norma del máximo de los $2^k$ incrementos es a lo sumo $C\sqrt n\log^{3/2}(2+n)$ por suma de sus segundos momentos. Así $\|S_n-rn\|_2\le C\sqrt n\log^{5/2}(2+n)$ en el extremo. Esta cota implica (BloquesLibres), ya que $n\log^5(2+n)\le C n^{3/2}\log^{3/2}(2+n)$. Basta para restituir III.68 y seguir desde III.69 y III.75 sin cambiar el argumento a órdenes mayores. Esta opción usa (5) únicamente con $p=2,z=2t$ y sustituye la prueba de dos bloques por una sola comparación sin pesos.

## Apéndice de versiones

Los capítulos 61 a 71 comienzan en las líneas 851, 912, 1056, 1181, 1283, 1392, 1524, 1596, 1633, 1791, 1859 de `manuscrito_forma.md`. El 72 empieza en la 1958. Los cuerpos de los once originales coinciden con sus capítulos, excluyendo título, navegación, destinos de enlaces y cambio de nivel de subtítulos. Las referencias siguientes dan SHA-256, modificación local y ruta desde la raíz. Las fuentes posteriores a 71 sólo se consultaron para determinar las necesidades del tramo siguiente.

```text
1c082de9ff1a19bb011ab1efa2c56108ce753ea5415acd5c0c62106c65533c25 2026-12-13T23:42:17-03:00 avances/objetivo_2/manuscrito_forma.md
5697935a1af390f6f1c743df3ba3d192eeb210bea1dea5839da3b4764f8c3dc2 2026-12-13T23:32:23-03:00 avances/objetivo_2/forma/puntual.md
5b4ea9568f0d47e1dd983e34cca24bf006bf59061d89b96efe2a0cc8660e5db1 2026-12-13T23:32:23-03:00 avances/objetivo_2/forma/modulo_v.md
4bc97e36d6e365bb1bf5bb04a7de0496d63acd34a09d672db325e6b142075ed9 2026-12-13T21:46:53-03:00 avances/objetivo_2/forma/encaje.md
c76e56dadf7d37a9e39c9eae3b11387aaf0b74b2736cb87399f1cd41da3a569c 2026-12-13T23:32:23-03:00 avances/objetivo_2/forma/subcuadratica.md
ecdaedf2562a14000b33e0d1a9a1253470ae46a12dee2161b6487cfbec7e9124 2026-12-13T21:51:06-03:00 avances/objetivo_2/forma/densidad.md
9b14d01745efaf160e316900a519a95332824ce62c3bc7beb650952fcd9577d5 2026-12-13T23:31:07-03:00 avances/objetivo_2/forma/dos_bloques.md
46f7ff1057945e11358374ffac50ad7a95f81d25eb0c95d8092dfac4ca2bfe0f 2026-12-13T21:54:55-03:00 avances/objetivo_2/forma/adelantar.md
9231750ee7d73043ff62938988832ed5a3cca5387b94d1c0a1b041457dff0339 2026-12-13T22:03:04-03:00 avances/objetivo_2/forma/acoplar.md
2c96e1099ba387f0c46b1798f8830d39836314a72f6396530c3970c7e9bb1d37 2026-12-13T22:01:27-03:00 avances/objetivo_2/forma/momentos_tiempo.md
89e70757d0cc8e8782227839ff48aa1d5aaa52ec8a852a83df297ef84572e9bb 2026-12-13T22:05:04-03:00 avances/objetivo_2/forma/momentos_espacio.md
acd0cdc4acf2cd1b6eeaf4fd78b6b690fe0bc5b8cf3af665db770a96591a1ebf 2026-12-13T22:26:07-03:00 avances/objetivo_2/forma/umbral.md
b68013866c326de8aee7209313d37967431cc92bb47b96c2dedaa0f373643921 2026-12-13T23:32:23-03:00 avances/objetivo_2/forma/cruces.md
669cca7bf0230a086590cd08389aebc14b61a550ec8485ae14b76c91245edfb3 2026-12-13T23:40:06-03:00 avances/objetivo_2/forma/poisson.md
e0074de208a575f187541ca9c281b07faec482e9d14d45867b2c9268817abcbb 2026-12-13T21:30:53-03:00 avances/objetivo_2/forma/limite_colas.md
144225f6a4723edf7619a14a86f16d6901a28bd7527dacb4a3d2417dffa21312 2026-12-13T21:34:40-03:00 avances/objetivo_2/forma/conectores.md
84b7c961c0f01467bec80e5426b58297a1137100392dfe41391d0b7b24ea7577 2026-12-13T21:37:23-03:00 avances/objetivo_2/forma/velocidades.md
7b5e62a65e7d22d60dff61b10090cb2f044010bd18132c456eb951b4440e53fa 2026-12-13T21:35:25-03:00 avances/objetivo_2/forma/concavidad.md
c702a48ce313680973ab22f3015a99b6e36dacc84375eaf49370244e21234610 2026-12-13T23:40:06-03:00 avances/objetivo_2/forma/oscilacion.md
81b66ee85660c0466d52cd0eaee6c4dab4cca993ab749be12104ee53fe4d056a 2026-12-13T23:31:07-03:00 avances/objetivo_2/forma/ventanas.md
5ff40caeb6be3b3d4e3f611a10861ee24e32fc3047785a103b59d402403406b7 2026-12-13T22:30:18-03:00 avances/objetivo_2/forma/estirado.md
9c958e85d965ce308e9778cb87cf59802ab6ad6e826f4bb041fc02552698a8cd 2026-12-13T22:31:07-03:00 avances/objetivo_2/forma/orden.md
c1f2a5c5bc97894f45c68651c1c537d3ddb817a5d6aad5db9d0524c9e2772cab 2026-12-13T22:31:35-03:00 avances/objetivo_2/forma/bandas.md
b446e9e3d39d2012491280be639caa6d2f20b9c3c616066a11960cbba2efc035 2026-12-13T22:33:09-03:00 avances/objetivo_2/forma/testigos.md
383984825e5ca43d3e5ca4da5d3762e22b114afa64cd098cc52a5dd89a4aecfd 2026-12-13T23:32:23-03:00 avances/objetivo_2/forma/aristas.md
028a437bd4957c861413b60c2eaac9fac04aceb9a63b2465d9a9bf82b46c0bff 2026-12-13T22:41:07-03:00 avances/objetivo_2/forma/difusivo.md
e6c88bf2828441a9333095afe8407c50adb503435c9761bcdb6daf315d0506ca 2026-12-13T23:05:29-03:00 avances/objetivo_2/forma/contactos.md
c276975949f18464f802f0ef25b7f60dabb817973ef171552666779e276a03ef 2026-12-13T17:13:15-03:00 avances/objetivo_2/contactos.md
7aee037f6303ef625d33f477aef0583e097a15064e3c36035fb7d0b648c66991 2026-12-13T16:11:21-03:00 avances/prueba_objetivo.md
ae9b6d301cbbb3ebb554625940809be373de2e1413edcc8da52d9edd04171587 2026-12-13T16:08:41-03:00 avances/prediccion_bit.md
7e28fdaaeda2bfee40256ee112c23d9aaa9bd7e772a506992de1fbf377416fa6 2026-12-13T16:08:41-03:00 avances/extincion_marca.md
0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197 2026-12-12T18:36:08-03:00 notas/A/OSBD_integrabilidad_bulk.md
8501c429bd373fb15e8be83ab1eff72e40ed65a7c8da1a88e08dc73d6e581c9b 2026-12-12T18:36:08-03:00 notas/B/OSBD_presion_cubica.md
980be04acc11db79b873b09a0f80d79cddef8b4aab91db2c67f026eabeec851a 2026-12-12T18:36:08-03:00 notas/C/OSBD_covarianzas_KPZ.md
4ca3ab3cba04105914b4d2846bbec112d28b2ccf34dc0d623fdaabf14187848e 2026-12-12T18:36:08-03:00 notas/E/OSBD_limite_singular.md
24dc17c62c30bcaa47017d0d31f9ed21138b93e5e0d47743a8d171ed42de4b70 2026-12-12T18:36:08-03:00 notas/I/OSBD_varias_lineas.md
```
