# Acoplamiento molecular de bombykol y bombykal en BmorOR4 de *Bombyx mori*

**Bioinformática · Bioquímica · Universidad de La Frontera**

## Pregunta y objetivo

¿Cambian la orientación y la puntuación de unión predicha al sustituir el alcohol terminal del bombykol por el aldehído del bombykal? Se compararon ambos ligandos en una misma cavidad del receptor olfativo BmorOR4. Las mejores poses compartieron 16 residuos próximos y difirieron en apenas **0,024 kcal/mol**. La diferencia más visible fue la orientación del extremo oxigenado.

## Función del receptor e hipótesis

BmorOR4 pertenece a la familia de receptores olfativos de insectos, que participan en la detección de compuestos químicos ambientales [1]. En *B. mori* se ha descrito el reconocimiento de bombykol y bombykal por BmorOR1 y BmorOR3, respectivamente [2]. Para BmorOR4 se evaluó la compatibilidad estructural con ambos compuestos sin asumir que sean sus ligandos fisiológicos.

Ambos ligandos poseen una cadena de 16 carbonos con configuración 10E,12Z. Se planteó que la cadena ocuparía una región común de la cavidad y que el grupo terminal modificaría los contactos polares y la puntuación de acoplamiento.

## Selección del modelo y del sitio de unión

Se modeló la secuencia de 424 aminoácidos como monómero mediante ColabFold con AlphaFold2-pTM. Entre cinco predicciones se eligió el modelo 3 relajado, primero en la clasificación. Su pLDDT medio fue 90,56, su pTM fue 0,89 y 397 de 424 residuos presentaron pLDDT ≥ 70. La superposición de los 424 carbonos alfa con el modelo de AlphaFold DB Q5FBD9 recuperado mediante SWISS-MODEL dio un RMSD de 0,565 Å. Ambos modelos comparten metodología, por lo que esta concordancia tiene valor comparativo y requiere validación experimental.

| Plantilla de SWISS-MODEL | Identidad | GMQE | Procedencia |
|---|---:|---:|---|
| Q5FBD9 | 100 % | 0,89 | Predicción de BmorOR4 con AlphaFold |
| 7LIG | 15,23 % | 0,57 | MhOR5 de *Machilis hrabei* con DEET, crio-EM, 2,90 Å |
| 7LID | 15,23 % | 0,56 | MhOR5 con eugenol, crio-EM, 2,90 Å |

La baja identidad de las dos estructuras experimentales [3] limita la transferencia directa de sus contactos a BmorOR4. DeepTMHMM predijo seis segmentos transmembrana (60–77, 88–110, 152–167, 209–238, 301–317 y 330–350). La diferencia frente a los siete segmentos característicos de esta familia introduce incertidumbre en la asignación de los lados intracelular y extracelular.

PrankWeb con conservación evolutiva identificó tres cavidades. Se eligió el Pocket 1 por su puntuación de 13,16 frente a 3,12 y 2,08. Su probabilidad estimada de constituir un sitio de unión fue 63,8 %. Esta cifra describe la cavidad y no expresa afinidad por un ligando específico. Sus 14 residuos presentaron un pLDDT medio de 94,06. DeepTMHMM situó 13 en segmentos transmembrana y a Arg329 en el límite extracelular predicho.

![Receptor y caja de búsqueda](08_Figuras/GridBox.png)

*Figura 1. BmorOR4 en celeste, residuos del Pocket 1 en naranja y caja de búsqueda en rojo. La caja también abarca parte del Pocket 2.*

## Diseño del docking

Se prepararon con Meeko el receptor rígido y los ligandos flexibles a partir de los conformeros 3D de PubChem [4]. Se utilizaron 13 grados de libertad torsional para bombykol y 12 para bombykal. AutoDock Vina 1.2.5 [5] exploró una caja de 24 × 24 × 24 Å centrada en (12,2882, −7,1407, −3,0086) Å, con espaciado de 0,375 Å, exhaustividad 32, semilla 42 y hasta nueve poses por ligando.

Se compararon las poses en el sistema de coordenadas original del receptor. Se consideró próximo todo residuo con al menos un átomo pesado a ≤ 4 Å de un átomo pesado del ligando. Las distancias se calcularon con el PDB relajado y las coordenadas PDBQT de salida. Las figuras se generaron en PyMOL.

## Resultados

| Pose | Bombykol (kcal/mol) | Bombykal (kcal/mol) |
|---:|---:|---:|
| **1** | **−6,967** | **−6,943** |
| 2 | −6,845 | −6,914 |
| 3 | −6,844 | −6,739 |
| 4 | −6,596 | −6,678 |
| 5 | −6,583 | −6,500 |
| 6 | −6,542 | −6,018 |
| 7 | −6,141 | −6,003 |
| 8 | −6,098 | −5,832 |
| 9 | −5,968 | −5,693 |

Cada columna corresponde al orden de puntuación de un ligando. Las poses constituyen alternativas de una misma búsqueda y no son réplicas independientes.

![Bombykol en el sitio de unión](08_Figuras/BmorOR4_Bombykol.png)

*Figura 2. Primera pose del bombykol en verde. Las líneas señalan distancias del oxígeno del alcohol al oxígeno carbonílico del esqueleto de Phe165 (3,16 Å) y al nitrógeno NH2 de Arg329 (3,17 Å). PyMOL redondea ambas a 3,2 Å.*

El bombykol presentó 18 residuos próximos. Aunque la distancia a Phe165 es corta, el ángulo O–H···O calculado con el hidrógeno explícito de la pose fue de aproximadamente 22°. El hidrógeno apunta en dirección desfavorable para donar un puente al carbonilo. La distancia a Arg329 se informa como proximidad polar.

![Bombykal en el sitio de unión](08_Figuras/BmorOR4_Bombykal.png)

*Figura 3. Primera pose del bombykal en naranja. El oxígeno del aldehído se orienta hacia Ile337 y Phe226. Su distancia al carbono CD1 de Ile337 es 3,35 Å.*

El bombykal presentó 16 residuos próximos, todos compartidos con el bombykol. Solo His191 y Gln340 quedaron dentro del umbral exclusivamente para el alcohol. En ambos casos, 11 de los 14 residuos del Pocket 1 quedaron a ≤ 4 Å del ligando.

![Superposición de las mejores poses](08_Figuras/Superposicion.png)

*Figura 4. Superposición de las primeras poses obtenidas en cálculos separados. Las cadenas del bombykol (verde) y del bombykal (naranja) coinciden parcialmente, mientras que sus oxígenos (rojo) quedan separados por 11,79 Å. La figura compara dos alternativas de ocupación.*

## Discusión y conclusión

La presencia de 16 residuos comunes concuerda con el alojamiento de las cadenas hidrocarbonadas en una región compartida. La orientación de los grupos terminales depende de la pose elegida. En la segunda pose del bombykal, su oxígeno queda a solo 0,30 Å de la posición del oxígeno del bombykol en su primera pose. Esta alternativa difiere en apenas 0,029 kcal/mol del mejor resultado del bombykal. Por ello, sería prematuro atribuir la diferencia de orientación exclusivamente al cambio de alcohol a aldehído.

El bombykol obtuvo la puntuación más favorable por 0,024 kcal/mol. Con una sola semilla, el receptor rígido y un monómero modelado sin membrana explícita ni correceptor Orco, los resultados respaldan la ocupación de una cavidad común y dejan abierta la hipótesis de selectividad. Para evaluar la estabilidad de las orientaciones se podrían repetir las búsquedas con distintas semillas. La activación de BmorOR4 por estos compuestos requiere evidencia funcional independiente.

## Fuentes y registros

1. NCBI Gene. [Or-4 de *Bombyx mori*](https://www.ncbi.nlm.nih.gov/gene/692471). [AlphaFold DB Q5FBD9](https://alphafold.ebi.ac.uk/entry/Q5FBD9).
2. Nakagawa et al. (2005). [Insect sex-pheromone signals mediated by specific combinations of olfactory receptors](https://pubmed.ncbi.nlm.nih.gov/15692016/). *Science*.
3. RCSB Protein Data Bank. [MhOR5 con DEET](https://www.rcsb.org/structure/7LIG) y [MhOR5 con eugenol](https://www.rcsb.org/structure/7LID).
4. PubChem. [Bombykol, CID 445128](https://pubchem.ncbi.nlm.nih.gov/compound/445128) y [bombykal, CID 10922550](https://pubchem.ncbi.nlm.nih.gov/compound/10922550).
5. [Preparación con Meeko](https://meeko.readthedocs.io/en/develop/tutorial1.html) y [documentación de AutoDock Vina](https://autodock-vina.readthedocs.io/en/stable/docking_basic.html).

Datos originales de Vina · [Bombykol](06_Docking/bombykol_log.txt) · [Bombykal](06_Docking/bombykal_log.txt) · [Configuración](06_Docking/config.txt)
