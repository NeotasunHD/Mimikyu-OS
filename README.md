# Mimikyu OS

**Español** · [English](en/README.md) · [Casos reales](docs/validacion.md) · [Historial](CHANGELOG.md)

¿Cómo sé que mi asistente sigue detectando mensajes importantes cuando reduzco la frecuencia de revisión?

Este proyecto documenta cómo he configurado mi asistente personal sobre Muse mientras me preparo para estudiar Administración de Sistemas Informáticos en Red (ASIR). Llamo Mimikyu OS a ese conjunto de reglas, tareas y controles. La versión 2.6 corresponde a la optimización por etapas del sistema privado. Aquí comparto el método y una demostración independiente.

**[Prueba seis prompts reutilizables](prompts/README.md)** para contexto personal, correo, Marketplace, panel diario, turno nocturno y validación. Cada uno incluye un caso de prueba.

## Prueba la idea en un minuto

Desde la raíz, en Linux con Bash, awk y las utilidades habituales del sistema, ejecuta cada línea por separado.

```bash
bash scripts/review.sh 0600 examples/events.tsv
bash scripts/review.sh 0630 examples/events.tsv
bash tests/test.sh
```

A las 06:00 verás DEFER. A las 06:30 hay cinco filas. Antes de probarlo, ¿cuántos avisos propondrías si una está repetida, otra ya se ha atendido y otra ya se ha visto? [Compara tu respuesta](examples/expected.tsv). La última orden ejecuta las pruebas y termina con PASS si se cumplen las expectativas. Los mensajes de uso en la salida de errores corresponden a entradas inválidas deliberadas.

La demo solo lee datos locales. Puedes probarla sin cuentas, credenciales, IA ni conexión. El código se ha escrito para este ejemplo. Los conectores privados, sus registros y la configuración personal quedan fuera del repositorio.

## Guía del proyecto

- [Arquitectura y plantilla de trabajo](docs/metodo.md) para adaptar el método, el panel y el turno nocturno.
- [Correo y Marketplace](docs/validacion.md) con los fallos detectados, las pruebas en paralelo y sus límites.
- [Seguridad y contribuciones](SECURITY.md) y [licencia MIT](LICENSE).

Proyecto personal independiente. Muse y las integraciones externas se necesitan para reproducir los flujos privados. La demo simula un único lote y carece de persistencia, programación real y envío de mensajes.
