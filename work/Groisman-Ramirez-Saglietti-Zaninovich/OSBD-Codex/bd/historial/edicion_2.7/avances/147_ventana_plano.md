# 147 · El déficit del plano en toda una ventana conserva la cola cúbica

15 de diciembre de 2026, versión 1. BD bilateral clásico, adhesión lateral con Poisson independientes de tasa uno en la recta, bajo la ley ordinaria y con los mismos relojes en los retornos. Deducimos un efecto de la condición plana a partir de 141 v1 §§1–2 y 146 v1 §2. Usamos además 089 v1 §5 para la asociación, 090 v1 §1, 108 v1 §1, 109 v1 §2 y 124 v1 §1. El contraste con una sola llegada es (1069).

## 1. Ventana de llegadas

Para $T$ grande y $1\le z\le\epsilon T^{2/3}$ usemos
$$
             d=z T^{1/3},\qquad W=\sqrt z\,T^{2/3}.
$$
En este enunciado $W$ sin subíndice mide longitud. Para $R\ge1$, centro determinista $a$ y compacto interior de precios con cero en su interior, se tiene
$$
 \begin{aligned}
 &|v'(q)|\le c_0\sqrt z\,T^{-1/3}
            \quad\Longrightarrow\\
 &\quad e^{-C R z^3}
     \le\mathbb P\!\left\{\max_{|y-a|\le RW}
             (W_T(q;y)-Tv(q))\le-d\right\}\le e^{-c R z^3}.
 \end{aligned}
 \tag{1071}
$$
Las constantes son positivas, $\epsilon,c_0$ suficientemente pequeñas e independientes de $R$. La condición incluye el plano $q=0$. Por el techo de $v''$ en (782) y la simetría basta $|q|\le c_1\sqrt z T^{-1/3}$ con $c_1$ pequeño. El déficit se pide para todas las llegadas en los mismos relojes. Se permite que cada una tenga su propio origen ganador en el perfil afín $-qi$.

Bajo la misma condición $|\chi|\le c_0\sqrt z\,T^{-1/3}$, con $\chi=v'(q)$, $0<\delta<1$ fijo y $Z^*_{s,t}$ de 146, también vale
$$
    e^{-C_{\delta} R z^3}
       \le \mathbb P\left\{\sup_{\mathcal V} Z^*_{s,t}(i,j)\le-d\right\}
       \le e^{-c R z^3},
 \tag{1072}
$$

donde $\mathcal V$ pide $0\le s<t\le T$, $t-s\ge\delta T$ y ambas posiciones transversales $i-\chi s,j-\chi t$ a distancia $\le RW$ de $a$. En (1072) se puede reducir $\epsilon$ según $\delta$. Se conserva el núcleo genuino con $-\infty$ cuando no hay acceso.

## 2. Piso por asociación

Por (1019) y (795), para cualquier precio del compacto, con probabilidad $\ge e^{-C z^3}$ toda ruta de duración $\ge\delta T$ en $[0,T]$ con **una** punta en un intervalo transversal prefijado de largo $2W$ tiene premio corregido $\le-d$. En efecto basta elegir $k$ entero superior de un múltiplo fijo de $z^{3/2}$, $u=T/k$, pues $k\sigma_u(q)\asymp d$ y $k\sigma_u(q)^2\asymp W$. En (1019) ajustamos las constantes de nivel y de radio y luego $\epsilon$.

Cubrimos el intervalo requerido por a lo sumo $2R$ de esos intervalos. Para (1071) centramos la cobertura transversal en $a-\chi T$ y para (1072) en $a$. Cada una de las restricciones es decreciente por adición de marcas. La asociación multiplica las probabilidades como cota inferior aun si las trayectorias que entran y salen de los intervalos son las mismas. Esto da ambos pisos, tomando por ejemplo $\delta=1/2$ para (1071).

## 3. Columnas verticales en bandas independientes

En (1071) basta probar los sitios $i$ con $|i-a|\le RW/2$ y una sola oferta en cada uno, la nacida en $i$ a tiempo cero y leída allí en $T$. Para (1072) esos mismos pares son admisibles porque $|\chi|T\le c_0W\le RW/2$. En las dos aplicaciones pedimos el déficit de $H_{0,T}(i,i)-Tv(q)$ en cada prueba.

Para $z$ grande pongamos $k=\lfloor\rho z^{3/2}\rfloor\ge\rho z^{3/2}/2$ con $\rho>0$ fijo pequeño y $u=T/k$. Dividimos la duración en $k$ piezas iguales y en cada una pedimos volver a $i$ en una banda de radio $u^{2/3}$ alrededor de $i$. Siempre hay acceso por espera. Para usar (1067) con $A_0=1$ basta $|\chi|u^{1/3}\le1$, lo que vale si $c_0(2/\rho)^{1/3}\le1$. La elección se hace tomando primero las constantes de (1067) al margen indicado, después $\rho$ pequeño, luego $c_0$ y $\epsilon$ pequeños para tener también $u$ grande.

Por (1067) los defectos de esas piezas tienen cada uno momento exponencial $\le C_1$ a parámetro $c_2/u^{1/3}$, y son independientes en tiempo. El déficit de $H_{0,T}(i,i)$ respecto de $Tv(q)$ está acotado por la suma de los defectos. El suceso de que esta suma alcance $d$ tiene probabilidad
$$
        \le C_1^k\exp(-c_2 d/u^{1/3})\le e^{-k}
$$
porque $d/(k u^{1/3})=z/k^{2/3}\ge\rho^{-2/3}$ y se fija $\rho$ suficientemente pequeño. La variable de comparación depende únicamente de las marcas de la banda. No hay fallo de acceso que descontar.

Dentro del intervalo de prueba caben al menos $c R\sqrt z k^{2/3}$ centros enteros de bandas disjuntas, usando paso $\lceil3 u^{2/3}\rceil$ y $T$ grande. Esto da al menos $c' R k$ centros, ajustando las constantes. Así el coste de imponer el déficit en todos los centros es en probabilidad $\le e^{-c' R k^2}\le e^{-c'' R z^3}$ por independencia.

## 4. Niveles acotados

Para $1\le z\le z_0$ fijo, $|\chi|T\le c_0\sqrt{z_0}\,T^{2/3}$. Por (640) y (795), para cada centro entero $i$ hay probabilidad $\ge p_0>0$ de $H_{0,T}(i,i)-Tv(q)>0$. En efecto se usa la traslación de ambas ventanas y un margen fijo según $z_0$. Por (909) con nivel suficientemente grande fijo, salvo fallo $\le p_0/2$ toda óptima de esa consulta está en una banda vertical de radio $C_{z_0} T^{2/3}$ alrededor de $i$, sumando el movimiento $|\chi|T$ al diámetro transversal. El éxito restringido a esa banda tiene por tanto probabilidad $\ge p_0/2$. Caben al menos $c_{z_0}R$ centros de bandas disjuntas, empezando con uno si el intervalo es menor que la separación requerida. Multiplicando las probabilidades de fallo se obtiene el techo de (1071) y (1072) tras ajustar $c$.

Para el plano se distingue así el coste $\min(z^3,zT^{1/3})$ de una llegada del coste $Rz^3$ de exigir el mismo déficit a todas las llegadas de una ventana de radio $R\sqrt z\,T^{2/3}$. La posibilidad de volver a un mismo sitio en cada pieza por una ruta dentro de la banda fue la única razón para limitar la condición angular del techo. Los pisos no necesitan esa condición.
