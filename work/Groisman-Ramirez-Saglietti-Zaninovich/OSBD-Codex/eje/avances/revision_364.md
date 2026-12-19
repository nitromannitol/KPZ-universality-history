# Revisión adversarial de [364] · Máximo de la corriente con pagos deterministas

**15 de diciembre de 2026 UTC. Dictamen favorable como implicación desde [363, (2)].** Revisé [364, §§1–3](364_maximo_de_la_corriente_frente_a_pagos_a_tiempos_arbitrarios.md), SHA-256 `e53694b3e10809dbe7710d8e28c80d64638d8c35a6b5aaba0e244297e9ec28ef`. No encontré una brecha en la variación de las capas, el signo de los cortes, la derivada del promedio ni la comparación de varianzas. El alcance de este dictamen es la implicación. La demostración de la entrada ponderada tiene su propia revisión. El resultado compara dos esperanzas de máximos para una lista finita determinista. Las constantes son uniformes en las épocas y los pagos. No da una cota del máximo de los errores de dos procesos acoplados.

## 1. Versiones y datos necesarios

Las siguientes huellas son prefijos SHA-256.

* [363, (1)–(2)](363_precio_de_contacto_con_un_peso_de_las_alturas.md) `8345b1c586099e47` aporta las dos estimaciones ponderadas. Importa que en la primera el peso pueda leer todos los tiempos, incluidos los anteriores a la arista, y que en ambas el error dependa de la norma uniforme del peso. Tomé esas dos desigualdades como hipótesis.
* [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md) `87629ecc0263d104` y [208, (4)](208_forma_dual_y_curvatura_media.md) `e6d08132f68154dd` fijan el equilibrio ordinario y la tasa media de la corriente. [269, (2)–(3)](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) `cbc8c04d04311e8d` y [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md) `8cf7e13da53c7a22` dan las colas ordinaria e integrada, respectivamente.
* [254, §§1–2](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) `5e8145f894c93269` y [276, §§1–3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md) `98a3861602aec07f` fijan el orden de las inserciones y el signo entre puntas. De [277, §§1–4](277_capas_enteras_para_una_lista_espaciotemporal.md) `7a8765dc3f5fc850` se necesitan la retirada y las identidades anteriores a estimar las derivadas por sus supremos. [278, §3](278_corriente_browniana_en_toda_duracion_divergente.md) `5fa9c61ca189ef26` sirve de referencia para la compensación por tramos.

Se usa la ley ordinaria con ancla común anterior a todas las inserciones en cada horizonte truncado. En una marca de la fila $x$ aumenta su altura en $f_a=1+\eta_x(t-)^+$ con intensidad de marcas uno. Por estacionariedad $\mathbb E f_a=j=v(r(c))=1+O(M^{-1})$. En las esperanzas a tiempo determinista se pueden usar las lecturas en $t$ porque no hay marca fija casi seguramente.

## 2. Test, pesos y lecturas intermedias

Para el $F$ de [364, §2], $P_a\in[0,1]$ y $\phi=\int_0^1P_a(h+v e_a)\,dv$. Derivando se obtienen
$$
 F_{ab}=-\beta P_aP_b\quad(b\ne a),\qquad
 F_{aa}=\beta P_a(1-P_a)=\beta\sum_{b\in\mathcal B}P_aP_b.
$$
Así $\phi$ es acotada, invariante por traslación y no creciente en cada $b$. Para dos vectores reales a distancia uniforme $l$, las sumas exponenciales que hacen de denominador tienen cociente entre $e^{-\beta l}$ y $e^{\beta l}$. El mismo cálculo en los numeradores da $\Psi_b(h')\le e^{4\beta l}\Psi_b(h)$ y la desigualdad inversa. Si un coeficiente del par es cero, el peso se anula en todos los vectores. Esto verifica [363, (1)] con $C_0=4$, $\|\Psi_b\|_\infty\le1/4$ y sin depender del número o rango de los coeficientes. El cálculo real también permite desplazamientos no enteros dentro de una capa. Si sólo la clase $a$ tiene peso, $\phi=1$ y (3) da cero a izquierda por la media de $f_a$. Si la clase $a$ tiene peso nulo, $\phi=0$. En ambos casos $F_{aa}=0$.

Fijo la lista y los coeficientes. En [277, §2] el potencial de una inserción con respuesta $A$ es
$$
 \mathscr P(h,A)=\sum_{w=1}^{A_a}\phi(h+(A-w)^+).
$$
En el borde terminal se lee $\mathbb E\sum_{l=0}^{f_a-1}\phi(h+l e_a)$. En el pasado remoto queda $j\mathbb E\phi(h)$. La retirada de [277] usa acotación e invariancia, con límite a lista y precio fijos. No hace falta uniformar su velocidad. La diferencia de estos bordes es la suma de las variaciones hacia delante. La finitud a horizonte fijo está cubierta por [277, §2], pues $|\mathscr P|\le A_a$.

En el fondo sin las dos marcas, escribo $H=h^{i+1,i}$ para el vector con las dos inserciones en ese orden, $U=H-h^i$, $X=H-h^{i+1}$ y $d'=h^{i,i+1}-H$. La variación de arista de [277, §3] es
$$
 \mathscr P(H-X,X)+\mathscr P(H,d')-\mathscr P(H-X,X+d').
$$
En efecto al atravesar la marca de $i$ con la de $i+1$ se gana $\mathscr P(H-U,U+d')-\mathscr P(H-U,U)$. Vale $\mathscr P(H,d')$ por el techo común de $d'_k$ cuando $U_k>0$. En las primeras $d'_a$ capas se tiene $(U+d'-w)^+=U+(d'-w)^+$, y las restantes reproducen las de $U$ cuando $U_a>0$. El otro orden invierte el signo del cambio con base $H-X$.

El recorrido partido y el unido tienen la misma coordenada $H_a+z$ para $-X_a\le z<d'_a$ entero. En una lectura activa $b$ pongo $\Delta=d'_b-d'_a$. Si $\Delta<0$, [276, §2] da $X_b=0$ por la orientación $x\le y$, $s\le t$, y ambas lecturas coinciden. Si $\Delta\ge0$, coinciden para $z\ge0$. Para $z<0$ la altura en el unido menos la del partido es
$$
 \max(-X_b,z+\Delta)-\max(-X_b,z)
       =\sum_{l=0}^{\Delta-1}{\bf1}_{\{z+l\ge-X_b\}}\ge0 .
$$
La suma sobre $z$ es $\sum_{l=0}^{\Delta-1}\min(X_a,X_b+l)=D_{ab}$. El conteo de extremos izquierdos es esencial. Por ejemplo $X_a=1,X_b=0,\Delta=1$ deja distancia cero. Las coordenadas ya retiradas son idénticas en ambos recorridos. Así en cada nivel la diferencia de tests partido menos unido es no negativa.

Cada vector de los recorridos queda entre las alturas ordinarias $h$ y $h+J\mathbf1$, con $J=f_i+f_{i+1}$. Esto sigue de la monotonía y la contracción después de las marcas, ya que el segundo salto en la fila vecina puede incrementar su respuesta simple en a lo sumo $f_i$. Una lectura de capa queda entre su base y su extremo aumentado. Al cambiar las coordenadas activas una a una, cualquier vector intermedio permanece en la misma caja, aunque no lo realice ningún ambiente. La derivada de $\phi$ introduce otro desplazamiento $\le1$ en $a$. Por (2), el costo por unidad de cambio en $b$ es entonces
$$
 \le \beta e^{4\beta(J+1)}\Psi_b(h)
$$
y también se acota por $\beta$ sin peso. Se compara siempre con el mismo vector ordinario $h$, sin multiplicar un factor por cada lectura intermedia.

Como control finito, enumeré en memoria una coordenada $a$ y otras dos con $0\le X_k\le H_k\le4$, $0\le d'_k\le4-H_k$ enteros sobre fondo cero y la implicación de orden anterior. En las 27 784 configuraciones se verificaron la igualdad de niveles de $a$, el orden coordenado, la caja de las capas y la suma de distancias. En las 10 662 con alguna distancia positiva comprobé además numéricamente el signo y la cota ponderada con $\beta=1/16$ y cinco listas de coeficientes, incluidos ceros. La justificación para listas arbitrarias es el argumento precedente.

## 3. Integración y cambios de época

Pongo $\rho_M=K^{1500}/M$. Para $J\le K$, el factor $e^{4\beta(J+1)}$ permanece acotado. A cada $b=(y,s)$ le corresponde la unión de los tramos de inserción $u<s$ separados por las demás épocas de lectura. Al sumar primero esos tramos se obtiene una sola vez
$$
 C\beta\int D_{ab}\Psi_b(h)\,d\lambda
 \le C\beta\rho_M\,\mathbb E\Psi_b(h)+C\beta\mathcal E
$$
por [363, (2)]. El peso es el mismo en todos ellos, incluidas las lecturas previas a $u$. Aquí no se reduce la lista del peso al par de puntas. Para $J>K$ se usa $D_{ab}\le J^2{\bf1}_{\{X_a>0,d'_b>d'_a\}}$ y [275, (2)] a la pareja trasladada en tiempo. Cuesta $C\beta e^{-dK}$, absorbible en $\mathcal E$.

Al atravesar hacia delante una lectura temprana $b$, sólo la inserción de su propia fila puede cambiar la respuesta en $b$ en el límite. Las lecturas posteriores conservan su respuesta y las anteriores ya se han retirado. Si hay varios destinos en ese corte sus filas son distintas. Para la marca de $y$ la altura de prueba en $b$ se reduce en $(f_b-w)^+$ en la capa $w$, de modo que $\phi$ aumenta o queda igual. La respuesta en $a$ es $\le f_b$, y nula si $y>x$. El desplazamiento total es $\le f_b(f_b-1)/2$ y la caja para los argumentos de $\partial_b\phi$ tiene radio $\le f_b+1$ alrededor de $h$. Se paga
$$
 C\beta\mathbb E[f_b^2{\bf1}_{\{f_b>1\}}\Psi_b(h)]
      +C\beta\mathbb E[f_b^2{\bf1}_{\{f_b>K\}}]
 \le C\beta\rho_M\,\mathbb E\Psi_b(h)+\mathcal E
$$
por la segunda cota de [363, (2)] y [269, (2)]. Los términos de arista y de corte tienen el mismo signo. Se suman en $b$ y se usa $\beta\sum_b\Psi_b=F_{aa}$, lo que da (3) con sólo $|\mathcal B|$ veces el error aditivo.

## 4. Derivada del promedio interpolado

Para $t_{i-1}<t<t_i$ sean $u_k=h_x(t_k)$, $k<i$, y $w=h_x(t)$ sin centrar. Condicionando sólo en el browniano independiente, los coeficientes de las lecturas pasadas son $e^{\beta(g_k-jt_k)}$. Para el presente el coeficiente es
$$
 d_a=e^{\beta(-jt+\sqrt\gamma(B(t_i)-B(t)))}C_i,\qquad
 C_i=\sum_{k=i}^m e^{\beta(g_k+\sqrt\gamma(B(t_k)-B(t_i)))} .
$$
Se lee $e^{-\infty}=0$. Para cada $t$ son datos deterministas al fijar el ruido. Por independencia, las alturas y las actividades conservan la ley requerida en (3). La constante de esa desigualdad no depende de los valores condicionados.

Para derivar, en cambio, se **promedia** el ruido. A $w,(u_k)_{k<i}$ fijos y con $C_i$ fijo, escribo
$$
 G(v)=\beta^{-1}\log\left(
     \sum_{k<i}e^{\beta(u_k+g_k-jt_k)}+C_i e^{\beta v}\right).
$$
El argumento es $v=w-jt+\sqrt{\gamma(t_i-t)}\,Z$, con $Z$ normal estándar independiente de $C_i$. Como $0\le G'\le1$ y $0\le G''\le\beta/4$, la derivada del promedio respecto de $t$ es
$$
 -j\,\mathbb E G'(v)-\frac{\gamma}{2}\mathbb E G''(v).
$$
En efecto la traslación aporta $-j$ y la derivada de la varianza aporta $-\gamma$ por la mitad de la segunda derivada. La integración por partes gaussiana elimina el posible factor $(t_i-t)^{-1/2}$. Se obtiene $G'=F_a$, $G''=F_{aa}$ con el coeficiente agrupado. Usar sólo las derivadas diagonales de las lecturas futuras por separado omitiría la covarianza del incremento común.

En el intervalo, las lecturas pasadas y la resta $h_x(0)$ están fijas. La coordenada $w$ cambia sólo en las marcas de $x$. Evaluando antes de la marca, el cambio por salto es
$$
 F(h+f_a e_a)-F(h)=\sum_{l=0}^{f_a-1}\phi(h+l e_a).
$$
Su módulo es $\le f_a$. La compensación del incremento promediado en el ruido es legítima por predictibilidad y media $j$ del mayorante. Sumando la derivada entre marcas se obtiene (4) en forma integrada. Se puede fijar $h_x(0)=0$ aquí. Para la retirada anterior se ancla antes de la consulta, ya que $\phi$, sus pesos y las derivadas usadas conservan la invariancia por traslación común.

En cada corte $t_i$ el primer incremento gaussiano remanente se anula y la lectura que ahora pasa a ser pasada tiene el valor real correspondiente. Las dos fórmulas coinciden en el límite casi seguramente por continuidad del browniano y ausencia de marca en el corte determinista. Para la esperanza basta la integrabilidad de la corriente bruta en $[0,S]$ por monotonía y media $jS$, el supremo browniano y, para esta justificación puntual, el máximo de los módulos de los pagos finitos más $M\log(m+1)$. Esto cubre pagos $-\infty$, grupos de peso nulo e intervalos arbitrariamente cortos. Ninguna constante de esta dominación puntual se usa en el precio final.

## 5. Sentido de las dos cotas

La identidad integral
$$
 \phi-F_a=\int_0^1(1-v)F_{aa}(h+v e_a)\,dv
$$
y el cociente de §2 acotan este término entre $e^{-4/M}F_{aa}(h)/2$ y $e^{4/M}F_{aa}(h)/2$. Por ello, si $Q_\gamma(t)$ es la esperanza interpolada, (3) y (4) dan en cada intervalo
$$
 \begin{aligned}
 Q'_\gamma(t)&\ge ((j-\gamma)/2-C/M)\,\mathbb EF_{aa},\\
 Q'_\gamma(t)&\le ((j-\gamma)/2+C/M+C\rho_M)\,\mathbb EF_{aa}
                  + i\mathcal E .
 \end{aligned}
$$
Cada esperanza se toma con su propia tasa $\gamma$. Como $F_{aa}\ge0$ y $\rho_M\to0$, las dos tasas $\gamma_\pm=j\pm C_*\rho_M$ son positivas para $M$ suficientemente grande y $C_*$ fijo suficientemente grande. La tasa mayor da la cota superior de la corriente al integrar desde el browniano, y la menor da la inferior. En efecto $Q_\gamma(0)$ es la esperanza suavizada para $\sqrt\gamma B$ y $Q_\gamma(S)$ la de la corriente, independiente de $\gamma$. El error acumulado es a lo sumo $\mathcal E\sum_{i=1}^m i(t_i-t_{i-1})\le m S\mathcal E$.

Suavizar añade entre cero y $M\log(m+1)$ a cada máximo, incluso si sólo un pago es finito. Además $|\sqrt{\gamma_\pm}-1|\le C\rho_M$ y la esperanza del supremo absoluto browniano en $[0,S]$ es $\le2\sqrt S$. Acoplar las dos tasas con el mismo movimiento da (1) con un precio independiente de la amplitud de los pagos, la posición de los cortes y su separación mínima. Si $m,S$ están acotados por potencias fijas de $M$, el resto aditivo es menor que cualquier potencia inversa fija. Para tamaños generales permanece explícito. Si se admite $m=0$ la comparación es inmediata.

Finalmente, por estacionariedad y media de la corriente bruta, $\mathbb EY(v)=0$ en todo instante fijo. Restar $Y(v)$ a las lecturas y $B(v)$ a las brownianas preserva ambas esperanzas, incluso cuando $v$ no está en la lista. No se requiere independencia de ese valor respecto del máximo. Las traslaciones de fila y época inicial son deterministas. La afirmación no autoriza por sí sola pagos o tiempos seleccionados con la misma corriente.

Si la lista y los pagos se fijan condicionando en datos independientes de toda la corriente, cada lista finita resultante entra en (1) y el browniano se puede tomar independiente de esos datos. Se pueden completar extremos con pago $-\infty$ y reunir tiempos iguales por el mayor pago. Para integrar la comparación se verifica la integrabilidad de los términos en la aplicación concreta. Esta lectura condicional requiere conservar la ley ordinaria de la corriente al fijar los datos.
