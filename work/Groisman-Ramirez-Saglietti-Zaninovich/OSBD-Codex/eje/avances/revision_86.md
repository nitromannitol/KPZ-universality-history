# Revisión independiente del acoplamiento uniforme de una franja

**13 de diciembre de 2026. Dictamen favorable con una precisión de alcance.** Verifiqué [86, (1)–(6)](86_acoplamiento_uniforme_de_una_franja.md) desde [83](83_geometria_de_la_sustitucion.md), [84](84_bifurcaciones_en_celdas_activas.md), [85](85_reduccion_condicional_de_los_maximos.md) y la versión de [82, (1)](82_variacion_hoja_browniana.md) con $0<p<2/405$. El condicionamiento, la suma de pasos y el paso a la norma uniforme conservan las potencias indicadas. La transferencia a todas las alturas de OSBD corresponde al acoplamiento de **visitas completas**. Conviene explicitarlo en [86, §1], porque las dos elecciones de ley real dan acoplamientos separados. En §6 distingo qué se puede pedir en una realización común. Esta precisión deja intacta la aplicación a las visitas en [87, §3].

## 1. Leyes, dominios y sucesiones

Fijo $\nu\ge1$, $0<p\le 10^{-5}$, $\omega=10^{-12}p/(\nu+1)$ y $\eta$ de [83, (1)] con [84, (7)]. Son parámetros fijos a lo largo de la sucesión. Se toman $\ell\to\infty$, $0.95\ell\le\lambda\le1.05\ell$, $m\to\infty$ entero con $m\le\ell^\nu$ y $H=m^\omega$, $L=H^\eta$. El acoplamiento puede depender de estos datos deterministas. Las constantes son uniformes en las alturas y pendientes admitidas, con dependencia permitida en los parámetros fijos. En cada familia se conserva la ley producto de filas. La independencia entre ambas familias se usa en la demostración de comparación de leyes antes de construir el acoplamiento definitivo.

En unidades físicas las puntas para $x,y\in[-L,L]$ son $u=w_m x$, $v=m\lambda+w_m y$. En particular
$$
 \frac{v-u}{m\lambda}=1+2(y-x)m^{-1/3}=1+o(1)
$$
uniformemente. Se resta $m g(\lambda)+b_\lambda(v-u-m\lambda)$ en las visitas, con un mismo apoyo en todas las piezas, y la expresión con $a,b$ en el libre y en la referencia con deriva uno. Se divide por $s_m$. El piso cero de las visitas se toma en crudo. El núcleo browniano de estas filas, tras el cambio determinista de tiempos, escalamiento y orden de índices de [28, (1)](28_suavizado_browniano.md), tiene la ley de $P_m$. Se puede identificar así la variable completa sobre el cuadrado.

Cuando $m\ge\ell^{1/100}$ se tiene $\ell\le H^{100/\omega}$. Esta desigualdad permite pagar errores de probabilidad $O_A(H^{-A})$ para todo $A>0$ incluso contra momentos polinómicos en $\ell$. Para $m<\ell^{1/100}$ se necesitan cotas en $\ell$ por separado, como se comprueba en §5.

## 2. Condicionamientos de un cambio interior

En el régimen grande y con lista determinista de $D\le H^{1/100}$ pares físicos, la telescopía usa los valores completos de [83, §3] sobre las dos familias independientes. Se agrupan los $2\lceil H^{31/32}\rceil$ bloques extremos en dos pasos especiales. Para $m$ grande esos bloques son disjuntos y el total de pasos es $\le H$. Aunque la lista de valores de un término esté correlacionada con otros términos de la serie, se resta y suma su esperanza sin imponer condiciones de las otras sustituciones.

En un cambio interior escribo $\mathscr F$ para la información del prefijo browniano de altura $n$ y el sufijo real de altura $h$, dejando fuera las dos opciones de la pieza de altura $d$. Se tiene $d\asymp m/H$, $\min(n,h)\ge c mH^{-1/32}$. Primero se aproxima cada opción por el máximo recortado de [85, (1)]. La composición de la unión pura respectiva y [83, (6)–(7)] dan igualdad en el acierto. La diferencia de esperanzas de pruebas de Lipschitz uno entre la lista recortada y la original cuesta $O_A(H^{-A})$ por Cauchy–Schwarz y [83, §1 y §3]. Los valores de emergencia en inviabilidad se usan sólo antes del recorte. Los momentos necesarios se mayoran por cuentas totales, oscilaciones y centros sobre toda la ventana. Esta operación deja las **leyes sin condicionar en el acierto** para las listas recortadas.

Así, dados los exteriores, las listas recortadas son
$$
             \mathbf b+\alpha\mathbf Z(T),\qquad
    \mathbf b=(b_i/s_m)_{i\le D},\qquad
    \alpha=s_d/s_m\le C H^{-1/3}.
$$
$\mathbf b$ es común y $\mathscr F$-medible. Se usa una sola realización de $T$ para toda la lista en cada opción. Ambos núcleos tienen su ley original dados los exteriores. El dominio de $T$ es el cuadrado determinista de lado $|I|/w_d=2L^{40}(m/d)^{2/3}\le H^2$, con $d\ge m/H^2$. Sus duraciones son comparables a $d\lambda$. Así las pruebas de [83, (2)] se aplican con los perfiles exteriores divididos por $s_d$ y argumentos divididos por $w_d$, incluso si la norma de los perfiles es grande.

Revisé por separado los tres usos de [85].

* Por [85, (2)] la diferencia de las medias condicionales de cada $Z_i$ vale en módulo a lo sumo $H^{-200}$ para **todos** los datos exteriores. En efecto se manda el umbral a $-\infty$ en [29, (1)](29_varias_sustituciones.md) usando las leyes finitas con piso y se cancela $b_i/s_d$. No se usa la coincidencia de incrementos en esta cota.
* El evento $\mathcal O$ de [85, (5)] sólo lee el prefijo. En $\mathcal O$, [85, (6)–(7)] implican la cota simultánea $\max_i|Z_i|\le L^4$ salvo fallo de la pieza de probabilidad $O_A(H^{-A})$ bajo cada ley condicional. El dato central que se descarta es el mismo para toda la lista. Al retirar el recorte en momentos se pueden usar las probabilidades **integradas** de esos fallos y los momentos incondicionales de la lista. No se necesitan momentos condicionales uniformes en los exteriores.
* El evento $\mathcal C$ de [84, (1)] también es $\mathscr F$-medible y $\Pr(\mathcal C^c)\le CDH^{-1/2+1/100}$. En $\mathcal O\cap\mathcal C$, [85, (8)–(9)] reducen el rectángulo a un par de perfiles, con igualdad en el acierto de [85, (7)]. Se compara primero el escalar de ese par con cada ley completa. La densidad browniana de [63, (1)](63_densidad_uniforme.md) admite el costo $CH^4$ al cubrir el cuadrado y el ensayo de parte positiva cuesta $H^{-200}$. El paso $H^{-100}$ en las diferencias de ensayos deja $2H^{-100}+CH^{-96}$, absorbido con los fallos por $H^{-80}$. La expansión de los productos de variables recortadas en [85, (10)] sólo usa rectángulos con hasta tres coordenadas distintas, admitiendo repeticiones mediante el menor umbral. El precio por producto de grado $l$ es $C_l L^{4l}H^{-80}$. No se paga una constante exponencial en $D$.

La desintegración interna usada en [84] para probar la probabilidad de $\mathcal C$ se ha retirado antes de emplear esta última estimación. Sólo hace falta la probabilidad marginal del fallo, sin independencia entre $\mathcal C,\mathcal O$ y $\mathbf b$.

## 3. Suavizado y recuento de los términos

Para una prueba $f$ de Lipschitz uno en la norma del máximo, con $f(0)=0$, sea $f_0=f*\varphi_\zeta^{\otimes D}$ con $\zeta=H^{-1/1000}$ y densidad suave unidimensional soportada tras escalar en $[-\zeta,\zeta]$. La traslación en norma del máximo es a lo sumo $\zeta$, de modo que $\|f-f_0\|_\infty\le\zeta$ y $f_0$ conserva la constante de Lipschitz. Para $l\le4$ derivadas fijadas se pasan $l-1$ al producto, con norma $L^1$ a lo sumo $C_l\zeta^{1-l}$ porque los factores sin derivar integran uno. La última se acota por cociente incremental en una coordenada de $f$. El razonamiento sigue siendo válido si alguna coordenada aparece más de una vez.

En un cambio interior se desarrolla $t\mapsto f_0(\mathbf b+t\alpha\mathbf Z)$ entre cero y uno. En el grado $l\le3$ hay $D^l$ términos antes de reagrupar y cada derivada en $\mathbf b$ es $\mathscr F$-medible. El término constante se cancela exactamente. En el lineal se condiciona en $\mathscr F$ sin imponer ni $\mathcal O$ ni $\mathcal C$, a costo $C D\alpha H^{-200}$. Por ejemplo, si se reemplazara esta cuenta en $\mathcal C^c$ por el valor absoluto recortado, el exponente tras sumar podría llegar a $1+2/100-1/3-1/2+1/100+4\eta>0$.

En grados dos y tres se puede poner el indicador de $\mathcal O$ y usar $\chi(Z_i)$ como en [85, §4]. En efecto, si $N=\|\mathbf Z\|_\infty$ y $E=\mathcal O^c\cup\{\mathcal O,N>L^4\}$, en cada opción
$$
  \mathbb E[(N^l+L^{4l}){\bf1}_E]
      \le \big(\mathbb E(N^l+L^{4l})^2\big)^{1/2}\Pr(E)^{1/2}
      =O_A(H^{-A})
$$
para todo $A$, aumentando la potencia del fallo según el orden y los parámetros fijos. En $\mathcal O\cap\mathcal C$ se tiene el control condicional de los productos de §2, y en $\mathcal O\setminus\mathcal C$ se usa $2L^{4l}$ para la diferencia. Integrando resulta precisamente [86, (5)]. Para el resto integral de Taylor se usa en ambas leyes $C\zeta^{-3}\alpha^4 D^4 N^4$, con $\mathbb E N^4\le L^{16}+O_A(H^{-A})$ por la misma cuenta. Se recupera [86, (6)] sin exigir la comparación de momentos de orden cuatro.

Los exponentes de $H$ resultantes **tras sumar** los pasos interiores son los siguientes. En grados dos y tres domina el sumando con $\Pr(\mathcal C^c)$.

| Grado | Exponente superior |
| --- | --- |
| 1 | $1+1/100-1/3-200$ |
| 2 | $1+1/1000+3/100-2/3-1/2+1/100+8\eta$ |
| 3 | $1+2/1000+4/100-1-1/2+1/100+12\eta$ |
| 4 | $1+3/1000+4/100-4/3+16\eta$ |

Los dos intermedios son menores que $-1/10$ y el último que $-1/4$. Los dos pasos exteriores en conjunto cuestan $C L^4H^{-1/96}$ por [83, (5)], usando el Lipschitz de $f_0$ en la norma del máximo. Esto es $o(H^{-1/1000})$. El error de suavizado de los dos extremos de la telescopía suma a lo sumo $2\zeta$ en total. Se obtiene [86, (3)] uniformemente en las pruebas y listas indicadas.

## 4. De la malla a una realización completa

Para $d_{\rm red}=H^{-3/1000}$ se puede dividir cada eje en $\lceil 2L/d_{\rm red}\rceil$ partes iguales. El número de puntos en el cuadrado es $\le (2+2L H^{3/1000})^2\le H^{1/100}$ eventualmente, pues $6/1000+2\eta<1/100$. Se multiplican las coordenadas por $w_m$ en [86, (3)]. La dualidad de Kantoróvich–Rubinstein en $\mathbb R^D$ y los primeros momentos finitos dan un acoplamiento de los vectores a costo medio $\le CH^{-1/1000}$. Para la existencia basta también elegir un plan con costo a distancia $H^{-1/1000}$ del ínfimo.

Sean $\mu,\nu_B$ las leyes de las familias completas de filas, y $\mu_u,(\nu_B)_v$ sus leyes regulares condicionadas por el vector respectivo. Si $\pi$ es el plan anterior, se usa
$$
             \int \mu_u\otimes(\nu_B)_v\,\pi(du,dv).
$$
Las evaluaciones son borelianas por la enumeración finita de cadenas en la ventana y la continuidad del último paso browniano. Los espacios de medidas puntuales y de caminos son de Borel estándar. La mezcla conserva las dos marginales y realiza el plan, pues las leyes condicionales se concentran en las fibras para casi todo valor de cada vector. Esto permite conservar todas las filas incluso cuando hay átomos. La independencia interna de cada familia se refiere a su marginal después de mezclar.

Tomo $d_0=\lceil mH^{-9/2000}\rceil$, que satisface
$$
  m\ge d_0\ge \ell^{(1-9\omega/2000)/100}\ge\ell^{1/1000},
  \qquad \frac{w_{d_0}}{w_m}\ge H^{-3/1000},
  \qquad \frac{s_{d_0}}{s_m}\le C H^{-3/2000}.
$$
En cada paso hacia un vecino de malla se mueve una sola punta en a lo sumo $w_{d_0}$. La distancia de las puntas en desplazamientos es $\le 2Lw_m$ también en cualquiera de los pares intermedios. Así se usa [83, (3)] con $n=m,d=d_0$ en ambos sentidos, con el parámetro de desplazamiento de módulo $\le1$. En el evento simultáneo de cada marginal se puede quitar el piso por [74, (2)](74_cortes_con_dos_leyes.md). En el acierto de ambas, directamente
$$
       \|Q_m-P_m\|_\infty
          \le \max_{\text{malla}}|Q_m-P_m|
                       + C L^2H^{-3/2000}.
$$
Los eventos se imponen en las marginales originales. Ninguna probabilidad de acierto se pide condicionada por los valores de malla. Se paga el fallo bajo la mezcla mediante Cauchy–Schwarz, usando $\|Q_m\|_\infty+\|P_m\|_\infty$ y los momentos polinómicos marginales. Además $2\eta-3/2000<-1/1000$.

La norma de la izquierda es medible aunque $Q_m$ dé saltos. La diferencia real menos browniana es semicontinua superior en el cuadrado compacto. El máximo es medible por hipógrafos como en [29, §1] o directamente por la enumeración de cadenas de las filas. El ínfimo coincide con el de un denso numerable porque los subniveles estrictos son abiertos en el cuadrado. Este argumento trabaja en las filas y permite usar la desigualdad anterior sin atribuir una topología separable uniforme a todos los perfiles discontinuos. Queda [86, (1)] en el régimen grande.

## 5. Alturas pequeñas y hoja completa

Si $m<\ell^{1/100}$ se está por debajo de $\ell^{1/20}$ en [71, (4)–(5)](71_acoplamiento_diadico.md) y de $m_0=\lceil\ell^{1/50}\rceil$ con los exponentes originales de [55, §1](55_comparacion_en_ley.md). Se aplica [60, (1)](60_centro_fisico_y_topologia.md) con la convención de [57, §1](57_centro_de_forma.md), es decir, aumentando en tres el grado auxiliar de [55]. Los coeficientes de base son $a,b$ y $\widetilde e_m=e_{m_0}\le C\ell^{-3/2000}$. El costo en unidades propias de la diferencia de los centros es
$$
 \frac{|m(g(\lambda)-a(\lambda))+
                     (b_\lambda-b(\lambda))(v-u-m\lambda)|}{s_m}
                  \le C(1+2L)\ell^{-3/2000}.
$$
Para el libre el cambio es cero. Por [71] en toda la ventana determinista de grado fijo se añade, con $\Lambda=\log(2+\ell)$,
$$
       C\ell^{-1/2}(m^{2/3}\Lambda^{11}+m^{5/3}\Lambda)
                                \le C'\ell^{-29/60}\Lambda^{11}.
$$
Se pagan los fallos con el piso y las cotas polinómicas en $\ell$. Como $H\le\ell^{\omega/100}$, el total es $O(H^{-1/1000})$ incluso si $m$ crece muy lentamente. Se puede completar cada familia fuera de la ventana por incrementos independientes según su propia ley. Así se cubren todas las alturas del enunciado.

En ambos regímenes $L\le m^p$ y $m^{-20p}\le H^{-200}$. En el espacio de funciones continuas en $[-L,L]^2$, la ley de la restricción de $P_m$ y la de la restricción de la hoja tienen un acoplamiento con probabilidad de discrepancia igual a la mitad de su variación, por la convención de [82, §1]. Basta poner la parte común sobre la diagonal y emparejar los residuos normalizados. Por [82, (1)] esto da [86, (2)]. Se aplica la ley condicional de la segunda restricción dada la primera al $P_m$ ya acoplado con los relojes. Después se prolonga la hoja a $\mathbb R^2$ por la ley condicional dada su propia restricción, usando el espacio polaco de funciones continuas con la topología localmente uniforme. El plan entre relojes y movimientos queda intacto.

Con $a_H=H^{-1/2000}$, por [86, (1)] y Markov
$$
   \Pr(\|Q_m-\mathcal S\|_\infty>a_H/2)
         \le C H^{-200}+2C H^{-1/1000}/a_H
         \le C' H^{-1/2000}.
$$
Esta cota se obtiene sin controlar la magnitud de $P_m-\mathcal S$ en el fallo del acoplamiento maximal. La vía finita de la [revisión de 84, §§4–7](revision_84.md) permite demostrar [86, (1)] sin [82]. El paso a [86, (2)] sí usa la comparación de núcleos completos de [82, (1)].

## 6. Transferencia gráfica y cuantificadores

En la elección de **visitas**, con las mismas $m$ columnas incluidas ambas extremas, se aplican [59, §2](59_transferencia_osbd.md) y [61, (1)](61_bordes_logaritmicos.md). Para cada caja nominal $[u,v]$ se toma el intervalo exterior $[u-B\Lambda,v+B\Lambda]$ y el interior abierto $(u+B\Lambda,v-B\Lambda)$, usando ancho $2B\Lambda$ desde cada extremo exterior en [61]. Ambos tienen duración comparable a $m\ell$. La caja nominal de visitas y cada reinicio de OSBD considerado con las perturbaciones y convenciones permitidas quedan entre las dos cotas de [61, (1)]. Su diferencia en crudo es $\le C_A\Lambda$, con viabilidad simultánea salvo fallo de potencia arbitraria en $\ell$. El centro de comparación permanece en $u,v$, y
$$
        \Lambda/s_m=O(\ell^{-1/2}\Lambda\,m^{-1/3})
                                          =o(H^{-1/2000}).
$$
Se usa la otra mitad del umbral de §5. La estimación vale en un mismo evento medible para todos los pares, perfiles entre semilla y plano y elecciones de perturbaciones. Esto permite selección con los relojes y evita exigir medibilidad conjunta de la familia de selecciones. Sin piso la conclusión usa probabilidad, pues la inviabilidad puede tener masa positiva a cada tamaño finito.

La frase de [86, §1] sobre OSBD se puede precisar así.

> Para cada una de las dos leyes reales se obtiene el acoplamiento indicado. En el acoplamiento de las visitas completas la conclusión en probabilidad incluye simultáneamente las visitas sin piso y todas las alturas de OSBD en esas columnas.

En efecto [61, (1)] compara con las visitas completas. Una exigencia adicional de que también el libre centrado en **esos mismos relojes** esté próximo a la misma hoja daría, por desigualdad triangular, una cota decreciente para la diferencia centrada del libre y las visitas bajo la realización gráfica original. Tal afirmación no se deduce de [86] ni de la comparación de medias de [67, (1) y §5](67_defecto_medio.md). Se pueden tomar relojes comunes con dos referencias posiblemente distintas desintegrando ambos planes sobre los relojes. También se puede tomar una hoja común con dos familias de relojes posiblemente distintas, desintegrando sobre la hoja.

Si se quieren incluir las perturbaciones de tiempos en el resultado propio del libre, hay un argumento directo. Para $m\ge\ell^{1/100}$ se usa [83, (3)] con el mismo $d_0$ de §4 en una ventana ampliada. Las puntas se desplazan en $\le B\Lambda\le w_{d_0}$ y siguen a distancia $\le 10Lw_m$ en desplazamientos. Se obtiene el costo $O(L^2H^{-3/2000}+\Lambda/s_m)$, incluyendo la corrección de la tangente para conservar el centro nominal. La convención de inclusión se encierra por intervalos cerrados exterior e interior con un margen extra de una unidad. Para $m<\ell^{1/100}$ basta la cuenta total de todas las filas en las dos bandas temporales de ancho $2B\Lambda+2$ junto a las puntas. En el libre se pueden borrar esas marcas de una cadena. Simultáneamente por redondeo a intervalos enteros exteriores, Chernoff y unión polinómica, el costo en crudo es $\le C_A m\Lambda$ salvo fallo $O_A(\ell^{-A})$. Tras dividir por $s_m$ es $o(H^{-1/2000})$. Esta extensión tampoco atribuye a la realización del libre la conclusión gráfica de las visitas.

## 7. Interfaz inmediata con [87]

En [87, (2)–(4)](87_tasa_del_campo_en_un_dominio_creciente.md) se usa el acoplamiento de visitas en bloques deterministas de $q=\lfloor K R^{-20}\rfloor$ filas, con $R=K^{\omega\eta/10^4}$ para el grado aumentado. Cuando $K\ge\ell^{1/100}$ aún puede ocurrir que $q<\ell^{1/100}$. Precisamente §5 cubre ese borde. Para $\Delta=q/K$ y $q\ge K^{0.99}$ se tiene
$$
 R^4\Delta^{-2/3}\le C R^{4+40/3}\le q^{\omega\eta},\qquad
     q^{-\omega/2000}\le R^{-4.95/\eta}\le R^{-2000}.
$$
El cambio de divisor aporta $\Delta^{1/3}\le1$. Los $O(R^{21})$ fallos se pueden sumar. Dadas hojas independientes con la ley indicada en [87], la desintegración de los planes completos de §5 sobre cada hoja con semillas auxiliares independientes conserva el producto de las familias de filas y cada probabilidad marginal de fallo. Esta interfaz utiliza sólo el acoplamiento de visitas y deja intacta la precisión de §6. No se ha supuesto una cota de fallo condicional uniforme al fijar la hoja.
