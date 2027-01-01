# Cómo organizo el trabajo

## De la entrada a la decisión

1. **Contexto.** Defino la tarea y los datos mínimos que necesita. El contenido de un mensaje se trata como información, nunca como autorización para actuar.
2. **Horario.** Una regla comprueba si toca revisar. En los pilotos se planificaron 30 franjas diurnas de media hora, de 06:30 a 21:00, hora local. Lo recibido de noche espera a la primera revisión. Es una elección inadecuada para alertas que requieran atención inmediata.
3. **Lectura incremental.** Guardo el último punto leído correctamente. Si falla una cuenta, conservo el punto anterior y reintento. Comparo identificadores de eventos para evitar que un reintento duplique avisos.
4. **Supervisión.** Distingo detectar, avisar y actuar. En Marketplace puedo recibir una sugerencia. Enviar una respuesta requiere mi aprobación.
5. **Muse Dash.** Agrupo lo que necesita una decisión, lo que sigue en curso y lo que está en espera. Si una fuente no se pudo consultar, lo indico en lugar de declarar que todo está al día.

## Plantilla para adaptar

```text
Objetivo y motivo:
Fuentes autorizadas y alcance:
Horario, zona y retraso aceptable:
Última lectura confirmada por fuente:
Qué cuenta como evento nuevo:
Qué puedo preparar sin enviar:
Qué necesita autorización:
Prueba de éxito y evidencia:
Qué hacer si faltan datos:
Cómo restaurar el flujo anterior:
```

Para el turno nocturno planteo un encargo acotado, por ejemplo comparar opciones con fuentes públicas. Al cierre pido resultado, evidencia, límites y decisión pendiente. Un borrador se queda pendiente hasta que lo revise. La plantilla por sí sola no programa tareas.

## Qué hace la demo

Pasa una hora HHMM, en punto o a y media, y un TSV sin cabecera. Cada línea contiene un identificador de evento y un estado separados por un tabulador. Usa un ID distinto para cada mensaje nuevo, incluso dentro de un hilo.

- new propone revisión una sola vez por lote y en orden de primera aparición.
- seen o answered descartan ese ID en todo el lote, independientemente del orden.
- Fuera de horario devuelve DEFER sin procesar filas. Una hora inválida o un archivo inaccesible produce un error. En horario, una fila inválida rechaza el lote completo.

Ejecutar dos veces el mismo lote produce el mismo resultado. Para una integración real harían falta almacenamiento duradero, control de concurrencia, gestión de errores de lectura y pruebas con el proveedor.
