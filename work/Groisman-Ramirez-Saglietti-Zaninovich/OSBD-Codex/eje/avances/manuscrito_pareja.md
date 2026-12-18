# El logaritmo de dos visitas vecinas

**Cálculo de la forma de OSBD cerca del eje**

**Manuscrito de investigación · Tomo XI · 14 de diciembre de 2026**

## Resumen

Calculamos el término de orden cinco medios de la interacción entre dos filas consecutivas en la expansión de la forma física. El ahorro positivo admite una primera variación regular. El negativo tiene una corrección logarítmica que proviene de una transición entre dos estados de vaciado. La suma de todas las vueltas modifica su coeficiente por un factor explícito.

El logaritmo de la pareja y el del costo individual tienen signos opuestos en la altura. El primero domina en valor absoluto. Al final se explicita la contribución que todavía falta estudiar para decidir si sobrevive el logaritmo en la forma completa.

## Modelo y convenciones

En la deposición balística unilateral se actualiza $h_i\gets1+\max(h_i,h_{i-1})$ en las marcas de cada fila, con relojes de Poisson independientes de tasa uno. Sea $g(\ell)$ la forma por columna para tiempo por columna $\ell$. El desarrollo del tomo II, con la mejora del tomo VII, es
$$
 \begin{aligned}
  g_3(\ell)&=\ell+2\sqrt\ell-\kappa/\ell+b_P/\ell^{3/2}
                                        -c_{\rm fis}/\ell^2,\\
      g-g_3&=O_\epsilon(\ell^{-13/6+\epsilon}).
 \end{aligned}
$$
El libre de Poisson permite omitir visitas. La pérdida $D_I$ mide el costo de exigir las filas de $I$ en la misma palabra de relojes. Para dos vecinas, $Z_i=D_{\{i\}}+D_{\{i+1\}}-D_{\{i,i+1\}}$ entra con signo positivo en la altura. Se usa la caja de [160] con pareja central. Los límites se toman para $\ell\to\infty$.

## Alcances de la primera variación

Escribimos $x=\ell^{-1/2}$ y $j(\ell)=\ell^2\mathbb E Z_i$. En [303] se obtiene
$$
 j(\ell)=J_*+\frac{1024\kappa^2}{81\sqrt3\pi}\,x\log\ell
                           + B x + O(x^{1+1/1000}).
$$
El coeficiente $B$ se define por integrales y series convergentes. La cifra $1/1000$ procede del control de mallas en los perfiles de puente. No se afirma optimalidad de ese resto. El resultado distingue las medias de las partes positiva y negativa tomadas antes de promediar.

## Cálculo certificado

El primer bloque complementa los métodos generales del tomo VII. En [280] se computan los aproximantes para cada orden fijo y se estiman las pendientes por secantes. Para certificar el error a una entrada dada se verifican además los anchos de los intervalos resultantes. La complejidad de la malla completa puede ser prohibitiva. En [281] se calculan a todo orden dos familias de coeficientes del costo individual. Los programas y controles se distribuyen junto a las fuentes. Las verificaciones finitas sirven de contraste con las demostraciones.

## Puentes entre las caras

En [293]–[294] se mueve el origen al último máximo de las salidas libres y se desintegra la ley por dos colas. La parte positiva sólo ocurre en el vértice. El argumento de última visita de [295]–[296] controla ese vértice también para la parte negativa. En [297] la correspondencia de Robinson–Schensted–Knuth cuenta las trayectorias entre los dos ejes de estados.

En [298] la masa integrada de una dirección tiene una primera variación singular. En la otra dirección la integral completa es $1/(1+x)$. Estas dos fórmulas incluyen los pesos armónicos de los extremos. Aún hay que evaluar su contribución cuando los dos extremos se conectan con el resto de una trayectoria admisible.

## Pareja completa

En [299] se separa el primer apartamiento de la regla de una sola visita. La expansión en norma de [300] requiere una estimación de retornos desde colas de longitud arbitraria. En [301]–[302] se extraen los límites de los dos factores del puente y se prueba la integrabilidad de la primera variación del resto. Al sumar en el umbral de costo, la constante se expresa por la derivada de una serie telescópica del tomo II.

## El grupo de distancias mayores

Con $T$ definido por [265, (1)] para el intervalo determinista de esa nota, [303] da
$$
 g(\ell)=g_3(\ell)-T(\ell,U)
     + \ell^{-5/2}\left(\frac{2021\kappa^2}{162\sqrt3\pi}\log\ell+
                     C_{\rm par}\right)
     + O(\ell^{-5/2-1/2000}).
$$
Para el centro $g_3-T$ el corrimiento es positivo si el parámetro límite de la ventana de [303, §3] es finito y estrictamente positivo. La aproximación que conserva además los dos términos de cinco medios se aplica a la altura y al campo con las pendientes de [303, §3]. El desarrollo independiente de $T$, que incluye las visitas obligatorias entre los extremos a distancia al menos dos, queda abierto.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[Corr]** *Corrientes y perfiles de OSBD cerca del eje. Contacto a todas las edades y movimiento browniano sin restricción de grado*. Tomo IX de la investigación cerca del eje, diciembre de 2026.

* **[Escala]** *Paisaje de OSBD y curvatura local. Semilla y perfiles en un régimen superpolinómico*. Tomo X de la investigación cerca del eje, diciembre de 2026.

## Índice de la demostración

### I. Cálculo certificado y pérdida individual

- [280 · Cálculo racional de grupos, forma y pendientes](#capitulo-280)
- [281 · Dos diagonales logarítmicas y evaluación individual](#capitulo-281)

### II. Dos colas en el último máximo

- [293 · Corte libre y dos colas con etiquetas de visita](#capitulo-293)
- [294 · Estados en el corte y leyes separadas de los signos](#capitulo-294)
- [295 · Retorno con una cola vacía en el vértice](#capitulo-295)
- [296 · Expansión del ahorro positivo de dos vecinas](#capitulo-296)

### III. Conteo y asintótica de los puentes

- [297 · Puentes entre los ejes de la pareja](#capitulo-297)
- [298 · Variación singular de las dos masas de puente](#capitulo-298)

### IV. Renovación y primera variación

- [299 · Excursiones bajas y defectos en cada cara](#capitulo-299)
- [300 · Retorno uniforme desde cualquier longitud de cola](#capitulo-300)
- [301 · Factores que acompañan el puente](#capitulo-301)
- [302 · Extracción del logaritmo con extremos variables](#capitulo-302)

### V. Pareja completa y centro corregido

- [303 · Logaritmo de la pareja vecina y grupo restante](#capitulo-303)

---

<a id="capitulo-280"></a>

## [280] Cálculo racional de grupos, forma y pendientes

La implementación está en `cajas_forma.py` y los controles separados en `verificar_cajas_forma.py`. Sólo usan la biblioteca estándar de Python 3.9 o superior. Se distinguen los encierros de las esperanzas en una caja, los de los aproximantes de [260] y los del valor infinito de [261]. El precio en estados y en bits puede ser muy grande.

### 1. Fusión de estados exacta

Dado $m$ y el conjunto $A\subseteq[m]$ de visitas exigidas, procesamos la palabra de [259, §1] por la regla de su §4. Conservamos las longitudes $u_0=0,u_1,\ldots,u_m$ para la última letra, con $-1$ para imposibilidad. Antes de leer $v$ ponemos $a_v=\max(\{0\}\cup(A\cap[1,v-1]))$. Sólo se actualiza $u_v$ con el máximo previo sobre $a_v\le i\le v$ más uno, si ese máximo es no negativo. Esto incluye el estado anterior en $v$, de modo que si era viable siempre mejora. Si no hay predecesor se deja el vector intacto. La longitud terminal cruda es $\max_{i\ge a_{m+1}}u_i$. En efecto la transición exige todas las letras obligatorias estrictamente anteriores al nuevo sitio, y el propio sitio se cobra al actualizarlo. Todo prefijo con esas exigencias se puede continuar de acuerdo con su última letra y longitud. Para la palabra vacía sólo es viable la longitud cero sin exigencias.

La función `recuentos` fusiona prefijos con el mismo vector sumando sus multiplicidades enteras. Al avanzar desde longitud $k$ hay a lo sumo $(k+2)^m$ vectores. Si una continuación llega al mismo vector por varias letras, se suman todas esas copias. Por inducción se obtienen exactamente las sumas sobre las $m^k$ palabras. Para $A=\varnothing,[m]$ se obtienen $L,K_m^0$ tomando el piso cero. Para la semilla de $n$ avances usamos $m=n+1$, $A=\{2,\ldots,n+1\}$. Se permite empezar sin cobros en la primera fila. Cada paso a una fila posterior exige cobrar en ella. Así la longitud cruda es $H(T,n)$, con peso cero para inviabilidad y $b^0=1$ si $n=0$ y no hay marcas.

### 2. Resto en cualquier corte

Sea $T$ la duración, $\mu=mT$, $p_0=e^{-\mu}$. Multiplicamos las sumas de palabras de largo $k$ por $T^k/k!$ y al final por $p_0$. Para $z\ge0$ y $h\ge0$ entero definimos
$$
 R(z,h)=\frac{z^h}{h!}
     \begin{cases}
        (1-z/(h+1))^{-1},&h+1>z,\\
        e^z,&h+1\le z .
     \end{cases}
$$
La cola desde $h$ inclusive de la exponencial no supera $R(z,h)$, por cocientes en el primer caso y por $(h+l)!\ge h!l!$ en el segundo. Con corte inclusivo $k_*$ para las longitudes, la contribución omitida está en
$$
             [0,\ p_0\mu R(\mu,k_*)]
$$
tanto para las longitudes con piso como para las pérdidas individuales y totales. Se usa la cota por el número de marcas. En cada envolvente de extremos distintos de [259, (1)] se toma el intervalo simétrico de radio doble, pues se resta una pareja de sumas con dos pérdidas cada una. El signo en la salida es la contribución a la **pérdida**, esto es $-\delta$. Al pedir los grupos, `medias` comprueba en racionales la identidad completa de la suma truncada antes del factor $p_0$.

Para la serie de semilla con potencia $b$, la contribución omitida está en $[0,p_0 R(b\mu,k_*+1)]$. Al truncar el número de avances en $D$ inclusive, la cola ponderada por $x^n$ se paga con $e^{bT}R(xbT,D+1)$ según [261, §2], o con $2^{-D}$ si $D\ge64T$. Así se admite acortar cualquiera de los dos truncamientos, manteniendo una certificación válida aunque pueda ser débil. Para cada $x$ de la malla de [267] se divide el extremo superior de la suma por $x^m$ con $m$ ahora el número de filas de la raíz de [261], independiente del $n$ de la semilla. El logaritmo del mínimo dividido por $m\log b$ da el techo certificado. Tomar un solo logaritmo es lícito por monotonía y evita redondear uno por cada punto.

### 3. Alcance del cálculo

Las entradas físicas son racionales. Para la exponencial se evalúa primero en $[0,1]$ por reducción diádica. Si se detiene la suma antes del índice $i\ge1$, el resto no supera el doble del primer término omitido. Se eleva el intervalo positivo a la potencia indicada e invierte para exponentes negativos. Para el logaritmo se reduce a $[1,2]$ por potencias de dos y se usa la serie de $2\operatorname{arctanh} w$ con $w=(y-1)/(y+1)$. Desde el grado impar $i$ inclusive el resto es $\le 2w^i/(i(1-w^2))$. Las raíces cuadradas se encierran por raíz entera de los extremos escalados. Los cortes diádicos y decimales son por defecto en el extremo inferior y por exceso en el superior, también para valores negativos. Se opera con fracciones y el intervalo divisor debe excluir cero.

* `tamano(ell,q)` selecciona para $q>0$ racional la menor potencia de ocho $\ge\ell^{3q/2}$. Se compara $\ell^{\mathrm{num}(q)}$ con las potencias de $2^{2\mathrm{den}(q)}$. Esto conserva (3) y los órdenes de (2) de [260], pues $m$ está entre $\ell^{3q/2}$ y $8\ell^{3q/2}$. En `dos_duraciones` el segundo argumento es la **raíz cúbica entera** del tamaño elegido. Así $2\ell m^{2/3}$ es racional. Los intervalos encierran $a-U_m,b-P_m$, respectivamente. Para la secante se resta en el orden segunda duración menos primera, antes de restar a $b$. Los anchos se pueden reducir aumentando el corte y los bits. A $m$ fijo los anchos de ambos cálculos tienden a cero porque las dos colas son exponenciales a partir de un umbral finito.
* `forma` y `forma_apoyo` aplican [261, (1), (4)] y la intersección con $[\ell,\ell+2\sqrt\ell]$ y $[1,1+2\sqrt\ell/(\ell-1)]$ por [267, §2]. En la cota inferior de forma se usa la esperanza truncada de $K_m^0$, siempre inferior a la completa, y se resta el extremo superior del error de inviabilidad. Por defecto se conserva sólo el techo libre para evitar iniciar por accidente la malla. Para el régimen de cierre se pide la malla completa y los cortes por defecto. Se puede aumentar la precisión explícitamente en cada cálculo. Con el corte por defecto la cola de la serie de semilla antes del factor $p_0$ empieza en $h>12\mu+8D\ge 6 b\mu$. Así el mayorante $p_0 R(b\mu,h)$ es $\le 2(e/6)^h$ por $h!\ge(h/e)^h$, exponencialmente pequeño incluso tras multiplicar por $2^D$. En los cálculos de visitas el corte por defecto es $\lceil4\mu\rceil$.
* Para dar una garantía a entrada fija se comprueban los anchos **obtenidos**. En cada caja finita, el error de aritmética de intervalos desaparece cuando se aumentan los bits. Si se desea aplicar [261, §4] con la malla completa y la precisión en cada etapa elegida numéricamente, se pueden recorrer en diagonal todos los pares de tamaños y precisiones crecientes, incluyendo los tres valores desplazados. Para el orden de crecimiento en filas se toma la precisión necesaria en cada tamaño y la elección de potencia de [267]. Nada de esto da complejidad polinómica conjunta. La función `distancia` devuelve el error cruzado máximo de [261, §4], que admite comparar incluso dos aproximaciones calculadas con raíces distintas.

### 4. Controles reproducibles

Desde el directorio del eje se puede ejecutar

* `python3 -B avances/verificar_cajas_forma.py`
* `python3 -B avances/cajas_forma.py 5 2 --grupos --h 1 --fila-max 1 --orden 24`

El primero coteja por enumeración de las subsucesiones de 2978 palabras todos los conjuntos de visitas para los alfabetos y largos elegidos, y compara la versión cruda de semilla con la actualización física. Incluye controles de la aritmética y la forma a tamaño finito. El segundo da en $m=2$, $T=10$,
$$
 \begin{aligned}
 \mathbb E(L-K_2^0)&\in[0.389354916430,0.389354916431],\\
 \mathbb E c_i&\in[0.187858105297,0.187858105298],\quad i=1,2,\\
 -\mathbb E\delta(1,2\mid\varnothing)&\in[0.013638705836,0.013638705837],\\
 g(5)&\in[6.269777596447,9.472135955000].
 \end{aligned}
$$
El signo usa los pisos de [259]. El techo libre mejora la malla corta y el piso supera 5. El control del truncamiento requiere las cotas analíticas. $\square$

---

<a id="capitulo-281"></a>

## [281] Dos diagonales logarítmicas y evaluación individual

Usamos `individual_forma.py` con el motor de intervalos de [280]. Las conclusiones conciernen sólo al costo individual calibrado de [264]. Para $g$ queda el problema de los otros grupos de [265, (5)].

### 1. Los dos primeros órdenes de cada logaritmo

Sean $x=\ell^{-1/2}$, $s=x/(1+x)$, $d=3-s$, $y=s^2(9-s)/d^3$, $c=\sqrt3/(2\pi)$, y $I=\kappa_D p(\ell)$ de [264]. Se usan $\kappa,A$ de [143, §1]. En la expansión convergente de [266, §4] escribimos $\mathcal L=\log\ell$. El coeficiente completo de la potencia $\mathcal L^k$, con $k\ge1$ entero fijo, satisface
$$
 \boxed{\displaystyle
 [\mathcal L^k]I=\kappa^{k+1}(c/9)^k x^{3k+2}
    \left[1+\left((k+1)\kappa A-\tfrac83 k-2\right)x+O_k(x^2)\right].}
                                                                    \tag{1}
$$
Los primeros coeficientes son estrictamente positivos y los segundos estrictamente negativos. En particular el logaritmo simple tiene coeficiente $L_*=\kappa^2 c/9$ al orden $5/2$ y $L_*(2\kappa A-14/3)$ al orden tres. El primer logaritmo cuadrado es $\kappa^3 c^2/81$ al orden cuatro.

En efecto, $I=s^2/(z_+(1+x)-Y(s)/2)$, con $Y$ de [266]. El coeficiente del logaritmo en $F(1-y)$ es $-c+O(y)$ para $\log y$ por la recurrencia de esa nota y en $H(1-y)$ es $O(y)$ por $H(t)=(9/2)(1-t)F'(t)$. Entonces, por [266, (1)],
$$
          [\log s]Y'''(s)=\frac4{(1-s)(3-s)}(-2c+O(s^2))
                      =-\frac{8c}{3}\left(1+\frac43s+O(s^2)\right).
$$
Tres integraciones dan
$$
       [\log s](Y(s)/2)=-\frac{2c}{9}s^3(1+s/3+O(s^2)).
$$
Se tiene $\log s=-\mathcal L/2-\log(1+x)$ y en consecuencia el denominador de $I$ es de la forma $P(s)-\mathcal L Q(s)$ con $P,Q$ analíticas en cero,
$$
            P(s)=\kappa^{-1}-As+O(s^2),\qquad
            Q(s)=\frac c9 s^3(1+s/3+O(s^2)).
$$
El primer desarrollo usa [266, §3] y $x=s+O(s^2)$. Por convergencia absoluta cerca de cero el coeficiente buscado es $s^2 Q(s)^k/P(s)^{k+1}$. Al sustituir $s=x/(1+x)$ el monomio principal aporta la corrección relativa $-(3k+2)x$. Esto prueba (1). Además $A=s_*+1/6+3/(2\sqrt5)<s_*+(1+\sqrt5)/2=\kappa^{-1}$, lo que prueba el signo.

### 2. Evaluación cerca de la singularidad

La identidad (R1) de la revisión de 266, §5 de `revision_266.md`, con segundo dictamen en `revision_266_variante.md`, da
$$
 \frac{Y(s)}2=\frac{s^2-3s+5}3-(1-s)
   \left[\left(1-\frac{4s^2}{3d^2}\right)H(1-y)
                      +\frac{s^2(9-s)}{3d^2}F(1-y)\right].        \tag{2}
$$
En los ejemplos usamos [03, (7)] hasta $\mu=2$. Para comprobar ese alcance, por [266, §1], $h_m(N_q)\le(m+1)(m+2)$ da $\mu G_\mu=Y(s)/2\le\frac12\sum_m B_m/(m+1)=1$. Para $m=0$ el sumando de la cota es $1/2$ y el real es $1/(2(1+\theta))$ con $\theta=(1-s)/2\ge1/4$, así que $\mu G_\mu\le9/10$. La masa de retorno de [03, (3)] queda bajo uno y la telescopía de [03, §2] es válida, con $z_+(\mu)\ge2$.

Para toda $\ell\ge1$ finita se tiene $0<s\le1/2$, $0<y\le17/125<1/4$ por monotonía. Usando $C_n$ de [266], $r_n=C_{n+1}/C_n$ y $D_n=b_n/(c C_n)$ para los coeficientes regulares de esa nota,
$$
 \begin{aligned}
 D_0&=3\log3,\qquad D_{n+1}=D_n+\frac2{n+1}-
                                \frac{2n+1}{(n+1)^2 r_n},\\
 E_n&=D_n-\log y,\\
 F(1-y)&=c\sum_{n\ge0} C_n E_n y^n,\qquad
 H(1-y)=\frac{9c}2 \sum_{n\ge0} C_n(1-n E_n)y^n .
 \end{aligned}
$$
La última fórmula incluye la derivada de $\log y$. El programa usa esta expansión convergente y encierra a la vez las dos series.

Para $K=6+|\log y|$ se tiene $|E_n|\le K(n+1)$. En efecto $D_{n+1}-D_n=(-1+4/(9(n+1)))/((n+1/3)(n+2/3))$ tiene módulo menor que 5, y $3\log 3<4$. Como $C_n\le1$ y $c<1$, el resto desde $n=N$ inclusive, en cada serie, se acota en módulo por
$$
                        5(K+1)(N+1)^2 y^N/(1-4y).                  \tag{3}
$$
Basta sumar por cocientes usando $(n+2)^2/(n+1)^2\le4$. Se usan en (3) los extremos superiores de $K,y$. La potencia empleada en ese mayorante es racional exacta, independiente de los redondeos intermedios en los sumandos. El cálculo se corta cuando la cota está bajo la resolución diádica de trabajo. El error de la evaluación final, incluidas todas las operaciones con cancelación, se lee en el intervalo de salida.

Para $\pi$ usamos $16\arctan(1/5)-4\arctan(1/239)$ con el error alternado del primer término omitido. En efecto $4\arctan(1/5)\in(0,4/5)$ tiene tangente $120/119$ y al restar $\arctan(1/239)$ la tangente es uno en el primer cuadrante. Las constantes se forman con [114, §1], [143, §1], [266, (3)–(4)] y (1).

### 3. Ejemplos y control alternativo

Desde el directorio del eje,

* `python3 -B avances/individual_forma.py 1 4 --control`
* `python3 -B avances/individual_forma.py 100 1000000 1000000000000000000000000`

El control calcula también $F,H$ por las sumas en $t=1-y$ con términos positivos. Desde el primer omitido, el cociente entre términos es a lo sumo $t$, de modo que basta su extremo superior dividido por $1-\sup t$. Se verificó el cruce de intervalos de ambas funciones con 64 y 45 términos de la serie en $y$ respectivamente frente a 270 y 757 de la positiva, con las precisiones de trabajo distintas del programa. El control positivo se limita a casos chicos y no se usa en la certificación por (3).

En el orden tres se obtiene el intervalo $[-0.0215420906314915,-0.0215420906314914]$ para el coeficiente del logaritmo. En el orden cuatro se obtiene $[0.0000890921929113,0.0000890921929114]$ para el del logaritmo cuadrado. En la salida se calcula también
$$
  R(\ell)=\ell^{5/2}\big(I-\kappa/\ell+b_P/\ell^{3/2}
                      -c_{\rm ind}/\ell^2\big)-L_*\log\ell-d_*.
$$

| $\ell$ | Términos en $y$ | Intervalo de $R(\ell)$ |
|---|---|---|
| $10^2$ | 26 | $[0.0727558494905872,0.0727558494905873]$ |
| $10^6$ | 13 | $[0.0005966918766985,0.0005966918766986]$ |
| $10^{24}$ | 8 | $[-0.0000000000002959,-0.0000000000002958]$ |

Por (1) y la convergencia de [266], $R(\ell)\sqrt\ell/\log\ell\to L_*(2\kappa A-14/3)<0$. En efecto, después de quitar los órdenes menores o iguales a $5/2$ y el primer logaritmo de orden tres, queda en $I$ un resto $O(x^6)$ por el desarrollo en $x,x^3\log x$. El signo final para el residual individual es así un resultado analítico. El signo del residual total de la forma exige el control de pares y grupos mayores. $\square$

---

<a id="capitulo-293"></a>

## [293] Corte libre y dos colas con etiquetas de visita

Para la interacción de dos filas vecinas cambiamos el último máximo del problema privado por el del problema libre completo en un corte entre ellas. Las dos salidas libres son Poisson antes de escoger el máximo. Para leer las obligaciones de visita hay que conservar qué saltos de la salida corresponden a una marca de la propia fila. La inversión de [91, §1] da una construcción exacta con esos datos. Comprobamos por separado el cambio de ley en el máximo y el error de la aproximación física.

### 1. Las dos leyes

Sea $1<\mu\le2$. Todos los relojes se consideran como configuraciones bilaterales, con conteos de incrementos y ambos lados disponibles en cada salto. Las alturas definidas por sus incrementos admiten una constante vertical arbitraria. Denotamos por $\mathcal P_\mu$ la ley de [145, (4)] en **toda la recta** para las caras $A$ creciente y $C$ decreciente. La última época de máximo privado de $A+C$ se lee en $0-$ y en cero hay una caída de $C$. En cada semieje, orientado desde cero, el par
$$
  (P^-,Q^-)=(\# A,\# C)\ \text{en el pasado},\qquad
  (P^+,Q^+)=(\# C,\# A)\ \text{en el futuro}
$$
cuenta saltos en valor absoluto, excluyendo la marca añadida. Los pares son independientes y tienen respecto de dos relojes de tasa $\mu$ hasta cualquier tiempo $t$ la densidad
$$
             (1+P(t)-Q(t))\,{\bf1}_{\{\min_{[0,t]}(P-Q)\ge0\}} .    \tag{1}
$$
Completamos con dos filas interiores $N_1,N_2$ de tasa uno independientes de todo lo anterior y entre sí. Calculamos las ganancias por palabras de [145, (1)] sin acotar el dominio de las marcas interiores. Para cada subconjunto $I\subseteq\{1,2\}$ sea $G_I$ el supremo sobre las listas en orden creciente de tiempo y débilmente creciente de fila que usan las filas indicadas en $I$. La lista vacía con ganancia cero sólo está permitida para $I=\varnothing$. Escribimos
$$
       d_I=G_\varnothing-G_I,\qquad Z=d_1+d_2-d_{12}.
$$
Los subíndices de una o dos cifras designan los respectivos conjuntos.

En la segunda ley, $\mathcal Q_\mu$, tomamos dos nuevas caras $L$ creciente y $R$ decreciente con la misma regla (1), con caída de $R$ en cero. A partir de relojes auxiliares independientes $N'_1,N'_2$ de tasa uno formamos colas de dos clases.

* Desde el futuro hacia el pasado, $X$ sube en uno con $N'_1$ y baja en uno al cruzar un salto de $L$ si es positiva. Un salto de $L$ lleva etiqueta 1 si ocurre esta bajada estricta.
* Desde el pasado hacia el futuro, $Y$ sube en uno con $N'_2$ y baja en uno al cruzar una caída de $R$ si es positiva. La caída lleva etiqueta 2 si ocurre esta bajada estricta. Se incluye la de cero.

En ambos casos usamos la solución desde el infinito de ese lado, es decir el supremo de los excesos de llegadas auxiliares sobre las oportunidades de descenso en intervalos que terminan en el punto según la orientación, incluido el intervalo vacío. Para un corte $s$ pongamos
$$
 \begin{aligned}
   J(s)&=L(0-)+R(0-)-L(s)-R(s),\\
   l(s)&=\#\{\text{saltos de }L\text{ desde la última etiqueta 1 hasta }s\},\\
   r(s)&=\#\{\text{caídas de }R\text{ entre }s\text{ y la próxima etiqueta 2}\}.
 \end{aligned}
$$
Los conteos **excluyen** la marca etiquetada y usan en el corte el lado especificado. En particular $l$ se anula inmediatamente después de la etiqueta 1 y $r$ inmediatamente antes de la etiqueta 2. Definimos
$$
        d_I'=\inf_s\{J(s)+{\bf1}_{1\in I}l(s)+{\bf1}_{2\in I}r(s)\},
             \qquad Z'=d'_1+d'_2-d'_{12}.                          \tag{2}
$$

**Teorema.** Los extremos anteriores son finitos y se alcanzan casi seguramente. Se tiene
$$
    (d_1,d_2,d_{12})\ \text{en }\mathcal P_\mu
       \ \stackrel{\rm ley}=\ (d'_1,d'_2,d'_{12})\
                                      \text{en }\mathcal Q_\mu .   \tag{3}
$$
Existen $c,C>0$ absolutos con $\mathbb E_{\mathcal Q_\mu}\exp(c d'_{12})\le C$. Para $j(\ell)$ de [160, §1] y $\mu=1+\ell^{-1/2}$ se tiene
$$
          \boxed{\displaystyle
       j(\ell)=\ell^2\mathbb E_{\mathcal Q_\mu}Z'+O(\ell^{-4}).}     \tag{4}
$$
Se admite reemplazar $Z$ por cualquiera de sus dos partes tomando la misma parte en la definición de $j$.

### 2. Cuatro relojes en una recta sin ancla elegida

Tomemos primero $A,C$ por dos procesos de Poisson independientes de tasa $\mu$, sin (1) ni marca en cero, con los signos de §1. Añadimos $N_1,N_2$ como en la primera ley. Para un corte $s$, $L(s)$ es el mejor prefijo con cara inicial $A$ y uso libre de la fila 1 hasta $s$. Se puede no cobrar en la fila y quedar con $A(s)$. Así
$$
       L(s)=A(s)+X(s),\qquad
       X(s)=\sup_{u\le s}\{N_1((u,s])-(A(s)-A(u))\}.
$$
La fórmula está escrita en los lados derechos y se adapta por límites. Simétricamente $R(s)=C(s)+Y(s)$ para la fila 2 leída al revés. Los supremos se alcanzan por la deriva estricta, simultáneamente en todo compacto por finitud local. Para $X$ en tiempo creciente, las marcas de $N_1$ son nacimientos de tasa uno, las de $A$ son oportunidades de descenso de tasa $\mu$. Las subidas de $L$ son nacimientos y oportunidades sin uso. En el momento de cada $N_1$ el prefijo que obliga a usar la fila alcanza el libre, pues se agrega esa marca al máximo anterior. Entre esas marcas el obligado es constante. De ahí que la diferencia con el libre sea exactamente el número de saltos de $L$ posteriores a la última marca de $N_1$. Análogamente de derecha a izquierda para $R$ y $N_2$.

La cola desde el pasado es estacionaria por traslación, con distribución $\pi_a=(1-q)q^a$ para $a\ge0$, $q=1/\mu$, por balance de las tasas de nacimiento y descenso. Reconociendo también los pasos sin cambio en cero, la prueba de [91, §1] por inversión de trayectorias muestra que el reloj de $L$ y el de descensos estrictos de $X$ en tiempo original son dos Poisson independientes de tasas $\mu$ y uno. En tiempo invertido son precisamente las oportunidades de descenso y los nacimientos. La cola invertida es la solución desde el infinito con esos relojes. En efecto al prolongar el intervalo hacia el infinito se olvida el estado terminal, por la ley fuerte del exceso neto de oportunidades y porque en tiempos enteros la cola estacionaria es sublineal casi seguramente por su cola geométrica. Las marcas $N_1$ quedan exactamente en los saltos etiquetados de $L$. Todo esto vale en la otra orientación para $R$. Las dos construcciones son independientes entre sí.

Para un $H>0$ sea $V_I(H)$ el máximo en los cortes $s\in[-H,H]$ de
$$
               L(s)+R(s)-{\bf1}_{1\in I}l(s)-{\bf1}_{2\in I}r(s).  \tag{5}
$$
Los prefijos y sufijos de este cálculo siguen viendo toda su semirrecta. Consideraremos el vector de pérdidas $V_\varnothing(H)-V_I(H)$. La expresión es válida tanto si se generan las entradas como si se generan las salidas y los dos relojes auxiliares. Al quitar la restricción del corte, en cualquier ambiente con máximos localizados de la primera ley, la concatenación en un corte entre las dos filas da exactamente las ganancias de §1, sumándoles $\max(A+C)$, porque toda lista admite tal corte y las dos partes pueden optimizarse separadamente.

### 3. Ley vista desde la última caída

Para dos relojes independientes de tasa $\mu$ con signos opuestos restringimos la suma a $[-H,H]$. Si el máximo no se alcanza al extremo derecho, su última época es justo antes de una caída. Si se alcanza al extremo derecho, la probabilidad es $s_0(2H)$, donde $s_j(t)$ es la probabilidad de que la diferencia simétrica de dos relojes, iniciada en $j\ge0$, permanezca no negativa hasta $t$.

Escribiendo $p_t$ para la masa de la diferencia iniciada en cero, por reflexión
$$
      s_j(t)=\sum_{k=-j}^{j+1}p_t(k),\qquad
      s_0(t)\asymp(1+t)^{-1/2},\qquad
        s_j(t)/s_0(t)\to j+1
$$
a $j$ fijo. En efecto $p_t(k)$ es el coeficiente de Fourier de $\exp(-2\mu t(1-\cos u))$, de módulo $\le C/\sqrt{1+t}$, y el cambio $v=u\sqrt t$ da $\sqrt t\,p_t(k)\to(4\pi\mu)^{-1/2}$ por dominación gaussiana. Al marcar la última caída por Mecke, la densidad de su posición $x$ es $\mu s_0(H+x)s_0(H-x)$ en el interior. Las dos mitades desde allí hasta los extremos son independientes, condicionadas a orden débil durante sus longitudes respectivas, con la caída añadida en cero en las coordenadas trasladadas. La unidad de la caída es precisamente la que permite usar el orden débil en el futuro. Los relojes independientes de la pareja elegida conservan su ley a ambos lados. Las dos longitudes divergen en probabilidad por la cota para $s_0$.

El par ordenado por duración $t$ converge en variación total en cada prefijo fijo a (1). En efecto su densidad en el prefijo de largo $a$ es $\mathbf1_{\rm orden}s_{P(a)-Q(a)}(t-a)/s_0(t)$, que converge puntualmente a la densidad (1), de masa uno. Tenemos además, en el intervalo entero de duración $t$, la cota uniforme
$$
         \Pr(E\mid\text{orden hasta }t)
                               \le C\sqrt{\Pr_{(1)}(E)} .          \tag{6}
$$
La densidad respecto de (1) es $1/((1+P(t)-Q(t))s_0(t))$. Su segundo momento es acotado. En efecto, bajo (1) la masa de la brecha estricta $k=1+P(t)-Q(t)$ es $\le C k^2(1+t)^{-3/2}$ por [12, §3], de modo que $\mathbb E_{(1)} k^{-2}\le C/(1+t)$ separando en $k=\sqrt{1+t}$. Lo mismo sirve en producto para las dos mitades y con relojes auxiliares independientes. Más allá de los extremos se conservan procesos de incrementos ordinarios independientes.

Aplicamos este cálculo una vez a $A,C$ y otra a $L,R$, **cada vez en la ley sin ancla** de §2. Para el segundo uso, los auxiliares que quedan independientes son $N'_1,N'_2$ porque la inversión se hizo antes de condicionar. Falta comprobar que (5), que incluye colas desde el infinito y un corte elegido por optimización, pasa a los límites descritos.

### 4. Localización en ambas leyes

Escribimos $D=(\mu-1)^{-1}\ge1$. Enumeramos las estimaciones usadas para el paso de límite, incluyendo la dependencia en $D$ donde hará falta.

**Incrementos y colas.** En un intervalo de longitud $s$ de un semieje bajo (1), la densidad de los incrementos dado el estado en su inicio es a lo sumo $1+\#P+\#Q$ en el intervalo, por cociente de los pesos. En un intervalo que cruza el ancla se multiplica una cota de cada mitad. Se añade a lo sumo una marca determinista en cero. Esto permite usar las colas exponenciales ordinarias de Poisson con una pérdida polinómica en $1+s$, por Cauchy–Schwarz. Si se trabaja con (6), se puede primero hacer esta estimación en la ley (1) hasta los extremos, continuada de manera ordinaria más allá, y aplicar luego (6) a toda la configuración. Las mismas cotas, con posibles cambios de constantes y exponentes, valen uniformemente en los extremos.

En particular, en cada intervalo unitario de extremos enteros, para cualquiera de las colas de §2 vistas desde la ley privada o de §1 desde la segunda ley, se cumple
$$
 \Pr\{\sup\text{ de la cola}>b\}\le C D^C e^{-d b/D},\qquad b\ge0.  \tag{7}
$$
Para verlo, mayoramos cada exceso de nacimientos sobre oportunidades en una longitud entre $m$ y $m+1$ por los nacimientos en un intervalo determinista de longitud $\le m+3$ menos las oportunidades en un intervalo contenido de longitud $\ge(m-2)^+$. Se puede hacer a la vez para todos los cortes de la unidad, en cualquiera de las dos orientaciones. En la ley ordinaria el momento exponencial a parámetro $\alpha/D$, con $\alpha>0$ pequeño fijo, queda $\le C\exp(-d m/D^2)$ por la fórmula de Poisson. Las pérdidas anteriores y la suma en $m\ge0$ dan (7). Si se exige $m\ge m_0$, queda además un factor $e^{-d' m_0/D^2}$ reduciendo el exponente. En particular para $D$ fijo las colas en compactos se construyen a partir de intervalos deterministas finitos con error de probabilidad tendiente a cero. Se alcanza su supremo.

**Etiquetas.** En la primera ley se encuentran marcas $N_1$ a izquierda y $N_2$ a derecha a distancia de cola exponencial. En la segunda ley, si faltan etiquetas 1 en el intervalo de longitud $b$ inmediatamente anterior al corte cero, o no hay salto de $L$ en la primera mitad cronológica o no hay nacimiento $N'_1$ en la segunda. En efecto un nacimiento debe provocar una bajada al encontrar una oportunidad en el recorrido inverso, si aún no hubo una. La misma observación vale para las etiquetas 2 posteriores a cero, prescindiendo de la posible etiqueta de cero. Por (1) y las cotas de incrementos, ambas excepciones cuestan $C e^{-d b}$ con constantes absolutas. El argumento sirve en cualquier intervalo fijo y con (6). Por el conteo de saltos en esos intervalos, $l(0-)+r(0-)$ en la segunda ley tiene cola exponencial uniforme. En la primera ley, la cantidad de saltos de $L$ desde la última marca de $N_1$ es a lo sumo el número de saltos de $A$ en el mismo intervalo, y análogamente del otro lado para $C$. Así también allí el costo de imponer las dos visitas en el corte $0-$ tiene cola exponencial. En ambas leyes para leer las pérdidas de (5) en un compacto de cortes basta conocer los relojes en una ampliación finita, con error arbitrariamente pequeño a $D$ fijo por (7), la cota de longitudes y la búsqueda de las etiquetas extremas.

**Retornos.** Bajo (1) la brecha estricta $k=1+P-Q$ satisface
$$
                 \Pr\{\inf_{s\ge U} k(s)\le b\}
                              \le C b/\sqrt{1+U},\qquad b\ge1 .     \tag{8}
$$
En efecto $1/k$ es supermartingala no negativa por el cambio de ley con muerte, de media $s_0(U)$ en $U$. Se aplica la desigualdad maximal desde $U$. En intervalos truncados con (6) se toma la raíz de esta cota y se limita el retorno al extremo correspondiente.

Para la ley de las salidas el déficit libre en cada corte es exactamente $J$, que difiere en a lo sumo uno de la brecha estricta de su lado. En (5) cualquier optimizador tiene $J\le l(0-)+r(0-)$. Con (8) y la cota de etiquetas obtenemos ajuste de todos los cortes candidatos, también en los intervalos truncados con (6). En la ley privada el déficit de $A+C$ difiere en a lo sumo uno de la brecha estricta y al pasar a $L+R$ se gana $X+Y$. En una corona $u\le |s|\le2u$, $u\ge2$, salvo probabilidad $C_A u^{-A}$, simultáneamente
$$
       X(s)+Y(s)+l(0-)+r(0-)\le C_A D \log(2+Du),
$$
por (7), unión y la cota de etiquetas. Así en esta ley un corte que compite con el de cero en esa corona exige el retorno de la brecha al nivel $1+C_A D\log(2+Du)$. Sumando (8) en coronas diádicas, la probabilidad de que haya algún tal corte con $|s|\ge U$ es
$$
                 \le C D\log(2+DU)/\sqrt U \qquad(U\ge2)            \tag{9}
$$
en la ley privada, y tiende a cero también en los intervalos truncados con (6) a $D$ fijo. Para esta última afirmación basta sumar las raíces de las cotas por corona. Todas las cotas incluyen los dos lados de las marcas.

En consecuencia, (5) centrada por su primer máximo libre se puede calcular con probabilidad arbitrariamente alta en una ventana fija de relojes alrededor de la caída elegida al hacer $H\to\infty$, para cada $D$ fijo. En la primera ley se puede restar $A(0-)+C(0-)$ antes de calcular las diferencias y en la segunda, $L(0-)+R(0-)$. Así no se necesita conocer los niveles absolutos desde el exterior. El paso al límite en la ventana fija por §3 y luego su ampliación identifican las dos leyes de las pérdidas como el límite del mismo vector de §2. Los extremos en las leyes infinitas se alcanzan por las mismas cotas y la finitud local, incluidas las listas que realizan los prefijos y sufijos. Esto prueba (3). Por (2), $d'_{12}\le l(0-)+r(0-)$ y se obtiene el momento exponencial.

### 5. Paso a la caja física

Usamos $D=\sqrt\ell$, $U=\ell^{20}$ y $V=\ell^{40}$. En $[-U,U]$ alrededor del último máximo privado calculamos $Z$ de §1 con listas interiores restringidas a dicha ventana. En su imposibilidad le damos cero y en todos los casos truncamos el resultado al intervalo $[-\ell^{1/4},\ell^{1/4}]$. Es un test de los incrementos de ambas caras y de los relojes interiores.

En la caja de $\lceil\ell^{120}\rceil$ filas de [160], el argumento de localización de [145, §2] se aplica a los cuatro problemas que componen $Z$. En efecto cada óptimo con visitas exigidas tiene déficit polilogarítmico por [127, §2]. Uno que use las filas interiores ocupa allí a lo sumo tiempo $K\ell$, con $K$ polilogarítmico. Su proyección al privado crea un cruce a déficit $\le K\sqrt\ell$. La probabilidad de necesitar un cruce a distancia $\ge U/2$ es $\le K\sqrt{\ell/U}+O_A(\ell^{-A})$ por [119, (1)] con test uno, incluyendo la regularidad y los márgenes de [145]. Si ninguna de esas excepciones ocurre, las listas interiores de los cuatro problemas quedan en la ventana. El libre privado mismo se conserva. El truncamiento del módulo del resultado se activa con probabilidad menor que cualquier potencia inversa por [127], con momentos crudos polinómicos para los fallos. Se trunca primero la interacción de la raíz completa usando [127] y después se comparan los dos valores truncados. El costo en media de sustituir el resultado en la raíz por el test es pues $O(\ell^{-8})$. La desintegración por las dos caras en [145, §2] da para la ley del test, antes de multiplicar por su tope, un error de variación total a lo sumo
$$
               K\sqrt V/s_{\lceil\ell^{120}\rceil-2}
                        +K\sqrt{U/V}+O_A(\ell^{-A})
                              =O_\epsilon(\ell^{-10+\epsilon}).
$$
Aquí $s_m$ tiene la convención de [145]. Pasamos así al test en la primera ley.

Queda retirar su ventana en la recta. Por (9) basta considerar cortes $|s|\le U/2$ salvo probabilidad $O_\epsilon(\ell^{-19/2+\epsilon})$. En todos estos cortes, para calcular los prefijos y sufijos, libres u obligados, bastan marcas de $[-U,U]$ salvo fallo menor que cualquier potencia inversa. En efecto en cada unidad hay una marca anterior de la fila 1 y una posterior de la fila 2 a distancia $\le\log^2 U$ salvo esos fallos, y los conteos exteriores en tales distancias son $\le C\log^2 U$. Por tanto un prefijo obligado vale al menos $A(s)-C\log^2 U$ y el sufijo análogo al menos $C(s)-C_1\log^2 U$, escribiendo $C(s)$ para la cara. Un prefijo iniciado en una marca de la fila 1 a distancia $\ge U/2$ sólo puede competir si el exceso de nacimientos sobre oportunidades en algún intervalo de esa longitud o mayor es $\ge -C_2\log^2 U$. La prueba de (7) con $m_0=\lfloor U/2\rfloor-1$ da, aun tras multiplicar por $O(U)$, fallo menor que toda potencia, por el factor $e^{-d' m_0/D^2}$ frente a $e^{C_3\log^2 U/D}$. Igual para el sufijo.

Acotar $|Z|$ por $d_{12}$ usa $0\le d_i\le d_{12}$ para ambos índices. El momento exponencial probado por (3) paga el truncamiento en la recta. El error del test ya truncado se paga contra dos veces su tope. En total el error antes del factor $\ell^2$ es $O(\ell^{-8})$, más que suficiente para (4). Todos los recortes permiten también tomar las partes de cada signo. $\square$

---

<a id="capitulo-294"></a>

## [294] Estados en el corte y leyes separadas de los signos

Desintegramos la ley de [293] por los valores de las dos colas antes de la caída elegida. Se obtiene un peso binomial negativo en cada estado. El signo positivo queda en el vértice del cuadrante y el negativo sobre los dos ejes, incluido el vértice. En particular el signo positivo se estudia con dos cadenas que comienzan en un estado fijo, incluso al aproximarnos a la tasa crítica.

### 1. Distribución de los estados

En $\mathcal Q_\mu$ de [293] ponemos
$$
        q=1/\mu,\qquad \xi=1-q,\qquad
          a=X(0-),\qquad b=Y(0-).
$$
Los parámetros $a,b$ no incluyen la caída de $R$ en cero. La cola $X$ se calcula con los saltos de $L$ a tiempos positivos y $N'_1$ en ese lado. Análogamente $Y$ con las caídas de $R$ anteriores a cero y $N'_2$ en el pasado. Por tanto son independientes. Se cumple
$$
    \boxed{\displaystyle \Pr(a=n)=\Pr(b=n)=\xi^2(n+1)q^n
                                     \qquad(n\ge0).}               \tag{1}
$$

Más generalmente, en un semieje con par ordenado $P,Q$ de tasa $\mu$, empezando con brecha estricta entera $d\ge1$, la densidad hasta $t$ es $(d+P(t)-Q(t))/d$ sobre la supervivencia estricta de esa brecha y cero fuera. Sea $N'$ un reloj independiente de tasa uno. Para todo entero $e\ge1$,
$$
    \Pr\{\sup_{t\ge0}(N'(t)-Q(t))<e\}
        =\frac{F_q(d,e)}d,\qquad
        F_q(d,e)=d-(d+e)q^e+e q^{d+e}.                            \tag{2}
$$
En efecto, en las tres letras sin condicionar las brechas $d+P-Q,e+Q-N'$ tienen saltos $(1,0),(-1,1),(0,-1)$ con tasas $\mu,\mu,1$. La función $F_q$ se anula en los ejes y es armónica para esas tasas en el interior. Se verifica sobre los tres términos por $\mu q=1$. Además $0\le F_q\le d$ pues $e q^e(1-q^d)\le d(1-q^e)$, usando $e q^e(1-q)\le1-q^e$. La martingala detenida se integra a tiempo fijo, justificado por la primera norma del número de saltos hasta allí. Cambiando la ley de $P,Q$ se obtiene $F_q(d,e)/d$ como la media del cociente de $F_q$ por la primera brecha a ese tiempo, con indicador de que la segunda siguió positiva. Bajo la ley transformada $Q(t)/t\to\mu$ casi seguramente por concentración exponencial frente al peso afín en tiempos enteros y monotonía. Por tanto la segunda brecha crece linealmente al infinito en la supervivencia. El cociente tiende a uno allí, uniformemente en la primera brecha entera positiva, pues el error es a lo sumo $(1+e_t)q^{e_t}$ si $e_t$ es la segunda brecha. Dominación prueba (2). Dar a $F_q(d,0)$ el valor cero y tomar diferencias a $d=1$ da (1).

### 2. Ley en cada semieje dado el estado inicial

Usamos coordenadas de tiempo hacia afuera en cada mitad. Las letras $P,Q$ son las de [293, §1] para las salidas $L,R$. Hacia el futuro $Q$ cuenta las subidas de $L$, y hacia el pasado, las caídas de $R$. Llamamos etiquetas de $Q$ a los saltos que cobraron en su fila y análogamente para $P$. Damos una generación por cuatro relojes para cada mitad, condicional en $(a,b)$. Escribimos
$$
    H_q(i,j)=\sum_{l=1}^{j+1}\sum_{v=0}^{l-1}q^v
                         +i\sum_{v=0}^{j} q^v,\qquad i,j\ge0        \tag{3}
$$
y cero si $j=-1$. En este capítulo $H_q$ tiene dos argumentos. A $q=1$ es $(j+1)(1+i+j/2)$.

Partimos de un estado $(i_0,0)$ y tres relojes ordinarios $P,E,N$ de tasas $\mu,\mu,1$. Se calcula $(i,j)$ así.

* En $P$ aumenta $j$ en uno.
* En $N$ aumenta $i$ y disminuye $j$ en uno. Es un salto de $Q$ con etiqueta.
* En $E$ con $i>0$ disminuye $i$ en uno. En $E$ con $i=0$ disminuye $j$ en uno. Sólo en este último caso es un salto de $Q$ y no tiene etiqueta.

Se mata al llegar a $j=-1$. La ley requerida usa la densidad a tiempo $t$
$$
           {\bf1}_{\rm vivo}\, H_q(i(t),j(t))/H_q(i_0,0).           \tag{4}
$$
El cuarto reloj es de tasa uno e independiente. Sus marcas aumentan una cola $y$ en uno, y en cada $P$ la cola disminuye en uno si es positiva, dando etiqueta a $P$ exactamente en esas disminuciones. En el pasado y futuro usamos respectivamente
$$
         (i_0,y_0)^-=(b,a),\qquad (i_0,y_0)^+=(a,(b-1)^+).
$$
La caída central tiene etiqueta 2 si y sólo si $b>0$. Las dos realizaciones son independientes condicionalmente en $a,b$. En términos del déficit de [293, (2)], $J=j$ en el pasado y $J=1+j$ en el futuro, respetando la inversión de los lados en el pasado.

**Justificación de (4).** Empecemos con brecha $d=j_0+1$ y la construcción no causal del §1, donde la cola asociada a $Q$ a tiempo $t$ se calcula con los incrementos estrictamente posteriores de $N'$ y $Q$. Bajo la ley con brecha, dado el prefijo de los tres relojes $P,Q,N'$ y su brecha final $d'$, esa cola tiene en $n$ masa
$$
  \frac{F_q(d',n+1)-F_q(d',n)}{d'}
     =\frac{\pi_n\,\xi H_q(n,d'-1)}{d'},\qquad \pi_n=\xi q^n .     \tag{5}
$$
Es la propiedad de Markov de la brecha y (2). La identidad resulta de sumar dos series geométricas en (3). Bajo la ley sin orden tiene masa $\pi_n$ e independencia del prefijo. Por tanto en el prefijo junto con la cola al final la densidad es
$$
          {\bf1}_{\rm vivo}\,\xi H_q(i(t),j(t))/(j_0+1) .
$$
Esos datos reconstruyen la cola hacia atrás en todo el intervalo y las etiquetas de $Q$. En la base sin orden, por la inversión de [293, §2], equivalen a una cola inicial de ley $\pi$ y tres relojes ordinarios $P,E,N$ hacia afuera con las reglas descritas. En particular la supervivencia es $j\ge0$ en esa lectura. Dividiendo por el cambio de peso inicial $\xi H_q(i_0,j_0)/(j_0+1)$ obtenemos (4), también con $j_0$ arbitrario si adaptamos el denominador. El otro auxiliar es independiente antes de generar la cola $y$. Esta argumentación prueba consistencia de (4) para todo $q\in[1/2,1)$ y su extensión a $q=1$ se hace por continuidad de la identidad armónica de un paso, o por [96, §1]. En los relojes de tiempo continuo el ritmo superpuesto de las tres letras sigue siendo $2\mu+1$ por esa identidad.

### 3. Soporte, cotas y representación exacta

Escribimos $\mathbb E^q_{a,b}$ en la realización de §2 y $z^\pm_{a,b}(q)=\mathbb E^q_{a,b}(Z')^\pm$ por (2) de [293]. También admitimos $q=1$ para estos valores condicionales. Aun en ese caso definimos las pérdidas por los ínfimos, enteros no negativos con competidor finito en cero como se verifica a continuación.

En ambas mitades con $j_0=0$ el número de saltos $P$ que se pasan hasta una primera etiqueta de $P$ tiene cola exponencial uniforme en los enteros $a,b\ge0$ y en $q\in[1/2,1]$. En efecto la densidad (4) es a lo sumo $C(1+m)^2$ a $m$ letras pues $i\le i_0+m,j\le m$ y $H_q(i_0,0)=1+i_0$. En una longitud $u$ basta que haya un nacimiento del cuarto reloj en la primera mitad y algún salto $P$ en la segunda. La excepción tiene probabilidad $\le C e^{-c u}$ por ese peso y las colas de Poisson. La cantidad de letras hasta $u$ tiene colas exponenciales por encima de $C_1u$ con $C_1$ grande. Las etiquetas $Q$ se encuentran también en tiempo finito por el mismo argumento con la letra $N$. Se justifican así los conteos de $l,r$ en cada compacto y
$$
       \sup_{a,b\ge0,\ 1/2\le q\le1}
             \mathbb E^q_{a,b}\exp(c_1 d'_{12})<\infty             \tag{6}
$$
para algún $c_1>0$, tomando $0-$ y sumando a lo sumo uno por la caída central.

Si $a>0$, el primer $P$ en el pasado lleva etiqueta 1, luego $l(0-)=0$. Si $b>0$, la caída de cero lleva etiqueta 2, luego $r(0-)=0$. Cuando ambas cosas ocurren $d'_{12}=0$. Cuando al menos una ocurre, una pérdida individual se anula y $Z'\le0$ por monotonía de las pérdidas. En particular el signo positivo exige $a=b=0$.

Para $q=(1+\ell^{-1/2})^{-1}$ y $j^\pm$ definidos como en [160] con la parte indicada del funcional, se tiene
$$
 \boxed{\begin{aligned}
     j^+(\ell)&=q^4 z^+_{0,0}(q)+O(\ell^{-4}),\\
     j^-(\ell)&=q^4\left[z^-_{0,0}(q)+
       \sum_{m\ge1}(m+1)q^m
                \{z^-_{m,0}(q)+z^-_{0,m}(q)\}\right]+O(\ell^{-4}).
 \end{aligned}}                                                     \tag{7}
$$
Es (1) y [293, (4)] pues $\ell^2\xi^4=q^4$. La serie converge para cada $q<1$ por (6). Para la primera línea hay una sola ley que estudiar. La cota (6) no autoriza el desarrollo término a término de la segunda al tender $q$ a uno.

### 4. Reglas para el cálculo por mitades

En cada mitad sean $U^\pm$ la menor $j$ justo después de una etiqueta de $Q$ en la orientación hacia afuera, $V^\pm$ la menor $j$ justo antes de una etiqueta de $P$, $W^\pm$ la cantidad de saltos $P$ previos a la primera etiqueta de $P$. Finalmente sea $D^\pm$ el mínimo, sobre una etiqueta $Q$ seguida más tarde por una etiqueta $P$ en esa mitad, de $j$ inmediatamente después del salto de $Q$ más el número de saltos $P$ estrictamente intermedios. Los superíndices se refieren al semieje. Entonces
$$
 \begin{aligned}
     d'_1&=\min\{V^-,1+U^+\},\\
     d'_2&=\min\{U^-,1+V^+,\,e_b\},\\
     d'_{12}&=\min\{D^-,1+D^+,\,W^-+w_b\},\\
   (e_b,w_b)&=
       \begin{cases}(0,0)& b>0,\\
                (+\infty,1+W^+)& b=0 .
       \end{cases}
 \end{aligned}                                                      \tag{8}
$$
Para una sola obligación izquierda se toma el máximo de $L+R$ justo después de una etiqueta 1, pues hasta la siguiente el prefijo obligado queda constante y el sufijo libre no crece. Para la derecha se usa el instante justo antes de una etiqueta 2. Al exigir ambas, para una etiqueta 1 anterior a una etiqueta 2, el déficit es el posterior a la primera más el número de caídas de $R$ estrictamente intermedias. También es el anterior a la segunda más el número de saltos de $L$ estrictamente intermedios. La optimización de las dos listas puede hacerse sobre esos pares, por la constancia de ambos valores obligados hasta el siguiente cambio en sus respectivas orientaciones. En el pasado se toma la segunda expresión para leer las letras hacia afuera. Para un par que cruza el corte $0-$ basta el último salto etiquetado antes y la primera caída etiquetada después. Esto da (8), incluida la eventual caída de cero. El argumento usa sólo las reglas de los conteos y vale en la ley crítica condicional. $\square$

---

<a id="capitulo-295"></a>

## [295] Retorno con una cola vacía en el vértice

El costo de un retorno a un nivel bajo de la brecha por sí solo admite una cota inversa de raíz del horizonte. Para diferenciar las probabilidades en el vértice de [294] usamos la condición de que una de las colas esté vacía en ese retorno.

### 1. Afirmaciones en un semieje

Usamos las cuatro letras de [294, §2], con $i_0=j_0=0$, cuarto reloj denotado por $N'$ y $y_0\ge0$ arbitrario. Escribimos $x=\mu-1\in[0,1]$, $q=1/\mu$ y $H_q$ para [294, (3)]. La ley de las tres primeras letras es la transformada (4) de ese capítulo, también cuando $x=0$. Para $k\ge0$ entero y $t\ge1$,
$$
 \begin{aligned}
  \Pr\{j(t)\le k\}&\le C(1+k)^C t^{-3/2},\\
  \Pr\{j(t)\le k,\ i(t)y(t)=0\}
        &\le C(1+k)^C t^{-3/2}(t^{-1/16}+x^{1/8}).                 
 \end{aligned} \tag{1}
$$
En particular para $u\ge1$,
$$
   \boxed{\displaystyle
    \Pr\{\exists t\ge u:j(t)\le k,\ i(t)y(t)=0\}
           \le C(1+k)^C u^{-1/2}(u^{-1/16}+x^{1/8}).}              \tag{2}
$$
Se incluyen ambos lados de cada marca. Sin exigir cola vacía vale la cota sin el último paréntesis. Las constantes no dependen de $x,y_0,k,t,u$.

### 2. Densidad al final de un prefijo

Sea $p_s(m)=e^{-s}s^m/m!$ para enteros $m\ge0$. Bajo la ley de las tres letras, para $i,j\ge0$,
$$
 \begin{aligned}
  d_t(i,j)&=\frac{\Pr\{i(t)=i,\ j(t)=j\}}{H_q(i,j)}\\
   &= q^i\sum_{a\ge i+j} p_{\mu t}(a)p_{\mu t}(a-j)
          \sum_{w=0}^{a-i-j} p_t(w)
    \frac{(j+1)(a-j-w+1)(a-w+2)}{(a+1)(a+2)(a-j+1)}.               
 \end{aligned} \tag{3}
$$
Para comprobarlo quitamos la transformación y retenemos la supervivencia. Es [03, (1)] con totales de $P,E,N$ iguales a $a,a-i-j,w+i$. El máximo en $E,N$ vale $a-j$, pues el exceso de éste sobre $E$ es $i$. Al dividir el conteo $F(a,a-j,w)$ por el multinomial con los totales originales, los factoriales restantes convierten las últimas dos masas de Poisson en las de parámetros $\mu t,t$ en $a-j,w$ con factor $\mu^{-i}$. La fracción de (3) está entre cero y uno por la fórmula de trayectorias ordenadas con totales $a,a-j,w$.

Para $t\ge1$ se sigue, con $L$ fijo arbitrario y $r_+=\max(r,0)$,
$$
 \begin{aligned}
 d_t(i,j)
   &\le C_L (1+j)q^i t^{-5/2}(1+x^2t)
          \left(1+\frac{(i+j-xt)_+}{\sqrt t}\right)^{-L},\\
 \sum_{i\ge0}(1+i)d_t(i,j)&\le C(1+j)t^{-3/2}.                     
 \end{aligned} \tag{4}
$$
En efecto se mayora $p_{\mu t}(a-j)$ por $C/\sqrt t$. Para $a-j\ge t/2$ el denominador es $\ge d t^3$ y el numerador $\le C(1+j)(1+|a-w|)^2$. En la suma de dos Poisson independientes $a,w$ de medias $\mu t,t$ con $a-w\ge i+j$ se usan los momentos de todo orden de $(a-w-xt)/\sqrt t$, uniformes para $t\ge1$. Así se obtiene el factor de cola y se paga a lo sumo $C_L t(1+x^2t)$ antes de ese factor. Para $a-j<t/2$ usamos $p_{\mu t}(a-j)\le C e^{-dt}$ y la cota uno de la fracción, manteniendo el mismo control de cola mediante $a-w\ge i+j$. Es la primera estimación. Si $x\sqrt t\le1$, al sumar con $1+i$ el factor de cola cuesta $O(t)$ con $L>2$. Si $x\sqrt t>1$ basta $\sum_{i\ge0}(1+i)q^i=(1-q)^{-2}\le4/x^2$. Esto prueba la segunda.

Puesto que $H_q(i,j)\le C(1+j)^2(1+i)$, se deduce la primera línea de (1) y también
$$
   \Pr\{j(t)\le k,\ i(t)\le m\}
        \le C(1+k)^C t^{-3/2}(1+m)^2(t^{-1}+x^2).                  \tag{5}
$$
Se usó la primera línea de (4) para la segunda cota.

### 3. Dos órdenes opuestos al leer el sufijo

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

### 4. Paso a todos los tiempos tardíos

El proceso de tres letras transformado y cuarto reloj independiente tiene tiempo de espera exponencial de parámetro $2\mu+2\le6$, en todo estado. Si se visita el conjunto de (1) en $[u,\infty)$, en el primer acceso a partir de $u$ hay probabilidad condicional al menos $e^{-6}$ de permanecer en él una unidad entera. Las observaciones inmediatamente anteriores a los saltos están incluidas por constancia entre marcas, salvo un salto exactamente en $u$, de probabilidad cero. Por tanto basta multiplicar por $e^6$ la integral de la cota de tiempo fijo desde $u$. Esto da (2) y la variante sin exigir vaciado. En particular $j(t)\to\infty$ casi seguramente también con $\mu=1$. $\square$

---

<a id="capitulo-296"></a>

## [296] Expansión del ahorro positivo de dos vecinas

El aporte de signo positivo a la interacción vecina tiene un coeficiente de orden cinco medios sin logaritmo. La prueba también da la primera variación de la parte negativa correspondiente al estado inicial $(0,0)$. No cubre aún los demás estados del signo negativo.

### 1. Enunciado y probabilidades a diferenciar

Escribimos $x=\mu-1$, $q=(1+x)^{-1}$, $0\le x\le1$ para las leyes de [294]. Sea $z^\pm_{0,0}$ de esa nota. Existen coeficientes $A_\pm,B_\pm$ dados por series convergentes de esperanzas en horizontes finitos tales que
$$
 \boxed{\displaystyle
        q^4 z^\pm_{0,0}(q)=A_\pm+B_\pm x+O(x^{1+1/16}).}            \tag{1}
$$
Con $Z_i$ en la pareja central $i=\lfloor M/2\rfloor$ de la raíz de $M=\lceil\ell^{120}\rceil$ filas de [160] y $J_*^+$ de [147], esto da
$$
   \mathbb E Z_i^+=\ell^{-2}J_*^+
                 +\ell^{-5/2} B_+ +O(\ell^{-5/2-1/32}).            \tag{2}
$$
El signo se toma **antes** de promediar. Como [265, (1)–(2)] suma la media de $Z_i$ al centro, en la forma el signo de este aporte es el de la expansión (2). El resultado separa una posible cancelación en [265] de las contribuciones que aún hay que desarrollar.

Trabajamos siempre con $a=b=0$ en [294], usando ambos semiejes independientes y la caída central sin etiqueta. Para enteros $k\ge1$, $0\le r,s\le k$, sea
$$
             \mathcal E_{r,s,k}=\{d'_1\ge r,\ d'_2\ge s,\
                                               d'_{12}\ge k\}.
$$
Escribimos $F_{r,s,k}(x)$ para su probabilidad. Demostraremos la siguiente afirmación, con constantes independientes de los tres umbrales. El coeficiente de primer orden se denota por $B_{r,s,k}^{\,0}$.
$$
 \begin{aligned}
    F_{r,s,k}(0)+|B_{r,s,k}^{\,0}|&\le C e^{-d k},\\
    |F_{r,s,k}(x)-F_{r,s,k}(0)-B_{r,s,k}^{\,0} x|
                         &\le C e^{-d k}x^{1+1/16}.                
 \end{aligned} \tag{3}
$$

### 2. Última visita a la capa baja

Omitimos los tres subíndices. Sean $\rho_-=k,\ \rho_+=k-1$. Para $u\ge1$ llamamos $F_u(x)$ a la probabilidad de $\mathcal E$ con la exigencia adicional de que en cada lado $j(t)\ge\rho_\pm$ en todo tiempo exterior $t\ge u$, es decir $J\ge k$ fuera de la ventana de radio $u$. Se tiene $F_u\uparrow F$ por [295, (2)] en su versión sin vaciado.

Bajo esa exigencia exterior, para verificar $\mathcal E$ basta usar las etiquetas de $[-u,u]$ en las reglas de [294, (8)], con mínimo vacío infinito, incluidas las opciones que cruzan el origen. En efecto para una sola obligación se usan los déficits en las etiquetas con el lado correcto, y para ambas cualquier pareja ordenada tiene costo al menos el déficit en cada una de sus dos etiquetas. En el término que cruza el origen se puede tomar mínimo vacío si falta la etiqueta de algún lado de la ventana. Una etiqueta exterior no permite violar ninguno de los tres umbrales.

Podemos integrar la exigencia exterior exactamente. En la cadena de un semieje de [294] con coordenadas $(i,j)$ la probabilidad de permanecer con $j\ge\rho$ para siempre al empezar en $(i,j)$ es
$$
        \frac{H_q(i,j-\rho)}{H_q(i,j)},                            \tag{4}
$$
extendiendo $H_q$ por cero en **todo** segundo argumento negativo. En efecto para la ley ordinaria en las tres letras con prohibición de bajar de $\rho$ el peso trasladado es armónico. Para la transformada, el proceso del cociente con indicador de no haber bajado es una martingala acotada. Los estados $i,j\ge0$ son alcanzables con probabilidad positiva desde el origen por $i+j$ letras $P$ seguidas de $i$ letras $N$, así que $j(t)\to\infty$ desde cualquier estado por [295, §4] y la propiedad de Markov. El cociente tiende a uno cuando $j\to\infty$, uniformemente en $i$ para $\rho$ fijo. Por [294, (3)] la pérdida relativa al quitar $\rho$ de $j$ es $\le C\rho/(1+j)$, pues la última suma geométrica tiene valor a lo sumo el doble de la central, y la parte que multiplica a $i$ tiene incrementos decrecientes. Se obtiene (4) por paso al límite.

En consecuencia para calcular $F_u$ se leen relojes ordinarios hasta $u$ en ambos lados, se exige supervivencia desde el inicio, se efectúa la prueba anterior con etiquetas y se multiplica por
$$
                      \prod_{\pm} H_q(i^\pm(u),j^\pm(u)-\rho_\pm). \tag{5}
$$
En efecto $H_q(0,0)=1$. La diferencia $A_u(x)=F_{2u}(x)-F_u(x)$ usa la misma regla en $2u$ pidiendo además un tiempo de $[u,2u]$ en algún semieje con $J<k$.

En ese tiempo una de las colas $i,y$ del semieje tiene que estar vacía. Si $i>0$, hubo un salto $N$ desde el inicio de esa mitad y el último salto de $Q$ hasta ese instante tiene etiqueta. Un salto sin etiqueta sólo se puede producir con $i=0$ y para volver a $i>0$ hace falta $N$. Si $y>0$ la primera $P$ posterior lleva etiqueta. Existe, pues antes de alcanzar $J\ge k$ se necesita un salto de $P$. Así las dos visitas se satisfacen en ese corte a costo $J<k$, contradiciendo $\mathcal E$. En el pasado se invierte el orden de las dos etiquetas al volver al tiempo físico. De [295, (2)] y [294, (6)] resulta
$$
          0\le A_u(x)\le
           \min\{C e^{-d k}, C(1+k)^C u^{-1/2}
                                         (u^{-1/16}+x^{1/8})\}.    \tag{6}
$$
La cota exponencial sola vale para todo $F_u,F$.

### 3. Variación de las tasas y suma de los errores

Las integrales en horizontes finitos de §2 se diferencian dos veces, usando la densidad de los relojes de tasas variables respecto de los de tasa uno. Las restricciones sobre las palabras son fijas. La validez a cada horizonte se sigue por los momentos exponenciales del número total de letras y los pesos polinomiales, tomando derivadas laterales en los extremos. Para $A_u$ pongamos $t=2u$ y $m$ el total de letras $P,E$ de ambos lados hasta $t$. El factor de cambio es $(1+x)^m e^{-4xt}$ y su derivada logarítmica es $m/(1+x)-4t$. Los polinomios de (5) en $q$ tienen coeficientes no negativos y grados a lo sumo las brechas $j^\pm(t)$. Sustituyendo $q=1/(1+x)$, el módulo de la derivada de orden $l=1,2$ del integrando completo queda acotado por el integrando sin derivar por $C_l W^l$, con
$$
         W=\sqrt t+|m-4(1+x)t|+j^-(t)+j^+(t)
$$
en la supervivencia. Esto incluye el término de segunda derivada logarítmica de módulo $\le m$ del factor de Poisson.

Para $p$ fijo grande, la integral de $W^{lp}$ con el mismo peso, sin las restricciones de las etiquetas, es a lo sumo $C_p u^{lp/2+2}$. En efecto en cada mitad $0\le i+j=P-E$ en supervivencia desde el vértice. De ahí que en (5) cada factor esté acotado por $C(1+|P-E|)^2$ y los momentos centrados de las cuentas de Poisson dan lo pedido por Hölder. Integrando con las restricciones y separando la probabilidad de la diferencia se deduce
$$
          |A_u^{(l)}(x)|\le C_p u^{l/2+2/p}
                              A_u(x)^{1-1/p},\qquad l=1,2 .        \tag{7}
$$
Para $F_1$ y sus dos derivadas basta $C e^{-dk}$ por el mismo cálculo a tiempo uno y el primer término de (6), reduciendo $d$.

Tomamos en (6) las dos cotas elevadas respectivamente a $1/128$ y $127/128$, y absorbemos el polinomio en $k$ en la exponencial. Si $x\le u^{-1/2}$, para $p=256$ se tiene
$$
           \frac9{16}\frac{127}{128}\frac{255}{256}
                     -\frac2{256}>\frac12+\frac1{32}.
$$
Luego
$$
       |A_u'(x)|\le C e^{-d k}u^{-1/32},\qquad
       |A_u''(x)|\le C e^{-d k}u^{1/2-1/32}.                       \tag{8}
$$
Por tanto el coeficiente de (3) está dado por la serie absolutamente convergente
$$
              B_{r,s,k}^{\,0}=F_1'(0)+\sum_{u=1,2,4,\ldots}A_u'(0).
                                                                    \tag{9}
$$
Para $0<x\le1$ aplicamos Taylor y (8) hasta $u\le x^{-2}$. El costo total es $\le C e^{-dk}x^2(x^{-2})^{1/2-1/32}$. La cola de las derivadas en cero multiplicada por $x$ se paga al mismo orden. La de los valores en $x$ y en cero se paga usando que para $u>x^{-2}$ ambas diferencias están acotadas por $C e^{-dk}(u^{-1/2}x^{1/8})^{127/128}$ por (6). El costo al sumar es $O(e^{-dk}x^{(9/8)(127/128)})$. Como el último exponente supera $1+1/16$, queda probado (3).

### 4. De las probabilidades a los signos

Para enteros $m,n\ge0$ y $d\ge\max(m,n)$,
$$
       (m+n-d)^+=\sum_{r=1}^m\sum_{s=1}^n
                                      {\bf1}_{\{d=r+s-1\}} .
$$
En efecto los índices permitidos $r$ van de $d+1-n$ a $m$ cuando el intervalo no es vacío. Por tanto la esperanza de $(Z')^+$ se obtiene sumando sobre $r,s\ge1$ la diferencia
$$
                  F_{r,s,r+s-1}(x)-F_{r,s,r+s}(x).
$$
Para la esperanza de $(Z')^-$ sumamos a la anterior las probabilidades de cola de $d'_{12}$ y restamos las de $d'_1,d'_2$, es decir añadimos
$$
      \sum_{k\ge1}\{F_{0,0,k}(x)-F_{k,0,k}(x)-F_{0,k,k}(x)\}.
$$
Se usa $d'_{12}\ge d'_i$. Todas las sumas de (3) convergen absolutamente, contando a lo sumo un número lineal de parejas por $k$. Llamemos $\Lambda_\pm$ a las dos operaciones lineales anteriores sobre una tabla de colas. Tenemos
$$
       A_\pm=\Lambda_\pm(F(0)),\qquad
       B_\pm=\Lambda_\pm(B^{\,0})-4 A_\pm .
$$
Esto da (1) por el desarrollo de $q^4$. Las cantidades se construyen a partir de (5) en horizontes finitos y de (9), con sus restricciones de lectura. Para el signo positivo, por [294, (7)] y [160, (1)] se identifica $A_+=J_*^+$ y se obtiene (2).

En particular en [265] un eventual logaritmo adicional de la pareja vecina al orden $\ell^{-5/2}$ sólo puede provenir de los estados $(m,0),(0,m)$ con $m>0$ de [294, (7)]. El término de interacciones más lejanas de [265, (1)] requiere estudio separado. $\square$

---

<a id="capitulo-297"></a>

## [297] Puentes entre los ejes de la pareja

En la ley de [294, §2] **antes** de multiplicar por $H_q$ calculamos los núcleos que comunican las dos caras. Las tasas son $\mu,\mu,1,1$ en las letras $P,E,N,N'$, con $\mu=1+x$, $0\le x\le1$, $q=\mu^{-1}$. En particular incluimos $x=0$.

### 1. Supervivencia e inversión

En las coordenadas $(i,j,y)$ ponemos
$$
        A_m=(0,0,m),\qquad B_m=(m,0,0),\qquad m\ge0.
$$
La segunda coordenada aumenta con $P$, disminuye con $N$ y con los $E$ a $i=0$. La primera aumenta con $N$ y disminuye con $E$ si es positiva. La tercera aumenta con $N'$ y disminuye con $P$ si es positiva. Para $t\ge0$ sea $K_{UV}(m,n;t)$ la probabilidad de pasar de $U_m$ a $V_n$ en tiempo $t$ sobreviviendo con $j\ge0$, donde $U,V$ son $A$ o $B$. No distinguimos copias del origen salvo para indicar la dirección del cálculo. Las mismas probabilidades rigen si se trasladan las alturas inicial y final y la barrera por una misma constante.

Con $\bar A=B$, $\bar B=A$,
$$
      q^m K_{UV}(m,n;t)=q^n K_{\bar V\bar U}(n,m;t).
                                                               \tag{1}
$$
En efecto se invierte el orden del tiempo intercambiando $i,y$. Las transiciones de $P$ con y sin etiqueta se invierten en $N$ y en $E$ a $i=0$, respectivamente. Las de $E$ a $i>0$ se invierten en $N'$ y recíprocamente. El cociente de tasas directa e inversa es $q^{\Delta(i+y)}$. La condición de supervivencia se conserva y la tasa total se mantiene, aun contando la posibilidad de muerte. Esto da (1) también trayectoria por trayectoria en la densidad de los tiempos ordenados.

Sea $p_s(l)=e^{-s}s^l/l!$. Al sumar la última cola,
$$
    \sum_{n\ge0}K_{AA}(m,n;t)=p_t^\mu,\qquad
               \int_0^\infty p_t^\mu\,dt=G_\mu                  \tag{2}
$$
de [03, §2], pues $i=j=0$ al final y las tres letras iniciales no usan $y$.

### 2. De la primera cara a la segunda

Para $c\ge v\ge u\ge0$ enteros definamos
$$
 R(c,u,v)=\frac{(u+2)(u+1)(v+3)(v+2)(v-u+1)}
                      {(c+1)^2(c+2)^2(c+3)(c-u+1)} .
$$
Entonces
$$
 \boxed{\begin{aligned}
 K_{AB}(m,n;t)={}&q^n\sum_{c\ge v\ge u\ge0}
 p_{\mu t}(c)^2p_t(c-u)p_t(c-v)R(c,u,v)\\
 &\hspace{12mm}\cdot\sum_{g=u}^v {\bf1}_{\{n\le g,\ m\le u+v-g\}} .
 \end{aligned}}                                                 \tag{3}
$$

Escribimos $L_{X_1,\ldots,X_r}$ para el largo máximo débilmente creciente en el alfabeto indicado. El argumento temporal de estos procesos limita la palabra a un prefijo. Con $i(0)=0$ tenemos $T=L_{E,N}$, $i=T-E$ y $j=P-T$. Se ve por la recursión de inserción o el supremo de [03, §1]. Sea $c=P(t)$. La supervivencia equivale a $L_{E,N,P}(t)=c$, descomponiendo la subsecuencia según el corte previo al último bloque. La igualdad $j(t)=0$ da $T(t)=c$, y $i(t)=n$ equivale ahora a $E(t)=c-n$.

Por reflexión de la cola $y$, su valor final es el máximo entre $m+N'(t)-c$ y los excesos de $N'$ sobre $P$ en sufijos, incluido el vacío. Por tanto $y(t)=0$ exige $m+N'(t)\le c$. Manteniendo $T(t)=c$ como condición aparte, las demás restricciones sobre los sufijos y la supervivencia equivalen a
$$
                         L_{E,N,P,N'}(t)=c .
$$
Para verlo, en cada corte $s\le t$ se tiene $P(s)\le L_{E,N,P}(s)\le P(s)$ por supervivencia. Basta descomponer según el sufijo de $N'$. La igualdad a cuatro letras implica a su vez la supervivencia, pues sin $N'$ ya se consigue al menos $c$.

Aplicamos [69, §2]. Las formas de los tres primeros niveles son
$$
              (c-n),\qquad (c,w),\qquad(c,c,w),
$$
con $w\le c-n$. En efecto al pasar de dos a tres letras se agregan $c$ casillas, con las longitudes segunda y tercera a lo sumo $c,w$ por entrelazamiento. El cuarto nivel debe ser $(c,c,z,l)$ con $c\ge z\ge w\ge l\ge0$. Se tienen $N(t)=w+n$ y $N'(t)=z+l-w$. Recíprocamente, con $m\le c-z-l+w$ cada una de estas cadenas de particiones da un único tableau de inserción admisible. Poniendo $u=c-z,v=c-l,g=c-w$ obtenemos las restricciones de (3).

Para longitud total $h$ cada palabra tiene masa $e^{-(2\mu+2)t}t^h\mu^{2c-n}/h!$. El determinante de [69, §2] da el número de tableaux estándar de la última forma. Al dividirlo por el multinomial de $(c,c,z,l)$ queda $R(c,u,v)$. Esto prueba (3), incluido el factor $q^n$.

### 3. De la segunda cara a la primera

Para $m\ge0,c\ge w\ge0$ enteros sea
$$
 S(m,c,w)=\frac{(m+1)(m+c-w+2)(c-w+1)}
                   {(c+m+1)(c+m+2)(c+1)} .
$$
Se tiene
$$
 \boxed{\displaystyle
 \sum_{n\ge0}K_{BA}(m,n;t)=
          \sum_{c\ge w\ge0}p_{\mu t}(c+m)p_{\mu t}(c)p_t(w)S(m,c,w) .}
                                                                 \tag{4}
$$
Ahora se olvida $N'$. Por reflexión desde $i(0)=m$ el número de saltos que restan a $j$ es
$$
              \max\{N,L_{E,N}-m\}.
$$
En efecto a $N$ se añaden los $E$ que exceden el capital inicial más las llegadas anteriores, es decir el máximo positivo de $E-N-m$ hasta cada instante. Para terminar en $i=j=0$ se requiere $E(t)=m+P(t)$ por la evolución de la suma. Tomando $c=P(t)$, $w=N(t)$, la supervivencia equivale a
$$
            L_{N,P}(t)=c,\qquad L_{E,N,P}(t)=c+m .
$$
Las cotas inferiores se siguen de las longitudes de una sola letra. Con esas condiciones el estado final de $(i,j)$ es en efecto $(0,0)$ por la suma nula.

Invirtiendo simultáneamente tiempo y alfabeto usamos las dos primeras letras y el total en el orden $P,N,E$. Las formas son
$$
                  (c),\qquad(c,w),\qquad(c+m,c,w)
$$
por entrelazamiento y tamaño, con $0\le w\le c$. Esto fija el tableau de inserción y da todas las palabras admisibles. El número de tableaux estándar dividido por el multinomial de la última forma es $S(m,c,w)$, lo que da (4). Ambos cocientes $R,S$ están en $[0,1]$ por el conteo de trayectorias ordenadas de [69, §2]. $\square$

### 4. Verificación finita

El programa `comprobar_puentes_pareja.py` propaga multiplicidades por las reglas del §1. Verifica (3) hasta longitud 16 a $m,n$ y totales de letras fijos, con 1649 celdas positivas y 55 348 289 palabras contadas con multiplicidad de estado inicial. Para (4), en tres letras, da 204 celdas y 1 344 379 palabras. Todo $m$ que contribuye está cubierto pues requiere al menos $m$ servicios. La identidad general se basa en §§2–3.

---

<a id="capitulo-298"></a>

## [298] Variación singular de las dos masas de puente

Los puentes de [297] tienen primera variación de naturaleza diferente según el orden de las dos caras. Calculamos las masas con el peso en cada extremo que da el armónico en el nivel cero por inversión. Estos valores describen una transición. Para obtener un término de la forma todavía se requiere sumar las demás transiciones y los otros grupos.

### 1. Dos integrales

Con los parámetros y núcleos de [297], escribimos
$$
 \begin{aligned}
 D_A(t,x)&=\sum_{m,n\ge0}q^m (m+1)(n+1)K_{AB}(m,n;t),\\
 D_B(t,x)&=\sum_{m,n\ge0}q^m K_{BA}(m,n;t),\\
 I_U(x)&=\int_0^\infty D_U(t,x)\,dt,\qquad U=A,B .
 \end{aligned}
$$
En ambos casos la matriz de sumandos es simétrica. Para $\delta=1/1000$ se tiene, con coeficientes finitos especificados en §4,
$$
 \boxed{\begin{gathered}
 I_U(x)=I_U(0)+2d_U x\log(1/x)+e_U x+O(x^{1+\delta}),\\
                d_A=-\frac{1024}{81\sqrt3\,\pi},\qquad d_B=0.
 \end{gathered}}                                                \tag{1}
$$
La fórmula de parte finita permite una contribución de duraciones del orden de $x^{-2}$. En $B$ esa contribución se cancela por §5.

Para $t\ge1$ tenemos uniformemente en $0\le x\le1$,
$$
       0\le D_U(t,x)\le C t^{-3/2}.                              \tag{2}
$$
Si $x\sqrt t\le1$, las sumas de módulos de derivadas de órdenes $b=0,1,2$ en las fórmulas de [297, (3)–(4)] ya sumadas en $n$ en (4), con peso adicional $(1+m)^a$, $a\ge0$ fijo, son a lo sumo
$$
                         C_a t^{(a+b-3)/2}.                       \tag{3}
$$
Para $t\le1$ la cota es $C_a$ en todo $0\le x\le1$.

**Prueba de las cotas.** Para $A$ ponemos
$$
 W_x(g)=\sum_{n=0}^g(n+1)q^n .
$$
En [297, (3)] se sustituye $q^n$ y la suma de indicadores por $\sum_{g=u}^v W_x(g) W_x(u+v-g)$. Esta suma está acotada por $C(v-u+1)\min\{(1+v)^4,x^{-4}\}$, entendiendo $x^{-1}=\infty$ en cero. Mayorizamos una de las masas en $c$ por $C t^{-1/2}$ y usamos las tres variables de Poisson independientes $c,c-u,c-v$. En $c-v\ge t/2$ el denominador de $R$ es al menos $c_0t^6$. Los momentos de todo orden fijo de
$$
           \frac{1+v}{\sqrt t(1+x\sqrt t)},\qquad
           \frac{1+v-u}{\sqrt t}
$$
en el dominio son acotados por los momentos centrados. Así el costo, salvo constantes, es
$$
      t^{-1/2}t^{-6}\ t^2(1+x\sqrt t)^4\ t\
                 \min\{t^2(1+x\sqrt t)^4,x^{-4}\}\le C t^{-3/2}.
$$
Con $x\sqrt t\le1$ el peso $(1+m)^a$ cuesta $C_a t^{a/2}$ y las derivadas sólo agregan polinomios de grado $b$ en $\sqrt t$, $|c-\mu t|,1+m+n$, con $m,n\le v$. Esto se sigue de la derivada logarítmica $(2c-m-n)/\mu-2t$ y su derivada. Si $c-v<t/2$ basta $R\le1$, los momentos polinomiales y Chernoff.

Para $B$ se usan $c,m+c,w$ en [297, (4)]. En $c\ge t/2$ el denominador de $S$ es al menos $c_0 t^3$. Si $x\sqrt t\le1$ por momentos en las tres variables independientes basta acotar el polinomio del numerador a escala $\sqrt t$ por factor. Ahora la derivada logarítmica es $2c/\mu-2t$ por el factor $q^m$. Si $x\sqrt t>1$ acotamos $p_{\mu t}(m+c)$ por $Ct^{-1/2}$, usamos momentos en $c,w$ a escala $xt$ para $1+c-w$ y sumamos $\sum_{m\ge0}(m+1)^l q^m\le C_l x^{-1-l}$ con $l=1,2$. El costo es
$$
                C t^{-7/2}\big((xt)^2 x^{-2}+xt x^{-3}\big)
                      \le C' t^{-3/2}.
$$
La parte $c<t/2$ se trata por Chernoff con las tres variables y $S\le1$. Las mismas mayoraciones por momentos sin denominador dan la cota a $t\le1$. Se justifica también la diferenciación a tiempo fijo, pues las sumas de probabilidades de Poisson con pesos polinomiales convergen localmente de modo uniforme.

### 2. Perfiles a tiempo grande

En lo sucesivo las letras de integración son reales. Sea $\varphi$ la densidad normal estándar. Para $\lambda\ge0$ ponemos
$$
\begin{aligned}
 W(g,\lambda)&=\int_0^g a e^{-\lambda a}\,da,\\
 C(u,v,\lambda)&=\int_u^v W(g,\lambda)W(u+v-g,\lambda)\,dg,\\
 F_A(\lambda)&=\int_{r\in\mathbb R,\ 0\le u\le v}
    \varphi(r-\lambda)^2\varphi(r-u)\varphi(r-v)\\
 &\hspace{34mm}\cdot u^2v^2(v-u) C(u,v,\lambda)\,dr\,du\,dv ,\\
 F_B(\lambda)&=\int_{w\le r\le s}
    \varphi(r-\lambda)\varphi(s-\lambda)\varphi(w)
       e^{-\lambda(s-r)}(s-r)(s-w)(r-w)\,dw\,dr\,ds .
\end{aligned}                                                   \tag{4}
$$
Ambos son acotados por los mismos momentos que en (2), con $W(g,\lambda)\le\min(g^2/2,\lambda^{-2})$. Para $B$ a $\lambda\ge1$ se acota $\varphi(s-\lambda)$ por una constante y se integra sobre $s-r$ con la exponencial. En intervalos compactos se diferencian bajo el signo integral por dominación gaussiana de todo polinomio.

Con $\eta=1/1000$ definamos
$$
           L_U(t,\lambda)=t^{3/2} D_U(t,\lambda/\sqrt t).
$$
Para $t\ge1$,
$$
 \begin{aligned}
     |L_U(t,\lambda)-F_U(\lambda)|&\le C t^{-1/4}
                                             &&(0\le\lambda\le t^\eta),\\
  |\partial_\lambda^b (L_U(t,\lambda)-F_U(\lambda))|
                    &\le C t^{-1/4}        &&(0\le\lambda\le1,\ b=1,2).
 \end{aligned}                                                   \tag{5}
$$

**Justificación con malla.** Para $A$ reescalamos $c$ como $r=(c-t)/\sqrt t$, y $u,v,g,n,m$ por división por $\sqrt t$ sin centrar. Se usa la integral desarrollada en seis variables, las dos últimas en los intervalos que definen $W$. Para $B$ centramos $w,c,c+m$ en $t$ y dividimos por $\sqrt t$, con coordenadas $w,r,s$ respectivamente. En ambos casos la malla tiene paso $h=t^{-1/2}$. Tomamos primero $t$ suficientemente grande. Restringimos todas las coordenadas en módulo a $L=20t^\eta$. Lo eliminado cuesta $O(t^{-2})$, incluso para las dos derivadas indicadas. En efecto la exclusión obliga a una desviación de Poisson respecto de la propia media de al menos $c_0\sqrt t\,t^\eta$ en alguna cuenta independiente del §1, o la desviación análoga en una normal de (4). Por Chernoff y Cauchy–Schwarz, las pérdidas polinomiales, aun sin los denominadores y con el número de índices adicionales del caso $A$, se absorben en $C e^{-c_1t^{2\eta}}$.

En esa caja normalizamos cada masa de Poisson multiplicándola por $\sqrt t$. Si la media es $t+\lambda\sqrt t$ y el índice es $t+z\sqrt t$, la masa normalizada es $\varphi(z-\lambda)$ con error absoluto $O(h(1+L)^4)$ por Stirling, desarrollando el logaritmo relativo hasta el término cuadrático. Vale también para media $t$ con desplazamiento cero. Para $A$, $t^{7/2}R$ se obtiene de $u^2v^2(v-u)$ trasladando cada factor en $O(h)$ y multiplicando por un factor $1+O(h(1+L))$ en el denominador ya normalizado. Análogamente $t^{3/2}S$ da $(s-r)(s-w)(r-w)$. Cada $h(1+m)$ o $h(1+n)$ da la coordenada reescalada más $h$. Para $a=hm$ la potencia $q^m$ difiere de $e^{-\lambda a}$ en $O(h(1+L)^3)$ por el desarrollo de $\log(1+\lambda h)$, y análogamente con $n$. Estas reglas dejan exactamente el volumen $h^6$ o $h^3$ ante cada sumando normalizado.

Las derivadas en $\lambda$ de los pesos se tratan multiplicando por la derivada logarítmica del §1 dividida por $\sqrt t$, o por su cuadrado más la segunda derivada logarítmica dividida por $t$. En $A$ el primer factor es $(2r-hm-hn-2\lambda)/(1+h\lambda)$ y en $B$ es $2(r-\lambda)/(1+h\lambda)$. Los factores límites son los de (4), también para la segunda derivada. La diferencia de factores es $O(h(1+L)^3)$ hasta orden dos. Multiplicando, el error sin el volumen es $\le C h(1+L)^{20}$, pues hay a lo sumo siete factores lineales de numerador además de las masas, potencias y factores de derivación. El integrando continuo y sus primeras derivadas espaciales se acotan por $C(1+L)^{20}$ en el dominio truncado. Las celdas que tocan la frontera de ese poliedro de dimensión a lo sumo seis tienen volumen total $O(h(1+L)^5)$ por cada una de sus finitísimas caras. Usando el valor en la malla en las demás celdas, el error total es $O(h(1+L)^{26})=O(t^{-1/4})$. Esto prueba (5).

### 3. Las dos derivadas de perfil

Sea $d_U=F'_U(0)$. La derivada para $B$ multiplica el integrando en cero por $2r$. Por la simetría $(w,r,s)\mapsto(-s,-r,-w)$ la integral es nula. Para $A$, $W(g,0)=g^2/2$ y $\partial_\lambda W(g,0)=-g^3/3$. El multiplicador de la derivada es por tanto
$$
                         2r-\tfrac23(u+v).
$$
En el producto de las cuatro gaussianas a $\lambda=0$, la media condicional de $r$ es $(u+v)/4$. Tras integrar en $r$ queda el factor $-(u+v)/6$. Pongamos $u=s-d$, $v=s+d$ con $s\ge d\ge0$. La integral de las gaussianas es $e^{-s^2/2-d^2}/(4\sqrt2\pi^{3/2})$. Además
$$
          C(u,v,0)=\frac d2
                \left(s^4-\frac23s^2d^2+\frac{d^4}{5}\right).
$$
Con jacobiano dos,
$$
\begin{aligned}
 d_A={}&-\frac{1}{6\sqrt2\pi^{3/2}}\int_0^\infty d^2 e^{-d^2}
       \int_d^\infty s e^{-s^2/2}(s^2-d^2)^2\\
       &\hspace{39mm}\cdot\left(s^4-\frac23s^2d^2+\frac{d^4}{5}\right)
                        ds\,dd .
\end{aligned}
$$
La integral interior es $e^{-d^2/2}(384+64d^2+64d^4/15)$ por el cambio $s^2-d^2$. Con $M_j=\int_0^\infty d^j e^{-3d^2/2}\,dd$ se tiene $M_2=(\sqrt\pi/4)(2/3)^{3/2}$, $M_4=M_2$, $M_6=5M_2/3$. Así se obtiene (1).

### 4. Parte finita de las integrales

Suprimimos $U$ y definimos para $t\ge1$
$$
        R_0(t,x)=D(t,x)-t^{-3/2} F(x\sqrt t).
$$
El coeficiente de (1) vale
$$
\begin{aligned}
 e={}&\int_0^1\partial_x D(t,0)\,dt
       +\int_1^\infty\partial_x R_0(t,0)\,dt\\
   &+2\int_0^\infty
       \frac{F(\lambda)-F(0)-d\lambda{\bf1}_{\{\lambda\le1\}}}
               {\lambda^2}\,d\lambda .
\end{aligned}                                                   \tag{6}
$$
Las integrales convergen absolutamente por (5), la acotación de $F$ y su segunda derivada acotada cerca de cero. El desarrollo hasta $t=1$ tiene error $O(x^2)$. En $1\le t\le x^{-2}$ la segunda derivada de $R_0$ está acotada por $Ct^{-3/4}$ por (5). Su error integrado es $O(x^{3/2})$. La cola de $\partial_x R_0(t,0)$ después de $x^{-2}$ cuesta $O(x^{1/2})$ antes de multiplicar por $x$. Para los valores en $x$ y cero, entre $x^{-2}$ y $x^{-2-2\eta}$ se tiene $x\sqrt t\le t^\eta$ y el costo integrado es $O(x^{3/2})$ por (5). Más allá usamos (2) y $F$ acotado, pagando $O(x^{1+\eta})$. Por último, el incremento de la parte de perfil es
$$
    2x\int_x^\infty\frac{F(\lambda)-F(0)}{\lambda^2}\,d\lambda,
$$
que da el término logarítmico de (1) y la última parte de (6), con error $O(x^2)$. $\square$
### 5. Fórmula exacta en una de las dos direcciones

La revisión de (1)–(6) motivó la siguiente simplificación del caso $B$. Se tiene
$$
 \boxed{\displaystyle
 D_B(t,x)=\sum_{c\ge0}\frac{p_{\mu t}(c)^2}{c+1},
      \qquad I_B(x)=\frac{1}{1+x},\qquad e_B=-1.}                   \tag{7}
$$
Para $t>0$ en [297, (4)] tomamos $i=c+m+2,j=c+1,l=w$. Con los pesos $q^m$ queda
$$
 e^{-2xt}t^{-3}\sum_{j\ge1} \mu^{2j-2}p_t(j)
               \sum_{i>j>l\ge0}p_t(i)p_t(l)(i-j)(j-l)(i-l).
$$
Sea $b_r=\sum_{l<j}(j-l)^r p_t(l)$ para $r=0,1,2$. La suma interior es
$$
    [t+(t-j)^2] b_1+(t-j)b_2=t^2p_t(j-1).
$$
La primera igualdad usa los momentos completos restando la parte izquierda, que se cancela al desarrollar $i-l$. Para la evaluación final se usan $b_2=(j-t)b_1+t b_0$ y $b_1=(j-t)b_0+t p_t(j-1)$, por $l p_t(l)=t p_t(l-1)$. Volviendo a $c$ resulta la serie de (7), que vale también en cero. La integración término a término por positividad da
$$
       I_B(x)=\frac1{2\mu}\sum_{c\ge0}
            \frac{\binom{2c}{c}}{4^c(c+1)}=\frac1\mu
$$
por integración de la serie de $(1-z)^{-1/2}$ en $[0,1]$. Además $F_B(\lambda)=1/(2\sqrt\pi)$ para todo $\lambda$ fijo. En efecto con $x=\lambda/\sqrt t$, multiplicando (7) por $t^{3/2}$ y usando (5) se obtiene $\int\varphi(r-\lambda)^2\,dr$ por Stirling en cada compacto y las colas de Poisson. Para las colas con $c\ge t/2$ se acota una masa por $C/\sqrt t$ y para $c<t/2$ se usa Chernoff. Por tanto en este caso la última integral de (6) es cero. $\square$

---

<a id="capitulo-299"></a>

## [299] Excursiones bajas y defectos en cada cara

Damos una identidad para la suma sobre los semiejes sin el vértice de [294, (7)]. La descomposición deja explícito un único paso entre caras y conserva todas las posibles vueltas posteriores. Las letras, el armónico $H_q$, las etiquetas y los costos $U,V,W,D$ son los de [294, §§2,4], las caras $A,B$ y el parámetro $x$ los de [297].

### 1. Las dos diferencias

Empezando con la ley transformada en $A_m$ o $B_m$, para cada umbral entero $k\ge0$ definimos
$$
 \begin{aligned}
   a_{A,k}(m)&=\Pr_{A_m}(U\ge k),&
   b_{A,k}(m)&=\Pr_{A_m}(D\ge k),\\
   a_{B,k}(m)&=\Pr_{B_m}(V\ge k),&
   b_{B,k}(m)&=\Pr_{B_m}(D\ge k,\ W\ge k).
 \end{aligned}                                                   \tag{1}
$$
Son uno a $k=0$. El subíndice $A$ corresponde a $i=0$, el $B$ a $y=0$. En la condición de $b_{B,k}$ se puede agregar al inicio una etiqueta virtual de $Q$ con $j=0$ inmediatamente después. Así la regla de pares incluye el costo $W$. Las diferencias $\Delta_{U,k}=b_{U,k}-a_{U,k}$, aquí con $U$ como índice de cara, son no negativas. En efecto el costo de cada par es $j$ después de la etiqueta $Q$ más el número de saltos $P$ intermedios, o bien $j$ antes de la etiqueta $P$ más el número de saltos $Q$ intermedios. Esto incluye el par virtual.

La primera probabilidad $a_{A,k}$ es independiente de $m$ pues no se usan etiquetas de $P$. Para $m\ge1$ se tiene
$$
\begin{aligned}
 z^-_{m,0}(q)+z^-_{0,m}(q)
 = \sum_{k\ge1}\big[&
    \Delta_{A,k}(m)b_{B,k-1}(m)+a_{A,k}\Delta_{B,k-1}(m)\\
    &+a_{A,k-1}\Delta_{B,k}(m)+
            \Delta_{A,k-1}(m-1)b_{B,k}(m)\big].
\end{aligned}                                                     \tag{2}
$$
Para $a=m,b=0$ en [294], el pasado empieza en $A_m$ y el futuro en $B_m$. Aquí $d'_1=W^-=0$ por la etiqueta del primer $P$ pasado. La diferencia de las colas de $d'_{12},d'_2$ es $b_{A,k}(m)b_{B,k-1}(m)-a_{A,k}a_{B,k-1}(m)$ por independencia. Para $a=0,b=m$ el pasado empieza en $B_m$ y el futuro en $A_{m-1}$. Aquí $d'_2=0$ y las colas a restar son $b_{B,k}(m)b_{A,k-1}(m-1)$ y $a_{B,k}(m)a_{A,k-1}$. Esto prueba (2) por [294, (8)]. En particular se incluye la corrección de una unidad a $m=1$.

### 2. Una excursión por debajo del umbral

Fijemos $k\ge1$ y pongamos $\mathcal S=\{(i,y)\in\mathbb N_0^2:iy=0\}$. Identificamos $A_m,B_m$ con sus proyecciones en $\mathcal S$, especificando $j$ aparte. En $\mathcal S$ el vértice es **un solo** estado. En las restricciones a una cara se incluye siempre $m=0$.

Llamamos alto al conjunto $j\ge k$. Un par que cubre un estado alto tiene costo al menos $k$, pues su costo domina el valor de $j$ en cada corte entre sus etiquetas. Sólo hay que comprobar los pares dentro de cada excursión baja, incluida la bajada de entrada y la subida de salida. En efecto si el corte justo después de la primera etiqueta o antes de la segunda ya es alto el par tampoco puede violar el umbral. La etiqueta virtual sólo interviene en el tramo inicial bajo. Bajo la ley transformada se sale de cada tramo bajo y sólo hay un número finito de ellos, por [296, §2].

En un tramo bajo admisible para la regla de pares, **todo corte bajo está en** $\mathcal S$. Si $i>0$, el último $Q$ hasta el corte debe estar etiquetado. Para el tramo inicial se usa $i_0=0$ en $A$ o la etiqueta virtual en $B$. Para los otros tramos la entrada ya es un $Q$. Cada $Q$ sin etiqueta se produce con $i=0$ y para volver a $i>0$ se requiere $N$. Si además $y>0$, el próximo $P$ tiene etiqueta y existe a más tardar a la salida. El costo del par es entonces el $j$ del corte, menor que $k$. Por la misma razón los estados inmediatamente anterior a la bajada y posterior a la subida pertenecen a $\mathcal S$, pues la bajada no disminuye $i$ ni cambia $y$, y la subida no aumenta $y$ ni cambia $i$. Siempre probamos la regla de pares completa, sin suponer que la condición $iy=0$ baste.

En la regla individual $U\ge k$ todos los $Q$ con llegada baja carecen de etiqueta. En cada tramo bajo esto impone $i=0$ desde antes de la bajada hasta después de la subida si el estado inicial de la prueba es $A_m$. Para $V\ge k$ se requiere que todo $P$ con partida baja carezca de etiqueta, lo que equivale a $y=0$ en todo el tramo bajo y en sus dos extremos altos, pues sólo un $P$ puede vaciar $y$. Esto rige desde $B_m$. En ambas reglas individuales se conserva la regla de pares correspondiente.

### 3. Núcleos ordinarios y cotas

Todos los núcleos siguientes se toman con los relojes ordinarios sin transformación. Se descarta toda trayectoria que pase por $j=-1$. Escribimos $\bar A=B$ y $\bar B=A$ y omitimos $k$ en las matrices.

* $G$ en $\mathcal S$ es la integral en $t$ del núcleo alto con $j=k$ al inicio y al final, sin bajar de $k$. Sus bloques son $G_{UV}$ dados por las integrales de $K_{UV}$ de [297]. Sea $G_U=G_{UU}$.
* $L$ va de $\mathcal S$ en $j=k$ al mismo espacio a la primera vuelta a $k$ después de una bajada inmediata. Contamos la bajada con su **tasa** y el resto con probabilidades ordinarias de letras sucesivas. Se exige la regla de pares del §2. $L_U$ es la misma definición desde la cara $U$ con la regla individual respectiva, termina en esa misma cara.
* $M_U$ va de $U_m$ a $j=0$ hasta la primera subida a $k$ con la regla individual para la cara $U$. La primera letra usa su probabilidad ordinaria. Sea $M_U^{\rm par}$ la versión con la regla de pares inicial de (1), con destino en $\mathcal S$.
* $E_U$ es la restricción de $L$ a salidas desde $U$ menos $L_U$ extendido por cero fuera de la cara de destino. Del mismo modo $E_U^0=M_U^{\rm par}-M_U$. Ambas diferencias toman valores no negativos.

Se tienen las siguientes cotas uniformes. La longitud $l$ cuenta todas las letras, también las de entrada y salida cuando existen. La norma de fila en cada núcleo bajo a longitud $l$ es $\le C e^{-d l}$ y, para $M_U^{\rm par}$ y $M_U$, es cero si $l<k$. En $E_U,E_U^0$ además se requiere $m\le l$, luego la coordenada no nula final vale a lo sumo $2l$. Las mismas mayoraciones con constantes ajustadas valen para los módulos de las dos primeras derivadas en $x$.

En efecto la tasa de entrada está acotada. Mientras haya que leer tres letras más en el nivel bajo, la palabra $N,N',P$ mata, viola el umbral de pares o ya obliga a terminar el tramo. Tiene probabilidad uniforme positiva. Usar bloques independientes de tres da la cota exponencial. Si $l<m$ en $A_m$ se mantiene $y>0$ y no puede haber un $N$ en el tramo admisible. Si $l<m$ en $B_m$ se mantiene $i>0$ y se impone $y=0$ abajo. Así la condición individual es necesaria en esos casos. Las derivadas cuestan a lo sumo $C(1+l)^2$ sobre cada peso de palabra por las tasas en $[1,2]$. Esto prueba las cotas.

Pongamos $\bar z=(y,i)$ para $z=(i,y)$ y $w(z)=q^{i+y}$. Por inversión,
$$
       w(z)L(z,z')=w(z') L(\bar z',\bar z),\qquad
       q^m L_A(m,n)=q^n L_B(n,m).                                 \tag{3}
$$
La inversión intercambia las dos etiquetas, conserva el costo de cada par por sus dos expresiones y permuta las dos reglas individuales. El peso de una palabra de $l$ letras es el producto de sus tasas dividido por $(2+2\mu)^{l-1}$, lo que da (3) por [297, §1].

### 4. Suma de las vueltas

Denotamos $h(z)=1+i$ y $h_k(z)=H_q(i,k)$, con restricciones $h_U$ y $h_{k,U}$ a cada cara. En particular $h_A(m)=1$, $h_B(m)=1+m$. Si $P$ es un núcleo no negativo, $P f$ denota la suma en su variable de llegada contra $f$. Se tiene
$$
 \begin{gathered}
  h\le h_k\le (k+1)^2 h,\qquad
  GL h_k\le\rho h_k,\qquad
  G_U L_U h_{k,U}\le\rho h_{k,U},\qquad 0<\rho<1,\\
                        Gh\le 3h .
 \end{gathered}                                                   \tag{4}
$$
Aquí $G$ se interpreta como matriz en $\mathcal S$, sin repetir el origen.

En efecto $G$ seguido por la tasa de una bajada da la ley de la primera bajada desde el nivel alto en los estados indicados. Por tanto la fila sin pesos de $G$ tiene suma $\le1$ pues la bajada por $N$ tiene tasa uno en todos los estados. Para la cota con $h$ usamos la transformación por $H_q(i,1)$ en el nivel de salida, es decir con la coordenada $j$ trasladada en $1-k$. A la primera bajada por $N$ el peso es $H_q(i+1,0)=i+2$ para $i$ justo antes de bajar. Por la identidad de cambio de ley en esa parada finita se obtiene $Gh\le H_q(i,1)=2+q+(1+q)i\le3h$. Basta sumar la identidad a cada índice de letra de la parada, sin pasar por un cambio de ley en tiempo infinito.

Para $GL$ el cociente del peso final $h_k$ por el inicial corresponde a la transformación sin trasladar. Así la suma normalizada es la probabilidad de una primera bajada seguida de una vuelta admisible. Desde $j=k$ la palabra inicial $N,N',P$ produce un par de costo $k-1$, con probabilidad uniformemente positiva bajo la transformación, pues termina en $j=k$ aumentando $i$ en uno. Esto prueba la contracción también para la ley individual. Las cotas entre los pesos son inmediatas por [294, (3)].

En particular las siguientes series convergen en las respectivas normas de supremo divididas por $h_k$ o $h_{k,U}$,
$$
      F=\sum_{l\ge0}(GL)^l h,\qquad
      R_U=\sum_{l\ge0}(G_U L_U)^l,\qquad F_U^0=R_U h_U .             \tag{5}
$$
Para el operador se toma la norma inducida. Por [296, (4)] la probabilidad de no volver a bajar desde $j=k$ bajo la ley transformada, multiplicada por el peso inicial, es $h$. De (5) resulta entonces que $F/h_k$ es la probabilidad de cumplir la regla de pares desde ese estado alto, y $F_U^0/h_{k,U}$ la análoga individual en $U$. Usamos la descomposición única por todas las vueltas, con las etiquetas inicial y final de cada tramo bajo incluidas como en §2. Las reglas individuales restringen la cara de la siguiente entrada aunque las dos colas se muevan libremente arriba.

Con $F|_U$ para la restricción a una cara y $G_{U\bar U}^{>0}$ para el bloque con la columna cero suprimida, se obtiene la identidad
$$
\begin{aligned}
 h_U a_{U,k}&=M_U F_U^0,\qquad h_U b_{U,k}=M_U^{\rm par} F ,\\
 h_U\Delta_{U,k}
  &=E_U^0 F + M_U R_U\left[G_U E_U F+
               G_{U\bar U}^{>0} (L F)|_{\bar U,>0}\right].
\end{aligned}                                                      \tag{6}
$$
La primera línea se deduce por el primer acceso a $k$ desde cero. Para la segunda, restringimos $F=h+GLF$ a $U$ y restamos $F_U^0=h_U+G_U L_U F_U^0$. Se obtiene
$$
 F|_U-F_U^0=G_U L_U(F|_U-F_U^0)+
              G_U E_U F+G_{U\bar U}^{>0}(LF)|_{\bar U,>0}.
$$
El vértice se asigna al bloque propio. Aplicar (5) y usar la primera línea da (6). $\square$

La identidad aísla una primera diferencia respecto de la exigencia individual. Puede ser una excursión cuya longitud alcanza la coordenada de partida o bien una visita a la cara opuesta en un tramo alto. En este último caso la suma sobre las coordenadas grandes requiere estimar los dos factores que rodean al núcleo de [298].

---

<a id="capitulo-300"></a>

## [300] Retorno uniforme desde cualquier longitud de cola

Extendemos [295] con la misma ganancia de potencia, sin pérdida en la longitud inicial de ninguna de las dos colas. Esto permitirá aplicar una expansión en norma de operadores a [299].

### 1. La ley ordinaria en tres letras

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

### 2. Mayorantes con y sin cola corta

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

### 3. Dependencia lineal en el nivel bajo

La primera cota de (2) admite $C(1+l)$ en lugar de $C(1+l)^C$ cuando $l\le\sqrt t$. En efecto $r\le m$ en las dos alternativas. Por tanto sólo hay $1+\min(m,l)$ posibles $\beta$. En (5) el polinomio en $1+l$ se puede quitar, pues si $r\ge xt/4$ basta $z\le4r/\sqrt t\le4$. Para cada $\beta$ fijo en la primera alternativa usamos $(1+a+\beta)/(1+m)\le1+l/(1+m)$, sin más pérdidas por $\beta$ en (4). En la segunda para $m>\sqrt t$ los momentos en la suma sobre $a$ son uniformes en $\beta$. Para $m\le\sqrt t$ se usa $1+a+\beta\le(1+m)(1+l/(1+m))$ en el primer factor y $2+a+\beta+D\le C\sqrt t+D$ en el segundo. No hay otra pérdida por $\beta$ y el costo total admisible es
$$
                  (1+\min(m,l))(1+l/(1+m))\le 2(1+l).
$$
El término $b<t/2$ es exponencialmente pequeño aun con pérdidas polinomiales en $1+l$. Esto demuestra el refinamiento.

### 4. Una cola vacía y regularidad del núcleo alto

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

---

<a id="capitulo-301"></a>

## [301] Factores que acompañan el puente

En la identidad de [299] calculamos las funciones que multiplican al único puente expuesto entre caras, en norma uniforme y también cuando la coordenada tiende a infinito a tasa crítica. La uniformidad en la altura del umbral será necesaria para sumar las probabilidades de cola.

### 1. Notación para las dos estimaciones

Escribimos $U=A,B$, con $\bar U$ la otra cara, y usamos $h,h_U,h_k$ y las matrices de [299]. El índice de un estado en una cara es $m=i+y$, también en cero. Con $q=(1+x)^{-1}$ denotamos la transposición con peso por
$$
          P^\dagger(n,m)=q^{m-n}P(m,n).
$$
En una cara, si $P$ actúa en funciones con peso $h_U$, usaremos su transpuesta sobre funciones con peso $h_{\bar U}$. No presuponemos continuidad de la transposición en esas normas. En particular [297, (1)] y [299, (3)] dan
$$
                 G_U^\dagger=G_{\bar U},\qquad
                 L_U^\dagger=L_{\bar U}.                          \tag{1}
$$

Para una función usamos la norma de supremo tras dividir por su peso. Para una matriz de filas con peso $h_1$ y columnas con peso $h_2$ se normalizan las entradas multiplicando por $h_2(z')/h_1(z)$ y se toma la norma de filas absolutas. En $\mathcal S$ se usa $h$. Un cambio a pesos $h_k$ cuesta a lo sumo $(1+k)^2$ en cada espacio.

Usaremos dos propiedades de las funciones $f(x)$ con un peso $h_1$. La variable $x$ se toma en $[0,x_0]$ con $x_0>0$ absoluto suficientemente pequeño.
$$
 \begin{aligned}
  &\|f(0)\|+\|f^{[1]}\|\le C_f,\quad
    \|f(x)-f(0)-x f^{[1]}\|\le C_f x^{1+1/16},                    \end{aligned}\tag{2}
$$
$$
 \begin{aligned}
  &\left| f(0,m)/h_1(m)- f^\infty \right|
                  \le C_f(1+m)^{-1/4}.                            
 \end{aligned} \tag{3}
$$
En $\mathcal S$ el límite $f^\infty$ puede depender de la cara sobre la cual se toma. En las funciones de probabilidades se usa peso uno. No se requiere límite en (3) para la primera variación. Usaremos (2) también para matrices. Las constantes que siguen se acotan por $C(1+k)^C$ salvo indicación de una mejora.

### 2. Resultados para las matrices elementales

Todas las matrices $G,L,G_U,L_U,M_U,M_U^{\rm par},M_U^\dagger,E_U,E_U^0$ cumplen (2), con las convenciones de dominios de [299]. Para las matrices iniciales $M_U,M_U^{\rm par},M_U^\dagger,E_U^0$ se puede tomar $C e^{-d k}$. Además en $E_U$ y $E_U^0$ las normas fila por fila de cada cota de (2) ganan un factor $C e^{-dm}$ reduciendo $d$ si es necesario.

Para $G$ y sus bloques es [300, (7)]. En los tramos bajos es consecuencia de las cotas de [299, §3] por longitud $l$, pues el cociente de pesos es $\le1+l$. Para $M_U^\dagger$ hay a lo sumo $2l+1$ índices posibles a longitud $l$, el factor $q^{m-n}$ está acotado por $(1+x_0)^l$, y las dos derivadas de ese factor cuestan a lo sumo $C(1+l)^2$ adicional. Elegir $x_0$ suficientemente pequeño retiene una cola exponencial. Esto justifica la afirmación para la transpuesta en el peso indicado.

A $x=0$, en todas esas matrices normalizadas se tiene
$$
     \sup_z \sum_{z'} |\widetilde P(z,z')|
                        (1+|m-m'|)^{1/4}\le C ,                    \tag{4}
$$
donde $m,m'$ son los índices y $\widetilde P$ incluye el cociente de pesos. Para los tramos bajos se usa otra vez la longitud. Para $G$ en cada fila el costo de $t\ge1$ sin el último factor es $C t^{-25/16}$ por [300, (6)]. La longitud a tiempo $t$ mayor que $10t$ aporta un término exponencialmente pequeño aun con los pesos, por Chernoff para una Poisson de media $4t$ y el cociente de pesos $\le1+l$. Para $l\le10t$ basta agregar $C t^{1/4}$, integrable contra la cota anterior. Para $t\le1$ se usan los momentos de $l$. En (4) se gana $C e^{-dk}$ en los tramos iniciales. Este argumento controla también la suma con $(1+l)^{1/4}$ por trayectoria en lugar del peso de desplazamiento.

Definimos la sucesión de [03, §2] en el punto crítico y los números
$$
 T_0=0,\quad T_1=1,\quad T_{j+1}=3T_j-T_{j-1},\qquad
 s_k=\frac1{T_{k+1}},\quad l_k=\frac{T_k}{T_{k+1}},\quad
                            g_0=G_1\ \text{de [03]} .              \tag{5}
$$
A $x=0$ las sumas de fila de las matrices normalizadas, desde una de las dos caras y hacia esa misma cara, tienen los siguientes límites.
$$
\begin{array}{c|c}
 \text{matriz} & \text{límite}\\ \hline
 G,\ G_U & g_0\\
 L,\ L_U & l_k\\
 M_U,\ M_U^{\rm par},\ M_U^\dagger & s_k\\
 E_U,\ E_U^0&0
\end{array}                                                       \tag{6}
$$
El error es $\le C(1+m)^{-1/4}$ con mejora exponencial en $k$ en las matrices iniciales. La masa dirigida a la otra cara es del orden del error, incluso si se le asigna todo el vértice.

**Prueba de (6).** A longitudes $l<m/2$ la cola inicialmente larga no se vacía. El cociente de pesos sobre la misma cara vale uno salvo un error $O(l/(1+m))$. Los demás caminos y ese error de pesos se pagan por los momentos de longitud anteriores, también en los modelos sin vaciado de la cola larga que describimos a continuación.

Desde $A$ el retorno en $G_A$ da (2) de [297]. Desde $B$ en el modelo sin vaciado de $i$ se exige $P\ge N$ en prefijos, $P(t)=N(t)=c$, y $N'\le P$ en sufijos. Se olvida $E$. Esto equivale a $L_{N,P,N'}(t)=c$ con esos totales de $P,N$. Como en [297, §2] las formas son $(c),(c,c),(c,c,w)$ con $w=N'(t)\le c$, luego la masa es también $p_t^1$ de [03]. Para esta última ley, contando incluso las marcas de $E$, el momento integrado de orden $1/4$ es finito por [03, (5)] y Chernoff. La misma observación vale en $A$.

En la cara $A$ un tramo bajo individual se lee con aumentos $P$, disminuciones $E$ y fracaso en $N$. En $B$ sin vaciado de $i$ las letras son $P,N,N'$ en esos papeles. Se olvidan respectivamente $N'$ y $E$. A tasa crítica la probabilidad de llegar al umbral $k$ antes de fracaso o muerte desde $j<k$ es $T_{j+1}/T_{k+1}$ por la ecuación de tres términos con valores cero en $-1$ y uno en $k$. Esto da $s_k$ desde cero y $l_k$ desde $k-1$ tras una bajada de tasa uno. En ambos modelos la cola de longitud es exponencial por la letra prohibida. Los defectos $E_U,E_U^0$ cumplen las cotas ya probadas y no influyen en el límite.

Para la transpuesta inicial en la fila $m$ a longitud $l<m/2$, cada palabra del modelo sin vaciado da exactamente un índice de partida de la matriz original que permite terminar en $m$. En efecto la coordenada larga suma un desplazamiento independiente de su inicio, de módulo $\le l$, y la trayectoria que termina en $m$ la mantiene positiva. La coordenada inicialmente nula y el nivel $j$ no dependen de ese valor inicial mientras no haya vaciado. El cociente de pesos bajo transposición es otra vez $1+O(l/(1+m))$ y $q=1$. Esto concluye la prueba.

### 3. Paso por los operadores de vuelta

Las propiedades (2)–(3) se conservan al aplicar las matrices anteriores a funciones con esas propiedades. Para los límites se multiplica por (6) en la cara de partida. En efecto para (2) se multiplican las expansiones en norma. Para (3) se usa
$$
           (1+m')^{-1/4}\le
                     (1+|m-m'|)^{1/4}(1+m)^{-1/4}
$$
y (4)–(6), pagando por separado la masa de cambio de cara. Los límites y las estimaciones son compatibles con un único valor en el vértice porque el error allí sólo requiere una cota constante. Se conservan los factores exponenciales de las matrices iniciales.

Lo mismo vale al aplicar cualquiera de
$$
        (1-GL)^{-1},\qquad R_U=(1-G_U L_U)^{-1},\qquad
               R_U^\dagger=(1-L_{\bar U}G_{\bar U})^{-1}.            \tag{7}
$$
El multiplicador del límite es $r_k=(1-g_0 l_k)^{-1}$. En efecto $g_0<1$ por [03, §4] y $0\le l_k\le1$. Las dos primeras series de Neumann convergen con norma total $\le C(1+k)^2$ en los pesos $h$ por [299, (4)]. La tercera es $1+L_{\bar U}R_{\bar U}G_{\bar U}$ por las series y es la transpuesta con peso por (1) y positividad, con norma total $\le C(1+k)^C$. Para un producto $P(x)$ de los que se invierten en $1-P$, la identidad
$$
  R(x)-R(0)=R(x)(P(x)-P(0))R(0)
$$
da (2) para $R$ iterándola una vez. La parte de primer orden es $R(0)P^{[1]}R(0)$.

Damos el detalle para (3), pues dividir el error por $(1+m)^{-1/4}$ directamente en la serie geométrica podría perder la contracción. En $x=0$ normalizamos y ponemos $W_J(m)=\min(J,(1+m)^{1/4})$. Para $\widetilde P$ en cada producto la norma de $[W_J,\widetilde P]$ está acotada independientemente de $J$ por (4), la desigualdad de Hölder para la potencia $1/4$ y la regla del conmutador de un producto. Escribimos $\widetilde f=f(0)/h_1$ y sea $v$ constante por cara con valor $r_k f^\infty$, tomando por ejemplo el valor de $A$ en el vértice si se usan ambas caras. Entonces
$$
           b=\widetilde f-(1-\widetilde P)v
$$
es de orden $C C_f(1+m)^{-1/4}$ por (6) aplicado al producto. Para $u=(1-\widetilde P)^{-1}b$,
$$
      (1-\widetilde P)W_J u=W_J b+[W_J,\widetilde P]u .
$$
La norma del miembro derecho se acota por $C(1+k)^C C_f$ uniformemente. Aplicamos la inversa ya acotada y tomamos $J\to\infty$. Esto prueba (3) para el resultado de aplicar (7).

### 4. Las funciones de ambos extremos

Tomamos $k\ge1$ y escribimos
$$
         \psi_k=s_k r_k=\frac{1}{T_{k+1}-g_0 T_k},\qquad
         \alpha_k=l_k r_k=T_k\psi_k .
$$
Se extienden por $\psi_0=1,\alpha_0=0$. Sea $v(x,m)$ una función con (2)–(3) en peso uno y constante $C_v$. Con $F$ de [299, (5)] ponemos
$$
 \begin{aligned}
    \Phi&=h_{\bar U} v,\qquad
    \Xi= R_U^\dagger M_U^\dagger \Phi,\qquad
    \Psi={\bf1}_{\{m>0\}}(L F)|_{\bar U}.
 \end{aligned}                                                   \tag{8}
$$
Entonces las siguientes funciones cumplen (2) y (3) con los pesos y límites de la tabla, donde las cotas de la última columna sirven para ambas propiedades. Las constantes son uniformes en la cara y el umbral.
$$
\begin{array}{c|c|c|c}
      &\text{peso}&\text{límite en (3)}&\text{cota}\\\hline
 F &h & r_k &C(1+k)^C\\
 a_{U,k},\, b_{U,k} &1 & \psi_k & C e^{-dk}\\
 \Xi & h_{\bar U}& v^\infty\psi_k & C C_v e^{-dk}\\
 \Psi &h_{\bar U}& \alpha_k &C(1+k)^C
\end{array}                                                       \tag{9}
$$
Es consecuencia inmediata de [299, (5)–(6)] y §§2–3. Para $k=0$ sólo usamos las probabilidades, idénticas a uno.

Finalmente, con $\langle f,g\rangle_q=\sum_{m\ge0}q^m f(m)g(m)$ se tiene para $x>0$
$$
\boxed{\begin{aligned}
 \sum_{m\ge0}q^m(m+1)v(m)\Delta_{U,k}(m)
   ={}&\langle\Phi,E_U^0 F\rangle_q
       +\langle G_{\bar U}\Xi,E_U F\rangle_q\\
     &+\langle\Xi,G_{U\bar U}\Psi\rangle_q .
\end{aligned}}                                                   \tag{10}
$$
En efecto $h_U h_{\bar U}=1+m$. Es [299, (6)] trasladando por transposición el factor $M_U R_U$ y en el término de la excursión excedente también $G_U$. Las series para el traslado son absolutamente convergentes por la positividad de las matrices, (9) aplicado también con $v$ reemplazado por una cota constante, y $q<1$. El paso en $x=0$ en el término final se estudiará con las masas de [298].

Los primeros dos términos del miembro derecho admiten (2) como escalares, a costo $C C_v e^{-dk}$. En efecto en cada uno hay decaimiento exponencial en $m$ de una fila de defecto y en $k$ de una matriz inicial, que absorbe las pérdidas polinomiales aun al derivar $q^m$ dos veces. Esta conclusión conserva las excursiones cercanas al vértice en la parte lineal. $\square$

---

<a id="capitulo-302"></a>

## [302] Extracción del logaritmo con extremos variables

Extraemos la parte singular de [301, (10)]. El resultado permite sumar todas las vueltas incluso cuando las funciones a ambos lados del puente son distintas.

### 1. Una medida simétrica

Con $U=A,B$ y las convenciones de [301] escribimos
$$
   W_U(t,x;m,n)=q^m h_{\bar U}(m)h_{\bar U}(n) K_{U\bar U}(m,n;t),
   \qquad \mathcal W_U(x)=\int_0^\infty W_U(t,x)\,dt .
$$
El símbolo $W_U$ se refiere sólo al núcleo de esta nota. Se trata de una masa simétrica en $m,n$ por [297, (1)], de masa total $D_U(t,x)$ en [298], con integral de la masa $I_U(x)$. Incluimos el origen. La norma $|\cdot|_1$ suma los valores absolutos de todas las entradas en los dos índices. Sea $w(m)=(1+m)^{-1/4}$. Entonces
$$
\begin{aligned}
   |\mathcal W_U(x)-\mathcal W_U(0)|_1
      &\le C x\log(2/x),\\
 \left|w(m)\left(\mathcal W_U(x)-\mathcal W_U(0)
                       -x\int_0^\infty\partial_x W_U(t,0)\,dt\right)\right|_1
      &\le C x^{1+1/256}.                                        
 \end{aligned} \tag{1}
$$
El peso multiplica cada fila y puede sustituirse por $w(n)$. La integral de la derivada en la segunda línea converge absolutamente **con** ese peso.

En efecto por [300, (6)] y $h_U h_{\bar U}=1+m$ cada marginal está acotada, para $t\ge1$, por
$$
          C(1+m)q^m t^{-3/2}(t^{-1/16}+x^{1/8}).
$$
Partimos en $m\le L$ con $L=\min(t^{1/64},x^{-1/32})$ y el complemento. En el primer tramo usamos esa cota y en el segundo [298, (2)] y el peso $\le L^{-1/4}$. Queda
$$
          |w(m)W_U(t,x)|_1
                     \le Ct^{-3/2}(t^{-1/256}+x^{1/128}).           \tag{2}
$$

Necesitamos también cotas antes de sumar los valores de $n$. Para $b=1,2$, $t\ge1$, $x\sqrt t\le1$ se tiene
$$
 \begin{aligned}
    |\partial_x^b W_U(t,x)|_1 &\le C t^{b/2-3/2},\\
    |w(m)\partial_x^b W_U(t,x)|_1 &\le C t^{b/2-3/2-1/512}.
 \end{aligned}                                                    \tag{3}
$$
En el caso $A$ retenemos todos los índices de [297, (3)]. En el caso $B$ se puede desintegrar cada término de [297, (4)] según el valor de $y(t)=n$ sin introducir ninguna dependencia adicional en $x$. A $c,m,w$ fijos allí, los totales de $P,E,N$ son $c,m+c,w$ y la ley condicional del orden y los tiempos, con las restricciones de supervivencia y de llegada, no depende de las tasas. El reloj $N'$ es independiente de tasa uno. Así se conservan los multiplicadores de derivación incluso cuando hay peso en el valor final.

Más precisamente sea $\mathcal M$ la medida positiva de los sumandos conservando los índices auxiliares, con $m,n$ como proyecciones. Los multiplicadores de las derivadas de primer y segundo orden son
$$
        P_1=J/\mu-2t,\quad P_2=P_1^2-J/\mu^2,\qquad
        J_A=2c-m-n,\quad J_B=2c .
$$
Entonces $\int |P_b|^2 d\mathcal M\le Ct^{b-3/2}$ en el rango indicado. En $A$ se repite la mayoración de [298, §1] insertando $(\sqrt t+|c-\mu t|+1+v)^{2b}$ allí con $m,n\le v$, de costo $O(t^b)$ por los mismos momentos centrados. En $B$ basta el peso $(\sqrt t+|c-\mu t|)^{2b}$. Cauchy–Schwarz con [298, (2)] o (2) de esta nota y $w^2\le w$ da (3). Se justifica también la diferenciación en norma en cada compacto de tiempos, con cotas constantes en $t\le1$, por los mayorantes factoriales de [298, §1].

Integrando la primera cota de (3) para $b=1$ hasta $x^{-2}$ y pagando las dos colas por [298, (2)] se obtiene la primera línea de (1). Taylor con la segunda cota de (3) y $b=2$ hasta $x^{-2}$ cuesta $C x^{1+1/256}$. La cola lineal se controla a ese mismo orden por (3) a $x=0$. La de los valores en $x$ y cero cuesta $O(x^{1+1/128})$ por (2). Esto prueba (1).

### 2. Productos y series absolutamente convergentes

Supongamos que las funciones $f(x,m),g(x,n)$ cumplen [301, (2)–(3)] en peso uno. Escribimos $f_0=f(0,\cdot)$, $g_0=g(0,\cdot)$ y $\gamma=f^\infty g^\infty$. En esta sección $g_0$ designa una función. Definimos
$$
 \begin{aligned}
        a(m,n)&= f_0(m)g_0(n)-\gamma,\\
        b(m,n)&= f^{[1]}(m)g_0(n)+f_0(m)g^{[1]}(n),\\
        J(x)&=\sum_{m,n}\mathcal W_U(x;m,n) f(x,m)g(x,n).
 \end{aligned}
$$
Ponemos $\delta=1/1000$ como en [298]. Entonces
$$
\begin{aligned}
 J(x)&=J(0)+2d_U\gamma\,x\log(1/x)+J^{\rm lin}x
                                      +O(C_f C_g x^{1+\delta}),\\
 J^{\rm lin}
   &=\gamma e_U+
           \int_0^\infty\sum_{m,n}
          \left(a(m,n)\partial_x W_U(t,0;m,n)+b(m,n)W_U(t,0;m,n)\right)dt .
\end{aligned}                                                     \tag{4}
$$
En efecto $|a|\le C C_f C_g(w(m)+w(n))$ y $|b|\le C C_f C_g$. Las variaciones de $f,g$ de orden superior al lineal se pagan en la norma de supremo por [301, (2)] y la masa total acotada. Para el término de $b$ se puede usar la medida en cero, a costo $O(C_f C_g x^2\log(2/x))$ por (1). Para el de $a$ se aplica la segunda línea de (1) en las dos coordenadas. Queda $\gamma$ multiplicada por $I_U(x)$ y se usa [298, (1)]. Las integrales de (4) convergen absolutamente y $|J(0)|+|J^{\rm lin}|\le C C_f C_g$.

### 3. La discrepancia de una cara

Con $v$ como en [301, §4], $k\ge1$ y las probabilidades (1) de [299], sea
$$
   S_{U,k}(x;v)=\sum_{m\ge0}q^m(m+1)v(x,m)\Delta_{U,k}(m).
$$
La siguiente expansión incluye funciones $v$ que cambian con $x$. Con $\psi_k,\alpha_k$ de [301, §4],
$$
\boxed{\begin{aligned}
 S_{U,k}(x;v)
   ={}& S_{U,k}(0;v)+2d_U v^\infty\psi_k\alpha_k\,x\log(1/x)\\
      &+ B_{U,k}(v)x+O(C_v e^{-d k} x^{1+\delta}) .
\end{aligned}}                                                    \tag{5}
$$
Además $|S_{U,k}(0;v)|+|B_{U,k}(v)|\le C C_v e^{-dk}$. En efecto en el último término de [301, (10)] se aplica (4) a $f=\Xi/h_{\bar U}$ y $g=\Psi/h_{\bar U}$. La tabla (9) de esa nota da los límites respectivos $v^\infty\psi_k,\alpha_k$. El producto de sus dos constantes se acota por $C C_v e^{-dk}$ reduciendo $d$. Los otros dos términos de [301, (10)] tienen expansión ordinaria por el final de esa nota. Su primera variación sumada a $J^{\rm lin}$ define $B_{U,k}(v)$.

En cero la serie original y el traslado de las matrices siguen siendo válidos. En efecto para $v=1$ todas las series son de términos no negativos y (4) y los términos localizados las acotan, de modo que el traslado por Tonelli es válido también en cero. Esto cubre $v$ general por dominación. Se extiende (5) a $k=0$ tomando $S_{U,0}=B_{U,0}=\alpha_0=0$. $\square$

---

<a id="capitulo-303"></a>

## [303] Logaritmo de la pareja vecina y grupo restante

Damos el desarrollo de la pareja de [160] hasta el término de cinco medios inclusive. La parte logarítmica viene de un solo sentido de transición entre los dos semiejes de estados. Al combinarla con el cálculo de [264], el signo del corrimiento cambia respecto al de [265, §4] para un centro que conserva sólo las distancias de al menos dos. Queda por determinar la contribución de esas distancias.

### 1. Primera variación completa de la pareja

Usamos $x=\ell^{-1/2}$, $q=(1+x)^{-1}$ y $\delta=1/1000$. Sean $j^\pm(\ell)$ las esperanzas de las partes positiva y negativa de $Z_i$, multiplicadas por $\ell^2$, en la pareja central de la raíz de [160, §1]. Ponemos $j=j^+-j^-$ y usamos $J_*^\pm,J_*$ de [147], $\kappa$ de [114] y $d_A$ de [298]. Existen constantes finitas $B_+,B_-,B=B_+-B_-$ dadas por integrales y series convergentes tales que
$$
\boxed{\begin{aligned}
 j^+(\ell)&=J_*^+ + B_+ x + O(x^{1+1/16}),\\
 j^-(\ell)&=J_*^- + d_A\kappa^2 x\log\ell+B_- x+O(x^{1+\delta}),\\
 j(\ell)&=J_*+
       \frac{1024\kappa^2}{81\sqrt3\pi}\,x\log\ell
                       + Bx +O(x^{1+\delta}).
\end{aligned}}                                                   \tag{1}
$$
Los signos son los de $Z_i=c_i+c_{i+1}-D_{\{i,i+1\}}$ de [259]. En particular decrece la media reescalada de la parte negativa respecto de su límite al entrar desde $x=0$. Esta es una comparación con el límite, sin afirmación de monotonía.

La primera línea es [296, (1)–(2)] y [294, (7)]. Para la segunda separamos el vértice como en [294, (7)]. Escribimos $B_-^0$ para el coeficiente de $x$ en $q^4 z^-_{0,0}$ de [296]. Para los términos restantes, antes del factor $q^4$, aplicamos [302, (5)] a cada uno de los cuatro sumandos de [299, (2)]. Indicamos la cara $U$, el umbral $r$ en $\Delta_{U,r}$ y la función $v$ a cada índice exterior $k\ge1$.
$$
\begin{array}{c|c|c|c}
 U & r & v(x,m) & v^\infty\\\hline
 A & k & {\bf1}_{\{m>0\}} b_{B,k-1}(m) &\psi_{k-1}\\
 B & k-1 & {\bf1}_{\{m>0\}} a_{A,k} &\psi_k\\
 B & k & {\bf1}_{\{m>0\}} a_{A,k-1} &\psi_{k-1}\\
 A & k-1 & q\frac{m+2}{m+1} b_{B,k}(m+1)&\psi_k
\end{array}                                                       \tag{2}
$$
La última fila proviene del cambio de índice en $\Delta_{A,k-1}(m-1)$ partiendo de $m\ge1$. El origen se incluye allí. La tabla [301, (9)] da [301, (2)–(3)] con $C_v\le C e^{-d k}$ en las cuatro filas, también después del desplazamiento y del factor racional explícito. Es legítimo sumar la expansión por los costos exponenciales de [302, (5)]. Para especificar la parte lineal denotamos por $S_0$ la suma de todos los $S_{U,r}(0;v)$ de (2), y por $S_1$ la suma de los correspondientes $B_{U,r}(v)$ definidos en [302, §3]. Entonces
$$
                        B_-= B_-^0 + S_1-4 S_0.                   \tag{3}
$$
En efecto $q^4=1-4x+O(x^2)$ y $x^2\log(1/x)=O(x^{1+\delta})$. El error de transferencia $O(\ell^{-4})$ de [294, (7)] es menor. Las constantes de orden cero se identifican con $J_*^\pm$ por convergencia en [160, (1)].

Como $d_B=0$, sólo la primera y la última fila de (2) aportan a $x\log(1/x)$. El factor que multiplica $2d_A$ en ese término es
$$
           \sum_{k\ge1}\psi_k\psi_{k-1}(\alpha_k+\alpha_{k-1})
                            =\kappa^2 .                            \tag{4}
$$
En efecto fijando $T_k$ de [301, (5)] y poniendo $\psi_k(u)=1/(T_{k+1}-u T_k)$, para $u$ cerca de $g_0=G_1$ la identidad de [03, (7)] es
$$
    \sum_{k\ge1}\psi_k(u)\psi_{k-1}(u)=\frac1{z_+-u},
              \qquad z_+=(3+\sqrt5)/2 .
$$
Se sigue telescopando $T_k\psi_k(u)-T_{k-1}\psi_{k-1}(u)$ por $T_k^2-T_{k-1}T_{k+1}=1$. Como $T_k/T_{k+1}\le1$ y $g_0<1$, la serie y su derivada son uniformemente convergentes en un entorno, por crecimiento exponencial de $T_k$. La derivada de $\psi_k$ a $u=g_0$ es $\psi_k\alpha_k$ y $1/(z_+-g_0)=\kappa$. Esto da (4). Ahora $2\log(1/x)=\log\ell$ y $d_A=-1024/(81\sqrt3\pi)$, lo que demuestra (1). $\square$

### 2. Consecuencia para la forma

Tomemos la raíz, el intervalo determinista $U$ y $T(\ell,U)$ de [265, (1)]. Es el grupo interior con extremos a distancia al menos dos, incluidas las obligaciones intermedias. Ponemos
$$
       C_{\log}=\frac{2021\kappa^2}{162\sqrt3\pi}>0,\qquad
       C_{\rm par}=B-d_*-\kappa^2 ,
$$
con $d_*$ de [264]. Entonces uniformemente sobre esas elecciones deterministas
$$
 \boxed{\displaystyle
       g(\ell)=g_3(\ell)-T(\ell,U)
               +\frac{C_{\log}\log\ell+C_{\rm par}}{\ell^{5/2}}
                  +O(\ell^{-5/2-1/2000}).}                         \tag{5}
$$
Es la sustitución de (1) en [265, (2)], pues
$$
  -d_A\kappa^2-L_*=\kappa^2
        \left(\frac{1024}{81\sqrt3\pi}-\frac{\sqrt3}{18\pi}\right)
             = C_{\log}.
$$
El signo es el del aporte a la altura. Se absorbió el resto de [265] usando por ejemplo $\epsilon=1/4$. En particular la existencia de un límite finito de $\ell^{5/2}(g-g_3)$ equivale a la de un límite finito de
$$
                         \ell^{5/2}T(\ell,U)-C_{\log}\log\ell .
$$
De existir este último, se lo resta a $C_{\rm par}$. Para llegar a $O_\epsilon(\ell^{-5/2+\epsilon})$ con $g_3$ sigue faltando la cota de ese orden en $T$. La mejor cota que se usa en esta nota sigue siendo la de [265, §3], de orden $O_\epsilon(\ell^{-13/6+\epsilon})$. En particular (5) deja abierta la posible cancelación del logaritmo en el total.

### 3. Centros y ventanas

Para ambos centros
$$
        g_{\rm dist}=g_3-T(\ell,U),\qquad
        g_{\rm dist}^+=g_{\rm dist}
                     +\ell^{-5/2}(C_{\log}\log\ell+C_{\rm par})
$$
tomamos $\widehat b=1+\ell^{-1/2}+\kappa\ell^{-2}$. La cota independiente [115, (2)] del error en pendiente es $O_\epsilon(\ell^{-5/2+\epsilon})$. Se trabaja con $k,\ell\to\infty$, $\ell=t/k$ para la altura y $K,\ell\to\infty$ para el campo en grados fijos, con las convenciones de [260, §3] y [265, §4].

* Con $g_{\rm dist}^+$ la aproximación a TW GUE y al paisaje en las cartas de visitas y cortes físicos vale para $K\le\ell^\nu$ con $\nu<18003/4000$ y lo mismo para $k$, en particular para $a<18003/22003$. En efecto el costo de valor es $O(K^{2/3}\ell^{-3-1/2000})$ y el de pendiente $O_\epsilon(K^{1/3}\ell^{-2+\epsilon})$ en compactos. Se mantienen los perfiles entre semilla y plano y el acoplamiento simultáneo. Este centro sustituye la pareja de la raíz por su expansión, con el costo de precisión de (1).
* Con $g_{\rm dist}$ sea $z_k=k\ell^{-9/2}(\log\ell)^{3/2}$. Para $z_k\to z<\infty$ el límite puntual es $\mathrm{TW}_{\rm GUE}+ C_{\log}z^{2/3}$. Para $z_k\to\infty$ en grado fijo se tiene divergencia a $+\infty$ en probabilidad. En efecto el cambio normalizado de centro vale $C_{\log} z_k^{2/3}(1+o(1))$ y se usa el ajuste con centro exacto de [75]. El mismo cálculo en el campo si $z_K\to z<\infty$ suma $C_{\log}z^{2/3}(t-s)$ a los paisajes correspondientes, con la reflexión de [260, §3] en la carta física. El error de pendiente tiende a cero en ese rango y los avances en la segunda carta divididos por $K$ convergen uniformemente a $t-s$ sobre compactos. Para $z_K\to\infty$ en grado fijo hay divergencia a $+\infty$ ya en la caja con $x=y=s=0,t=1$ en ambas cartas por el mismo redondeo de [265, §4].

La segunda conclusión determina el umbral sin corrimiento para el centro que conserva $T$. El centro de [265, §4] conservaba además la pareja exacta y tenía corrimiento de signo opuesto.
