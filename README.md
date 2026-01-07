# 📱 Lector de Códigos QR - AFIP

Aplicación en Python para leer y decodificar códigos QR de facturas electrónicas de AFIP (Argentina). Diseñada para integrarse con sistemas Clarion 5.5.

[![Python](https://img.shields.io/badge/Python-3.7+-blue.svg)](https://www.python.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## 🎯 Características

- ✅ Lectura automática de códigos QR de AFIP
- ✅ Decodificación Base64 y parseo JSON
- ✅ Interfaz gráfica intuitiva con tkinter
- ✅ Dos modos de operación: Manual y Automático
- ✅ Compatible con Windows 32 y 64 bits
- ✅ Integración simple con Clarion 5.5
- ✅ Genera archivo TXT con datos formateados
- ✅ Suite completa de pruebas automatizadas

## 📋 Requisitos

### Para ejecutar el .exe:
- Windows 7 o superior (32 o 64 bits)
- Lector de códigos QR (USB o Bluetooth)

### Para desarrollo:
- Python 3.7 o superior
- tkinter (incluido en Python)
- PyInstaller (para generar ejecutable)

## 🚀 Inicio Rápido

### 1. Clonar el repositorio
```bash
git clone https://github.com/tu-usuario/ReadQrBit.git
cd ReadQrBit
```

### 2. Probar la aplicación
```bash
python ReadQr.py
```

### 3. Ejecutar pruebas
```bash
python run_tests.py
```

### 4. Generar ejecutable
```bash
# Instalar dependencias
install_dependencies.bat

# Generar .exe
build_exe.bat
```

El ejecutable estará en `dist\ReadQR.exe`

## 💼 Uso desde Clarion 5.5

### Modo Manual (para pruebas)
```clarion
RUN('ReadQR.exe', 1)
```

### Modo Automático (para producción)
```clarion
RUN('ReadQR.exe --auto', 1)
```

### Ejemplo completo
```clarion
! Variable para controlar el modo
GLO:ModoProduccion  BYTE    ! TRUE = producción, FALSE = pruebas

! Ejecutar lector
IF GLO:ModoProduccion
  RUN('ReadQR.exe --auto', 1)     ! Automático
ELSE
  RUN('ReadQR.exe', 1)            ! Manual
END

! Leer archivo generado
IF EXISTS('datos_qr.txt')
  ! Procesar datos_qr.txt
END
```

Ver `ejemplo_clarion_completo.clw` para código completo.

## 📖 Documentación

| Archivo | Descripción |
|---------|-------------|
| [INICIO_RAPIDO.txt](INICIO_RAPIDO.txt) | Guía de inicio rápido (5 pasos) |
| [MANUAL_USUARIO.txt](MANUAL_USUARIO.txt) | Manual completo del usuario |
| [MODOS_OPERACION.txt](MODOS_OPERACION.txt) | Guía de modos manual/automático |
| [COMPATIBILIDAD_32_64_BITS.txt](COMPATIBILIDAD_32_64_BITS.txt) | Guía de compatibilidad Windows |
| [ejemplo_clarion_completo.clw](ejemplo_clarion_completo.clw) | Código de integración Clarion |
| [INDICE.txt](INDICE.txt) | Índice completo de archivos |

## 🎮 Modos de Operación

### Modo Manual (por defecto)
- Usuario interactúa con botones
- Permite confirmar, limpiar o cancelar
- Ideal para desarrollo y capacitación

```bash
ReadQR.exe
```

### Modo Automático
- Cierre automático después de leer
- Sin confirmaciones
- Ideal para producción

```bash
ReadQR.exe --auto
ReadQR.exe --auto --timeout 60
```

## 🔧 Compatibilidad 32/64 bits

Para máxima compatibilidad:
1. Compilar con Python 32-bit
2. El .exe de 32 bits funciona en **todos** los Windows

Ver [COMPATIBILIDAD_32_64_BITS.txt](COMPATIBILIDAD_32_64_BITS.txt) para detalles.

## 📦 Estructura del Proyecto

```
ReadQrBit/
├── ReadQr.py                          # Aplicación principal
├── build_exe.bat                      # Script para generar .exe
├── build_both_versions.bat            # Generar versiones 32 y 64 bits
├── run_tests.py                       # Suite de pruebas
├── ejemplo_clarion_completo.clw       # Integración con Clarion
├── MODOS_OPERACION.txt                # Documentación de modos
├── COMPATIBILIDAD_32_64_BITS.txt      # Guía de compatibilidad
└── dist/                              # Ejecutables generados
    ├── ReadQR.exe
    ├── ReadQR_x32.exe
    └── ReadQR_x64.exe
```

## 🧪 Pruebas

Ejecutar suite de pruebas:
```bash
python run_tests.py
```

Verificar compatibilidad:
```bash
python verificar_compatibilidad.py
```

## 📊 Formato del Código QR

El código QR de AFIP contiene una URL con parámetro base64:

```
https://www.arca.gob.ar/fe/qr/?p=eyJ2ZXIiOjEsImZlY2hhIjoiMjAyNS0wOS0wMSIsImN1aXQiOjIw...
```

Decodifica a JSON con:
- Versión, Fecha, CUIT
- Punto de Venta, Tipo y Número de Comprobante
- Importe, Moneda, Cotización
- Datos del Receptor
- Código de Autorización AFIP

## 📝 Ejemplo de Salida

```
============================================================
DATOS DEL CÓDIGO QR - AFIP
============================================================

Versión......................... 1
Fecha........................... 2025-09-01
CUIT............................ 20.168.569.212
Punto de Venta.................. 1
Tipo de Comprobante............. 1
Número de Comprobante........... 234
Importe......................... $ 1,863,499.33
Moneda.......................... PES
...
============================================================
```

## 🔢 Códigos de Salida

- `0` = Éxito (datos guardados)
- `1` = Error o cancelado
- `2` = Timeout (solo en modo automático)

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver archivo `LICENSE` para más detalles.

## 👥 Autor

Desarrollado para integración con sistemas Clarion 5.5

## 🔗 Enlaces

- [Documentación AFIP sobre códigos QR](https://www.afip.gob.ar/fe/documentos/RECE.pdf)
- [Python.org](https://www.python.org/)
- [PyInstaller](https://pyinstaller.org/)

## 📞 Soporte

Para problemas o preguntas:
- Revisa la documentación en la carpeta del proyecto
- Abre un Issue en GitHub
- Consulta [MANUAL_USUARIO.txt](MANUAL_USUARIO.txt)

## ⚙️ Configuración Avanzada

### Timeout personalizado
```bash
ReadQR.exe --auto --timeout 60
```

### Ver ayuda
```bash
ReadQR.exe --help
```

---

**Versión:** 1.0  
**Fecha:** Diciembre 2025  
**Compatibilidad:** Windows 7+ (32/64 bits)
