# Hallazgos de la revisión

## El puente HTTP no valida el token

**Estado:** corregido.

El puente acepta peticiones HTTP sin comprobar que `X-Buddy-Token` coincida con el token configurado. Cualquier proceso que pueda acceder al puerto puede, por ejemplo, detener el puente mediante `POST /quit` o consultar `/decision` y liberar la puerta que limita las solicitudes de permiso simultáneas. Esto también afecta a clientes de red cuando el puente se expone con `--listen`.

**Corrección propuesta:** validar el token antes de procesar las rutas y rechazar las peticiones sin credenciales válidas. Añadir pruebas que cubran tanto el rechazo como el acceso autorizado.

Referencia: `tools/buddy_bridge.py`, métodos `Handler.do_GET` y `Handler.do_POST`.

## PlatformIO fuerza el puerto COM5

**Estado:** corregido.

`platformio.ini` fija `upload_port` y `monitor_port` a `COM5`. Los comandos de instalación y del monitor serie fallan cuando la placa utiliza otro puerto, incluidos los sistemas Linux y macOS.

**Corrección propuesta:** eliminar esos valores de la configuración compartida para permitir la detección automática y dejar que cada usuario especifique el puerto localmente cuando sea necesario.

Referencia: `platformio.ini`, entorno `cyd`.
