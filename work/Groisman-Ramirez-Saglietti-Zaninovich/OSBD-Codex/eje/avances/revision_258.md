# Revisión adversarial de [258] · Contactos hasta una edad exponencial

**Dictamen favorable para (1), (2) y la comparación de §4 desde [257, (1)].** Revisé [258](258_exceso_uniforme_hasta_edades_exponenciales.md), SHA-256 f09865606dacfcd9990870e853af837f6f0a0633a8533f04b74c1821ef35763d. Hay que precisar la frase final sobre potencias mayores. El propio argumento permite algunas potencias mayores que $\kappa$ y no decide el caso de una potencia arbitraria. También conviene dejar explícito que (4) equivale al problema de $c\chi$ y que sólo (1) se extiende al término $B$ sin restarle $E$.

## 1. Entradas y orden de parámetros

Usé [254](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md), 5e8145f894c93269, [255](255_rareza_relativa_uniforme_para_gradientes_positivos.md), f770f6d51e20defc, y [256](256_amplificar_un_optimo_entrante_en_la_arista.md), 373005e0fdd0e632, en las versiones de sus [revisiones de contacto](revision_254.md), [rareza](revision_255.md) y [amplificación](revision_256.md). Tomo como entrada [257](257_losas_aptas_para_amplificar_y_comparadores_lejanos.md), dc4190d0722cda0d, con [dictamen independiente favorable](revision_257.md). Revisé su rango, el uso del error terminal y la uniformidad en el recorte que necesita [258].

En la recta de relojes unitarios se trabaja con la ley estacionaria ordinaria en un tiempo determinista. Todos los sitios de prueba se fijan antes de integrar las probabilidades. Los destinos $0,n$ en tiempo cero son deterministas. Se cuenta en la arista y se integra Lebesgue en $-N<u<0$. Es legítimo remontar la entrada antes de $-N$ y usar la unidad de relojes completa para cada cono, aun cuando $N<1$. Las alturas en la losa de una modificación se toman con la misma ancla previa. Los premios futuros conservan el valor $-\infty$ sin acceso. Por [208, (3)–(4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, $\rho=r(c)\sim-M$ está por debajo del auxiliar fijo de [255] para $M$ grande y $v(\rho)-1\sim1/M$.

La masa de contacto y la interpretación de la varianza usan el [tomo I de densidad fija](../../avances/objetivo_2/manuscrito_equilibrio.md), 2e10e3e000ea06df, caps. 3 §1, 14, 19 §1 y 21 §1. El [tomo III](../../avances/objetivo_2/manuscrito_forma.md), 1c082de9ff1a19bb, caps. 101–103, proporciona las identidades y el alcance interior de (CU) en la ley correspondiente. Se conservan los alcances de los dictámenes de [equilibrio](../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md), edcb723099e1a333, y [forma](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a. Esta revisión no sustituye a la auditoría integral de la línea superior. En concreto, ni la tasa de (VarLim) ni una tasa uniforme de coalescencia intervienen en el cierre de $A$.

Se fijan $d=210$, $0<\beta<\min(\beta_0,10^{-4})$, $\lambda_0=1$, $\kappa=\beta/100$, y $q=H=1$ en [257]. El supremo $A$ es el de [255, (3)] a $n,N,\rho$ fijos. Es finito de antemano por el volumen $N+N^2/2$ y $w\ge1$. Sólo al final resulta una cota común para todos los parámetros del enunciado.

## 2. Dos rangos de déficit y fallo terminal

Si $z>M^{1/20}$, se tiene
$$
 (1+N)^2 e^{-M^{\beta/20}}\le4\exp(2M^\kappa-M^{\beta/20})=o(1).
$$
En el otro rango, para todo entero $r_0\ge2$ fijo y después $M$ bastante grande, $r=r_0(1+z)\le M^{1/10}$. Con $S=r^{200}$, $\epsilon=1/r$, $K=r$, $m=4(z+1)$, la descomposición usada es
$$
 1\le {\bf1}_{\{k_i\le K\}}{\bf1}_{V_i(S,\epsilon)}
      +{\bf1}_{\{k_i>K\}}+{\bf1}_{V_i(S,\epsilon)^c}.
$$
Es el mismo $V_i$ en [256] y [257], con admisibilidad previa a la última unidad. En [256, (1)] el logaritmo de la razón elevada a $m$ es a lo sumo
$$
 m\left(3/r+(m+2)/S\right)=O(1),
$$
por $m\le2r$ y $-\log(1-x)\le2x$ en $0\le x\le1/2$. El prefactor es $O((r+1)r^{200}(z+1)^2)=O(r^{203})$, incluido $z=0$. El segundo término de la descomposición se paga con [255, (6)] y el último con [257, (1)].

Importa que los umbrales de [257] admitan **todos** los enteros $r$ entre una constante grande y $M^{1/10}$. Su §3 tiene $D_0\ge r^{196}$, $J=O_H(1+\log\log M)$ y $b_J\le C_H M^{3/10}(1+\log M)^{C_H}\le M^{1/2}$. El costo relativo en los niveles previos se suma con $4\beta<1/20$ y en la losa final se usa $400\beta<1/2$. No se necesita que $r$ crezca al mismo ritmo para todos los $z$.

El incremento terminal en [257, §3] se prueba para extremos deterministas dados $i,u,D_0$ en la entrada a $u-S$. El umbral $b_J D_J/2$ está por debajo de $(-\rho-M/8)D_J$ para $M$ grande, de modo que el fallo está en [257, (2)]. Se abandona el candidato salvo el acceso $P_i>-\infty$ y se conserva la independencia del futuro de $u$. Sumando sobre aristas y tiempos y luego sobre los $D_0$ se paga a lo sumo
$$
 4M^{20}(N+N^2/2)e^{-3M^H}\le C(1+N)^2 e^{-M^H}.
$$
No aparece factor de la distancia entre destinos. En [258] el costo con $H=1$ es $O(\exp(2M^\kappa-M))=o(1)$. No hay una nueva suma sobre $z$, ya que se va a tomar un supremo.

Así, en el rango bajo,
$$
 \frac{\mu_z(1)}{w(z)}\le
 C r_0^{203}+o(1)+(C e^{-br}+C/r) A.
$$
El coeficiente de $A$ no depende de $r_0$ salvo por $r$. Se elige primero $r_0$ para pagar los umbrales y dejar ese coeficiente $\le1/2$, y luego $M$ para todas las restricciones anteriores. Junto con el rango alto esto da $A\le C'+A/2$ y por tanto $A\le2C'$. Ningún paso usa una cota previa de $\chi$.

## 3. Soportes, colas y factor dos

Para evitar confusión con el parámetro $r$ de amplificación, escribo $r'=(d_b-d_a)^+$. Por I.3 §1 y la integralidad de las respuestas,
$$
 I=\int_0^{r'}\min(X_a,X_b+s)\,ds=D+B/2,\qquad
 \{I>0\}=\{X_a>0,\ d_b>d_a\}.
$$
En efecto en el segundo evento $X_a,r'\ge1$ y el tramo $0\le s\le1$ contribuye al menos $1/2$. La inclusión de $\{D>0\}$ puede ser estricta en términos algebraicos. Si $r'=1$, $X_a\ge1$ y $X_b=0$, quedan $D=0$ y $B=1$. En particular sería insuficiente usar sólo el soporte de $D$ al estimar $B$.

En todo el soporte de $I$, la estrictitud frente a $h^j$ en $a$ y la mejora del orden $ij$ en $b$ ya dan [254, (4)]. Se mantienen $P_i,Q_j$ finitos,
$$
 d_i(h(u))\le f_i,\qquad P_j-P_i\le f_i-2,\qquad
 1+Q_j-Q_i\ge d_b>d_a\ge1+P_j-P_i .
$$
Los precios cruzados ausentes dan las desigualdades en sentido extendido. Así vale $J_i$ y queda justificado $C_i(f_i)$ incluso si $f_i=1$. Además $r'\le f_i$, $X_a\le f_i$, de donde $B\le f_i$ y $D\le I\le f_i^2$.

Al restringir a $f_i+k_i=L$ se pasa al candidato a umbral **determinista** $L$. Para $L\ge4$ la alternativa de [258, §3] es válida aun si uno de los dos valores es exactamente $L/2$. Se aplica [255, (5)] con selector fijo $p_i(u)=i$ y edad cero, y (6) al cono de dos puntas. Se obtiene $C w(L)e^{-b'L}$ por clase. Para $L=1,2,3$ basta $\mu_L(1)$. Puesto que $\log w(L)=o(L)$, la conclusión precisa, reduciendo el exponente si hace falta, es
$$
 \sup_{n,N}\int (\mathbf1_{\{I>0\}}+I+B)\,e^{b(f_i+k_i)}\,d\lambda_N\le C
$$
en el rango de (1). En particular la cola de $D$ fuera de $f_i,k_i\le L$ es $\le C e^{-bL}$.

La parte acotada de $D$ admite [254, (3)] por positividad y restricción del dominio. La identidad de masa distingue los horizontes,
$$
 0\le\int(B-E)\,d\lambda_N\le\int(B-E)\,d\lambda=v-1 .
$$
El corrimiento temporal de la palabra en [254] puede salir de $(-N,0)$ por abajo. El mayorante sobre toda la semirrecta cubre esa salida. Con $L=\lfloor a\log M/\log\log M\rfloor$ se tiene $CL\log(CL)=(Ca+o(1))\log M$. Basta $0<a<1/(2C)$. Como $v-1\sim 1/M$, se obtiene (2). Finalmente,
$$
 0\le 2\int I\,d\lambda_N-\int E\,d\lambda_N
   =2\int D\,d\lambda_N+\int(B-E)\,d\lambda_N .
$$
El segundo sumando es $O(1/M)$ y el primero tiene el orden superior anunciado. Por Mecke e I.21 §1, la integral de $E$ es la probabilidad de coincidencia de orígenes en $-N$, con el desempate inferior compartido. La pequeñez de (2) corresponde a $D$. Para $B$ se controla el exceso sobre $E$, y para $2I$ el exceso sobre $E$.

## 4. Qué queda después del límite en la separación

A $c$ fijo y para cualquier $N=N(c)<\infty$, incluso mayor que el horizonte de [258], se tiene
$$
 \lim_{n\to\infty}\int I\,d\lambda_N=0 .
$$
En efecto $I>0$ exige $P_i,Q_{i+1}$ finitos, luego $i\le0$ e $i+1\in[n-Z_u,n]$, donde $Z_u$ tiene ley $\operatorname{Pois}(-u)$ por el cono desde el segundo destino. Hay a lo sumo $(Z_u-n+2)^+$ posibilidades. Las actividades de entrada a tiempo determinista son independientes de los precios futuros y $I\le f_i^2$ sobre el soporte indicado. Por tanto con $Z$ de ley $\operatorname{Pois}(N)$,
$$
 \int I\,d\lambda_N\le N\,\mathbb E_\rho[f_0^2]\,\mathbb E[(Z-n+2)^+]\longrightarrow0.
$$
Esto también cubre $D$ y, con factor dos, $B,E$. No se usó uniformidad de los orígenes en la pendiente.

Así el límite interior de (4) existe y, por [254, (1)–(2)], es exactamente
$$
 \lim_{n\to\infty}\int_{\{u<-N(c)\}}D\,d\lambda
    =\frac{c\chi(r(c))-v(r(c))}{2}.
$$
El criterio (4) es equivalente al límite buscado. La nueva cota de [258] proporciona uniformidad en separaciones y edades crecientes simultáneamente, pero en el límite con $c$ fijo toda la masa límite está en las edades descartadas. Si se invoca además I.21 (Estricta), el lado derecho es estrictamente positivo a cada $c$ fijo. Eso prueba la falta de conmutación para $D$ de los límites en $N$ y en $n$. No se transporta un minorante uniforme de I.21 al eje.

## 5. Corrección de alcance en la última frase

Interpretada para toda potencia $H>\kappa$, la afirmación de que (3) impide esa extensión es demasiado fuerte. Ya con el corte escrito, cualquier $H<\beta/20$ conserva $2M^H-M^{\beta/20}\to-\infty$. Más aún, se puede fijar primero $r_0$ como en §2 y cortar en $z_*=M^{1/10}/(2r_0)$. Para $z\le z_*$ se tiene $r_0(1+z)\le M^{1/10}$ para $M$ grande. Para $z>z_*$ basta
$$
 4\exp\big(2M^H-(2r_0)^{-\beta}M^{\beta/10}\big)=o(1)
                  \qquad (H<\beta/10).
$$
En estos rangos sigue alcanzando el parámetro terminal uno de [257]. Para cualquier potencia fija $H$ en la edad se puede controlar **sólo el error terminal** tomando en [257] una potencia estrictamente mayor. La estimación por volumen en el rango alto de déficit no permite sostener con este argumento todas las potencias arbitrariamente grandes. Ésa es la limitación que conviene enunciar, sin atribuir optimalidad al valor elegido de $\kappa$.
