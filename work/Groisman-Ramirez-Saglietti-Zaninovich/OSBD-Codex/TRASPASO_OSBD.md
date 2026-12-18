# OSBD a densidad fija · Traspaso de la investigación

**KPZ Universality · Santiago Saglietti · 12 de diciembre de 2026**

## Mensaje para pegar en el nuevo chat

> Quiero continuar la investigación de OSBD en el régimen $k-1\sim ct$, $0<c<1$, con el objetivo final de probar universalidad KPZ. Trabajá como colaborador de investigación en probabilidad y escribí en español. Leé TRASPASO_OSBD.md y PRIMER_PROBLEMA.md. Empezá por [I] §§10 y 13 y [A] §5. Usá MAPA.md para las dependencias.
>
> El objetivo inmediato es demostrar (Objetivo) de [I], bajo (CU), con la uniformidad en pendientes allí indicada. Intentá la vía temporal del primer desacuerdo en una fila. Verificá la reducción antes de usarla, controlá el sesgo de Palm y buscá una estimación que mejore el exponente disponible. No supongas independencia de los tiempos entre discrepancias ni la cota cúbica que buscamos.
>
> Avanzá hasta obtener una prueba o aislar un obstáculo matemático preciso. Si encontrás una laguna previa, localizala por nota y rótulo, intentá repararla y explicá qué conclusiones sobreviven. Dejá un desarrollo autocontenido de los pasos nuevos en Markdown y actualizá el registro de investigación, distinguiendo resultados, hipótesis y conjeturas.

## 1. Cuál es el problema

La línea actual estudia **deposición balística unilateral**, OSBD, a distancia proporcional al tiempo. La línea anterior sobre $k=t^a$ y comparación con Poisson LPP cerca del eje queda como antecedente. Un resultado para todo $a<1$ con constantes dependientes de $a$ no cubre por sí solo $k=\Theta(t)$.

La meta de largo plazo incluye fluctuaciones de altura a escala $t^{1/3}$, desplazamientos transversales a escala $t^{2/3}$, ley de un punto para la semilla y convergencia del campo al *directed landscape*, con centrado y constantes del propio modelo. El problema inmediato es una **cota superior** de presión. Aunque se probara, quedarían la regularidad de la forma, la no degeneración y la identificación de las leyes límite en el alcance que corresponda.

Las letras [A]–[I] identifican nueve notas de trabajo. [I] es la más reciente. Los resultados que se atribuyen a ellas tienen argumentos escritos que deben revisarse al utilizarlos. Este documento transmite el estado de trabajo del proyecto. No certifica una revisión independiente de todas las demostraciones.

## 2. Modelo y convenciones

En cada fila $i\in\mathbb Z$ hay un proceso de Poisson de tasa uno. Los procesos son independientes. Una marca en $i$ actualiza sólo esa altura mediante

$$
 h_i\longleftarrow 1+\max(h_i,h_{i-1}).
$$

Escribimos $\eta_i=h_{i-1}-h_i$ y $f(x)=1+x^+$. El reloj en $i$ mueve $f(\eta_i)$ unidades de $\eta_i$ a $\eta_{i+1}$. La semilla parte de altura cero en la fila cero y $-\infty$ fuera. Su premio en la fila $n$ al tiempo $t$ es $H(t,n)$. Para momentos ordinarios usamos $H^+$, que vale cero cuando falta acceso. En exponenciales con $b>0$ la convención es $e^{b(-\infty)}=0$.

El desplazamiento físico es $n=k-1$. A veces [H] e [I] lo llaman $m$. En el estudio de familias disjuntas, $k$ también puede designar la cantidad de caminos. En la sección 10.2 de [I] cuenta unidades de discrepancia.

Para entrada lineal $h_i(0)=-ri$, sea $W_t(r)$ la altura en cero. Las funciones principales son

$$
\begin{aligned}
 v(r)&=\lim_{t\to\infty} t^{-1}\mathbb E W_t(r),&
 g(c)&=\min_r\{v(r)-cr\},\\
 P(b,r)&=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{bW_t(r)},&
 \Delta_b(r)&=P(b,r)-bv(r),\\
 L_c(b)&=\lim_{t\to\infty,\ n/t\to c}t^{-1}\log\mathbb E e^{bH(t,n)}
        =\min_r\{P(b,r)-bcr\}.
\end{aligned}
$$

$\mu_r$ denota el equilibrio de gradientes de densidad espacial determinista $r$ y primer momento finito en las pendientes donde se dispone de él. Su corriente media es $v(r)$. Para comparar pendientes se emplea el acoplamiento ordenado por **los mismos relojes del pasado y del futuro**. Las dos réplicas independientes de [G] y los dos futuros de [H] son experimentos distintos.

## 3. Hipótesis y balance

**(CU)** se supone en un intervalo abierto de pendientes. Allí $v$ es diferenciable y $0<v'<1$. Para cada compacto interior hay constantes positivas $\kappa,K$ tales que

$$
 \kappa\le \frac{v'(s)-v'(r)}{s-r}\le K,\qquad s\ne r.
$$

El contacto (Q) o (QF) sólo pide $\kappa u^2\le v(\rho+u)-v(\rho)-cu\le Ku^2$ cerca de una pendiente con $0<c<1$. El desarrollo (Taylor) de [G] pide un segundo orden con coeficiente positivo. Cuidar la diferencia entre estas condiciones. La demostración de (CU) para el modelo sigue pendiente.

| Resultado | Estado en las notas |
|---|---|
| $0\le\Delta_b(r)\le Cb^2$ en compactos | [B] §§1–2. Es el control básico. |
| $\Delta_b(\rho)\le C b^2/\log(1/b)$ | [E] §4 bajo la condición geométrica indicada allí, en particular con contacto bilateral. |
| $\Delta_b(r)\le Cb^{p_0}$ para algún $2<p_0<3$ | [G] (Pol), bajo (CU), localmente uniforme. El exponente puede depender del compacto y no es explícito. |
| $\Delta_b(r)=O(b^3)$ | Objetivo abierto incluso trabajando bajo (CU). [F], [H] e [I] dan criterios. |
| $\Delta_b(\rho)\sim\chi^2v''(\rho)b^3/24$ | [E] §10 bajo hipótesis adicionales, entre ellas (BEu), límite browniano espacial con varianza $\chi>0$ y segundo orden positivo. |
| Ley Tracy–Widom GUE | [I] (TWAcc) la identifica para el **número de líneas accesibles**. La ley de la altura de OSBD a densidad fija queda abierta. |

Con $p=p_0$ en [G], para todo $q\ge1$ finito, las cotas de fluctuación disponibles tienen órdenes $t^{1/p}$ para la altura centrada, $n^{2/(p+1)}$ para las sumas espaciales ordinarias centradas y $t^{(p+1)/(2p)}$ para el radio de los tubos. Consultar las condiciones sobre direcciones y extremos de cada enunciado.

## 4. La reducción que conviene retomar

Sea $\delta>0$ y acoplemos $\eta^{\rho+\delta}\ge\eta^\rho$ como antes. Observamos el sistema en un instante estacionario desde **un sitio fijo**, sin sesgar por la presencia de discrepancias. Definimos

$$
 L_i=\eta_i^{\rho+\delta}-\eta_i^\rho,\qquad
 J_\delta=\inf\{j\ge1:L_j>0\},\qquad \mathbb E L_i=\delta.
$$

Aquí $L_i$ cuenta unidades y es distinto de la presión puntual $L_c(b)$. Para $2<p\le3$ escribimos $\gamma=(p+1)/(p-1)$. Bajo (CU), [I] §10, (Vacio), propone la equivalencia localmente uniforme

$$
\begin{aligned}
 \Delta_b(\rho)=O(b^p)
 &\iff \{\delta^\gamma J_\delta\}_{\delta\downarrow0}\ \text{es ajustada}\\
 &\iff \mathbb P(J_\delta>n)\le C\exp(-c_1 n\delta^\gamma).
\end{aligned}
$$

La dirección de presión a cola usa las dos marginales en [F] (EspP). La recíproca usa la segunda línea y una selección de escalas en las que falla la presión. El mapa detalla esa cadena. Por [G] se cuenta con un exponente $2<\gamma_0=(p_0+1)/(p_0-1)<3$. **Queremos $\gamma=2$.** La existencia de una potencia superior a dos en la presión no permite elegir $p_0$ arbitrariamente próximo a tres.

El blanco exacto es, para cada compacto interior $K_0$,

$$
 \lim_{A\to\infty}\limsup_{\delta\downarrow0}\sup_{\rho\in K_0}
 \mathbb P\!\left(J_\delta>\lfloor A/\delta^2\rfloor\right)=0.
 \tag{Objetivo}
$$

[I] (UnVacio) admite un error fijo suficientemente pequeño, elegido antes de $A$. La pendiente de las escalas de contradicción varía. Una cota sólo puntual para una $\rho$ prefijada no justifica ese paso. El argumento tampoco demuestra que el orden típico de $J_\delta$ sea exactamente $\delta^{-2}$.

## 5. Tres formulaciones para trabajar

1. **Una fila.** Si $I^r(t)=h_0^r(t)-h_0^r(0)$ y $\mathcal T_\delta=\inf\{t>0:I^{\rho+\delta}(t)>I^\rho(t)\}$, basta el ajuste de $\delta^2\mathcal T_\delta$ por [I] (TiempoV). Para $J^-=\inf\{n\ge1:\sum_{i=-n+1}^0L_i>0\}$, [I] (PrimV) da $v'(\rho)\mathcal T_\delta/J^-\to1$ en $L^q$, $1\le q<\infty$, usando la potencia ya disponible. $J^-$ y $J_\delta$ coinciden en ley por traslación.
2. **Intervalos espaciales.** Si $Z_i=\mathbf1_{\{L_i>0\}}$, $\lambda_\delta=\mathbb E Z_0$ y $g_+$ es la distancia al siguiente sitio ocupado bajo la ley condicionada en $Z_0=1$, [I] (Retorno) da $\mathbb P(J_\delta>n)=\lambda_\delta\mathbb E_+(g_+-n)^+$. Basta que $\mathbb E_+g_+^2/\mathbb E_+g_+=O(\delta^{-2})$. La frecuencia $\lambda_\delta\le\delta$ sola no controla los intervalos largos.
3. **Segunda línea.** Para la espera $Q_0^\delta=\sup_{n\ge0}(-\sum_{j=1}^n S_j^\delta)$ de [I], basta el ajuste de $\delta Q_0^\delta$. $S_j^\sigma$ aquí es el gradiente de la segunda línea con media $\sigma$. En [F] y [G], $S_n$ suele denotar la suma de los primeros $n$ gradientes ordinarios. [I] (UnCov) da como alternativa una cota inferior uniforme para $\operatorname{Cov}(S_{i+1}^\delta,Q_{i+1}^\delta)$.

## 6. Qué evitar en la continuación

- [D] descarta las versiones de (C1), (CI) y (CPo) usadas en [B] y [C]. Todavía se pueden investigar covarianzas a campo cero. La analiticidad para $b>0$ no da uniformidad cuando $b\downarrow0$.
- El punto fijo temporal de [A] §5 conserva memoria. Las marcas independientes de Poisson no vuelven independientes las esperas observadas. El resultado de Burke de [A] §6 corresponde a otra regla de marcas.
- En [I], (PalmQ) pondera por otra clase de discrepancias. (Retorno) condiciona en un sitio ocupado. (Vacio) usa un origen ordinario. Intercambiar estas leyes cambia la cantidad que se estima.
- El costo de separación de dos caminos $G_T$ y la espera estacionaria $Q^\delta$ son objetos relacionados pero distintos. [I] (FinLin) da un evento de pérdida cero con una cota inferior que decrece con el tiempo. [H] (DosDis) exige probabilidad alta permitiendo una pérdida de orden $T^{1/3}$.
- Evitar razonamientos circulares. En particular, bajo (CU), el ajuste difusivo de las sumas de gradientes o (BEu) ya tendrían la fuerza de la cota cúbica según [F].

**Primera lectura sugerida.** [I] §§1, 10 y 13, [A] §5 y la ficha PRIMER_PROBLEMA.md. Para comprobar la dirección difícil de (Vacio), abrir MAPA.md y consultar los rótulos allí indicados. El documento es utilizable como contexto breve por sí solo. Las pruebas completas están en el paquete.
