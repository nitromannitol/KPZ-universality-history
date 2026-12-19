# Revisión independiente de [241] · Acoplamiento relativo de los campos y sus soportes

**14 de diciembre de 2026.** Revisé [la prueba](241_acoplamiento_relativo_de_campos_y_soportes.md), versión SHA-256 de75290ce8c9c0b6, en particular la extensión del transporte fuera del rango enunciado en [238].

**Dictamen favorable para el resultado de §1.** Se conserva el factor $z$ sin umbral inferior, con un solo acoplamiento por escala y una excepción para todos los cortes. La comparación de alturas se pide en presencia grande. La ley antes de restringir es la ordinaria bilateral. Hay una precisión formal en el lema auxiliar de §2 que no afecta su aplicación.

## 1. Pareja y cambio de escala

Con $M=\sqrt\ell$ se tiene $D=M\sqrt{n/2}$ y $\delta n/(2D)=z$. Para las pendientes $r+\delta,r$, en ese orden, el centro $\rho$ da derivas espaciales $-z,z$. El centro temporal es el afín común $v(r)+c\delta/2$ con $c=1/\ell$. El signo de $Z=h^--h^+$ da aumento en espacio y descenso en tiempo por [218, §3]. El par de [220, §2] es $(G_{-z},G_0)+z\,\mathrm{id}$, sumando lo mismo a ambas coordenadas. Su representación browniana sirve para todo $z>0$. Aquí no hace falta [220, (5)].

Pongo $m=16bn$, $z'=4\sqrt b\,z$. Para $m\le N$, el bloque desde $-8bn$ tiene exactamente $m$ incrementos y divisor $4\sqrt b\,D$. Por estacionariedad y [237, (1)–(2)] su probabilidad de presencia difiere de $2z'c_{z'}(1)$ en $O(z'm^{-e})$. Ambas son comparables a $z'$ uniformemente, por positividad y continuidad de $c_l(1)$ en $[0,1]$. Dividir las dos medidas restringidas da error acotado Lipschitz $O(m^{-e})$. En la referencia el exceso inicial $Q$ en $-8b$ es independiente de los incrementos futuros. Al dividirlo por $4\sqrt b$ su tasa pasa de $2z$ a $2z'$. El cambio de tiempo por $16b$ y ese divisor dan exactamente [236, (1)] normalizada por $c_{z'}(1)$. Basta independencia de incrementos futuros respecto del exceso, aun cuando las alturas estén ancladas en cero dentro de la ventana.

### Conversión de la distancia acotada Lipschitz

Precisaría **$0<d<1$** en el argumento de §2. Si se admite $d=0$ y el entorno abierto se define por distancia estrictamente menor que el radio, el entorno de radio cero es vacío incluso para $S$ igual a todo el espacio. La desigualdad impresa fallaría para dos leyes iguales. En ese caso se puede acoplar por identidad. En la aplicación $d=Cm^{-e}$ es estrictamente positivo.

Para $q=\sqrt d$, la prueba $(q-\operatorname{dist}(\cdot,S))^+$ es admisible con la convención de [237]. Dividir por $q$ da el exceso $d/q=q$, incluso usando el entorno de radio $q$. Por separabilidad existen finitas bolas comunes que dejan fuera masa $\le q$ de cada ley. Al disjuntarlas cada celda tiene diámetro $\le q$. Para cualquier subfamilia del primer lado, su entorno de radio $2q$ en la parte retenida del segundo está en las celdas vecinas. El exceso sobre los vecinos es $\le 2q$.

El máximo de flujo existe por compacidad finita. Las aristas intermedias, de capacidad dos, nunca se saturan. En la red residual los segundos vértices alcanzables son exactamente los vecinos de los primeros alcanzables. No hay entrada positiva desde primeros no alcanzables hacia ellos, pues la arista inversa sería residual. Los primeros no alcanzables reciben toda su capacidad y los segundos alcanzables vacían la suya. Así la masa faltante es a lo sumo $q+2q$. En una arista la distancia entre puntos es $\le q+2q+q$. Los productos de las leyes en las celdas, ponderados por el flujo, y el producto normalizado de restos cuando hay sobrante conservan las marginales.

Igualar al máximo los indicadores cuesta $O(z'm^{-e})$. El fallo adicional cuesta $O(z'q)$ por la masa de presencia común. Restaurar el ancla transforma un perfil $f$ en $4\sqrt b\,[f((x+8b)/(16b))-f(1/2)]$, con constante $8\sqrt b$. Así $n^{-e/2}=o(b^{-1000})$ da margen para ambos pedidos de (3).

Cuando $m>N$ vale $z>1/(4\sqrt b)$. El grado $\nu+2$ cubre $n\le A^2N$. En [222, (1)] caben $-z,0$, el intervalo $[-8b,8b]$ y un indicador de igualdad, cuyo complemento es la presencia. El desplazamiento común por $z\,\mathrm{id}$ conserva el error. Se tiene $n^{-4\gamma}=o(zb^{-160})$ y $n^{-10\gamma}=o(b^{-200})$. Al completar por desintegración basta preservar la ley conjunta propia de cada ambiente. Los sucesivos costos se pagan por intersecciones o por unión, sin una nueva hipótesis de independencia del acierto.

## 2. Celdas y costo relativo

La celda contiene $k=\lfloor n(j+1)/J\rfloor-\lfloor nj/J\rfloor\sim n/J$ sitios, $J=b^8$. Uniformemente $k/N\le A^2/J+1/N=o(1)$. En (4) el cambio de argumento en $1-S_*$ es $\le1/N$ y la derivada en todo el segmento es $\le C\sqrt{NJ/n}$ por [239, §2]. Se obtiene $Cz\sqrt J/n$. Los extremos son deterministas y finitos en número en cada escala. La inclusión del soporte en el conjunto de exceso nulo y la ley exponencial de [215, §4] excluyen todos esos extremos casi seguramente. Condicionalmente al máximo futuro de la celda, la masa en $(0,h]$ exige $Q$ en un intervalo de longitud $\le h/2$, con costo $\le zh$.

Para (5) se puede mayorar el fallo de módulo por un evento $R$ de los incrementos de los dos brownianos iniciados en $-8b$, común a todo $Q$. El aumento del máximo corrido está acotado por la oscilación local de su entrada. Para $h\ge C A\lambda$, por reflexión en intervalos solapados de longitud $2\lambda$,
$$
 \Pr(R)\le C(1+b/\lambda)e^{-c h^2/\lambda}.
$$
Si $M_I$ es el máximo con deriva de la ventana de longitud $16b$, la presencia requiere $Q<M_I$. De ahí $\Pr(A_*\cap\mathcal M)\le2z\,\mathbb E[M_I\mathbf1_R]$ y $\|M_I\|_2\le C_A b$. Esto prueba (5) sin suponer independencia entre el máximo y el módulo. Los cocientes $h^2/\lambda$ son $b^2/2$ y $n^{1/4}b^{-360}$, suficientes para absorber las potencias.

Sean $V,V_n$ las presencias continua y discreta de una celda. En $V\setminus V_n$ ocurre $A_*$. Fuera de los fallos anteriores, (3) y el módulo fino permiten comparar con los dos pisos a distancia $\le1/n$. La diferencia discreta entre esos pisos es cero, de modo que la masa continua positiva es $\le Cb^{-180}$. Para el otro sentido basta
$$
 \Pr(V_n\mathbin\triangle V)=\Pr(V_n)-\Pr(V)+2\Pr(V\setminus V_n).
$$
Incluso cobrando el fallo común por cada celda, la unión cuesta a lo sumo
$$
 C_A z b^9\big[b^{-4}(n/b^8)^{-e}+b^4/n+b^{-160}+b^{-180}\big]
       = O_A(zb^{-150}),
$$
pues $\theta<10^{-5}$ y $e(1-8\theta)>1999\theta$. Esto evita exigir una cota inferior para una masa discreta positiva.

## 3. Transporte cuando la ventana supera $N$

En [238, (1)] con $B=2$ y $\epsilon=1/24$ resulta $a'=m^{65/96}$. Los testigos $A_n$ y $V'$ son comparaciones entre dos puntos deterministas cada uno. Para $m\le N$ la unión de las dos intersecciones con fallo cuesta $C_p z'm^{-p}$.

Para $m>N$ comprobé la prolongación por la prueba ordinaria, pues el enunciado de [238] por sí solo cubre múltiplos fijos. Se tiene $m\le32 A^{2(1+\theta)}N^{1+\theta}\le N^{21/20}$ eventualmente. En [217] se puede usar, por ejemplo, grado $2\nu+3$ para cubrir todos los tamaños comparables a $m$, incluso con $\ell_\pm\sim\ell$. El grado $\nu+2$ de §2 sólo se necesita allí para las escalas indicadas. Por [218, (3)] en tamaño $\lfloor N\rfloor$ con índice $-\sqrt{\lfloor N\rfloor/N}$, la variación relativa de dirección es $O(N^{-1/2})$.

* El cambio de centro con pisos cuesta $O(1+m/\sqrt N)=O(m^{21/40})$. [217, (1)] y Markov a orden alto localizan ambos conjuntos de orígenes en radio $O(m^{2/3+1/192})=o(a')$ en los $O(m^2)$ destinos.
* Para los $O(m^3)$ ensayos de semilla de [238, §3], [217, (3)] y [208, (6)] dan norma de orden fijo acotada por $C M(m^{1/3}+(a')^2/m+m\ell^{-2P})=O(Mm^{17/48})$ eligiendo $P$ suficientemente grande. Hay margen $1/48$ frente al umbral $Mm^{3/8}$. El acceso falla con costo exponencial. El cambio afín agrega $\le3\delta a'=O(Mm^{1/6+1/96+1/40})$, también menor.
* La malla usa $O(m^2)$ máximos de Poisson compensado en duración $\ell$. Se conserva $\ell|w-1|\le CM$. El exceso monótono de [238, §4] da ambas lecturas temporales con los mismos ensayos.

El costo ordinario $C_p m^{-p}$ basta porque $z'>1$. No se prolonga [238, (2)]. En ambos rangos ya $p=1$ absorbe el factor $\sqrt{16b}$ con el margen final requerido.

## 4. Cortes simultáneos

En $V'$ las coordenadas trasladadas extremas son $6bn,-6bn$. Por $2bn\gg a'$, en el acierto,
$$
 Z_{8bn}(0)\ge Z_{3bn}(-3bT)>Z_{-3bn}(3bT)\ge Z_{-8bn}(0).
$$
Por orden, la ausencia de $A_n$ excluye todos los cambios centrales, aun usando la columna anterior y límites izquierdos. La ausencia de $A_*$ excluye el soporte en el interior relevante. En presencia, el error de alturas es $O(m^{3/8}/\sqrt n)=o(b^{-100})$. El piso trasladado y los dos vecinos de la interpolación cuestan a lo sumo $2/n$ en posición. (3) y el módulo fino dan (2) para las dos componentes.

Con $d=\lceil2a'\rceil$ se tiene $d/n=o(b^{-8})$. La banda obliga a un aumento inicial cerca de $j-nt$ tanto al comparar columnas vecinas como al comparar las dos lecturas temporales. Para la recíproca, si hay aumento inicial en $k$, los sitios $\lfloor k+nt\rfloor\pm(d+3)$ tienen coordenadas trasladadas enteras $k-\mathbf1_{\{nt\notin\mathbb Z\}}\pm(d+3)$ después del piso. Sus valores en tiempo $t$ quedan estrictamente separados. En los tiempos $t_\pm=(j-k\pm(d+3))/n$ se obtiene
$$
 Z_j(Tt_-)\ge Z_{k+3}(0)>Z_{k-3}(0)\ge Z_j(Tt_+).
$$
Hay un pago entre ellos por finitud local de las marcas. Las imágenes son por tanto $t+F$ y $j/n-F$. Al comenzar en la caja central, las coordenadas iniciales consultadas están en $[-4b-2,4b+2]$ y el reemplazo por una celda cuesta $\le b^{-8}$. Las pruebas inversas caben en la caja de radio $3b$ y se compara con los cerrados completos, sin recortar el punto encontrado. Todo lo anterior es determinista en el mismo acierto, incluso para cortes escogidos después de observar los ambientes.

## 5. Alcance de la referencia exterior

Cotejé el [tomo IX, caps. 197 §2 y 199 §1](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7, y los [dictámenes §§5, 7 y 10](../../avances/objetivo_2/unidades/revision.md), versión e23b126057749b63. La idea de restringir a presencia en una ventana mayor se distingue de los resultados revisados allí bajo las hipótesis interiores de esa línea. Las cotas para la ventana creciente y el factor relativo provienen aquí de los resultados del eje y las cuentas anteriores. No advertí importación de constantes de compactos interiores ni dependencia circular.
