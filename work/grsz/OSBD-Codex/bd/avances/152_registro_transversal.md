# 152 · Un control transversal que converge con el campo

15 de diciembre de 2026, v1. BD bilateral, en las unidades de [091] con cambios de escala deterministas acotados y separados de cero. Es la variante de las secciones 18–20 de prueba_kpz/BD_KPZ.tex. Permite pasar a toda la sucesión en cuanto converge el campo, sin utilizar la identidad de la ley del límite, la parábola del paisaje ni su módulo de continuidad. Sustituye los dos supremos (875) y las prolongaciones (876) de [119]. Se conserva su sorteo por celdas.

## 1. Registro

Sea $S\to\infty$, $r=r_S$ en un compacto interior, $c=v'(r)$, $D_S\asymp B_S$, $L_S^*\asymp R_S$. Para $s<t$ y $x,y$ en la recta sean $i,j$ los sitios más próximos a $cSs+L_S^*x$ y $cSt+L_S^*y$ respectivamente, con desempate determinista. Usamos
$$
  A_S(x,s;y,t)=\frac{H_{Ss,St}(i,j)+r(j-i)-S(t-s)v(r)}{D_S},
  \qquad \Delta=t-s+1/S,\quad w=\min(|x|,|y|).
$$
Preservamos $-\infty$ cuando no hay acceso. Supongamos convergencia en ley de las interpolaciones a un campo continuo $M$ en compactos del dominio abierto. El acceso y la aproximación local del crudo vienen de (657). Los parámetros son los de (654)–(655), $0<\theta\le1/4$ y $0<\xi<\theta/8$. Para cada entero $m\ge2$ usemos $|s|,|t|<m$, $s<t$, con extremos espaciales libres. Con un $k_m>0$ determinista suficientemente pequeño, registramos
$$
 J_{S,m}=\sup
 \frac{(A_S(x,s;y,t)+k_m\Delta^{-\theta}|x-y|)^+}
      {\Delta^{\theta/2}(1+w)^{2\xi}} .
 \tag{1104}
$$
Todos los registros tienen normas de cualquier orden fijo acotadas uniformemente y convergen conjuntamente con el campo a sus análogos $J_m(M)$ con $\Delta=t-s$.

En efecto, por (655) con referencia en cualquiera de las dos puntas,
$$
 A_S+2k_m\Delta^{-\theta}|x-y|\le
                  V_{S,m}\Delta^{3\theta/4}(1+w)^\xi,\qquad
             \sup_S\|V_{S,m}\|_p\le C_{p,m}.
 \tag{1105}
$$
Las unidades son comparables. La pérdida de redondeo al acotar el diámetro cuesta $C_m\Delta^{-\theta}/R_S\le C'_m\Delta^{3\theta/4}$ porque $R_S\ge d S^{1/2}$. El supremo es medible aproximando por fechas racionales desde la derecha con sitios conservados mediante ajustes de las posiciones. A cada consulta sólo intervienen finitas marcas por los conos. Para $M$ la cota (1105) pasa usando el máximo sobre listas finitas racionales, truncando el máximo positivo normalizado para las normas, agotando un denso y usando continuidad.

En $t-s<\eta$ el aporte a (1104) es a lo sumo $V_{S,m}(\eta+1/S)^{\theta/4}$, en $w>N$ es a lo sumo $C_m V_{S,m}(1+N)^{-\xi}$. Para $w\le N$, $\max(|x|,|y|)>2N$, el numerador es cero salvo que $V_{S,m}\ge d_m N/(1+N)^\xi$ por la reserva de la mitad del descuento. Estos controles sirven también con $M$ y $1/S=0$. El supremo sobre el recorte restante tiene cierre compacto dentro del dominio, donde la sustitución por la interpolación tiene coste uniforme despreciable. Se obtiene la convergencia conjunta de cada lista finita tras retirar los recortes en probabilidad. La extensión al producto numerable vale por ajuste coordenada por coordenada.

## 2. Caminos

Se incluyen los errores de interpolación en cajas abiertas acotadas de duración mayor que $1/m$, infinitos si falla acceso. Con el sorteo de [119] §2 se realizan los experimentos completos, conservando las leyes, de modo que converjan casi seguramente **todos** los registros y el campo. Ver sección 20 del artículo para el sorteo. En ese mismo suceso, para extremos en un compacto del dominio y déficit en unidades $D_S$ menor que uno, el premio corregido total tiene piso uniforme eventual. En cada corte intermedio se lee el sitio posterior en la coordenada transversal exacta $z_S(u)=(i_u-cSu)/L_S^*$. Por (1104) acotado, prefijo y sufijo tienen premio a lo sumo $C-k|z_S(u)|$, usando los extremos exteriores acotados. Queda confinado el recorrido. Restando del total los techos de prefijo y sufijo se obtiene un piso uniforme en cada tramo. Por (1104) otra vez,
$$
           |z_S(v)-z_S(u)|\le C(v-u+1/S)^\theta .
 \tag{1106}
$$
Se pasa a límites laterales para las caras anteriores. El argumento es para el camino efectivo sobre $(Ss,St]$. En una partición cada marca de borde se usa una sola vez.

Esto da precompacidad como en [091] §6, tras interpolar tiempos en pasos físicos entre uno y dos y reparametrizar. Para déficit normalizado tendiente a cero la suma de máximos parciales queda entre el premio de la ruta y el máximo total. El límite cumple (660) para toda partición fija por convergencia local, en el suceso común sin excepciones según la partición. Hay geodésicas para todos los extremos y cada una se aproxima por casi óptimas pasando por la malla diádica de sus posiciones como en [119] §3. Las cotas de todos los caminos límite se obtienen también por (1104) para $M$ independientemente de su aproximación. El control en normas requiere controlar el déficit o tomar óptimas exactas, como en [119] §5. No se afirma todavía unicidad de los caminos ni identificación de la ley del campo.
