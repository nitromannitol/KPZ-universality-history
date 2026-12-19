# Momentos temporales con dependencia logarítmica en la pendiente

**14 de diciembre de 2026. Objetivo B.** Para uniformar los momentos de la corriente evitamos el encaje de una entrada con velocidades próximas. Para la parte negativa de un gradiente basta una cuarta norma. Los órdenes crecientes se piden sólo para las amplitudes de las marcas, que miran la parte positiva.

## 1. Afirmación y dependencias

Sea $M=c^{-1/2}$ suficientemente grande, $r=r(c)$, $j=v(r)$, $Y_t=h_0(t)-h_0(0)-jt$ en el equilibrio ordinario de [211]. Para $q\ge2$, $t\ge0$, con constantes absolutas,
$$
 \boxed{\displaystyle
 \begin{aligned}
    \operatorname{Var}Y_t&\le C t\log^3(2+t+M),\\
    \|Y_t\|_q&\le C q^4\sqrt{2+t}\log^{3/2}(2+t+q+M).
 \end{aligned}}                                                   \tag{1}
$$
No se restringe la duración. Estas cotas no emplean [268] ni el resultado de [258].

Seguimos las pruebas de `../avances/auditoria_kpz/prueba/` en las siguientes versiones leídas el 14 de diciembre. Los SHA-256 se indican abreviados.

| Archivo | Versión | Uso |
|---|---|---|
| `07_encaje.md` | 2bdf74abb1464766 | (Gradiente) en una pendiente auxiliar fija |
| `08_umbral.md` | 9b95059957277a42 | (Balance-umbral), extinción y respuesta |
| `09_intercambio.md` | e22f03afb8a2c047 | (Potenciales), (Peso-áreas), (Niveles-peso) |
| `10_ruido.md` | b82efe7e6875045f | Comparación diádica y telescopía |
| `11_momentos.md` | 0f729054bc455110 | Promedio en el pasado e inducción |

El dictamen de `lecturas/diadica.md`, 7e6344a04a5c7e4e, es favorable para 08–10 y el de `lecturas/secantes.md`, c8ccf52a4b2cf049, para 11 con las entradas indicadas allí. Se usan el equilibrio entero, la ley de corriente a cada precio fijo y las identidades de inserción y comparación a horizonte finito. Se emplea la curvatura media a distancias polinómicas en [216] por [208] y [64]. No se necesita (CU) interior ni una cota puntual de $v''$, ni el cierre de la auditoría integral de la identificación del paisaje. Para la única entrada de 07 también sirve el comparador de [255, §3].

## 2. Respuesta uniforme de una inserción

Escribimos $\eta_i=h_{i-1}-h_i$ y $f_i=1+\eta_i^+$. Según [216, (2)] a orden cuatro y [255, §3] por orden con una pendiente auxiliar **fija** con (Gradiente),
$$
           \|\eta_i\|_4\le CM,\qquad
             \mathbb E\exp(d f_i)\le C .                            \tag{2}
$$
En 08 usamos el menor origen óptimo $I_y(t)$ en el corte $-t$ hacia $(y,0)$ y $\lambda_m(t)=\Pr(I_0(t)\ne I_m(t))$. Por (Balance-umbral), para todo entero $R\ge1$ y $t>0$,
$$
   \lambda_1(t)\le R^{-1}
      +\sqrt{2R/t}\sum_{l\in\mathbb Z}
                    \sqrt{\operatorname{Var}{\bf1}_{\{\eta_1>l\}}}.
$$
En efecto la energía de la martingala inversa del indicador por nivel está acotada por su varianza ordinaria. El tope del desplazamiento entre los dos orígenes cuesta $1/R$ por la media uno. A cada nivel se piden a lo sumo $R$ filas determinadas por los premios futuros, con signo de la variación prescrito. Es la proyección de 08 anterior a la cota exponencial de gradientes. La suma es $\le CM$ por (2), separando en $|l|\le 2M$ y sumando $CM^2/l^2$ en el resto. Con $R=\lceil(1+t)^{1/3}\rceil$,
$$
                         \lambda_1(t)\le CM(1+t)^{-1/3}.
$$

En los ensayos de inserción seguimos el convenio de 01 y 09 de densidad fija. Anclamos antes de insertar y la lectura en la época terminal incluye la marca de prueba si coincide con ella. Esto importa en la primera de (3) para $T=u=0$ o $T=v=0$. Las marcas ordinarias no caen en los cortes deterministas casi seguramente.

Si $A_i^a$ denota el aumento de la altura en un destino $a=(x,u)$ al añadir una marca en $(i,-T)$, con $T,u\ge0$, entonces para $b=(y,v)$, $v\ge0$ y $q\ge1$,
$$
 \begin{aligned}
       \mathbb E\sum_i|A_i^a-A_i^b|
          &\le CM (|x-y|+|u-v|)(1+T)^{-1/4},\\
       \Big\|\sum_i A_i^a\Big\|_q
          &\le Cq(1+T+u+q),\\
       \|Y_t\|_q&\le Cq^2(1+t).
 \end{aligned}                                                     \tag{3}
$$
En la primera desigualdad se usa la prueba de (Extinción) y (Respuesta) de 08. Recordamos la dependencia. El máximo de la respuesta de una inserción fija es no creciente con la edad, y la variación total en las filas es su doble por la propiedad de intervalo en cada nivel. A edad $t\ge3$ se promedia la época de inserción en la última unidad antes de cero leyendo el máximo en $t-1$. Cada retirada que cause pérdida en algún destino obliga a cobrar la marca en todos sus óptimos. Salvo exceso del alcance de una unidad por encima de $\lceil\log t\rceil$, ha de haber un origen elegido a tiempo cero en un intervalo de largo $O(1+\log t)$. Cada fila lo es con probabilidad $\lambda_1(t-1)$ por transporte, sin condicionar en la marca retirada. La cola del alcance es menor que cualquier potencia inversa. La suma de amplitudes en esa unidad tiene norma $q$ a lo sumo $Cq^2$ por (2), Cauchy–Schwarz con el conteo de Poisson y Mecke para las amplitudes previas, como en (Cruda). Con $q=10$ se obtiene el precio $CM(1+t)^{-1/4}$ en la esperanza del máximo. La variación total, la traslación y la compensación de los cambios en una fila dan la primera de (3). La segunda usa el cono de longitud en ley $1+\mathrm{Pois}(T+u)$ independiente de la entrada y (2). Para la tercera se suman las normas en unidades sucesivas.

## 3. Truncamiento a horizonte finito y varianza

En el cálculo de 09 se promedia en la época de inserción una suma sobre filas de potenciales. Para el destino $a$, con $h$ el vector de alturas terminales, $A$ su respuesta y $\Phi$ función de diferencias, el potencial por fila es
$$
                 \int_0^{A_a}\Phi(h+(A-w)^+)\,dw .
$$
Las alturas se anclan antes de la losa. En los tramos sin destino el cambio en la suma promediada se acota para $\Phi=Y_t^{p-1}$, $p\ge2$ par, por (Peso-áreas) de 09. Con $F=(0,t)$, $G=(0,0)$ y $m_i=f_i+f_{i+1}$, el mayorante integrado es
$$
  (p-1)(|Y_t|+2m_i)^{p-2}
       \sum_{k\in\{F,G\},\,k\ne a}(I_{ak}+I_{ka}).
$$
Los pesos $I_{ak}$ de (Área) cumplen $0\le I_{ak}\le f_i^2$ y se anulan después del primer destino del par. En la restricción $m_i,K_i\le b$, $K_i$ el cono reciente de 09, se integra y suma cada peso por (Niveles-peso) con costo
$$
                   \mathrm e\,b(b+1)(2b+1)\mathbb E(|Y_t|+4b)^{p-2}.
                                                                    \tag{4}
$$
Para $p>2$ se exige que $F,G$ sean posteriores a la operación. Para $p=2$ basta que lo sean los destinos del área. La contracción de los antecesores y el conteo de niveles en la realización de llegada en 09 no contienen constantes del precio. $K_i$ tiene cola exponencial absoluta por la unión sobre palabras de una unidad. Los costos de los bordes en las épocas terminales son de orden $Cp\,\mathbb E[f_0^2(|Y_t|+2f_0)^{p-2}]$, además de los términos principales de actividad, pues sólo una marca en la propia fila interviene y cambia cada altura en a lo sumo $f_0$.

Para $V(t)=\mathbb E Y_t^2$ se usa la comparación de 10 entre los potenciales de $F$ y de $(0,2t)$ con $p=2$. Tomamos
$$
                   T=(2+t+M)^{64},\qquad b=\lceil C_0\log T\rceil .
$$
Al tiempo $-T$ los intervalos de integración difieren por las respuestas de esos dos destinos. Sobre $f_i(-T)\le b$ en los conos y $|Y_t|\le C(1+t)b^2$ el costo es
$$
                  \le C(1+t)b^2 M t(1+T)^{-1/4}\le C'
$$
por (3). Con $C_0$ grande la excepción cuesta $O(T^{-20})$ en probabilidad, por (2), Mecke y la cota del conteo como en 10. La norma segunda del costo está acotada por $CT^2$ por (3), usando la suma de las masas en los tres destinos. En los tramos abiertos el resto fuera del truncamiento de (4) cuesta $CT^2e^{-d b}$ en $[-4T,0]$ por (2) y Cauchy–Schwarz, y $CT^2 e^{-d T}$ fuera por acceso. Los bordes cuestan $C$ por (2). Así
$$
       |\mathbb E[(f_0(t)-f_0(2t))Y_t]|\le C\log^3(2+t+M).
$$
Por compensación $V'(t)=2\mathbb E[(f_0(t)-j)Y_t]+\mathbb E f_0^2$ y por incrementos estacionarios $\mathbb E[(f_0(2t)-j)Y_t]=(V'(2t)-V'(t))/2$ para $t>0$. Luego $|2V'(t)-V'(2t)|\le C\log^3(2+t+M)$. Para **cada** $M$ fijo, $V'(s)/s\to0$ por la ley de corriente, (3) a orden cuatro y (2). Al telescopar hacia tiempos mayores, la suma $\sum_{k\ge0}2^{-k-1}\log^3(2+2^kt+M)$ es $\le C\log^3(2+t+M)$ sin usar una tasa para el límite puntual. La integración prueba la primera de (1).

## 4. Órdenes crecientes

Para $p\ge2$ par ponemos
$$
 \begin{aligned}
 n_*&=2+t+p+M,\qquad D=\lceil n_*^{1000(p+1)}\rceil,\qquad T=D^{100},\\
 b&=\lceil C_*p\log T\rceil\le C p^2\log n_*.
 \end{aligned}
$$
Como en 11 se comparan los potenciales de $F$ y $(0,z)$, $-D\le z<0$. Para el segundo no hay tramos de área posteriores a $z$, y para el primero el único par posible requiere $G$ posterior. Así se cumple la hipótesis temporal de (4). Al pasar por $z$ el potencial de $F$ no paga borde porque el test sólo usa $F,G$. En la propia terminación del segundo se pueden mover **ambas** coordenadas del test, como se permitió en §3.

Al inicio la parte truncada cuesta por (3)
$$
            [C(1+t)b^2]^{p-1} C M D(1+T-D)^{-1/4}\le C' .
$$
En efecto $M\le n_*$, $b\le C n_*^3$ y $D$ contiene $1000(p+1)$ potencias de $n_*$. El precio de las excepciones es uniforme en $p$. La probabilidad de truncar en el inicio es $\le CT^{-50p}$ para $C_*$ grande por (2), unión sobre los conos en $[-4T,0]$, sus colas fuera y el conteo y amplitudes en $[0,t]$. La norma segunda del costo se acota por $(Cp^2T)^p$ por (3), usando como multiplicador la masa total de los tres destinos y sumando el doble de esa masa a $|Y_t|$ en la potencia $p-1$. En los tramos y bordes la norma segunda de $m_i^2(|Y_t|+2m_i)^{p-2}$ y la análoga con $f_0$ es $\le[Cp^2(1+t)]^p$. La integral excepcional se acota por
$$
           C p T^2 [Cp^2(1+t)]^p(e^{-d b}+e^{-d T})
$$
por (2), el cono y Cauchy–Schwarz, incluso sumando los bordes. Con los parámetros elegidos estas excepciones cuestan $O(1)$ aun multiplicadas por $p^2$.

Aplicando (4) y los bordes obtenemos
$$
 |\mathbb E[(f_0(t)-f_0(z))Y_t^{p-1}]|
          \le C+C p b^3\,\mathbb E(|Y_t|+4b)^{p-2}.
$$
La norma segunda del promedio de $f_0-j$ en $[-D,0]$ es $\le CD^{-1/2}\log^{3/2}(2+D+M)$ por la primera de (1) y la isometría de la corriente compensada con (2). Al promediar en $z$, reemplazar ese promedio centrado por cero cuesta a lo sumo dicha norma por $[Cp^2(1+t)]^{p-1}$, acotado uniformemente.

Con $m_p(t)=\mathbb E Y_t^p$ y $m_0=1$, la compensación y el resto de Taylor en las marcas, $\le C p^2\mathbb E[f_0^2(|Y_t|+f_0)^{p-2}]$, truncado como los bordes, dan
$$
              m_p'(t)\le C p^2 b^3
                    \big(m_{p-2}(t)+(8pb)^{p-2}\big).
$$
Se usa $(x+4b)^{p-2}\le\mathrm e\,x^{p-2}+(8pb)^{p-2}$ para $x\ge0$, y se entiende la desigualdad en forma integrada, justificada por (2)–(3). El número $R=C_1p^4\log^{3/2} n_*$ domina $8pb$ y $\sqrt{2C p^2 b^3}$, también para tiempos y órdenes menores. Por inducción e integración hasta cualquier $s\le t$ resulta $m_p(s)\le R^p(2+t)^{p/2}$. Se redondea el orden al par superior. $\square$
