# H. Revisión adversarial del argumento de operadores

15 de diciembre de 2026. Revisé exclusivamente el paso a operadores en
`extensiones/08_operators.tex`, sin consultar otros dictámenes. La versión
revisada al cierre tiene SHA-256
`12b803cb06c0df75d365392ff6e2f262a51ccbb5487892364d23e3daeb33ee9f`.

**Dictamen favorable.** No encontré una falla matemática pendiente en la
deducción del [Teorema 1.3 de Dauvergne y Zhang, versión 3, p. 5](https://arxiv.org/pdf/2412.13032v3#page=5).
El enunciado conserva las cuatro hipótesis y la conclusión simultánea en
el espacio original. La definición de \(\mathrm{UC}_0\) en (2) excluye
el perfil idénticamente \(-\infty\), así que el soporte finito de
\(\mathsf{NW}\) es no vacío. Usé (6) y §2.1 para interpretar la ley a un
tiempo y la topología. Para los resultados sobre la referencia tomé como
premisas las pruebas de las secciones 2 a 6 del manuscrito. Ninguna
caracterización de DZ interviene como premisa.

## Extensión, tiempos que se tocan y adaptación

- Las pruebas de continuidad en la métrica de hipógrafos detectan incluso
  un pico aislado en un irracional. La extensión continua de la restricción
  racional queda por debajo del perfil por semicontinuidad superior. La
  igualdad de supremos en intervalos racionales que se contraen al punto
  da la desigualdad opuesta. El suceso de intersección con la imagen de un
  segmento compacto es cerrado en la métrica de Hausdorff.
- El supremo de la extensión es numerable y conjuntamente medible. Una
  lista creciente de máximos de **entradas** domina eventualmente cada
  entrada admisible. Se transfieren las leyes por separado en cada etapa
  y se pasa al límite creciente en las coordenadas. Para \(h\equiv-\infty\)
  rige directamente la convención de supremo vacío. Los desplazamientos
  reales por aproximación superior e inferior valen simultáneamente,
  incluso para el nivel aleatorio de una celda. La continuidad de las
  salidas extendidas sólo se requiere en llamadas independientes.
- Al acortar un intervalo, \(X\ge Y+Z\) implica
  \(\mathbb E|X-Y|\le\mathbb EX-\mathbb EY+2\mathbb E|Z|\).
  La diferencia de medias tiende a cero por las leyes para una entrada y
  los momentos uniformes a duración positiva. El último término es
  \(O(h^{1/3})\). Esto basta para pasar la independencia conjunta por
  pruebas finitas a intervalos contiguos.
- Para componer, la holgura \(\eta>0\) resuelve el caso en que una altura
  de \(g\) sólo se alcanza como supremo. El máximo finito de las entradas
  aproximantes sirve a todos sus sitios. El lado compuesto tiene la ley
  correcta por independencia y por optimización en el corte para cada
  par de extremos racionales. Siempre se suma una altura extendida a una
  entrada real del paisaje. La igualdad para entradas aleatorias
  independientes resulta por integración. En la reducción por particiones,
  dividir primero en el último corte permite recursión con la entrada
  original fija. Así quedan cubiertos también intervalos solapados de un
  mismo lado del corte.

## Coste del recorte

El par de entradas de \(T_i\) es conjuntamente independiente de \(K_{t,1}\)
para ambas opciones de \(P\). En la desigualdad de orden se transfieren
dos medias, cada una determinada por una sola entrada. La columna común
\(G\) es una copia auxiliar independiente. No se infiere ninguna ley
conjunta de dos evaluaciones del candidato a partir de sus marginales.

En la primera cota, una vez transferidas las medias, toda la dependencia
en el operador corto pasa por \(PH_i\). Puede sustituirse por la referencia
condicionando en \(H_i,G\). Sean \(F=PH_i+G\) y \(J=H_i+b_i+G\). En el
suceso de localización, \(F=J\) sobre \([-L,L]\), \(F\) tiene un máximo
allí y cada máximo de \(J\) pertenece a \(E_i\subset[-L,L]\). Por tanto
\(\max(F\vee J)=\max(F\wedge J)\). El máximo común importa, pues dos
funciones con máximos iguales en lugares disjuntos pueden tener un mínimo
puntual estrictamente menor en todos los sitios.

Fuera de ese suceso, tras restar \(H_i(0)\), la envolvente superior tiene
momentos uniformes por los costes cuadráticos. El ensayo \(z=0\), con
\(x=0\) en el primer objetivo, acota por abajo el máximo del mínimo
mediante \(G(0)+\min\{(R_{s,t}\delta_0)(0),-\alpha/4\}\) en la copia de
referencia. Cauchy–Schwarz conserva el error de orden arbitrario.

## Celdas, extremos y transferencia de las esperanzas

Escribamos \(F_+=H_i+G+(b_i\vee b_k)\) para el signo superior y
\(F_-=H_i+G+(b_i\wedge b_k)\) para el inferior, con
\(D=\max F_+-\max F_-\). Ambos máximos están en \(E_i\) porque el
recorte sólo puede recuperar \(\alpha/2\) de una pérdida. Además
\(0\le D\le\alpha/2\). Para \(i=k\) el coste es nulo.

1. Si \(I\) toca \(E_i\), cada vecina inmediata dista a lo sumo \(q\)
   de \(E_i\). Cuando \(E_i\subset[-L,L]\) ambas vecinas intersectan
   \([-2L,2L]\) para \(\varepsilon\) pequeño. Fuera del fallo del lema de
   contacto, la diferencia es constante en cada una de las tres celdas
   cerradas y los extremos comunes igualan las constantes. La probabilidad
   de fallo se paga una sola vez.
2. En el suceso favorable y para \(I\) que toca \(E_i\), se cumple
   \(H_i=H_k-c_I\) en \(I\). Las cotas globales de orden para
   \(P f_I^\pm\), el desplazamiento por \(c_I\) y la monotonía de
   \(\chi\) encierran ambos incrementos. Las cotas globales se extienden
   por continuidad antes de restringir al compacto. Esto incluye el caso
   en que \(I\cap[-L,L]\) sea un solo extremo ajeno al denso.
3. Para una celda con un maximizador de \(F_+\) se tiene
   \(\max F_+\le D_I^+\) y \(\max F_-\ge D_I^-\). Esta última
   desigualdad sólo usa el máximo inferior local y sirve aunque el
   maximizador global inferior esté en otra celda. Las diferencias de
   las demás celdas son no negativas. Sumarlas evita condicionar en la
   celda elegida, que sí puede depender de \(P\).
4. Sea \(J_I=\mathbf1_{\mathcal G}\mathbf1_{\{I\cap E_i\ne\varnothing\}}\).
   Condicionalmente a \(H,G\), \(J_I\) y \(f_I^\pm\) quedan fijados. Si
   \(S\) es una hoja corta de referencia independiente, para cada signo
   \[
       \mathbb E[J_I D_I^\pm(P)]
        =\mathbb E[J_I D_I^\pm(S)] .
   \]
   La ley de la **función** de salida de una sola entrada basta para
   transferir el máximo de la celda. Las medias existen por el recorte
   y los momentos en compactos. Por linealidad se puede usar la misma
   \(S\) en ambas medias.
5. En esa referencia, \(S f_I^+=\max\{SH_i,SH_k-c_I\}\). En el suceso
   de localización, para todo \(z\in I\cap[-L,L]\) el término vencedor
   tiene un inicio en \(I^+\). Si \(J_I=1\), allí ambas entradas
   coinciden. Ese inicio sirve también a \(f_I^-\), incluso con empates.
   Así el coste local transferido es cero salvo un fallo de probabilidad
   **incondicional** \(O(\varepsilon^\infty)\), y siempre está acotado
   por \(\alpha/2\). El número de celdas es \(O(L/q)\). El aporte del
   complemento de \(\mathcal G\) queda acotado por
   \(C_\gamma\alpha\varepsilon^2r^{33}+O(\varepsilon^\infty)\).

## Cancelación y cierre a cuñas

El exterior fija \(m\), los \(H_i\) y el operador final. La ley condicional
de cada \(Z_i\) y la ley vectorial de \(W\) coinciden entre las dos
opciones cortas. Basta esto para cancelar \(\Phi(W)\) y el término
lineal, incluso con el peso \(\psi(B)\). El resto cuesta a lo sumo una
constante por \(\alpha\sum_i\mathbb E|Z_i-W_i|\). La potencia de un paso
es \(\varepsilon^4r^{39}\) y la suma es \(O_\gamma(\varepsilon^{25/64})\).
El extremo temporal sólo requiere la ley de una entrada independiente.

Retener \(B\) permite cambiar la medida para cada perturbación fija y
restar el nivel en \(x_i\). Por aproximación inferior con alturas del
denso reescalado, \(Z_i^n\ge Y_i\). La concentración se usa sólo en la
referencia. En cualquier límite conjunto de \((Z^n,Y)\) el orden persiste
por cerradura. Las dos marginales de cada coordenada coinciden por la ley
de una cuña. Una función estrictamente creciente acotada fuerza igualdad
coordenada a coordenada, también con orígenes repetidos. Esto identifica
la hoja conjunta del candidato. Recién entonces se obtiene preservación
de máximos por orden e igualdad de leyes. El argumento de partición de
tiempos, seguido de extensión desde el arreglo racional, basta para
construir el paisaje sobre el espacio original.

**Control de edición.** En la lectura inicial había ambigüedad de
precedencia en la fórmula de \(D\) y de dominio en \(X_i(1)\).
Verifiqué que la versión indicada arriba ya incluye los paréntesis en
ambos recortes y define aparte el extremo temporal.
