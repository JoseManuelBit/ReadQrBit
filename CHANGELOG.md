# Changelog

Todos los cambios notables de este proyecto serán documentados en este archivo.

El formato está basado en [Keep a Changelog](https://keepachangelog.com/es/1.0.0/),
y este proyecto adhiere a [Semantic Versioning](https://semver.org/lang/es/).

## [1.0.0] - 2025-12-31

### Agregado
- Aplicación inicial de lectura de códigos QR AFIP
- Interfaz gráfica con tkinter
- Decodificación Base64 y parseo JSON
- Modo manual (interactivo con botones)
- Modo automático (--auto para producción)
- Parámetro --timeout para control de tiempo
- Compatibilidad Windows 32 y 64 bits
- Scripts de compilación (build_exe.bat, build_both_versions.bat)
- Suite completa de pruebas automatizadas
- Ejemplos de integración con Clarion 5.5
- Documentación completa en español
- Verificador de compatibilidad de sistema
- Códigos de salida (0=éxito, 1=error, 2=timeout)
- Generación de archivo datos_qr.txt con datos formateados
- Generación de error_qr.txt en modo automático
- Detección automática de URL completa
- Procesamiento automático al pegar URL
- Validación de URL y parámetros
- Manejo robusto de errores

### Características
- Detección automática de arquitectura Python (32/64 bits)
- Procesamiento automático de URL al completarse
- Timeout configurable en modo automático
- Formateo legible de datos AFIP
- Exportación JSON para procesamiento posterior
- Indicador visual de modo automático
- Focus automático en campo de entrada
- Limpieza de datos para nueva lectura
- Confirmación antes de cancelar

### Documentación
- README.md (GitHub)
- INICIO_RAPIDO.txt
- MANUAL_USUARIO.txt
- MODOS_OPERACION.txt
- COMPATIBILIDAD_32_64_BITS.txt
- RESUMEN_COMPATIBILIDAD.txt
- ESTRUCTURA.txt
- INDICE.txt
- ejemplo_clarion_completo.clw
- integracion_clarion.clw

### Scripts
- build_exe.bat - Compilación básica
- build_both_versions.bat - Compilación dual
- install_dependencies.bat - Instalador
- verificar_arquitectura.bat - Verificador
- verificar_compatibilidad.py - Análisis completo
- run_tests.py - Suite de pruebas
- test_decode.py - Prueba de decodificación

[1.0.0]: https://github.com/tu-usuario/ReadQrBit/releases/tag/v1.0.0
