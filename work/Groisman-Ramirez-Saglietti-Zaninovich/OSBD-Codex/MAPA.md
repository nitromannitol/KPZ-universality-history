# Mapa de lecturas y dependencias

Las letras [A]–[H] siguen las referencias internas de la última nota, que aquí se llama [I]. El título de cada fila abre el Markdown. En la misma carpeta hay un PDF y una fuente LaTeX autónoma con el mismo nombre base.

## Las nueve notas

| Clave | Nota | Qué consultar |
|---|---|---|
| A | [Equilibrio, curvatura y estructuras integrables](notas/A/OSBD_integrabilidad_bulk.md) | §§2–5 para dualidad, existencia, acoplamiento, adelantamientos y la cola temporal. (Ad), (Curv), (Cola), (Lind), (Rango). §§9–11 para operadores de transferencia. |
| B | [La expansión cúbica de la presión a densidad fija](notas/B/OSBD_presion_cubica.md) | §§1–2 para la martingala y la cota cuadrática. La vía de cumulantes de §§9–12 se debe leer junto con [D]. |
| C | [De los cumulantes a las covarianzas de intervalos](notas/C/OSBD_covarianzas_KPZ.md) | §§2–5 para concentración, comparación de horizontes y momentos. §13.1 para reversión. Separar los resultados condicionados a (CPo). |
| D | [Por qué falla la cota uniforme de covarianzas](notas/D/OSBD_obstruccion_CPo.md) | §§1–3 para parámetros positivos. §§4–6 para la obstrucción. §§7–8 para interfaz y desacoplamiento que sí se conservan. |
| E | [El límite singular de la presión dinámica](notas/E/OSBD_limite_singular.md) | (SC) da la mejora logarítmica. §§9–11 explican la expansión condicional, el coeficiente y las desviaciones moderadas. |
| F | [Bernstein en equilibrio y apertura de la interfaz](notas/F/OSBD_Bernstein_apertura.md) | §2 para (SupPu), (Pu), (PuL), (ParPu). §3 para (Esc). §5 para (EspP), §7 para (PotE). |
| G | [Dos réplicas y una mejora polinómica de la concentración](notas/G/OSBD_RepQ_mejora_polinomica.md) | (Pol) y §§2–5 para la potencia uniforme. §6 para (PolP) puntual, §8 para el ajuste, §11 para (PunQ), §12 para (TubM). |
| H | [Dos futuros, la semilla y el costo de separar caminos](notas/H/OSBD_dos_futuros.md) | §§2–4 para (PF), (PuFut), (DosDis) y (RecDis). §5 para (CarF). §15 para otros caminos hacia la potencia tres. |
| I | [Varias líneas y el costo de separar óptimos](notas/I/OSBD_varias_lineas.md) | §§10 y 13 para la pregunta actual, §§4 y 6–9 para sus pruebas. §§2, 3, 5, 11 y 12 para las estructuras algebraicas y presiones. |

En [B] se incluye la versión de trabajo del conjunto A–C, transcrita y recompuesta en LaTeX. Al leer su afirmación histórica de que (C1) sigue abierta, consultar [D]. Los títulos y las etiquetas matemáticas de las nueve notas se dejan intactos.

## Cómo reconstruir (Vacio)

### La dirección corta

Usar [F] (EspP) en las dos pendientes. Si $J_\delta>n$, las dos sumas de gradientes coinciden por orden. Sus medias distan $n\delta$. Una se aparta al menos $n\delta/2$ de su media. Con $\alpha=2/(p+1)$ y $\gamma=(p+1)/(p-1)$, $\gamma(1-\alpha)=1$. La suma de dos colas da $Ce^{-c_1n\delta^\gamma}$ para $\delta\le1$. Este argumento sólo da $\gamma_0>2$ si se introduce la potencia $p_0<3$ de [G].

### La dirección difícil

El siguiente recorrido es una guía de auditoría. Para cada paso se dan la ubicación y el posible punto de pérdida de uniformidad.

| Paso | Insumos | Qué hay que verificar |
|---|---|---|
| 1. Dos líneas | [I] (Tel), (Dos), (GradDos), (EnvDos), (EsperaDos), (PasDos) | $S^\sigma$ se ordena en $\sigma$ a base común. Para $\sigma>0$, $Q_i^\sigma=R_i-r_i$, con $R_i=\sup_{j\ge i}r_j$. |
| 2. Escalas de contradicción | [F] (Esc), [G] (Pol), [I] (RecBi), (EscBi) | Si falla la potencia $p$, hay pendientes móviles y $m=\Delta_b(\rho)/b^p\to\infty$. Aquí $m$ es un cociente de presión. Con $H=1/b$, $t=1/(mb^p)$, $R=\sqrt{tH}$, $d=H/R$, se tiene $d\to0$. |
| 3. Pérdida positiva | [G] (PunQ), [H] §4.2, [I] (PerRec), (LejDos), (CompDos), (EsperaRec) | Una excursión de la semilla y ocurrencia disjunta fuerzan una pérdida de orden $H$ con probabilidad positiva. Para $\delta=\lambda d$ con $\lambda$ fijo pequeño se transfiere a $Q^\delta_0$. El tiempo $T=\tau t$ cambia $R$ en un factor fijo. |
| 4. Pérdida pequeña a mayor separación | [F] (Pu), [G] (TubM), [H] §§4.3 y 5, [I] (Pares), (PuBi), (EspBi), (CarBi), (TubBi), (QB) | Con $\delta'=K d$ y $u=t/K^{2p/(p-1)}$, $B_u=H/K^{2/(p-1)}$ y $R_u=R/K^\gamma$. La constante de (QB) debe permanecer independiente de $K$ fijo al avanzar la sucesión. |
| 5. Intervalo vacío | [I] (TransQ), (Hueco) | Restar las dos esperas. El orden de $S$ controla el incremento superior de la diferencia y toda discrepancia de las primeras pendientes la pone a cero en el corte anterior. La suma de los incrementos positivos en una ventana de largo $hR$ cuesta a lo sumo $(hR+1)Kd$ en media. |
| 6. Contradicción | [I] (Vacio), (UnVacio) | Primero $\lambda$, después $K$, luego $h$ y por último el índice de la sucesión. Con probabilidad fija hay coincidencia en una ventana de orden $hR$, mientras $\delta^\gamma R=\lambda^\gamma m^{1/(p-1)}\to\infty$. |

La ruta a (Vacio) usa el control (QB) en §7.4. No necesita deducir previamente (CuantS), la relación de trenza ni (FinLin). La construcción del récord se hace en un intervalo ampliado, por lo que la hipótesis de ajuste se pide en todo compacto interior.

### Comprobación opcional a horizonte finito

Una posible simplificación que conviene auditar consiste en trabajar en (Hueco) con las dos esperas iniciadas en cero a tiempo $-T$, $T=\tau t$. Al iniciar $r=R$ para ambas pendientes, verificar la preservación de la envolvente, el orden de los dos gradientes y la identidad de reinicio de (TransQ). (EsperaRec) procede ya de una comparación a horizonte finito. En el otro lado sólo hace falta una probabilidad de error fija. Elegir el parámetro de separación de tubos $D$ grande, y después $K$ suficientemente grande para tener

$$
 D^4t/K^{2p/(p-1)}\le T,\qquad CD^5/K^{2/(p-1)}<a/2,
$$

donde $aH$ es la pérdida grande del paso 3. Si todos los controles se mantienen con ese orden de elecciones, se evita tomar el pasado infinito de la segunda línea en esta parte. Es una sugerencia de simplificación para la próxima revisión.

## Otros accesos al problema

- **Forma.** [A] (Ad) y (Curv) relacionan la segunda diferencia de la corriente con una tasa de adelantamientos. La positividad para cada terna de pendientes no prueba comparabilidad uniforme del cociente de curvatura.
- **Una pendiente.** [H] (QF), (PF), (DosDis) separan el problema puntual de la formulación uniforme. (PF) exige, para todo $\epsilon>0$, $\Delta_b(s)\le C_\epsilon b^p+\epsilon b(s-\rho)^2$ en un entorno de $(0,\rho)$ para $b>0$.
- **Sin segunda línea en el enunciado.** [I] (TestV) permite intentar separar en variación total las leyes de ventanas ordinarias a dos pendientes. Las pruebas que dan esa separación usando la varianza lineal de las sumas ya estarían usando un criterio equivalente.
- **Integrabilidad.** [I] (LinK), (PermK), (Trenza) y (Men) son identidades algebraicas. (AccK), (PerfK) y (TWAcc) tratan la factibilidad del problema de varios caminos. [I] (CeroLin) y (LibreLin) tratan las presiones de los premios. Una identidad a parámetro fijo no proporciona automáticamente control al enviarlo a cero.

Las referencias bibliográficas externas se conservan en las notas. Para la definición original cerca del eje, ver [GRSZ] al final de [A]. Para la frontera de acceso, [I] §3.4 indica los resultados concretos de Zhang y Johansson.
