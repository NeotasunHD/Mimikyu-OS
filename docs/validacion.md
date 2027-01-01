# ¿Cuándo retirar la automatización anterior?

Resumen anonimizado de los registros propios del piloto. Las cifras se refieren a observaciones del sistema privado. El repositorio permite probar la lógica del ejemplo, pero esos resultados históricos no se pueden reconstruir con los datos sintéticos.

## Correo · 20–23 de diciembre de 2026

Un primer piloto dejó fuera cuatro casos al consultar solo una cuenta y filtrar categorías. La revisión original seguía activa. Amplié la consulta a ambas cuentas y recuperé los cuatro casos en la revisión retrospectiva.

Durante unas 72 horas, el piloto corregido registró 91 franjas frente a 145 ejecuciones de referencia. Detectó los casos de las 17 ejecuciones que habían generado aviso o resumen. En tres ocasiones registró un evento sin elevarlo como la versión anterior. Detectar y avisar son métricas distintas. Tras la comparación se desactivó la rutina anterior conservando su definición.

## Marketplace · 23 de diciembre de 2026 – 1 de enero de 2027

En las dos primeras revisiones de tres días no hubo mensajes nuevos. Aplazamos el cambio. Al cabo de nueve días se habían observado seis casos reales, detectados por ambos flujos. El piloto registró 267 de 271 franjas previstas. Las cuatro restantes se recuperaron en la revisión siguiente con retrasos de hasta aproximadamente una hora. La referencia registró 433 ejecuciones.

Se comprobó la recuperación de un mensaje nocturno y la ausencia de avisos repetidos para conversaciones atendidas. Quedó sin probar una contraoferta autónomamente preparada ante una oferta baja aún sin contestar. Se activaron las sugerencias del piloto y se desactivó la rutina previa. El envío exige confirmación.

## Qué se puede concluir

Pasar de 48 a 30 activaciones programadas por día y flujo implica 36 menos entre ambos en un día ordinario. Es una previsión de frecuencia. Durante la comparación se ejecutaban ambos sistemas. El coste, el consumo y el ahorro real posterior siguen sin cuantificar. Seis casos tampoco garantizan cobertura futura.

## Procedimiento reutilizable

Conservar la versión previa. Ejecutar la nueva en paralelo sin enviar avisos duplicados. Comparar por evento las detecciones, los avisos, los retrasos y las omisiones. Probar una interrupción y una recuperación. Si faltan casos, ampliar la muestra. Si hay pérdidas, detener la migración. Para revertir, silenciar la nueva y reactivar la anterior desde el último punto confirmado, revisando duplicados.
