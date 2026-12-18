# Revisión adversarial de [211] · Oscilación ordinaria y origen estacionario

**14 de diciembre de 2026. Dictamen favorable con una precisión necesaria en §3.** Revisé [211](211_oscilacion_ordinaria_y_origen_estacionario.md), versión 6bf205431d67c479. La existencia y (2)–(5) se sostienen. Al aplicar el control de momentos al segundo conjunto de semillas hay que trasladar toda esa familia antes de invocar la compacidad. La corrección es exacta y no cambia ninguna tasa.

## 1. La aplicación de los momentos de semilla

En la línea 57 la transformación sola de [209, §1](209_campo_en_tiempos_fisicos.md), a5a137f18955c4ec, con tiempos físicos $0,T$ envía $(-K,i)$ en coordenadas de [59, (1)](59_transferencia_osbd.md) a
$$
       (K/W,-1\ ;\ (K-i)/W,i/K),\qquad W=2K^{2/3}.
$$
Ya $K/W=K^{1/3}/2$ escapa de todo compacto fijo. Así escrita, la justificación por [60, §3](60_centro_fisico_y_topologia.md) es incompleta.

**Reparación.** Por traslación de los relojes en $K$ columnas, el vector completo $(C^+(-K,i))_{|i|\le K^{2/3}}$ tiene la ley de $(C^+(0,K+i))_{|i|\le K^{2/3}}$. Esta igualdad conjunta conserva el supremo. Se usa únicamente para estimar su norma. Las coordenadas de las dos familias $C^+(i,K)$ y $C^+(0,K+i)$ pasan a ser, respectivamente,
$$
     (-i/W,i/K\ ;\ 0,1),\qquad (0,0\ ;\ -i/W,1+i/K).
$$
Ambas caben en $\mathcal D_2$ para $K$ grande. Con $\tau=\ell W$, $\sigma=S$ y avance $d$ el centro es $d g(\ell)+b_\ell(T-\ell d)=Tv-rd$ sin corregir por una columna adicional. [60, (4)] da la cota del supremo en cada norma fija para la semilla con piso cero **antes** de centrar. Vale para $K,\ell$ grandes uniformemente en $K\le\ell^{2\nu+2}$, pues toda sucesión divergente de ambos parámetros en ese rango satisface el teorema. Esto incluye crecimiento arbitrariamente lento de $K$. La aproximación en probabilidad de [209, (2)] sola no justificaría tomar estos momentos.

## 2. Construcción e hipótesis de la ley

Cotejé [A, §§2.1 y 3](../../notas/A/OSBD_integrabilidad_bulk.md), 0ee03802ef56c913, y la [revisión superior, §83](../../avances/revision.md), 1714334f4b805f09, favorable para esos insumos. Se trata de gradientes estacionarios por traslaciones espaciales y temporales, muestreados en sitio y tiempo ordinarios, con la dinámica gráfica de relojes independientes de tasa uno. La frase sobre la suficiencia de (1) e integrabilidad mantiene esas hipótesis y la independencia del perfil de gradientes del corte respecto de los relojes futuros. La altura absoluta después de fijar un ancla global no necesita esa independencia. No se toma una ley vista desde una marca o un ganador.

En cada marca de $i$, $J_i=h_i(t)-h_i(0)$ aumenta en $f(\eta_i)=1+\eta_i^+$ calculada justo antes. Por tanto $\eta_i(t)=\eta_i(0)+J_{i-1}(t)-J_i(t)$, con retención $\min(\eta_i,0)-1$. A partir de un corte determinista se puede usar la filtración generada por su perfil relativo y los relojes siguientes hasta la observación. La compensación vale primero para el integrando predecible truncado y luego por monotonía. En cortes deterministas las convenciones $[s,t)$ y $(s,t]$ coinciden casi seguramente. Para un horizonte fijo, el cono finito de [208, §1](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, sirve para cada destino y sus vecinos. En la intersección numerable de esos aciertos, datos convergentes coordenada a coordenada producen salidas convergentes en el producto. La convergencia dominada da la propiedad Feller usada.

La fase cambia por una traslación módulo uno al desplazar los sitios. La media inicial del gradiente es $r$. El máximo en cero desde estos pisos difiere de $W_t(r)$ en a lo sumo uno. Tiene media finita por el conteo de [208] y, para $t<1$, por monotonía hasta tiempo uno. Traslación y conservación dan media $r$ a todo tiempo. Por compensación y [208, (2)–(3)] el costo medio de $\phi=1+(1-c)\eta_0^++c\eta_0^-$ bajo $\nu_t$ tiende a $v-cr=G(c)$.

A $c$ fijo, $\phi\ge1+\min(c,1-c)|\eta_0|$ da ajuste en el producto con umbrales por sitio. El promedio cambia contra cualquier test continuo acotado $F$ a lo sumo $2s\|F\|_\infty/t$ al aplicar el semigrupo de tiempo $s$. Por Feller el límite es invariante y por Fatou tiene costo a lo sumo $G(c)$. Para ese límite con media $r'$ y flujo $v'$, dados los relojes futuros quedan sólo los orígenes $-n$ con $0\le n\le D_t$, y la media de cada altura relativa inicial es $nr'$. La esperanza condicional del máximo domina $W_t(r')$. Así $tv'\ge\mathbb E W_t(r')$ y $v'-cr'\ge G(c)$. Se fuerza igualdad de costos. Restar la esperanza de $\phi\wedge L$, continua acotada, prueba la integrabilidad uniforme por la subsucesión al enviar $L$ a infinito. De ahí $r'=r$ y $v'=v$. Iniciar en equilibrio en el extremo izquierdo de intervalos anidados da leyes compatibles de gradientes y relojes por invariancia e independencia de incrementos. Las alturas se recuperan por corrientes y el ancla en cero.

El [tomo III superior, caps. 55 y 60](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, y sus [dictámenes §§3 y 8](../../avances/objetivo_2/forma/revision.md), 02cb90f8783215c3, respaldan la identificación adicional de la ley única de densidad determinista en la clase entera integrable de [A]. La construcción y las cotas de [211] prescinden de esa unicidad. La coercividad se usa a $c$ fijo. Ninguna tasa de mezcla, susceptibilidad o constante en pendientes interiores pasa a las estimaciones uniformes.

## 3. Ambos signos y los fallos de acceso

Sea $E$ el acceso para todos los pares de §3. Cada avance $0\le d\le2K$ falla con probabilidad a lo sumo $2^d e^{-T/2}$ por las esperas exponenciales sucesivas. Unir sobre $O(K^{2/3}+1)$ pares deja $\Pr(E^c)\le C e^{-c_0T}$ para $\ell$ grande. Este evento sólo consulta los relojes posteriores al corte. Por (1) y [208, (4)], $\mathbb E|\eta_i|=2(v-1)-r=O(M)$ y $\mathbb E\max_{|i|\le m}|X_i(0)|=O(Mm)$ sumando los módulos de los gradientes centrados de la ventana.

La media de $Y$ es cero por la corriente $Tv$ y la media inicial $-rK$ relativa al ancla. En $E$ se tiene $Y\ge\max_i X_i(0)-\max_i|C^+(i,K)|$, y en $E^c$ se conserva $Y\ge X_K(0)-Tv$. Al promediar se factoriza sólo el perfil inicial frente a $E$. Sale la cota de §3 con $\Pr(E)$ a la izquierda. Tomando $i=0$ en $E$ se obtiene
$$
 \mathbb E|Y|=2\mathbb E Y^-
       \le C_\nu S+C(T+MK)e^{-c_0T}.
$$
Para el signo opuesto $\min_i Z_i=Z_0+\min_i X_i(T)$ y $\mathbb E Z_0=0$. La monotonía temporal da en el fallo el signo $-X_{-K}(0)+\min_i X_i(0)-Tv$. Su costo absoluto integrado allí es $O((MK+T)e^{-c_0T})$. Se concluye por $\mathbb E\max_i(-X_i(T))=-\mathbb E\min_i Z_i$, sin factorizar el perfil final frente al acceso. La estacionariedad permite sumar los controles de ambos signos. Para $K=\lceil n^{3/2}\rceil$ se tiene $K^{2/3}\ge n$, $S\le 2^{1/3}M\sqrt n$ y cabe el grado ampliado. Para tamaños acotados sirven la suma de gradientes y la columna vertical, pues $\sqrt T+T(v-1)+MK=O_K(M)$.

## 4. Orden y probabilidad de algún origen lejano

El máximo en $j=K$ se alcanza en un conjunto finito no vacío por el cono y la opción vertical. Para $a=\pm\lceil AW\rceil$ se comparan caminos maximizantes de $i$ a $j$ y de $a$ a $j+a$. Sus extremos invierten el orden si $i\ge a>0$ o $i\le a<0$. Si $i=a$ basta el contacto inicial. En los demás casos los pasos unitarios y la ausencia de marcas simultáneas en columnas distintas fuerzan un sitio común. Se intercambian las continuaciones estrictamente posteriores al contacto, conservando el cobro de cada prefijo, incluso si ambos cobraron la misma marca. Resultan las dos conexiones cruzadas y la desigualdad cuadrangular en el sentido escrito. La optimalidad de $i$ y la opción de reutilizar ese origen en $j+a$ dan
$$
 h_{j+a}(T)-h_j(T)\ge H(i,j+a)-H(i,j)\ge H(a,j+a)-H(a,j).
$$
Al centrar a la derecha queda $r[j-(j-a)]=ra$, como en (5). La implicación vale simultáneamente para todos los ganadores, sin consultar el campo acoplado en la punta $i$ seleccionada.

Se mantiene $K\le\ell^\nu$, destino determinista y $1\le A\le R/10$ determinista. Por [184, §1](184_omision_inicial_y_modulo_de_todas_las_trayectorias.md) se tiene $|a|\le K$ para $K$ grande y $|a|/W\le R/2$. [209, (2)] garantiza acceso y error a lo sumo $2R^{-4}$ por consulta en las cuatro parejas. Basta su ley marginal sobre los relojes. Por [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md) cada residuo parabólico a duración uno tiene módulo $\le A^2/8$ salvo probabilidad $Ce^{-d A^3}$, ampliando $C$ para $A$ acotado. La reflexión conserva la parábola. Para cada signo la diferencia de (5) en unidades $S$ es al menos
$$
        (a/W)^2-A^2/4-4R^{-4}\ge A^2/2 .
$$
Por (2) trasladada, el módulo de la izquierda tiene media $\le C_\nu M\sqrt{|a|}\le C'_\nu S\sqrt A$. Markov y la unión en los dos signos cuestan $O_\nu(A^{-3/2})$, que absorbe ambos tipos de fallo. Todo $|i|>AW+1$ activa una de las comparaciones. La cota es uniforme en el parámetro enunciado para un destino fijo. No requiere condicionar la ley de los relojes a que gane un origen dado.
