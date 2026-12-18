# Cálculo racional de grupos, forma y pendientes

**14 de diciembre de 2026. Objetivo A.** La implementación está en `cajas_forma.py` y los controles separados en `verificar_cajas_forma.py`. Sólo usan la biblioteca estándar de Python 3.9 o superior. Se distinguen los encierros de las esperanzas en una caja, los de los aproximantes de [260] y los del valor infinito de [261]. El precio en estados y en bits puede ser muy grande.

## 1. Fusión de estados exacta

Dado $m$ y el conjunto $A\subseteq[m]$ de visitas exigidas, procesamos la palabra de [259, §1] por la regla de su §4. Conservamos las longitudes $u_0=0,u_1,\ldots,u_m$ para la última letra, con $-1$ para imposibilidad. Antes de leer $v$ ponemos $a_v=\max(\{0\}\cup(A\cap[1,v-1]))$. Sólo se actualiza $u_v$ con el máximo previo sobre $a_v\le i\le v$ más uno, si ese máximo es no negativo. Esto incluye el estado anterior en $v$, de modo que si era viable siempre mejora. Si no hay predecesor se deja el vector intacto. La longitud terminal cruda es $\max_{i\ge a_{m+1}}u_i$. En efecto la transición exige todas las letras obligatorias estrictamente anteriores al nuevo sitio, y el propio sitio se cobra al actualizarlo. Todo prefijo con esas exigencias se puede continuar de acuerdo con su última letra y longitud. Para la palabra vacía sólo es viable la longitud cero sin exigencias.

La función `recuentos` fusiona prefijos con el mismo vector sumando sus multiplicidades enteras. Al avanzar desde longitud $k$ hay a lo sumo $(k+2)^m$ vectores. Si una continuación llega al mismo vector por varias letras, se suman todas esas copias. Por inducción se obtienen exactamente las sumas sobre las $m^k$ palabras. Para $A=\varnothing,[m]$ se obtienen $L,K_m^0$ tomando el piso cero. Para la semilla de $n$ avances usamos $m=n+1$, $A=\{2,\ldots,n+1\}$. Se permite empezar sin cobros en la primera fila. Cada paso a una fila posterior exige cobrar en ella. Así la longitud cruda es $H(T,n)$, con peso cero para inviabilidad y $b^0=1$ si $n=0$ y no hay marcas.

## 2. Resto en cualquier corte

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

## 3. Alcance del cálculo

Las entradas físicas son racionales. Para la exponencial se evalúa primero en $[0,1]$ por reducción diádica. Si se detiene la suma antes del índice $i\ge1$, el resto no supera el doble del primer término omitido. Se eleva el intervalo positivo a la potencia indicada e invierte para exponentes negativos. Para el logaritmo se reduce a $[1,2]$ por potencias de dos y se usa la serie de $2\operatorname{arctanh} w$ con $w=(y-1)/(y+1)$. Desde el grado impar $i$ inclusive el resto es $\le 2w^i/(i(1-w^2))$. Las raíces cuadradas se encierran por raíz entera de los extremos escalados. Los cortes diádicos y decimales son por defecto en el extremo inferior y por exceso en el superior, también para valores negativos. Se opera con fracciones y el intervalo divisor debe excluir cero.

* `tamano(ell,q)` selecciona para $q>0$ racional la menor potencia de ocho $\ge\ell^{3q/2}$. Se compara $\ell^{\mathrm{num}(q)}$ con las potencias de $2^{2\mathrm{den}(q)}$. Esto conserva (3) y los órdenes de (2) de [260], pues $m$ está entre $\ell^{3q/2}$ y $8\ell^{3q/2}$. En `dos_duraciones` el segundo argumento es la **raíz cúbica entera** del tamaño elegido. Así $2\ell m^{2/3}$ es racional. Los intervalos encierran $a-U_m,b-P_m$, respectivamente. Para la secante se resta en el orden segunda duración menos primera, antes de restar a $b$. Los anchos se pueden reducir aumentando el corte y los bits. A $m$ fijo los anchos de ambos cálculos tienden a cero porque las dos colas son exponenciales a partir de un umbral finito.
* `forma` y `forma_apoyo` aplican [261, (1), (4)] y la intersección con $[\ell,\ell+2\sqrt\ell]$ y $[1,1+2\sqrt\ell/(\ell-1)]$ por [267, §2]. En la cota inferior de forma se usa la esperanza truncada de $K_m^0$, siempre inferior a la completa, y se resta el extremo superior del error de inviabilidad. Por defecto se conserva sólo el techo libre para evitar iniciar por accidente la malla. Para el régimen de cierre se pide la malla completa y los cortes por defecto. Se puede aumentar la precisión explícitamente en cada cálculo. Con el corte por defecto la cola de la serie de semilla antes del factor $p_0$ empieza en $h>12\mu+8D\ge 6 b\mu$. Así el mayorante $p_0 R(b\mu,h)$ es $\le 2(e/6)^h$ por $h!\ge(h/e)^h$, exponencialmente pequeño incluso tras multiplicar por $2^D$. En los cálculos de visitas el corte por defecto es $\lceil4\mu\rceil$.
* Para dar una garantía a entrada fija se comprueban los anchos **obtenidos**. En cada caja finita, el error de aritmética de intervalos desaparece cuando se aumentan los bits. Si se desea aplicar [261, §4] con la malla completa y la precisión en cada etapa elegida numéricamente, se pueden recorrer en diagonal todos los pares de tamaños y precisiones crecientes, incluyendo los tres valores desplazados. Para el orden de crecimiento en filas se toma la precisión necesaria en cada tamaño y la elección de potencia de [267]. Nada de esto da complejidad polinómica conjunta. La función `distancia` devuelve el error cruzado máximo de [261, §4], que admite comparar incluso dos aproximaciones calculadas con raíces distintas.

## 4. Controles reproducibles

Desde el directorio del eje se puede ejecutar

```text
python3 -B avances/verificar_cajas_forma.py
python3 -B avances/cajas_forma.py 5 2 --grupos --h 1 --fila-max 1 --orden 24
```

El primero coteja por enumeración de las subsucesiones de 2978 palabras todos los conjuntos de visitas para los alfabetos y largos elegidos, y compara la versión cruda de semilla con la actualización física. Incluye controles de la aritmética y la forma a tamaño finito. El segundo da en $m=2$, $T=10$,
$$
 \begin{aligned}
 \mathbb E(L-K_2^0)&\in[0.389354916430,0.389354916431],\\
 \mathbb E c_i&\in[0.187858105297,0.187858105298],\quad i=1,2,\\
 -\mathbb E\delta(1,2\mid\varnothing)&\in[0.013638705836,0.013638705837].
 \end{aligned}
$$
Los pisos de [259] son relevantes para el signo. Para la forma se obtiene $g(5)\in[6.269777596447,9.472135955000]$. El techo libre gana a la malla corta en este ejemplo. El límite inferior mejora el elemental 5. Los controles cortos por sí solos no darían los errores de truncamiento. $\square$
