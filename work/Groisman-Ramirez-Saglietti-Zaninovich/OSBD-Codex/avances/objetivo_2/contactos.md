# Inserciones con varios destinos y una desigualdad triangular

**Marco.** Suponemos (CU) en un intervalo abierto. Usamos la medida ordinaria estacionaria $\mu_\rho$, en un tiempo determinista y con destinos espaciales deterministas. Las constantes se pueden elegir uniformes para $\rho$ en un compacto interior $K$. En todo lo que sigue $v=v(\rho)$, $c=v'(\rho)$ y $f_a=1+\eta_a^+$. Usamos la [prueba del Objetivo 1](../prueba_objetivo.md) y [la identidad entera](../prediccion_bit.md) §12. El antecedente de mover una marca es [predicción del bit](../prediccion_bit.md) §§8–9, inspirado en [Gu, Quastel y Xian](https://arxiv.org/abs/2611.33444) para un modelo diferente.

## 1. El integrando para una pareja

Sea $h=(h_a)$ el vector de alturas en una lista finita de destinos distintos a tiempo cero. Anclamos las alturas al comienzo de cada cálculo en una losa y trabajamos con observables invariantes por suma de constantes. Para $u<0$, $i\in\mathbb Z$, $j=i+1$, sea $h^i$ el vector final con una marca de prueba añadida en $i$ al tiempo $u$. Para dos marcas escribimos los índices en el orden de procesamiento. Usamos
$$
 H=h^{ji}=h^i\vee h^j,\quad U=H-h^i,\quad X=H-h^j,\quad d=h^{ij}-H,\quad W=X+d .
$$
Estas letras son locales a la nota. En la notación de (DeslizarActividad) se tiene $U_a=(g_i^a)^+$ y $X_a=(g_i^a)^-$. La medida de integración es
$$
 \int D\,d\lambda=\int_{-\infty}^0\mathbb E\sum_{i\in\mathbb Z}D(u,i)\,du .
$$
Para $a<b$ sean $r=(d_b-d_a)^+$ y
$$
 I_{ab}=\int_0^r\min(X_a,X_b+z)\,dz,\quad
 D_{ab}=\sum_{z=0}^{r-1}\min(X_a,X_b+z),\quad
 B_{ab}=\min\{r,(X_a-X_b)^+\}.
$$
Entonces $I_{ab}=D_{ab}+B_{ab}/2$, $\int B_{ab}\,d\lambda=v$ e $\int D_{ab}\,d\lambda=D_{b-a}(\rho)$ con la notación de [varianza](varianza.md). Es útil la versión siguiente de la acotación de esas integrales. Ponemos $m_i=f(\eta_i(u-))+f(\eta_j(u-))$. Para $q\ge0$ fijo,
$$
 \sup_{a<b}\int \mathbf1_{\{X_a>0,\ d_b>d_a\}}(1+m_i)^q\,d\lambda\le C_{K,q}.
 \tag{Peso}
$$
En efecto en ese suceso la arista es estricta y su déficit $D_i$ de §81.1 de la prueba reunida cumple $D_i\le f(\eta_i(u-))$ por §82. Para $m_i=l$ se aplica (AristaCercana) a déficit $l$ y (GradienteEstricto) en $i$ o en $j$ con umbral $l/2-2$, que cuesta $C_K(1+l)^{30000}e^{-c_K l}$ para $l$ grande. Para valores acotados basta (AristaCercana). Ambas filas son fijas en el cálculo de esa arista, antes de cualquier condicionamiento en ganadores. Se suma y se quita el horizonte por monotonía.

## 2. Geometría de tres destinos

Se escribe $P_k^a$ para el premio futuro desde $k$ al destino $a$, con $-\infty$ en falta de acceso, $b_k$ para las alturas a $u-$, $b_i'=1+\max(b_i,b_{i-1})$, $b_j'=1+\max(b_j,b_i)$. Entonces
$$
 Z_a=h^j_a,\quad L_a=b_i'+P_i^a,\quad R_a=1+b_i'+P_j^a,\qquad
 X_a=(L_a-Z_a)^+,\quad W_a=\max(0,L_a-Z_a,R_a-Z_a).
$$
En particular $d_a=(R_a-\max(Z_a,L_a))^+$. Si $U_a>0$, $d_a=\tau$ donde $\tau=(1+b_i'-b_j')^+$ es un mayorante global de $d$. Si $a<b$ y $d_a>d_b$, entonces $X_b=0$ por [predicción del bit](../prediccion_bit.md) §8.3. Para verlo directamente, si $X_b>0$, $L_b>Z_b$ y $d_a>0$ implican los dos accesos cruzados. Monge da
$d_a\le(R_a-L_a)^+\le(R_b-L_b)^+=d_b$.

**Lema.** Si $a<b<e$ y $I_{ae}>0$, se verifica al menos una de las alternativas
$$
                     X_b\ge X_a,\qquad W_b\ge W_e .
 \tag{Medio}
$$
Para toda terna ordenada se tiene
$$
 \boxed{\quad D_{ab}+D_{be}\ge D_{ae},\qquad I_{ab}+I_{be}\ge I_{ae}.\quad}
 \tag{Triangulo}
$$

**Prueba.** Elegimos un origen que realice $Z_b$. Si es $k\le i$, el acceso de $i$ a $a$ y el de $k$ a $b$ dan por intercambio $L_b-Z_b\ge L_a-Z_a=X_a$. Aquí se compara al mismo competidor $k$ en $Z_a$. Si es $k\ge j$, usando ahora que $d_e>0$ se tiene $R_b-Z_b\ge R_e-Z_e=W_e$ por intercambio con el camino desde $j$ a $e$. Vale también cuando gana $k=i$ o $k=j$ respectivamente. No quedan sitios entre las dos filas.

Supongamos $d_e>d_a$ y $X_a>0$, pues lo demás es inmediato. Sean $r=d_e-d_a$ y $s=d_b-d_a$. Comparamos las listas de sumandos, o los integrandos en los intervalos correspondientes.

* Si $X_b\ge X_a$, la lista de $be$ domina el comienzo de la de $ae$ hasta longitud $\min(r,(r-s)^+)$. La de $ab$ vale $X_a$ en toda su longitud $s^+$, que alcanza para el resto.
* Si $W_b\ge W_e$, entonces $X_b\ge X_e+r-s$. Para $0\le s\le r$ la lista de $be$ domina la de $ae$ en $[0,r-s)$, y la de $ab$ en $[0,s)$ domina a la de $ae$ trasladada de $[r-s,r)$. Para $s<0$ basta la de $be$ en $[0,r)$, y para $s>r$ basta la de $ab$ en $[s-r,s)$.

Todos los cambios de variable trasladan por enteros. Esto prueba las dos desigualdades. En particular se obtiene el minorante con signo
$$
 I_{ab}+I_{be}-I_{ae}\ \ge\ (B_{ab}+B_{be}-B_{ae})/2.
 \tag{RestoEntero}
$$
No usamos una desigualdad triangular para $B$.

## 3. Integrar por capas

Sea $\phi$ una función Lipschitz del vector, invariante por constantes. Para $A\ge0$ definimos
$$
 \mathcal P_a(h,A)=\int_0^{A_a}\phi(h+(A-w)^+)\,dw ,
 \qquad
 \mathcal P_{b\setminus a}(h,A)=\int_0^{A_b}
             \mathbf1_{\{w\ge A_a\}}\phi(h+(A-w)^+)\,dw .
$$
La integral recorre los niveles en orden decreciente de $w$. En la primera se cuenta el incremento de la coordenada $a$ y en la segunda el de $b$ cuando $a$ no cambia.

Para cualquiera de las dos integrales $\mathcal P$, al mover la inserción de $-T$ a cero la diferencia de las esperanzas de $\sum_i\mathcal P(h,h^i-h)$ es la integral en $\lambda$ restringida a $[-T,0)$ de
$$
 \mathcal P(H-U,U+d)-\mathcal P(H-U,U)
 -\mathcal P(H-X,X+d)+\mathcal P(H-X,X).
$$
En efecto, al cruzar la marca real en $i$ se evalúa en $h^i=H-U$ y al cruzar la real en $j$ se evalúa en $h^j=H-X$. Es la cuenta de Mecke de (IntercambiarMarca). El cono a $T$ fijo con dos pasos gratuitos y los momentos locales de todos los órdenes justifican el cálculo también para $\phi$ de crecimiento lineal, pues los cambios del vector están acotados por $m_i$. Como $U_k>0$ implica $d_k=\tau=\max_\ell d_\ell$, en el camino para $U+d$ se acumula primero $U$ y después $d$. Si $U=0$ esto es inmediato. Por tanto el integrando es
$$
  \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
  \tag{DosCaminos}
$$

Para $\mathcal P_a$ leemos ambos caminos con la coordenada $a$ a altura $H_a+z$, $-X_a<z<d_a$. Descontando $H_k$, sus valores en la coordenada $k$ son respectivamente
$$
 C_k(z)=
 \begin{cases}
 \max(-X_k,z),&z<0,\\
 (d_k-d_a+z)^+,&z>0,
 \end{cases}
 \qquad
 A_k(z)=\max(-X_k,d_k-d_a+z).
$$
Las partes en que la coordenada $a$ se mantiene fija no contribuyen a $\mathcal P_a$. Para $k>a$ vale $A_k\ge C_k$. Si $d_k>d_a$ la diferencia se concentra en $z<0$ y se obtiene por integración
$$
 \int_{-X_a}^{d_a}(A_k-C_k)\,dz
 =\int_0^{d_k-d_a}\!\!\int_{-X_a}^0\mathbf1_{\{z+s>-X_k\}}\,dz\,ds=I_{ak}.
$$
Si $d_k<d_a$ entonces $X_k=0$ y no hay diferencia. Para $k<a$ vale $C_k\ge A_k$ y la integral de $C_k-A_k$ es $I_{ka}$. En efecto si $d_k>d_a$ se tiene $X_a=0$. En el caso $d_k<d_a$, poniendo $l=d_a-d_k$, la integral es
$$
 \int_0^l\left[\int_{-X_a}^0\mathbf1_{\{z-s>-X_k\}}\,dz
        +\int_0^{d_a}\mathbf1_{\{-X_k<z-s<0\}}\,dz\right]ds
 =\int_0^l \min(X_k,X_a+s)\,ds .
$$
En la segunda integral se usa $s\le d_a$. La coordenada propia coincide siempre.

Escribimos $I_{ka}^\circ=I_{\min(k,a),\max(k,a)}$ si $k\ne a$. Para $\phi$ de clase $C^2$ con derivadas acotadas, (DosCaminos) para $a$ es por lo tanto
$$
 \sum_{k\ne a}\operatorname{sgn}(a-k) I_{ka}^\circ \partial_k\phi(h)
       +O\left(m_i\|D^2\phi\|_\infty\sum_{k\ne a} I_{ka}^\circ\right).
 \tag{Area}
$$
Aquí y en lo que sigue se admite dependencia de las constantes en el número de destinos. Para obtener el resto se integra el gradiente de $\phi$ por el segmento entre ambos valores a cada $z$. Cada valor está a distancia en norma sup a lo sumo $m_i$ de $h$. No se pagan errores en ausencia de área.

## 4. Los extremos y la ley con el peso de una unidad

En el presente $\sum_i\mathcal P_a(h,h^i-h)$ es
$$
                    \int_0^{f_a}\phi(h+w\mathbf e_a)\,dw .
$$
En el extremo $-T$, su esperanza tiende a $v\mathbb E\phi(h)$. En efecto, en la comparación con $\phi(h)\sum_i(h^i_a-h_a)$ se resta la constante $(h^i_a-h_a-w)^+$ a todos los argumentos de la función y se usa (DosDestinosMarca) junto con (MomentosCorte) por interpolación. Para el término restante se aplica §9.2 de [predicción del bit](../prediccion_bit.md) a $\phi-\mathbb E\phi$, aproximando en segunda norma por los relojes recientes. La esperanza del costo total de las marcas es $v$ a todo corte por (IntercambiarMarca) con potencial lineal. Los destinos se mantienen fijos al hacer $T\to\infty$. Las integrales de los errores en (Area) están acotadas por (Peso). Así,
$$
 \mathbb E\int_0^{f_a}\phi(h+w\mathbf e_a)\,dw-v\mathbb E\phi(h)
 =\sum_{k\ne a}\operatorname{sgn}(a-k)\int I_{ka}^\circ\,\partial_k\phi(h)\,d\lambda
     +O_K(\|D^2\phi\|_\infty).
 \tag{FlujoVarios}
$$
La $h$ en la derecha es la del ambiente sin las inserciones. Para $\phi$ Lipschitz, el módulo del lado izquierdo es a lo sumo $C_K\operatorname{Lip}(\phi)$ por las áreas absolutas.

Fijamos $a<b$ y tomamos ahora $\mathcal P_{b\setminus a}$. El extremo inicial tiende a cero en esperanza por (DosDestinosMarca), Hölder y (MomentosCorte). El final es la misma integral que para $\mathcal P_b$. En las fórmulas de §3 ancladas ahora en $b$, los indicadores de inactividad de $a$ son
$$
 \mathbf1_{\{X_a\le -z\}}\ (z<0),\qquad
 \mathbf1_{\{d_a\le d_b-z\}}\ (z>0)
 \quad\text{en el primer camino},\qquad
 \mathbf1_{\{X_a+d_a\le d_b-z\}}
 \quad\text{en el segundo}.
$$
Si $d_b<d_a$ no hay tramo negativo porque $X_b=0$. Si $X_a=0$ y $d_b\ge d_a$ los indicadores también coinciden. En general su diferencia integrada es $B_{ab}$, por (IntercambiarMarca) con potencial $(A_b-A_a)^+$ o por las tres longitudes anteriores. Su diferencia absoluta integrada es a lo sumo $2m_i\mathbf1_{\{X_a>0,\,d_b>d_a\}}$. Cuando los indicadores coinciden, basta para la diferencia de las funciones la cota de áreas de §3 anclada en $b$. Cuando difieren se puede reemplazar la función por $\phi(h)$ a costo $m_i\operatorname{Lip}(\phi)$ por unidad de longitud. Por (Peso) y la cota Lipschitz para $\mathcal P_b$ resulta
$$
 \boxed{\displaystyle
  \left|\int B_{ab}\phi(h)\,d\lambda-v\mathbb E\phi(h)\right|
                  \le C_K\operatorname{Lip}(\phi).}
 \tag{UnidadTest}
$$
Para una función Lipschitz no acotada se justifica primero la integrabilidad ponderada aplicando el argumento a $|\phi|\wedge l$ y pasando al límite monótono, y luego se trunca con signo. En particular, contra funciones de las alturas centradas en unidades de $\sqrt n$ con norma Lipschitz fija, la ley de la lista con peso $B_{ab}/v$ difiere de la ordinaria por $O_K(n^{-1/2})$ en cada uno de esos tests. No se ha demostrado esta sustitución para $D_{ab}$.

## 5. Control de los pesos vistos por el perfil macroscópico

Para un entero $n$ sea $B_n$ el perfil de la consigna, anclado en cero e interpolado, con el **signo de las alturas**. Elegimos en $C_{\rm loc}$ la métrica acotada usual de suma de supremos truncados a uno en $[-l,l]$ con pesos $2^{-l}$, $l\ge1$. Para $0\le F\le1$ Lipschitz, uniformemente en $a<b$ y $n$, y $l$ entero suficientemente grande, se cumple
$$
 \int I_{ab}F(B_n)\,d\lambda
 \le C_K l^{90000}\big(\mathbb E F(B_n)+ n^{-1/2}\operatorname{Lip}(F)\big)
                    +C_{K,q}l^{-q}
 \qquad(q>0).
 \tag{PerfilPeso}
$$
La constante enorme de la potencia es inofensiva aquí.

**Justificación.** Se restringe primero el corte a $[-N,0)$, $N$ finito arbitrario. Por (Peso) podemos pagar $O_{K,q}(l^{-q})$ cuando $m_i>l$. Para el resto, por §1, basta multiplicar por $l^2$ la medida de las aristas estrictas con déficit $\le l$, ponderada por $F(B_n)$. Usamos la prueba de (AristaCercana) §§81.1–81.8 con $z=l$, $r=r_0\lceil 1+l\rceil$ y sus mismos parámetros $P,W,Z,L,S$. Ya se sabe $A\le C_K$ en §81.1, por lo que todos los errores de esa prueba siguen siendo $O_{K,q}(l^{-q})$ para cada $q$, aun al multiplicarlos por potencias fijas.

En (AcercarArista) no hay una inclusión para los relojes originales. Seguimos la **adición** de §81.2 para cada arista. En el éxito, fuera de los errores integrados, se cumplen (RestriccionesArista) en el ambiente aumentado, la densidad $D_+$ allí es a lo sumo dos y en el corte las alturas de toda la recta difieren de las originales en a lo sumo $C P^2$. Esta última afirmación usa la propagación hasta distancia $W$ de §81.2 y la comparación con la vertical dentro de esa ventana. Hacia tiempo cero los mismos relojes preservan esta cota por contracción en norma sup. Las anclas se toman antes de las adiciones y después se reancla en la fila cero. Por tanto se puede cambiar $F$ al perfil aumentado con error a lo sumo $2CP^2 n^{-1/2}\operatorname{Lip}(F)$ por prueba. El costo integrado de esta diferencia se multiplica a lo sumo por $C(1+l)^{30000}$ por (AristaCercana). El éxito de cobro de al menos $6r$ tiene probabilidad condicional $\ge3/4$ antes de descontar los errores, por lo que el cálculo de §81.2 da el mayorante
$$
 C\mu(\mathbf1_E F(B_n))
 + C_K(1+l)^{30000}P^2 n^{-1/2}\operatorname{Lip}(F)+O_{K,q}(l^{-q})
$$
en la notación $\mu,E$ de esa prueba. Al volver a la ley ordinaria se utiliza la densidad acotada también para $F$. En §81.4, (ExteriorArista) sólo es una comparación de masas. Para conservar $F$ hacemos lo siguiente. La versión sin peso ya da $\mu(E)\le C_K S Z^2+O_{K,q}(l^{-q})$ por §§81.4–81.8. En el cálculo de Mecke, para cada lista fija $\pi$ acoplamos el fondo ordinario y el aumentado como en (AumentoExterior). Denotamos por $F_0,F_+$ las pruebas de los ambientes completos reintegrando en ambos los puntos de la lista. Usamos que si $D_\pi$ ocurre tras la adición ya ocurría antes. Así
$$
 \mathbb E_+[\mathbf1_{D_\pi} F]
 \le \mathbb E[\mathbf1_{D_\pi\cap Q_\pi^c} F_0]
    +C e^{-kZ}\mathbb P(D_\pi)
    +\mathbb E[\mathbf1_{D_\pi}|F_+-F_0|].
$$
El miembro izquierdo reintegrado vale el peso con la densidad $\mathcal Z_\chi$ y se minora por $\mu(\mathbf1_E F)/2$ menos errores como en §81.4, usando la concentración de conteos de cajas y listas regulares.

Para estimar la última diferencia se pueden generar los puntos auxiliares en toda $\mathcal B$, independiente del fondo, y usar sólo los que caen en $\mathcal R_\pi$. Tras reintegrar con $D_\pi$, la modificación se domina por la que añade **todos** los auxiliares a la configuración completa. El soporte inicial de las adiciones está a distancia $\le2S$ de $i$ en una losa de duración $S$. Fuera de errores rápidos bajo $E$ la variación de todas las alturas en el corte es $\le CS^2$. En efecto, en los relojes aumentados de tasa a lo sumo dos se excluyen avances de $8S$ desde la banda y más de $40S$ cobros hacia cualquier destino a distancia $\le10S$, mediante la cadena de primeras llegadas y la cuenta de palabras de §81.2. Los gradientes al principio de la losa se acotan por $S$ en radio $60S$. Las primeras exclusiones son pruebas recientes y la última es (GradienteEstricto), todas aplicadas con $D_i\le Z$ en el ambiente ordinario de §81.1. Se compara con la vertical y se usa la contracción hasta cero. El costo integrado de la diferencia es a lo sumo $C S^2 n^{-1/2}\operatorname{Lip}(F)\mu(E)$ más errores de todo orden. Así se obtiene la comparación ponderada con $Q_\chi^c$ sin descartar $Q_\chi$ por una supuesta rareza.

Los fallos de §§81.5–81.6 sí cuestan los mismos errores porque $F\le1$. El conteo de §81.8 para los restantes cortes tiene cota **por realización** $CSZ^2\le C_K(1+l)^{28960}$. Ahora $F(B_n)$ es el mismo en todos esos cortes de una realización. Si intervienen auxiliares, los cortes buenos están contenidos en la condición necesaria de aumento de alguno de los dos máximos, expresada en el ambiente ordinario. Por tanto el primer término se acota por $C_K(1+l)^{28960}\mathbb E F(B_n)$ más errores. Multiplicar por $l^2$, usar $P=r^{20}$, $S=O_K(l^{28800})$, $l^2 S^3Z^2=O_K(l^{86562})$ y quitar el horizonte demuestra (PerfilPeso).

## 6. Un núcleo en cada límite de perfiles

Sean $\rho_n\to\rho$ en $K$ y $B_n\Rightarrow B_*$ en una subsucesión. Usamos $\mathbb P_*$ para la ley del perfil límite. Tras otra extracción existe un núcleo simétrico $\mathcal K(x,y,B_*)$, definido casi por doquier en $dx\,dy\,\mathbb P_*$, con las siguientes propiedades, donde $v,c$ corresponden a $\rho$.

1. Sus normas $L^p(\mathbb P_*)$ son esencialmente acotadas en $(x,y)$ por constantes $C_{K,p}$ para todo $p<\infty$.
2. Casi por doquier respecto del producto de Lebesgue y $\mathbb P_*$ se cumple
$$
 \mathcal K(x,y)\ge v/2,\qquad
 \mathcal K(x,y)+\mathcal K(y,z)-\mathcal K(x,z)\ge v/2 \quad(x<y<z).
 \tag{Nucleo}
$$
3. Para cualquier número fijo $m$ de puntos $x=(x_1,\ldots,x_m)$ y función $G$ de clase $C^2$ en las alturas, invariante por suma de constantes, acotada y con derivadas acotadas hasta orden dos, se cumple en distribuciones en $\mathbb R^m$, con $Z=(B_*(x_j))_{j\le m}$,
$$
 \boxed{\displaystyle
 c\,\partial_{x_i}\mathbb E_*G(Z)
 =\sum_{j\ne i}\operatorname{sgn}(x_j-x_i)\,
                \mathbb E_*[\mathcal K(x_i,x_j)\,\partial_{ij} G(Z)].}
 \tag{Derivar}
$$
En particular la esperanza es localmente Lipschitz en las posiciones. La orientación de (Derivar) usa $\eta_i=h_{i-1}-h_i$.

**Extracción.** Para $x<y$ tomamos la medida
$$
 dx\,dy\int I_{\lfloor nx\rfloor,\lfloor ny\rfloor}
                      \,\delta_{B_n}\,d\lambda ,
$$
asignando peso cero a índices coincidentes. Trabajamos en cuadrados compactos simetrizando y después por diagonal. Las masas espaciales están dominadas por $C_K dx\,dy$. Para la tensión en perfiles, a cada radio $\delta>0$ y tolerancia $\epsilon>0$ se toma primero $l$ grande en (PerfilPeso). Por tensión ordinaria hay un compacto $C$ con $\mathbb P(B_n\notin C)$ tan pequeña como se quiera, uniformemente. Aplicar (PerfilPeso) a $\min(1,\operatorname{dist}(\cdot,C)/\delta)$ hace la masa fuera del $\delta$-entorno menor que $\epsilon$ para $n$ grande. Los primeros índices se tratan ampliando $C$. Se intersectan entornos cerrados de radios tendiendo a cero y tolerancias sumables para obtener un compacto por completitud y acotación total.

En el límite, al probar (PerfilPeso) también contra una función continua no negativa en $(x,y)$, resulta para las medidas condicionales sin normalizar $\nu_{x,y}$ respecto de $dx\,dy$
$$
 \nu_{x,y}(E)\le C_K l^{90000}\mathbb P_*(E)+ C_{K,q}l^{-q}.
$$
Para precisar la simultaneidad, se puede empezar por una base numerable de abiertos y sus uniones finitas, aproximando sus indicadores desde abajo por funciones Lipschitz. Se pasa a todos los abiertos, después a los borelianos por regularidad exterior. Basta tomar $q,l$ enteros. Así existe la densidad conjunta $\mathcal K$ y la última cota con $E=\{\mathcal K>2C_K l^{90000}\}$ implica los momentos anunciados. Para $B_{ab}$ la extracción análoga da la densidad constante $v$ por (UnidadTest) aplicado a tests cilíndricos Lipschitz, con tensión por $B_{ab}\le 2 I_{ab}$. El límite para $D_{ab}$ tiene pues densidad $\mathcal K-v/2$. Al integrar (Triangulo) contra un test continuo no negativo de tres posiciones ordenadas y del perfil se obtiene (Nucleo), pues las medidas para cada pareja se extienden por Lebesgue en la posición restante. Las diagonales tienen masa nula.

No se afirma regularidad de $\mathcal K$ en puntos prescritos, ni que sea constante. El paso del flujo a (Derivar) se detalla a continuación.


## 7. Derivada respecto de una posición

Fijamos $0<\delta<1$, $l=\lfloor \delta n\rfloor$ y $a_j=\lfloor nx_j\rfloor$. Con $Z_k=h_k+\rho_n k$ escribimos
$$
 Q_j=\frac1{l\sqrt n}\sum_{k\in A_j} Z_k,\qquad A_j=(a_j,a_j+l]\cap\mathbb Z .
$$
Se pueden anclar todos los $Z_k$ restando $h_0$. Las funciones que usamos no dependen del ancla. Al mover $a_i$ una unidad, la diferencia de $Q_i$ es $-Y(A_i+1)/(l\sqrt n)$, con $Y$ la suma centrada de gradientes. Por Taylor y (EspP), $n$ veces la diferencia esperada de $G(Q)$ es
$$
 -\frac{\sqrt n}{l}\mathbb E[Y(A_i)\partial_iG(Q)]+o(1)
 \tag{Malla}
$$
a $\delta$ fijo, uniformemente en los puntos. El error del cambio de bloque cuesta $O_K(\sqrt n/l)$ y el cuadrático $O_K(1/l)$.

Para el argumento con el generador empezamos con $G$ suave, con derivadas acotadas hasta orden tres. Para $A=A_i$, $X(A)=\sum_{k\in A}(f_k-v(\rho_n))$ y $\phi=\partial_iG(Q)$ se tiene
$$
 \mathbb E[(X(A)-v'(\rho_n)Y(A))\phi]=o(\sqrt n).
 \tag{Reemplazo}
$$
En efecto por [varianza](varianza.md) §5.3 la primitiva temporal $R_A$ de la primera variable tiene norma dos a lo sumo $C_K l^{4/3}$ hasta tiempo $l$. La derivada $\mathcal L Q_j$ con ancla fija en el tiempo es $v(\rho_n)/\sqrt n+X(A_j)/(l\sqrt n)$. La parte común se cancela al calcular $\mathcal L\phi$. El resto de Taylor para las marcas tiene norma dos a lo sumo $C/(ln)$ sumando las normas de los $f_k^2/(l^2 n)$ con multiplicidades. Por (Transporte)
$$
 \|\mathcal L\phi\|_2\le C_{K,G,m,\epsilon}
                 \big(l^{-1/2+\epsilon} n^{-1/2}+1/(ln)\big).
$$
Integrando el producto $R_A\phi$ hasta $l$ y dividiendo por $l$ el costo es $O_{\delta,K,G,m,\epsilon}(n^{1/3+\epsilon})$ como en [varianza](varianza.md) §4. Se toma $\epsilon<1/6$.

Para aplicar (FlujoVarios) a $\phi$ con $a\in A_i$, aunque ahora haya muchos destinos, la suma de las cotas de las derivadas primeras en las alturas es $O_{m,G}(1/\sqrt n)$ y la de las segundas es $O_{m,G}(1/n)$. Para cada fila $k$ la suma de sus segundas derivadas en valor absoluto está acotada por $C_{m,G}\sum_j\mathbf1_{k\in A_j}/(ln)$. Se usa esta cota para el término correspondiente a $I_{ka}^\circ$ en la prueba de (Area), y (Peso) para cada pareja. Es decir, se integra primero en el segmento en cada coordenada y se suman las cotas, sin introducir un factor por el número de filas. El resto es $O_{m,G,K}(1/n)$ por $a$. En el extremo terminal cambiar $\phi(h+w\mathbf e_a)$ por $\phi(h)$ cuesta $O_{m,G,K}(1/(l\sqrt n))$ en media.

Se escribe $\mathscr I_{ak}=\int_{-\infty}^0\sum_p I_{ak}^\circ(u,p)\,du$ en el ambiente ordinario, para $a\ne k$, y cero en la diagonal. Por (Peso) existe en primera norma. Así (Malla) multiplicada por $v'(\rho_n)$ queda
$$
 \sum_{j\ne i}\frac1{l^2}
 \sum_{a\in A_i,\ k\in A_j}
 \operatorname{sgn}(k-a)\mathbb E[\mathscr I_{ak}\partial_{ij}G(Q)]+o(1)
$$
para la variación de $G$ en (Malla). Se anuló exactamente la suma con $j=i$ por antisimetría.

Para pasar a distribuciones se integra contra una función suave de soporte compacto de $x$. El lado izquierdo converge por sumación por partes a la derivada de la esperanza para las medias de $B_*$ sobre $[x_j,x_j+\delta]$. En el derecho se usan dos variables de Lebesgue auxiliares $s,t$ en las celdas de las sumas sobre $a,k$, con la medida de §6 sobre $s,t,B_n$. Los indicadores de ventana convergen fuera de sus fronteras y de las diagonales, nulas por la dominación espacial. Sobre compactos de perfiles las medias discretas convergen uniformemente a las continuas. El límite del factor con signo es por ello el promedio de $\operatorname{sgn}(t-s)\mathcal K(s,t)$ en el rectángulo $[x_i,x_i+\delta]\times[x_j,x_j+\delta]$, dentro de la esperanza con $\partial_{ij}G$. Al hacer $\delta\downarrow0$ esos promedios convergen en $L^1_{\rm loc}(dx_i\,dx_j\,\mathbb P_*)$ a su integrando por continuidad de traslaciones en $L^1$. La continuidad del perfil, las cotas de momentos y la aproximación por convolución para $G$ de clase $C^2$ concluyen.

**Versión para campos de pruebas.** La cuenta anterior calcula separadamente cada derivada espacial. Una formulación más flexible para funciones $\psi_i$ de clase $C_b^2$ invariantes por constantes es
$$
 c\,\mathbb E_*\big[\psi_i(Z)\, d_{x_i}B_*(x_i)\big]
  =\sum_{j\ne i}\operatorname{sgn}(x_j-x_i)\mathbb E_*[\mathcal K(x_i,x_j)
                      \partial_j\psi_i(Z)]\,dx_i .
 \tag{Campo}
$$
Aquí el miembro izquierdo se define mediante las medias de ventana de §7 y su derivada espacial ordinaria antes de tomar el límite en distribuciones. Cuando $\psi_i=\partial_i G_i$ con $G_i$ también invariante por constantes se interpreta como $c\,\partial_{x_i}\mathbb E_*G_i(Z)$ en distribuciones de todas las posiciones, o para casi todas las elecciones de las demás posiciones. No se usa una integral estocástica respecto de $B_*$. Para esta última interpretación basta también que $G_i$ tenga crecimiento a lo sumo lineal y derivadas de órdenes uno y dos acotadas, por (EspP) en el paso al límite.


En particular para $\delta>0$ fijo menor que uno se tiene, **incluso en puntos prescritos**, con $Q_\delta(s)=\delta^{-1}\int_s^{s+\delta}B_*(t)\,dt$,
$$
 \begin{aligned}
 A(s,t)&=\operatorname{sgn}(t-s)\mathcal K(s,t),\\
 A_\delta(s,t)&=\delta^{-2}\int_s^{s+\delta}\int_t^{t+\delta}A(u,w)\,dw\,du,\\
 c\,\mathbb E_*[\psi(Q_\delta(x_1),\ldots,Q_\delta(x_m)) Q'_\delta(x_i)]
 &=\sum_j\mathbb E_*[A_\delta(x_i,x_j)
              \partial_j\psi(Q_\delta(x_1),\ldots,Q_\delta(x_m))].
 \end{aligned}
 \tag{CampoSuave}
$$
Basta $\psi$ suave y acotada, invariante por constantes, con derivadas acotadas hasta orden dos. Para verlo se reemplaza $\partial_iG$ por $\psi$ en (Reemplazo) y en el cálculo posterior. El miembro izquierdo se obtiene directamente porque $-\sqrt n Y(A_i)/l$ tiende conjuntamente al cociente de incrementos $Q'_\delta(x_i)$ y está acotado en segunda norma para $\delta$ fijo. En el miembro derecho ya no se necesita integrar en las posiciones $x$. Las discontinuidades en las dos variables auxiliares de integración están en las fronteras de rectángulos fijos y en la diagonal, de masa límite nula. Vale también para posiciones repetidas.

## 8. Una consecuencia marginal

Para $t>0$ y $\varphi$ convexa suave con derivadas primera y segunda acotadas,
$$
 \frac d{dt}\mathbb E_*\varphi(B_*(t))\ge
                 \frac v{2c}\mathbb E_*\varphi''(B_*(t))
 \quad\text{en distribuciones}.
$$
En efecto se aplica (Derivar) a la segunda posición de $\varphi(Z_2-Z_1)$ y se usa (Nucleo) y la estacionariedad de los incrementos. Integrar primero contra un test de la primera posición de integral uno evita evaluar el núcleo en cero. Aplicando la desigualdad a la convolución de $\varphi$ con el calor de varianza $(t_0-t)v/c$ entre cero y $t_0$ se concluye
$$
           \mathbb E_*\varphi(B_*(t_0))
              \ge \mathbb E\varphi(\sqrt{v t_0/c}\,N),\qquad N\sim N(0,1).
 \tag{OrdenConvexo}
$$
Para el test dependiente del tiempo se incluye la derivada explícita a ambos lados de la derivación inicial, o se aproxima por sumas finitas en el interior y se pasa por continuidad a los extremos. Se puede empezar con todas las derivadas acotadas a partir del primer orden y pasar por convolución. Las funciones $(x-u)^+$ se obtienen por aproximación. Al tener las dos variables la misma media se obtiene el orden convexo usual. En particular las colas en las dos direcciones son no acotadas y los momentos exponenciales dominan los gaussianos. Esto no implica una convolución independiente ni la igualdad de los momentos.

