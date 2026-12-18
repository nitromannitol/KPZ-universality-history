# Un perfil común en la franja central

## 1. Recorte de los incrementos de precio

Usamos los tiempos, puntas y caras de [geometría](geometria.md). Fijemos la probabilidad de fallo en $O(n^{-100})$ en estimaciones que admiten ese margen. Se trata de cada sustitución interior por separado. Hay un evento $\mathcal O$ de las dos caras, con ese costo de fallo, donde todos los $F_i$ en $I$ y $G_i$ en $I_T$ son reales y cada $F_i$ satisface (VariacionCara) con $d=\delta$. Guardamos las bases $b_i$ de [celdas activas](activas.md).

Sea $Q$ la opción de OSBD o la del paisaje para la franja de duración $\delta$ en $[t,t+\delta]$, en ambos casos evaluada en $I_T^2$. Fijadas las dos caras, en $\mathcal O$ definimos
$$
 \begin{aligned}
   X_i(Q)&=\max_{u,v\in I_T}
                       \{F_i(u)+Q(u;v)+G_i(v)\},\\
   Z_i(Q)&=(X_i(Q)-b_i)/\delta^{1/3}.
 \end{aligned}
$$
En la opción de OSBD se admiten $-\infty$ en esta definición. La opción del paisaje es independiente de las caras pues sólo se usó su franja anterior, y lo mismo vale para OSBD respecto de su franja posterior.

Sea $\Phi$ uno de los $F_i$ o una función continua formada en $I$ pegando incrementos de esos perfiles en las celdas de (Activos). Tomamos $B_1\ge1$ en la longitud de las celdas. En $\mathcal O$ en todos esos casos por (IncrementosCara)
$$
      |\Phi(u)-\Phi(v)|\le C_2\delta^{1/3}
                        (q^2+q\delta^{-2/3}|u-v|)
 \tag{RegularPegado}
$$
con una misma constante independiente de $B_1$. Para cada $i$ pondremos
$$
      Y_i(\Phi,Q)=\max_{u,v\in I_T}
          \{F_i(v)+G_i(v)+\Phi(u)-\Phi(v)+Q(u;v)\}.
$$
Con $\lambda>C_2+1$ en (CruceCorto), en el éxito de esa estimación para $Q$, la opción diagonal en un maximizador de $b_i$ da
$Y_i(\Phi,Q)\ge b_i-C_3 q^2\delta^{1/3}$. La suma de los últimos tres términos de la expresión dentro del máximo está acotada por
$$
       \delta^{1/3} \big((C_2+C_3)q^2-q\delta^{-2/3}|u-v|\big).
$$
Por tanto fijando $B_1,B_2>C_2+2C_3+2$, todo maximizador tiene
$$
       |u-v|\le d_0=B_1 q\delta^{2/3},
                  \qquad v\in E_i ,
 \tag{ParesActivos}
$$
y $|Y_i(\Phi,Q)-b_i|\le B_2 q^2\delta^{1/3}$. Las constantes de (SinBifurcacion) se toman después de éstas. En particular $Y_i(F_i,Q)=X_i(Q)$ verifica esas cotas, con fallo condicional $\le C n^{-100}$ en cada opción. No se condiciona en el éxito de (CruceCorto) al comparar las dos leyes.

## 2. Probabilidades conjuntas en el evento de constancia

Usamos la concatenación por celdas de [85, §3 de la línea del eje](../../../eje/avances/85_reduccion_condicional_de_los_maximos.md). En $\mathcal O\cap\mathcal C$, con $\mathcal C$ de (SinBifurcacion), ponemos $\Phi=0$ en el extremo izquierdo de $I$ y en cada celda copiamos los incrementos del primer $F_i$ marcado en ella, o del $F_1$ si no hay marcas. La continuidad fija los valores en los extremos comunes y la elección es medible en las dos caras. Para cualquier pareja en (ParesActivos), $i$ está marcado en cada celda que corta el segmento de $u$ a $v$, porque la distancia de esa celda a $v$ es a lo sumo $d_0$. Por constancia de las diferencias,
$$
                \Phi(u)-\Phi(v)=F_i(u)-F_i(v).
$$
Por (ParesActivos) para $\Phi$ y para $F_i$ eso basta para tener $Y_i(\Phi,Q)=X_i(Q)$ en el éxito de (CruceCorto), para cada $i$.

Para umbrales $a_i$ fijados sea
$$
        G^a(v)=\max_i
             \{F_i(v)+G_i(v)-\Phi(v)-b_i-\delta^{1/3}a_i\}.
$$
En el mismo éxito se tiene
$$
        \max_i(Z_i(Q)-a_i)
            =\delta^{-1/3}\max_{u,v\in I_T}
                          \{\Phi(u)+Q(u;v)+G^a(v)\}.
 \tag{PerfilComun}
$$
Esta igualdad es puntual para los dos núcleos cuando cada uno satisface la estimación indicada. El lado derecho se compara primero en las leyes completas con las caras fijas.

En las unidades de la franja central, el dato $\delta^{-1/3}\Phi(\delta^{2/3}\cdot)$ en la red de $T\delta$ cumple (EntradaLarga) de [ventanas largas del tomo VI](../transiciones/largas.md) con $H=\lceil\Lambda\rceil$ por (RegularPegado). Hay una entrada en cada destino, la ventana tiene longitud a lo sumo $2JR n^{2/3}\le e^{2H}$ y los umbrales $-\delta^{-1/3}G^a(\delta^{2/3}\cdot)$ son reales arbitrarios. Se aplica (VentanaLarga) con $b=101$ de esa nota eligiendo $\epsilon$ en (EscalasCampo) suficientemente pequeño, pues $\log(T\delta)\ge\tfrac12\log T$. Así en $\mathcal O\cap\mathcal C$,
$$
    \sup_{a\in\mathbb R^m}
    |\mathbb P_T\{Z_i\le a_i\ \forall i\}
            -\mathbb P_\infty\{Z_i\le a_i\ \forall i\}|
                                      \le C n^{-100}.
 \tag{RectangulosCambio}
$$
Se sumaron los fallos de (CruceCorto) y las probabilidades indican sólo la opción central condicionada en las dos caras. Sobre **todo** $\mathcal O$ vale la misma comparación para cada marginal por separado usando $\Phi=F_i$ para ese índice. No hace falta la constancia en ninguna celda para esta última afirmación.


## 3. Momentos de los precios recortados

Sea $D=B_2 q^2$ y $\widetilde Z_i=\max(-D,\min(Z_i,D))$. El recorte se usa para los momentos, y se puede retirar en el valor de cualquier prueba acotada sumando el fallo de (CruceCorto) en cada ley. En $\mathcal O$,
$$
       |\mathbb E_T\widetilde Z_i-
          \mathbb E_\infty\widetilde Z_i|\le C D n^{-100}.
 \tag{LinealSiempre}
$$
En $\mathcal O\cap\mathcal C$ se tiene además para $l=2,3$ y toda lista de índices con repeticiones
$$
   \left|\mathbb E_T\prod_{j=1}^l\widetilde Z_{i_j}
       -\mathbb E_\infty\prod_{j=1}^l\widetilde Z_{i_j}\right|
                                  \le C D^l n^{-100}.
 \tag{MixtosCambio}
$$
En efecto se escribe $\widetilde Z_i=D-\int_{-D}^D\mathbf1_{\{Z_i\le a\}}\,da$ y se desarrolla el producto. Cada intersección es de las estimadas, agrupando los umbrales repetidos por mínimo y haciendo crecer a infinito los de los índices ausentes. El cálculo incluye la posibilidad de $-\infty$ en el precio sin recorte.

