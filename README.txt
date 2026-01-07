========================================
LECTOR DE CÓDIGO QR - AFIP
========================================

DESCRIPCIÓN:
-----------
Aplicación para leer códigos QR de facturas electrónicas AFIP.
Decodifica el parámetro base64 y muestra los datos del comprobante.

FUNCIONAMIENTO:
--------------
1. Al ejecutar, se abre una ventana con un campo de entrada con el foco activo
2. Escanee el código QR con el lector (se ingresará automáticamente la URL)
3. Presione ENTER o espere a que se procese automáticamente
4. Los datos decodificados se mostrarán en pantalla
5. Opciones disponibles:
   
   MODO MANUAL (por defecto):
   - CONFIRMAR: Guarda los datos en 'datos_qr.txt' y cierra la aplicación
   - LIMPIAR: Borra los datos y permite leer otro código QR
   - CANCELAR: Cierra la aplicación sin guardar
   
   MODO AUTOMÁTICO (--auto):
   - Se guarda y cierra automáticamente después de leer el QR
   - Ideal para producción
   - Comando: ReadQR.exe --auto

MODOS DE OPERACIÓN:
------------------
Ver archivo: MODOS_OPERACION.txt para detalles completos.

MODO MANUAL (desarrollo/pruebas):
  Comando: ReadQR.exe
  Usuario interactúa con botones

MODO AUTOMÁTICO (producción):
  Comando: ReadQR.exe --auto
  Cierre automático después de leer QR
  
  Desde Clarion:
    RUN('ReadQR.exe --auto', 1)  ! Producción
    RUN('ReadQR.exe', 1)          ! Pruebas

FORMATO DEL QR:
--------------
URL: https://www.arca.gob.ar/fe/qr/?p=[base64]
El parámetro 'p' contiene un JSON en base64 con los siguientes datos:
- Versión
- Fecha
- CUIT
- Punto de Venta
- Tipo de Comprobante
- Número de Comprobante
- Importe
- Moneda
- Cotización
- Tipo Doc. Receptor
- Nro. Doc. Receptor
- Tipo Código Autorización
- Código de Autorización

ARCHIVO DE SALIDA:
-----------------
datos_qr.txt - Contiene los datos formateados y el JSON original

GENERACIÓN DEL .EXE:
-------------------
Para generar el archivo ejecutable:

1. Instalar PyInstaller:
   pip install pyinstaller

2. Ejecutar el batch:
   build_exe.bat

3. El archivo ReadQR.exe se generará en la carpeta 'dist'

COMPATIBILIDAD 32/64 BITS:
-------------------------
Para máxima compatibilidad (recomendado):
  - Usar Python 32-bit para compilar
  - El .exe de 32 bits funciona en Windows de 32 Y 64 bits
  - Ver archivo: COMPATIBILIDAD_32_64_BITS.txt

Para generar ambas versiones:
  - Ejecutar: build_both_versions.bat
  - Requiere Python 32-bit Y 64-bit instalados

LLAMADA DESDE CLARION 5.5:
-------------------------
Puede ejecutar el .exe desde Clarion usando:
   RUN('ReadQR.exe', 1)

Luego leer el archivo datos_qr.txt generado para obtener los datos.

EJEMPLO DE CÓDIGO QR:
--------------------
https://www.arca.gob.ar/fe/qr/?p=eyJ2ZXIiOjEsImZlY2hhIjoiMjAyNS0wOS0wMSIsImN1aXQiOjIwMTY4NTY5MjEyLCJwdG9WdGEiOjEsInRpcG9DbXAiOjEsIm5yb0NtcCI6MjM0LCJpbXBvcnRlIjoxODYzNDk5LjMzLCJtb25lZGEiOiJQRVMiLCJjdHoiOjEsInRpcG9Eb2NSZWMiOjgwLCJucm9Eb2NSZWMiOjMwNTI3MTUxNDUzLCJ0aXBvQ29kQXV0IjoiRSIsImNvZEF1dCI6NzUzNTI0MDA5NzQ4Nzh9
