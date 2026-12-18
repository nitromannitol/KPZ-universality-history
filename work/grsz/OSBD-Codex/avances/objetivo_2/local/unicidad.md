# Unicidad a todo nivel de densidad positiva

## 1. Diferentes tolerancias en dos franjas

Retomamos [franjas](franjas.md). Pedimos a la vez $|M-z|\le w$ y la existencia de un ganador y otro camino de pérdida $\le h$ separados por al menos $aR/u$ en un corte determinista. Aquí $0<w\le h$, $a>0$ fijo y $R=T^{2/3}, B=T^{1/3}$. Con las mismas hipótesis que en (Franjas), poniendo $q_s=(1+s)/B$ para $s=w,h$, la probabilidad es a lo sumo
$$
              C_p u^{-p}+C u^4(u^4 q_w q_h)^{1-\epsilon}.
 \tag{DosAnchos}
$$
En efecto ordenamos las dos franjas de la prueba dando la primera al ganador. En el éxito el primer máximo de copia es exactamente $M$ por confinamiento y la presencia del ganador, de modo que debe caer en $[z-w,z+w]$. El segundo cae en $[z-w-h,z+w]$. Se aplican las dos cotas de (IntervaloFino) condicionando en el exterior antes de pedir los éxitos. El radio admitido para la tolerancia menor es al menos el del intervalo mayor, con los márgenes constantes de [doble §1](doble.md). Se unen las $O(u^4)$ parejas posibles. La distinción de tolerancias permitirá pasar de un intervalo en el precio global a un solo nivel sin dividir la tolerancia de los dos caminos por la anchura de ese intervalo.

## 2. Un evento continuo en un compacto

En la ley de $(V,X)$ de [condicional](condicional.md), fijamos $0\le p<1$ y $R$ suficientemente grande para incluir los cortes de las definiciones siguientes. En $p>0$ consideramos
$$
       F_p(a,y)= E(a)+\mathcal L(a,0;y,p)+\mathcal L(y,p;0,1)
$$
para $|a|,|y|\le R_0$ con $R_0$ fijo, y el caso de semilla se limita a $a=0$ de precio cero. En $p=0$ sólo se permite $a=y$ y usamos $F_0(y,y)=E(y)+\mathcal L(y,0;0,1)$. Para $b>0$ fijo, si existen dos parejas admisibles en este compacto con $|y-y'|\ge b$, sea
$$
          U=\max_{|y-y'|\ge b}\min\{F_p(a,y),F_p(a',y')\}.
$$
Si no hay parejas, las afirmaciones sobre ese evento son vacías. Esta función depende Lipschitz continuamente de la restricción de $V$ a un compacto fijo, con constante a lo sumo tres. Para $0<\delta\le h\le1$ y $u$ grande con $h\le c_0 u^{-A}$, $A=A(\epsilon)$ de (DosAnchos), tenemos
$$
  \mathbb P\{|X-x|<\delta,\ U>x-2h\}
       \le C_{p'} u^{-p'}+C u^8(\delta h)^{1-\epsilon}
 \tag{DosAnchosContinuo}
$$
para todo $p'>0$, donde en el primer término la constante puede depender de $p'$. El umbral de $u$ puede depender de $b,R_0$.

Para verlo recortamos el origen al radio $u^{1/32}$ como en [acoplar §2](acoplar.md), con costo rápido, de modo que se incluyan también los pares del compacto fijo. En semilla basta el par dado. Pasamos por abiertos con las dos hojas de una duración auxiliar y la hoja total, como allí, para $\delta,h,u$ fijos. Los dos candidatos pueden tomarse en la red con separación mayor que $b/2$ y valor mayor que $x-2h$ en las unidades de la referencia. El máximo del problema recortado está en $(x-\delta,x+\delta)$. Uno de los candidatos dista al menos $b/4$ del elegido. Ahora (DosAnchos) se aplica con $w=\sigma B\delta$, tolerancia $3\sigma B h$ y separación mínima $\tau R/u$ para $u$ grande, disminuyendo $c_0$ y después tomando la duración auxiliar suficientemente grande. Al enviar ésta a infinito $q_w$ y $q_{3\sigma B h}$ tienden a $\sigma\delta$ y $3\sigma h$. Se obtiene la desigualdad anunciada, también al integrar en la entrada independiente. Se usó la apertura de las dos desigualdades estrictas sobre el valor máximo y la existencia de candidatos separados con precio estrictamente mayor que el umbral. La condición cerrada $|y-y'|\ge b$ en $U$ se relajó a $>b/2$ para las aproximaciones.

## 3. Retirar la ventana de precio sin perder la unicidad

El núcleo $\Pi_x$ de (DesintegracionContinua) se puede considerar en toda la unión de los compactos, por consistencia en una sucesión entera creciente y extensión de las medidas consistentes en espacios polacos. Para cualquier $x$ con $f(x)>0$ las igualdades cerradas que se cumplen en el soporte de la pareja $(V,X)$ también se cumplen casi seguramente en $(V,x)$ bajo $\Pi_x/f(x)$. En efecto las leyes condicionadas en $|X-x|<\delta$ convergen en las proyecciones compactas al normalizar, por [condicional §2](condicional.md). Se aplica el paso por cerrados en cada proyección, o la convergencia débil en todo el producto numerable por ajuste de las marginales, seguida de la restricción a los datos compatibles.

En particular se tienen la desigualdad triangular inversa en todos los argumentos del dominio, $E(a)+\mathcal L(a,0;0,1)\le x$ para cada origen permitido, y la igualdad de la suma con $x$ para la entrada y los incrementos a lo largo del camino $Z$ sobre toda partición. En efecto basta partir de argumentos y particiones racionales. La evaluación en una trayectoria variable es continua para convergencia uniforme de trayectorias y localmente uniforme del núcleo en tiempos separados. Se tiene $Z(1)=0$, y $Z(0)=0$ para la semilla. Éstas son las propiedades variacionales que usamos para hablar del camino ganador en la ley condicionada.

Sea $\gamma\in(0,1)$ la regularidad en (DensidadTest) del compacto de §2. Fijado $x$, tomemos un test de $U$ que vale uno para $U\ge x-h$, cero para $U\le x-2h$, lineal en medio. Su norma acotada Lipschitz es $\le 3/h$. Por (DensidadTest), promediando en $(x-\delta,x+\delta)$ y usando (DosAnchosContinuo),
$$
     \Pi_x\{U\ge x-h\}
        \le C\left(h^{-1}\delta^\gamma
               +\delta^{-1} u^{-p'}
               + u^8\delta^{-\epsilon} h^{1-\epsilon}\right).
$$
Se toma primero $s=\gamma/2$, luego $\epsilon>0$ suficientemente pequeño para que $s(1-\epsilon)-\epsilon>0$. Con $A$ de esa elección tomamos $v>0$ con $v A<s$ y $8v<s(1-\epsilon)-\epsilon$. Ponemos $h=\delta^s,\ u=\delta^{-v}$ y $p'>2/v$. Se verifican los márgenes y el lado derecho es $O(h^\eta)$ para algún $\eta>0$. En particular
$$
                     \Pi_x\{U=x\}=0 .
 \tag{CorteUnico}
$$
Las constantes admiten uniformidad en el nivel para la medida sin normalizar y en la familia de datos fijada en [leyes](leyes.md). El paso utiliza una nueva elección de $\epsilon$ posterior a la regularidad $\gamma$. No se recalcula $\gamma$ con estos parámetros.

Si hubiera dos trayectorias ganadoras continuas distintas, se separarían en un tiempo racional $p<1$ por un margen racional positivo, y sus orígenes y posiciones en ese corte entrarían en una ventana entera finita. Ambas darían $F_p=x$, imposible por la unión numerable de (CorteUnico). Así hay una única trayectoria ganadora bajo la versión continua condicionada en **cada** $x$ con $f(x)>0$. La conclusión no requiere afirmar unicidad para todas las demás parejas aleatorias de puntos del campo condicionado.

