# Compatibilidad con el centro truncado de la caja de altura crítica

**13 de diciembre de 2026.** Se comparan los centrados de [25] y [59]. Las primeras dos secciones requieren de [25] sólo una definición. La sección 3 da consecuencias adicionales **bajo** [25, (2)], sin importar esa entrada a los teoremas del manuscrito general.

## 1. La misma cantidad de la etapa anterior

Con $R=\lfloor\ell^6\rfloor$, $\lambda/\ell$ en un compacto fijo de $(0,\infty)$, sea $v_*(\lambda)$ la función de [25, (1)]. Allí se usa el mínimo entre $\ell^{10}$ y el defecto de visitas obligatorias en $R$ filas y duración $R\lambda$, dividiendo la media por $R$. La inviabilidad da $\ell^{10}$ antes de dividir. Se usa la misma $\ell$ para todos los argumentos de la función. Definamos
$$
  w=2\lambda R^{2/3},\qquad
  \widehat d(\lambda)=\frac{R}{w}
       \big(v_*(\lambda+w/R)-v_*(\lambda)\big).
$$
Para todo $0<\gamma<1/500$ y toda elección $b_\lambda\in\partial^+g(\lambda)$,
$$
 \begin{split}
   |v_*(\lambda)-(\lambda+2\sqrt\lambda-g(\lambda))|
                  &\le C_\gamma\ell^{-7/2-\gamma},\\
   |\widehat d(\lambda)-(1+\lambda^{-1/2}-b_\lambda)|
                  &\le C_\gamma\ell^{-5/2-\gamma}.              \tag{1}
 \end{split}
$$

En efecto la ley conjunta del libre y de la mejor cadena que visita **todas** las filas en la orientación de [22, §1] en una caja determinista coincide con la ley usada en [67, §1]. Se puede invertir simultáneamente el orden de los tiempos y el de las filas, obteniéndose una biyección de cadenas, y no hay marcas en las puntas deterministas casi seguramente. Los dos lados en los tiempos de cruce sólo codifican a qué fila se asigna una marca. Este argumento no requiere que las representaciones del perfil semilla coincidan en puntas marcadas.

Para $V=R\lambda$ y $V=R\lambda+w$ la probabilidad de inviabilidad es $\le 2^R e^{-V/2}$ por [56, §2]. Además [56, (3)] da para el libre un segundo momento polinómico y
$$
       \mathbb E(L_R(0,V)-\ell^{10})_+
                                   =O_A(\ell^{-A})
$$
para todo $A$ porque $R+V=O(\ell^7)$. Por tanto $R v_*(V/R)$ difiere de $\mathcal D_R(V)$ de [67, §1] en $O_A(\ell^{-A})$. En la inviabilidad se usa Cauchy–Schwarz para la cota con $L_R+\ell^{10}$. En viabilidad basta el exceso del libre. Aplicando [67, (1)] y usando $s_R/R\asymp\ell^{-7/2}$ y $s_R/w\asymp\ell^{-5/2}$ se prueba (1). La suma de las cuentas de **todas** las filas sin orden no serviría para quitar el truncamiento, pues su media es de orden $\ell^{13}$.

## 2. Alcance de esa receta para las leyes

Para un campo en la notación de [59, (1)] se pueden tomar los dos coeficientes
$$
        \ell+2\sqrt\ell-v_*(\ell),\qquad
                    1+\ell^{-1/2}-\widehat d(\ell).
$$
Si $K\to\infty$ y $K\le\ell^{6+\xi}$ con $0\le\xi<3/1000$, las conclusiones de [59, (2)] valen con estos coeficientes. En efecto el cambio de centro sobre la escala de altura en un compacto es
$$
   O_{\gamma,\mathcal C}\left(K^{2/3}\ell^{-4-\gamma}
                                    +K^{1/3}\ell^{-2-\gamma}\right)
                        =o(1)
$$
eligiendo $2\xi/3<\gamma<1/500$. Para una altura sola se usa sólo el primer coeficiente. En particular, el centrado puntual de [26, (1)] sirve hasta todo $a<6003/7003$, incluido $a=6/7$. Para el campo se han tomado dos evaluaciones del centro antiguo en lugar de la pendiente explícita de [26, (3)]. Para exponentes mayores se puede cambiar la altura de calibración como en [67, (1)], o usar directamente [59] o [66, §5].

Aquí se comparan los centros de las **leyes**. La estimación de [26, (4)] sobre la diferencia de campos en los mismos relojes tiene un contenido distinto. La verificación anterior no la extiende al exponente crítico.

## 3. Consecuencias bajo las estimaciones anteriores del defecto

Supongamos ahora las dos estimaciones de desarrollo de [25, (2)], con sus constantes $\kappa,b_P$ y $p(\lambda)=(1+\sqrt\lambda)^{-2}$. Bajo estas hipótesis, para todo $\epsilon>0$ y $\lambda\to\infty$,
$$
 \begin{split}
    g(\lambda)
       &=\lambda+2\sqrt\lambda-\frac{\kappa}{\lambda}
          +\frac{b_P}{\lambda^{3/2}}
          +O_\epsilon(\lambda^{-11/6+\epsilon}),\\
    b_\lambda
       &=1+\lambda^{-1/2}
          +\frac{\kappa}{\sqrt\lambda(1+\sqrt\lambda)^3}
          +O_\epsilon(\lambda^{-5/2+\epsilon}).                 \tag{2}
 \end{split}
$$
La afirmación incluye todas las pendientes de apoyo. Se toma $\ell=\lambda$ para el valor de referencia y se usa (1) con esa $\ell$ fija en la segunda duración. La primera expansión es inmediata. Para la segunda, $w/R\asymp\ell^{-1}$ y $x=w/(R\ell)\asymp\ell^{-2}$. En [25, (2)] el error al aproximar la diferencia de $v_*$ por $\kappa p'(\lambda)w/R$ es
$$
       O_\epsilon(\ell^{-1+\epsilon}
                     (x^2+\ell^{-1/2}|x|+\ell^{-5/2}))
                                  =O_\epsilon(\ell^{-7/2+\epsilon}).
$$
Tras dividir por $w/R$ queda $O_\epsilon(\ell^{-5/2+\epsilon})$. Se usa (1) y $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$. En particular para $K\le\ell^{6-\delta}$, $\delta>0$ fijo, la pendiente explícita de [26, (3)] también difiere de la pendiente de apoyo en $o(s_K/w_K)$. Se usó la estimación anterior de variación de $v_*$ con $\ell$ común y no una derivación del error de la expansión escalar. Sin aquella estimación no se reclama (2) en esta nota.
## 4. Precisión con la nueva tasa

**13 de diciembre de 2026.** Los resultados de §§1–2 requieren sólo la definición del centro anterior de [25, (1)], la comparación de medias del libre y las visitas y la cota para el truncamiento. Ahora [72, §1 y §5] da [67, (1)] para cada $0<\gamma<1/2$. En consecuencia (1) de esta nota vale con ese rango de $\gamma$, sin usar [25, (2)]. En las dos líneas se obtiene, para cualquier $\epsilon>0$, respectivamente
$$
                  O_\epsilon(\ell^{-4+\epsilon}),\qquad
                  O_\epsilon(\ell^{-3+\epsilon}).
$$
Por el cálculo de §2 el centro de [26, (1)] sirve en la ley puntual y la receta de §2 con dos diferencias de medias en el campo siempre que
$$
               K\le \ell^{27/4-\delta}
                         \quad\text{para algún }\delta>0 .
$$
En efecto, con $0<\epsilon<\min(2\delta/3,1/4)$, el costo normalizado en cualquier compacto es
$$
   O_\epsilon\big(K^{2/3}\ell^{-9/2+\epsilon}
                          +K^{1/3}\ell^{-5/2+\epsilon}\big)
      =O_\epsilon\big(\ell^{-2\delta/3+\epsilon}
                           +\ell^{-1/4-\delta/3+\epsilon}\big).
$$
Se incluyen así todos los $a<27/31$ con $a>0$ para esta altura fija de calibración. El segundo coeficiente sigue siendo $1+\ell^{-1/2}-\widehat d(\ell)$, sin usar la estimación condicional de §3. El cálculo no da la comparación gráfica de [26, (4)] por encima de $6/7$.

Más generalmente se elige $R=\lfloor\ell^b\rfloor$ con $b>0$ fijo y truncamiento $\ell^{b+2}$ en lugar de $\ell^{10}$. Por el mismo argumento de §1 con $R+V=O(\ell^{b+1})$, la comparación de la media por fila con $v=a-g$ tiene error $O_\epsilon(\ell^{-2b/3+\epsilon})$ y la del cociente incremental de ese centro con $b(\lambda)-b_\lambda$ tiene error $O_\epsilon(\ell^{-1-b/3+\epsilon})$. En esta última expresión $b(\lambda)=1+\lambda^{-1/2}$. Tras normalizar a altura $K$, los dos errores son a lo sumo
$$
 C_\epsilon\ell^{-1/2+\epsilon}
                 \big((K/R)^{2/3}+(K/R)^{1/3}\big).
$$
Así basta calibrar a altura $R\ge K\ell^{-3/4+\delta}$ para concluir en el campo, cuando $K\le\ell^\nu$ con algún $\nu$ fijo. En particular el centro no necesita una caja tan alta como la que se observa.
La última conclusión incluye sucesiones de crecimiento subpolinómico si se usa para cualquier entero $1\le R\le\ell^{B_0}$, $B_0$ fijo, el truncamiento $R\ell^2$, como en [revisión de 68, §5.3](revision_68.md). En efecto $R+V=O(R\ell)$ para las dos duraciones, por lo que [56, (3)] y la estimación de inviabilidad de §1 se aplican uniformemente. Las escalas del error son $s_R\ell^{-\gamma}/R$ y $s_R\ell^{-\gamma}/w_R$ por [72], que dan la misma cota en $K/R$. Se puede usar $R=\lceil K\ell^{-3/4+\delta}\rceil$ con $0<\delta<3/4$. Así $R/K\le\ell^{-3/4+\delta}+1/K=o(1)$.
