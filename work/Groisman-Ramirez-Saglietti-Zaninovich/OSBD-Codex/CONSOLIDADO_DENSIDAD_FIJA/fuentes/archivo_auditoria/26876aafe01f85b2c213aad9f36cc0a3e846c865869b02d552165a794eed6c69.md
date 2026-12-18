# Dos bandas y un piso de varianza

Fijado el compacto de pendientes, diremos que una probabilidad es pequeña a escala $s$ si para todo $B>0$ fijo es a lo sumo $C_B\exp[-(\log s)^B]$ para $s$ grande. Se admite una unión de hasta $\exp[(\log s)^{B_0}]$ de esas excepciones uniformes para cualquier $B_0$ fijo, elevando el exponente que se pide en cada una. También se puede cambiar de escala entre duraciones cuyos logaritmos se dominan recíprocamente por potencias fijas. Usaremos
$$
             L_s=\exp(\kappa\sqrt{\log s}),\qquad R_s=s L_s^{-8},
             \qquad a_s=\sqrt s\,L_s^{-3}
$$
con una constante local $\kappa>0$ suficientemente pequeña.

## Máximo libre y óptimos de equilibrio

En duración $s$ hacia la fila $y$ al tiempo cero tomamos $m=\lfloor cs\rfloor$, $j=v(r)$,
$$
 \begin{aligned}
 X_y&=h_y(0)-h_{y-m}(-s)+rm-js ,\\
 W_y&=\max_{\pi:\,\pi(0)=y}\{H(\pi)+r\Delta i\},\\
 V_y&=\max\left(0,\max_{\pi:\,\pi(0)=y,\,
               |i(-u)-y+cu|\le R_s\ \forall u\in[0,s]}
                              \{H(\pi)+r\Delta i\}\right).
 \end{aligned}
$$
El origen es libre en ambos máximos. Con el perfil de equilibrio ordinario, fuera de una excepción pequeña a escala $s$, para todo óptimo $\pi$ desde ese perfil,
$$
 \begin{aligned}
       \sup_{0\le u\le s}|i(-u)-y+cu|&\le R_s ,\\
  |X_y|+|W_y-js|+|V_y-js|+|H(\pi)+r\Delta i-js|&\le C a_s .
 \end{aligned}
 \tag{Ahorro}
$$
El primer renglón se sigue de (Banda) eligiendo $8\kappa<d_0$. Damos otra prueba que servirá también al cambiar la medida. En las duraciones $u=s$ y $u$ enteras de $[\sqrt s,s]$ todos los desplazamientos $l$ de candidatos tienen $l\le3u$ salvo fallo exponencial en $u$. El candidato $m_u=\lfloor cu\rfloor$ da al menos $uj-rm_u-2u^{2/3}$ en marcas salvo fallo pequeño por (Puntual) y Lipschitz local de $G$. Los errores de los incrementos de la entrada respecto de $y-m_u$ en el corte $-u$ valen a lo sumo $u^{2/3}$ por (Lista). El desplazamiento $l$ en ese tramo de un óptimo satisface por tanto $H+r l\ge uj-3u^{2/3}$, pues el tramo es óptimo con la entrada de su propio corte.


Aplicando (Afín) al máximo en ese tramo hacia $y$ con los precios $z=r\pm u^{-1/8}$ y error $u^{2/3}$, para el signo de $l-cu$ tenemos
$$
 (z-r)(l-cu)\le 4u^{2/3}+u[v(z)-v(r)-c(z-r)]
                   \le 4u^{2/3}+ C u |z-r| e^{-d\sqrt{\log s}} .
$$
La última cota usa (Velocidad). El desvío es $\le C s^{19/24}+C s e^{-d\sqrt{\log s}}$. Reduciendo $\kappa$ queda margen para interpolar por monotonía de la fila entre cortes y hasta el destino. Para los óptimos de $W_y$ el mismo argumento a $u=s$, sin el error de la entrada, da la localización del origen en la banda inicial. Para estos óptimos libres sólo se afirma aquí la localización del origen.

En los cortes $-s$ y cero, cualquier lista determinista de $O(s)$ incrementos espaciales de longitud $\le10R_s$ tiene errores respecto de sus medias a lo sumo $a_s$ salvo probabilidad pequeña, por (Lista) y $\sqrt{R_s}=\sqrt s/L_s^4$. Para todos los orígenes $y-l$ de la banda inicial se aplica a la diferencia respecto de $y-m$ en $-s$, con media $r(l-m)$. Se tiene además $|X_y|\le s^{2/3}$ salvo probabilidad pequeña por (Lista) para la corriente y una suma. El óptimo de equilibrio está en la banda y su puntaje cambia, al retirar la entrada y usar $r\Delta i$, en a lo sumo $a_s$ respecto de $X_y+js$. Ello vuelve inactivo el piso en $V_y$. La comparación inversa vale para todo origen de la banda, en particular para cualquier ganador de $W_y$. Así $|X_y+js-V_y|,|X_y+js-W_y|\le a_s$ fuera de la misma clase de excepción.

Usemos $y'=y+\lceil4R_s\rceil$ en el mismo equilibrio. Las dos diferencias espaciales de los cortes extremos dan $|X_y-X_{y'}|\le2a_s$. Resulta $|V_y-V_{y'}|\le4a_s$ salvo probabilidad pequeña. Los dos máximos restringidos son independientes de igual ley porque basta consultar en recintos deterministas disjuntos, aun añadiendo una fila en sus bordes. Por tanto para una mediana $d_s$ de $V_y$ la probabilidad de $|V_y-d_s|>4a_s$ es pequeña, cruzando cada exceso con el semieje opuesto del otro máximo. Se tiene $\mathbb E X_y=0$ por estacionariedad, y $X_y,V_y$ tienen segunda norma $O(s)$ por (Cruda), (Gradiente) y (Palabras), luego $|d_s|=O(s)$. Cauchy–Schwarz en los fallos da $|d_s-js|\le5a_s+o(1)$. Queda probado (Ahorro). En particular las cotas de $W_y,V_y$ son ya para eventos de los relojes de la losa, sin consultar la entrada.


## Una región delgada prescrita

Para una región determinista medible con a lo sumo $C_0 L_s$ filas por instante en la losa, una lista determinista de a lo sumo $C_0 s^2$ filas terminales y $\epsilon>0$ fija, es pequeña a escala $s$ la probabilidad de existencia de un camino de origen libre hacia esa lista que cumpla
$$
          H(\pi)+r\Delta i-js\ge-\sqrt s\, L_s^{-2},\qquad
          \text{tiempo pasado en la región}\ \ge\epsilon s .
 \tag{Delgada}
$$
En efecto se fija un certificado de tal camino en los conos finitos antes de añadir en la región un proceso de Poisson independiente de tasa $\lambda=(\sqrt s L_s)^{-1}$. La ley aumentada tiene densidad $e^{-\lambda V}(1+\lambda)^N$ donde $V$ es el volumen de la región en tiempo y conteo de filas y $N$ el número de marcas allí en el ambiente evaluado. Su segundo momento bajo la ley original es $e^{\lambda^2 V}\le e^{C_0/L_s}$. Se pueden cobrar todas las marcas nuevas que caigan en la fila ocupada sin variar los avances. Condicionado en el camino elegido, con probabilidad al menos $1/2$ a $s$ grande se ganan al menos $\epsilon\sqrt s/(2L_s)$ por Chernoff. Esto violaría la cota superior de (Ahorro) para uno de los $W_y$ en la ley aumentada. Cauchy–Schwarz y la unión en la ley ordinaria concluyen.

## De tiempo a espacio

Para $n\ge1$ tomamos $t=n/c$, $Y=J_0(t)-jt$ y $Q=h_{-n}(0)-h_0(0)-rn$ en la misma realización. Su diferencia es exactamente el $X_0$ de esa losa por traslación temporal. Por (Ahorro), pagando los fallos por las normas crudas de orden $2p$,
$$
          \|Y-Q\|_p\le C_p\sqrt n\,e^{-d\sqrt{\log(2+n)}}
           \qquad (1\le p<\infty).
 \tag{Viaje}
$$
Las constantes son locales en $r$. La variable $Q$ tiene la ley de $S_n-rn$ por traslación espacial. En (Poisson-cx) a $m=0$ y $s=0$ podemos tomar el cuadrado centrado prolongado por tangentes fuera de un intervalo simétrico y luego hacer crecer el intervalo por convergencia monótona. Resulta $\|Y\|_2\ge\sqrt{jt}$. Por desigualdad triangular inversa en órdenes dos y uno, usando también (Ruido),
$$
 \begin{aligned}
     n^{-1}\operatorname{Var}_{\mu_r} S_n
        &\ge j/c-C e^{-d\sqrt{\log(2+n)}},\\
     n^{-1/2}\mathbb E|S_n-rn|
        &\ge\sqrt{2j/(\pi c)}-o(1).
 \end{aligned}
 \tag{Piso}
$$


La segunda línea admite el mismo resto que la primera, con otras constantes. Para una Poisson $N$ de media $\lambda$, la resta de las dos colas al evaluar la parte positiva da $\mathbb E|N-\lambda|=2\lambda\mathbb P\{N=\lfloor\lambda\rfloor\}$. Stirling con resto relativo $O(1/\lambda)$ a distancia acotada de la media da la afirmación porque $jt=n j/c$ está entre dos múltiplos positivos de $n$. En particular ambas cotas se obtienen antes de saber si hay límite de la varianza normalizada.

