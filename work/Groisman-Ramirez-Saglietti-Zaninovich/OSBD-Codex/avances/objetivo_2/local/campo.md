# Renovación y control del campo en cuatro argumentos

## 1. Un módulo a escala de potencia en un compacto

Usamos $A_T$ de [campo §1](../campo/campo.md), interpolando si se desea como en §2 de la presente nota. Los índices físicos son $\lfloor cTs+\tau T^{2/3}x\rfloor$ y análogamente a la salida. Para $R>1$ fijo consideramos la caja
$$
     \mathcal K_R=\{(x,s;y,t):\max(|x|,|s|,|y|,|t|)\le R,\ t-s\ge R^{-1}\}.
$$
Para $Q$ suficientemente grande con $Q\le C T^{1/3}$ y $0<\omega<1$ fijo, fuera de un costo $\le C_p Q^{-p}$ para cada $p>0$, hay acceso simultáneo y
$$
 \sup_{\substack{v,v'\in\mathcal K_R\\\|v-v'\|_\infty\le Q^{-\omega}}}
                  |A_T(v)-A_T(v')|\le C Q^{-\omega/4}.
 \tag{ModuloLocal}
$$
Esta cota usa el cálculo de [cuatro variables §§2–3](../campo/cuatro.md) en una caja fija. Detallamos el cambio de parámetros porque allí la restricción sobre $n$ para acoplar con el paisaje sólo permite llegar a frecuencias pequeñas frente a una potencia de $T$.

Trabajamos en el marco con $m(s)=\lfloor cTs\rfloor$ y la malla espacial de paso $\Delta_T=(\tau T^{2/3})^{-1}$. Se permite en ambos extremos el error de una fila del paso a $A_T$. Tomamos $d_0=Q^{-\omega}$ y $d_j=d_0 2^{-j}$ hasta el último $d_j\ge T^{-5/6}$. Sea $a_j=(\log Q+j)^{1/3}$. En cada malla temporal hay $O_R(d_j^{-2})$ parejas en la caja ampliada $\mathcal K_{4R}$, con $d_0\gg T^{-5/6}$. Para cualquier orden fijo de fallo se toman constantes grandes según ese orden en las aplicaciones siguientes.

* En los pares largos de esta caja, (PisoCaja) y (TechoRecta) de [techos](../cuantitativo/techos.md) con $D=C_1 a_j$ dan piso $-C a_j^2$ si ambas puntas espaciales están en la ventana ampliada y techo $C a_j^2$ si una de ellas lo está.
* Para cambios espaciales en el par largo hasta $C a_j d_j^{2/3}$, (ModuloCaja) de [módulo](../cuantitativo/modulo.md) con $D=C_1 a_j$, $u=C_1 a_j^{3/2}$ da error $\le C a_j^2 d_j^{1/3}$. En efecto $T^{-1/3} a_j^3$ se absorbe ya que $T d_j\ge T^{1/6}$ y $a_j^3\le C\log T$. Por encadenamiento para una distancia $h\le1$ se usa $C_2(a_j^2d_j^{1/3}+a_j d_j^{-1/3} h)$.
* En un par corto adyacente de duración $d_j$, para una punta en la ventana, el techo es $C a_j^2d_j^{1/3}-(C_2+1)a_j d_j^{-1/3} h$, con $h$ la distancia a la otra punta en las coordenadas móviles. En la diagonal el piso es $-C a_j^2d_j^{1/3}$. Es la aplicación de las dos cotas de [techos](../cuantitativo/techos.md) en $O_R(1+d_j^{-2/3})$ cajas de la escala corta con otro múltiplo de $a_j$ fijado después de $C_2$.

Las uniones por nivel tienen costo $\le C_p\exp[-p(\log Q+j)]$ para cualquier $p$ prescrito al elegir los parámetros con margen. Componiendo los dos pares se obtiene (AgregarTiempo) con costo $C a_j^2 d_j^{1/3}$. En efecto para $h>1$ el descuento domina los costos $C a_j^2$ pues $a_j d_j^{1/3}=o(1)$ uniformemente en $j$. En los redondeos interior y exterior más finos se preservan las filas físicas. Cambia su coordenada móvil en $O(T^{-1/2})$, con costo $\le T^{-1/5}$ salvo fallo $C_p T^{-p}$ por (ModuloCaja) a umbral $C_p(\log T)^{1/3}$ para $D$ y $C_p\sqrt{\log T}$ para $u$, uniendo sobre los pares de la última malla. Expandiendo el tiempo a filas fijas se mayoriza el premio crudo, con error de centrado $O(T^{-1/6})$. La suma sobre los niveles, más un número acotado de pasos iniciales y los errores de los extremos, cuesta
$$
            C(\log Q)^{2/3}Q^{-\omega/3}+C T^{-1/6}
                         \le C' Q^{-\omega/4}.
$$
Una variación espacial de orden $Q^{-\omega}$ entre consultas entra en la tolerancia del nivel cero. Esto prueba (ModuloLocal), también con múltiplos fijos en la distancia. Todo se exige sobre eventos medibles de listas deterministas. En el paisaje límite la misma cota se obtiene por apertura para listas finitas y luego por continuidad, fijando $Q$ y haciendo crecer la duración.

## 2. Una versión continua y la sustitución de los relojes

Para obtener una variable aleatoria con valores en $C(\mathcal K_R)$, usamos la interpolación multilineal $\mathcal A_T$ de $A_T$ en la red determinista de paso $1/\lceil T\rceil$ en las cuatro coordenadas. Se toma la red en la caja ampliada. Para $T$ grande todos los vértices necesarios tienen tiempos bien ordenados. Por (ModuloLocal) la distancia al campo original es $\le C Q^{-\omega/4}$ salvo costo rápido. También para la tasa de (PaisajeConTasa) de [campo](../campo/campo.md) en una caja fija el cambio es admisible, tomando $Q=T^{1/3}$.

Para las dos muestras de [observables](observables.md), incluidas en los mismos relojes a todos los tiempos fuera de las renovaciones, existen $\xi_*>0$ y $C_p$ tales que
$$
        \mathbb P\big\{\|\mathcal A_{T,0}-\mathcal A_{T,1}\|_{\mathcal K_R}
                                   > C Q^{-\xi_*}\big\}\le C_p Q^{-p}.
 \tag{CampoRenovado}
$$
La muestra inicial de la entrada se puede tomar independiente de los relojes en $[0,T]$, incluso si depende de los relojes en tiempos negativos que se conservan. La cota se pide en la ley ordinaria de todos los relojes.

Elegimos $\omega<\min(1,\nu)$. En una red temporal de paso $Q^{-\omega}$ desplazamos determinísticamente cada nodo que cae en una renovación al extremo izquierdo de la misma. El cambio macroscópico es a lo sumo $Q^{-3\nu}$ y casi seguramente no hay marca en ninguno de los finitísimos tiempos prefijados en las filas enteras. Por §1 basta comparar los pares de la red desplazada de duración en $[1/(2R),4R]$ con puntas espaciales en $[-2R,2R]$. Cada intervalo contiene o evita enteras las renovaciones que lo tocan en su interior.

Para cada par aplicamos (Cuerdas) de [cuerdas](cuerdas.md) a la duración correspondiente, comparable a $T$, con parámetro $Q$, escala mínima $s=T Q^{-3\nu}$ y ambos exponentes de radio y tolerancia iguales a $\alpha$ de [doble](doble.md). Las constantes de comparación de las duraciones caben aumentando el exponente del número de escalas, y $s^{1/3}\ge C^{-1}Q^{1-\nu}$. Salvo costo rápido en las dos muestras, en cada renovación utilizada todos los ganadores pasan por parejas con las dos desigualdades geométricas de (Admisibles) de [grupos](grupos.md), con traslación común cero y una constante ajustada según $R$. Para todos esos pares en ambas versiones se aplica el precio uniforme $C Q^{2\alpha}b$ en valor absoluto de [grupos §2](grupos.md), $b=T^{1/3}Q^{-\nu}$. Reconectar entre las mismas puntas cuesta en la escala del campo $\le C K Q^{2\alpha-\nu}$ en cualquier dirección. Las cantidades de parejas temporales y losas son polinómicas en $Q$ y no hay unión sobre filas individuales. Resulta (CampoRenovado) para $\xi_*<\min(\omega/4,\nu-2\alpha)$.

Por tanto un test Lipschitz acotado de la pareja del campo completo en $\mathcal K_R$ y la trayectoria del ganador cumple (CambioTest) con un exponente positivo común. Se puede incluir sin ningún costo un test conjunto de la entrada o de cualquier otra observación que no cambie con estas renovaciones. Se usa la ley conjunta ordinaria al pagar (CampoRenovado) y sólo se condiciona en el fondo donde lo pide (ProductoBanda).

