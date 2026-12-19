# Actividad y acotación a lo largo de una lista sesgada

## 1. Concentrar el costo en la última celda

Usamos [muestreo](muestreo.md) y fijamos $\eta=1/100$. Salvo probabilidad $\le C b^{-\beta m}$ en la ley sesgada, con $\beta>0$ fijo, se cumplen acotación y actividad en todos los niveles $0,\ldots,m$ excepto a lo sumo $\eta m$ para **cada** requisito.
$$
       \mathbb P_{\rm sesgo}
        \{\#\text{fallos de acotación}>\eta m\
              \text{o }\#\text{fallos de actividad}>\eta m\}
                    \le C b^{-\beta m}.
 \tag{FrecuenciaInicial}
$$
La estimación vale para $b=2^{2J}$ suficientemente grande y $m$ suficientemente grande según $b$. Las constantes son uniformes en las celdas y pendientes como allí.

Fijamos una celda determinista de último nivel $C_m$ y sus ancestros, con el mismo símbolo $C_j$ para los de nivel $j$. El promedio de las leyes sesgadas por $Z_{C_m}/(\delta R_m)$ entre todas las celdas de ese nivel es la ley buscada con su lista. Es suficiente probar cotas uniformes para la lista prefijada bajo ese sesgo. Escribimos $\mathbb Q_m$ para esta ley. Pongamos $T_{-h}=b^{3h/2}T_0$, $h\ge0$. Para cualquier prueba $E$ de los relojes en $[-T_{-h},0]$, usando (MasaCorta), Cauchy–Schwarz y (Raro) de [bloque §1](../bloque.md),
$$
 \begin{aligned}
 \mathbb Q_m(E)
   &\le C\left(\frac{\mathbb P(E,\ Z_{C_m}>0)}
                                {\delta\sqrt{R_m}}\right)^{1/2}\\
   &\le C b^{m/4+3h/8}\mathbb P(E)^{1/4}.
 \end{aligned}
 \tag{CobrarCelda}
$$
En efecto la masa dividida por $\sqrt{R_m}$ tiene segundo momento $\le C\delta\sqrt{R_m}$. Además
$R_m+T_{-h}^{2/3}+\delta T_{-h}\le C R_0 b^{3h/2}$.
La última cota usa $\delta\sqrt{R_0}\le1$.

## 2. Acotación de entradas

Como $|\rho_\pm-r_0|\sqrt{R_j}\le1$, las derivas de las dos pendientes cuestan a lo sumo $1+|x|$ en sus unidades. Para que falle la acotación en la celda determinista de nivel $j$, en alguno de los dos perfiles centrado por su propia pendiente es necesaria una oscilación de al menos $c_1 L 2^i\sqrt{R_j}$ en un intervalo determinista de longitud comparable a $2^i R_j$, algún $i\ge0$. Se usan coronas espaciales sucesivas alrededor de la fila de anclaje, con el centro en la primera ventana. Por [celdas §3, oscilación](../celdas.md) esto se cubre, salvo un nulo, por pruebas en las últimas
$$
                  C 2^k L 2^{2i} T_j
$$
unidades de tiempo anteriores al corte $-T_j$, de probabilidad $\le C_p (2^k L 2^{i/2})^{-p}$ para $k\ge0$ y cada $p>0$. En particular el fallo se cubre por eventos $E_{j,h}$, $h\ge1$, de relojes en $[-T_{j-h},-T_j]$ y con
$$
                  \mathbb P(E_{j,h})\le b^{-P h}
 \tag{TramosPrevios}
$$
para $P$ grande prefijado y $b$ suficientemente grande. En efecto se agrupan las pruebas por el mínimo entero $h\ge1$ con $1+C2^k L2^{2i}\le b^{3h/2}$. Para $h=1$ se usa $L=b^{\alpha/4}$ y para $h\ge2$ se usa además $2^k L 2^{i/2}\ge c b^{3(h-1)/8}$, dejando la mitad del exponente para la suma geométrica. El exponente $p$ se escoge después de $P$.

Los eventos con $h>m$ cuestan en total a lo sumo $C b^{-m}$ bajo $\mathbb Q_m$, por (CobrarCelda) y suma en $j,h$. Si hay más de $\eta m$ fallos con $h\le m$, elegimos para cada uno un intervalo de índices $[j-h,j]$ que lo certifica. Su unión tiene longitud al menos $\eta m$, pues contiene los intervalos unitarios que terminan en esos $j$. Se extraen intervalos de interiores disjuntos con suma de longitudes $\ge\eta m/3$, eligiendo uno de longitud máxima cada vez y descartando los que intersectan su interior en longitud positiva. Los descartados están en su triple concéntrico. Los eventos extraídos son independientes en Poisson. Hay $\le C_0^m$ familias disjuntas posibles en $[-m,m]$ con puntas enteras, codificando en cada entero los inicios y fines. La unión tiene probabilidad ordinaria $\le C_0^m b^{-P\eta m/3}$. Aplicamos (CobrarCelda) con $h=m$ y $P$ grande según $\eta$. Esto demuestra la parte de acotación con costo $\le C b^{-m}$.

## 3. Dos caminos hacia la última celda

Tomamos los elegidos inferiores a las dos puntas $u,u+R_m$ de $C_m=(u,u+R_m]$ a tiempo cero, usando la pendiente mayor en la izquierda y la menor en la derecha. En la ley sesgada $Z_{C_m}>0$ casi seguramente. Por (Rastro), en cada corte anterior la diferencia de alturas aumenta estrictamente entre las posiciones de esos dos caminos. Usamos
$$
                   \lambda=2^{-J},\qquad r=\lambda^m=b^{-m/2},
                    \qquad T_0\ge r^{-100}.
$$
Para todo $a>0$ fijo suficientemente pequeño, con fallo $\le C b^{-m}$ en $\mathbb Q_m$ se pueden exigir ambas posiciones en $-T_0$ a distancia $\le \tfrac14 r^{-a}R_0$ de la característica común por $o_{C_m}$. En efecto (Fuera) de [bloque §1](../bloque.md) con $t=T_0$ y parámetro $\tfrac18 r^{-a}$ da un costo ordinario junto con la masa positiva de a lo sumo
$$
                 C_p r^{a p}\delta\sqrt{r^{-a} R_0}.
$$
Los desplazamientos por los cambios de pendiente y los extremos cuestan $O(R_0)$ por (CU). La primera línea de (CobrarCelda) vale para eventos cualesquiera y concluye al aumentar $p$. Esta localización implica también actividad en la ventana ampliada de radio $r^{-a}R_0$ en torno a la característica por $o_{C_0}$ a tiempo $-T_0$.

Con la restricción anterior sobre las puntas, usamos una estimación de **sólo los relojes en $[-T_0,0]$**. En al menos $(1-\eta)m$ de los $m$ anillos entre $-T_j$ y $-T_{j+1}$, en sus dos cortes, todo óptimo entre esas puntas admisibles tiene posición en
$$
     |i-o_{C_m}-ct|\le \tfrac12 D R_k,\qquad t=-T_k,\quad k=j,j+1,
$$
con $i$ la fila del camino en el corte. El fallo ordinario cuesta $\le C_p r^p$ para $p$ grande prefijado. Para precisarlo, se aplica la prueba unilateral de [tres antepasados §3](../unidades/ramas.md), con los dos bordes de índices $0,3Jm$, centro $o_{C_m}$ en tiempo cero y $\zeta=\alpha$ para la selección de radios. La diferencia de la punta terminal respecto del centro es $\le R_m$, de modo que (ModuloPreliminar) de [radios](../saltos/radios.md) da $O(r^{-a})$ para las posiciones divididas por sus respectivos anchos en los dos bordes y en todo el rango, aun sin punta única. Para absorber los factores $\tau$ y constantes de radio en la hipótesis de (ModuloPreliminar) se puede usar allí un margen $2a$.

La comparación con la cuerda y la selección de índices dan radios $\le C\lambda^{-\zeta}$ en los cortes seleccionados, en unidades de $R_j$, pues $\tau$ es acotada y se usa [centro §2](../saltos/centro.md) con $l_0=0$. Se elige $a$ suficientemente chico según $\eta$, los parámetros de la contracción y $p$, después $J$ grande. Se tiene $C\lambda^{-\zeta}\le D/2$ ya que $D=\lambda^{-2\alpha}$. Los éxitos de (ModuloPreliminar) y (SustraerForma) y la selección son simultáneos sobre las puntas permitidas, de modo que se puede aplicar (CobrarCelda) con $h=0$, tomando por ejemplo $p=20$. El costo es $\le C b^{-m}$.

En cada corte seleccionado la diferencia $|o_{C_j}-o_{C_m}|$ es $\le R_j$ y por tanto los caminos certifican actividad en $C_j$. Los extremos de los anillos buenos cubren al menos $(1-\eta)m+1$ cortes para $m$ grande. Esto concluye (FrecuenciaInicial) y deja probada también la actividad en la ventana ampliada del primer corte con el costo del primer párrafo de esta sección.

