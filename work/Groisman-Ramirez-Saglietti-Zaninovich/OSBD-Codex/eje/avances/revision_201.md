# Revisión adversarial de [201] · Brechas pequeñas en una lista de tiempos

**14 de diciembre de 2026. Dictamen favorable a (2)–(5).** Revisé [201](201_brechas_pequenas_en_una_lista_de_tiempos.md), versión 64d56bc594fe, con [199](199_paquetes_seleccionados_en_las_primeras_lineas.md), versión 94468700aa54, y [200](200_varias_brechas_en_un_mismo_puente.md), versión 6aeec773aaf5. No encontré una laguna. La ventana inicial se entiende como un intervalo determinista contenido en $I$, también en la variante de longitud $L^{A'}fW$. Los tiempos buscados dentro de ella pueden elegirse con la realización. El argumento funciona con tiempos iguales y con límites laterales.

## 1. Alcance de la estimación en un mismo tiempo

Verifiqué la propiedad de [200, (2)] que interviene en la iteración. Se conserva el factor $\Pr(\mathcal F)$ para una prueba exterior al intervalo abierto que se remuestrea, con un error aditivo. En particular no se necesita que el evento de regularidad sea exterior.

En el paso de [198, §5](198_repulsion_condicional_en_puentes_de_muchas_lineas.md) a [200, §2], el cambio de vector central incrementa la brecha $i$ exactamente en $b_i$ para cada índice retenido y deja las demás intactas. Su módulo por coordenada es $\le 2k b_*$. La comparación binomial cuesta en logaritmo $O_k(j b_*L^6/\sqrt U)=O_k(L^{3-B})$. En la integral positiva el logaritmo de la comparación con la normalización cuesta $O_k(jL^{-6})$. Ambas cotas son uniformes con $j\le L^3$. Cada par de partículas conectado por los índices retenidos aporta una razón de Vandermondes a lo sumo $k\max_{p\le i<q}l_i/b_*$ por mitad, y las demás razones son $\le1$. Dado el vector final, la elección de las brechas originales en los índices retenidos determina todos los desplazamientos y por lo tanto la preimagen. El promedio aporta un factor $l_i/b_*$ por índice. Los errores absolutos se suman con la masa binomial inicial. El piso y el techo se quitan en el numerador, y la aceptación sigue siendo al menos la mitad de la probabilidad de orden por [198, (8)] y [199, §1]. Esto da [200, (3)]. Al suprimir umbrales grandes los pares que desaparecen tienen su máximo al menos tan grande como uno de los umbrales suprimidos. El costo por todos ellos es una potencia de $L$, pues a lo sumo $k$ índices conectan a lo sumo $k(k+1)/2$ pares.

En [200, §3], tras suprimir $l_i\ge L^{-20}\rho S$, ningún borde del bloque elegido en el evento de regularidad pertenece a los índices restantes de la prescripción. Cada componente de esos índices queda entera dentro o fuera del bloque. Esto justifica la factorización de $\mathcal P_F$ y garantiza que las pruebas aún pendientes sólo usan líneas exteriores. Fijados los índices del bloque, se suprimen la regla de elección y la regularidad interior y se conservan las condiciones de puntas y barreras de [199, §5]. Así la ley condicional de [199, §2] basta para aplicar [200, (3)]. Después de integrar y quitar las restricciones exteriores auxiliares se vuelve a una probabilidad incondicional con $\mathcal F$ y las pruebas restantes.

La reiteración usa el margen de error de [199, §§3–4]. El módulo cuesta $O(\exp(-2PL))$. Tras la unión sobre $\le\exp(PL)$ ventanas, el ensayo de las brechas en las puntas cuesta $O(L^8\exp(-4PL))$. Los controles de posiciones y de concentración tienen costos por ventana $\le C\exp(-cL^6)$ y $\le L^C(C L^{-15})^{\lfloor J/3\rfloor}$, respectivamente. Esto permite pagar de nuevo la regularidad tras cada integración, con a lo sumo $k$ pasos por rama y $J^2$ elecciones por paso, y deja el error $C\exp(-PL)$ de [200, (2)].

## 2. Redondeo y escalas

Es suficiente aplicar [199] con $A+1$ para dejar margen alrededor de $I$ y con $P=100(k+1)^3$. Para $L$ suficientemente grande, $k\le J/2$ y se tienen
$$
 \alpha=2\exp(-L)\ge\exp(-PL),\qquad
 \alpha S\ge 2\exp(L^{14}/3-L)>1.
$$
La malla de paso $\alpha^2 W$ deja a lo sumo $2+L^{A'}f/\alpha^2$ centros posibles. La lista de todos esos centros con todas las escalas de §3 de [201] tiene tamaño $\le C L^{A'+1}\alpha^{-2}\le\exp(PL)$. Se puede fijar antes de elegir una lista de tiempos. El control [199, (2)] se aplica a ambas líneas de una brecha con cancelación de la deriva. Redondear cuesta a lo sumo $2L^{C_1} S(\alpha+\exp(-2PL))$. Casi seguramente no hay saltos en la malla determinista. Los límites laterales originales están cubiertos por el mismo módulo. La búsqueda continua es medible también por la finitud de los saltos en la ventana, incluyendo los valores de ambos lados en cada salto.

Para $r_D<1$ la próxima escala es a lo sumo $2r_D$, incluida la transición final a uno. Luego todas las separaciones internas consecutivas son $\le4r_D^2 W$. La distancia total al representante se acota por $4m r_D^2 W$. Subdividirla en tramos de longitud $\le W$ usa a lo sumo $4m+1$ tramos. La suma de las raíces de sus longitudes es $O_k(r_D S)$ por Cauchy. Para $r_D=1$ bastan $O(L^{A'})$ tramos, pues al redondear sólo se añade a la longitud de la ventana a lo sumo un paso. Esto prueba (3) con una potencia fija de $L$ en todos los nodos.

## 3. Inspección de derecha a izquierda

Para la lista redondeada fija denotemos por $T_j$ la conjunción de las pruebas en $t_j$ con umbrales $L^{C_*}r_{j,i} S$ del comienzo de §4. Aunque se dedujeron a partir de otros tiempos, sólo dependen de la forma en $t_j$, pues el árbol y los umbrales ya son deterministas. Se descarta la regularidad antes de estimar la intersección.

Cada corte entre posiciones $j-1,j$ de la lista se usa exactamente una vez al construir el árbol. El hijo derecho de ese corte es $D(j)$, el mayor nodo con representante $j$. Por ello $p_j=r(t_j-t_{j-1})$ para $j>1$, también si coinciden tiempos. Si $p_j=\alpha$, todas las escalas en la rama de ese representante son $\alpha$. Su factor es uno y se puede omitir $T_j$. Si $p_j>\alpha$ y $j>1$,
$$
      t_j-t_{j-1}\ge p_j^2 W>p_j^2 W/L^{2C_0}=U_j .
$$
Así $\bigcap_{b<j}T_b$ es exterior a la ventana de $j$. Para $j=1$ la condición exterior es vacía. Al aplicar [200, (2)], las truncaciones al uno de los argumentos se pueden mayorar por $L^{C_*}r_{j,i}/p_j$. Por monotonía y homogeneidad el costo adicional es $\le L^{C_* B_{D(j)}}$. Se obtiene
$$
 \Pr\Big(\bigcap_{b\le j}T_b\Big)
 \le L^C \mathcal P_{F_{D(j)}}((r_{j,i}/p_j)_i)
        \Pr\Big(\bigcap_{b<j}T_b\Big)+C\exp(-PL).
$$
La probabilidad del lado derecho ya no incluye el ensayo de $j$. Un intervalo de un paso posterior de la iteración puede cubrir $t_j$ sin afectar esta desigualdad. Todos los productos sin las potencias de $L$ son $\le1$ y hay a lo sumo $k(k-1)/2$ pasos. El error total por lista es $\le L^C\exp(-PL)$.

## 4. Identidad del producto y suma de las escalas

Los nodos representados por $j$ forman una sola rama descendiendo por los hijos izquierdos desde $D(j)$ hasta la hoja $j$. Para un índice $i$ el conjunto de nodos de la rama cuyo soporte contiene $i$ es un prefijo. El producto de $r_D/p_D$ en ese prefijo es $r_{j,i}/p_j$. Para cada par conectado $p<q$ se toma la intersección de los prefijos de $p,\ldots,q-1$. Al ser el prefijo más corto, su producto es el **máximo** de los productos individuales porque cada razón es $\le1$. Este argumento incluye índices repetidos y empates de escala. Al multiplicar por todos los representantes cada nodo aparece con grado $B_D$. En particular cada hoja aporta $\alpha^3$ en el numerador. Esto demuestra (4), también si se omitió alguna prueba cuyo factor es uno.

A forma del árbol y escalas fijas se cuenta primero $t_1$ y después cada una de las $m-1$ separaciones. Para $r_D<1$ hay a lo sumo $1+4(r_D/\alpha)^2$ posibilidades incluyendo cero. Para $r_D=1$ bastan $C L^{A'}\alpha^{-2}$. Ignorar las restricciones de que los cortes sean máximos sólo aumenta el recuento. Las formas de árbol son a lo sumo $4^{m-1}$ y hay $O(L)$ escalas por nodo interno. Multiplicando el recuento por (4) quedan, salvo potencias de $L$,
$$
       \alpha^m f\prod_{D\ {\rm interno}}r_D^{c_D}.
$$
Para un nodo interno sea $s_D$ la suma de los $c$ de su subárbol incluyendo el propio. Por telescopado,
$$
 s_D=B_D-m_D-2
     =(Q(F_D)-m_D)+(Q(F_D)+|F_D|-2)\ge0 .
$$
Cuando $m>1$, la factorización exacta de la última parte del producto es
$$
 \prod_{D\ {\rm interno}}r_D^{c_D}
  =r_{\omega}^{s_{\omega}}
     \prod_{D\ {\rm interno},\ D\ne{\omega}}(r_D/p_D)^{s_D}.
$$
Las razones se pueden quitar por mayoración. La escala raíz es $\le\sqrt{(L^{A'}+1)f}$ por $f\ge\alpha^2$. Resulta el exponente $1+s_{\omega}/2=(B_\omega-m)/2$ de $f$. Para $m=1$ la prueba cuesta $L^C\alpha^3$ por tiempo y el recuento da $L^C\alpha f$ directamente.

Por último, $B_\omega\le k^2-1$ y $2m\le k(k-1)$, luego $P>B_\omega+2m$. Los errores sumados sobre $\le L^C\alpha^{-2m}$ listas, más el fallo inicial, se absorben porque $\alpha^m f^{(B_\omega-m)/2}\ge\alpha^{B_\omega}$. Las estimaciones se usan con $L$ grande según $k,A,A'$ como en [199]. En cualquier rango restante acotado de $L$ basta aumentar la potencia usando $L>\log4>1$ y la cota trivial. Para $(1,2,1)$ se obtiene $B_\omega=8$ y el exponente $5/2$ de $f$.

## 5. Control finito independiente

En memoria contrasté la identidad de los dos productos de (4), el padre de cada representante y (5) con aritmética entera. Usé $k=4$, todas las 53 palabras de longitudes uno a cinco que cumplen (1), $\alpha=1/5$ y separaciones en $\{0,1,4,16,25,36\}$ unidades de malla. Las escalas en unidades de $\alpha$ eran $1,2,4,5$. Hubo 29 343 combinaciones, 14 810 con tiempos repetidos y 28 108 con algún $c_D<0$, sin discrepancias. La comprobación sirve como control de los casos de empate. La prueba uniforme es la de §§1–4.
