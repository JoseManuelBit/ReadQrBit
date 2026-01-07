!===============================================
! INTEGRACIÓN CON CLARION 5.5
! Lector de Códigos QR - AFIP
!===============================================

!-----------------------------------------------
! PASO 1: Ejecutar el programa
!-----------------------------------------------
! Usar RUN para ejecutar el .exe
! Sintaxis: RUN(comando, modo)
! Modo 1 = Esperar a que termine

EJEMPLO_EJECUCION        PROCEDURE
RutaExe                  STRING(255)
Resultado                SIGNED
ArchivoSalida            STRING(255)
  CODE
  ! Definir la ruta del ejecutable
  RutaExe = 'c:\DEVPY\ReadQrBit\dist\ReadQR.exe'
  
  ! Ejecutar el programa y esperar a que termine
  RUN(RutaExe, 1)
  
  ! Verificar si se generó el archivo de salida
  ArchivoSalida = 'datos_qr.txt'
  
  ! Llamar al procedimiento para leer los datos
  LEER_DATOS_QR()
  
  RETURN


!-----------------------------------------------
! PASO 2: Leer el archivo generado
!-----------------------------------------------
LEER_DATOS_QR            PROCEDURE
ArchivoQR                FILE,DRIVER('DOS'),PRE(QR)
RecordQR                   RECORD
Linea                        STRING(500)
                           END
                         END
Linea                    STRING(500)
EnSeccionJSON            BYTE
Ver                      LONG
Fecha                    STRING(10)
Cuit                     STRING(20)
PtoVta                   LONG
TipoCmp                  LONG
NroCmp                   LONG
Importe                  DECIMAL(12,2)
Moneda                   STRING(10)
  CODE
  ! Abrir el archivo generado
  QR:Record.Linea = ''
  QR:ArchivoQR{PROP:Name} = 'datos_qr.txt'
  OPEN(QR:ArchivoQR)
  
  IF ERROR()
    MESSAGE('Error al abrir archivo datos_qr.txt', 'Error')
    RETURN
  END
  
  EnSeccionJSON = 0
  
  ! Leer línea por línea
  LOOP
    CLEAR(QR:Record)
    GET(QR:ArchivoQR)
    IF ERROR() THEN BREAK.
    
    Linea = CLIP(QR:Record.Linea)
    
    ! Detectar si estamos en la sección de datos formateados
    IF INSTRING('Versión', Linea, 1, 1)
      Ver = EXTRACT_VALOR(Linea)
    .
    
    IF INSTRING('Fecha', Linea, 1, 1)
      Fecha = EXTRACT_VALOR_STRING(Linea)
    .
    
    IF INSTRING('CUIT', Linea, 1, 1) AND NOT INSTRING('Versión', Linea, 1, 1)
      Cuit = EXTRACT_VALOR_STRING(Linea)
    .
    
    IF INSTRING('Punto de Venta', Linea, 1, 1)
      PtoVta = EXTRACT_VALOR(Linea)
    .
    
    IF INSTRING('Tipo de Comprobante', Linea, 1, 1)
      TipoCmp = EXTRACT_VALOR(Linea)
    .
    
    IF INSTRING('Número de Comprobante', Linea, 1, 1)
      NroCmp = EXTRACT_VALOR(Linea)
    .
    
    IF INSTRING('Importe', Linea, 1, 1) AND NOT INSTRING('Código', Linea, 1, 1)
      ! Extraer el importe (viene con formato $ 1,863,499.33)
      Importe = EXTRACT_IMPORTE(Linea)
    .
    
    IF INSTRING('Moneda', Linea, 1, 1)
      Moneda = EXTRACT_VALOR_STRING(Linea)
    .
  END
  
  CLOSE(QR:ArchivoQR)
  
  ! Mostrar los datos leídos (para verificación)
  MESSAGE('Datos leídos:|' & |
          'Versión: ' & Ver & '|' & |
          'Fecha: ' & Fecha & '|' & |
          'CUIT: ' & Cuit & '|' & |
          'Punto de Venta: ' & PtoVta & '|' & |
          'Tipo Comprobante: ' & TipoCmp & '|' & |
          'Nro Comprobante: ' & NroCmp & '|' & |
          'Importe: $ ' & FORMAT(Importe, @n12.2) & '|' & |
          'Moneda: ' & Moneda, |
          'Datos del QR')
  
  RETURN


!-----------------------------------------------
! FUNCIONES AUXILIARES
!-----------------------------------------------
EXTRACT_VALOR            PROCEDURE(STRING pLinea)
Valor                    LONG
PosicionPunto            LONG
TextoDespuesPunto        STRING(100)
  CODE
  ! Buscar los puntos que separan el nombre del valor
  PosicionPunto = INSTRING('.', pLinea, 1, -1)  ! Último punto
  
  IF PosicionPunto > 0
    TextoDespuesPunto = SUB(pLinea, PosicionPunto + 1, LEN(pLinea))
    TextoDespuesPunto = CLIP(LEFT(TextoDespuesPunto))  ! Limpiar espacios
    
    ! Remover puntos de miles si existen
    TextoDespuesPunto = REPLACE(TextoDespuesPunto, '.', '')
    
    Valor = VAL(TextoDespuesPunto)
  END
  
  RETURN Valor


EXTRACT_VALOR_STRING     PROCEDURE(STRING pLinea)
ValorString              STRING(100)
PosicionPunto            LONG
  CODE
  ! Buscar los puntos que separan el nombre del valor
  PosicionPunto = INSTRING('.', pLinea, 1, -1)  ! Último punto
  
  IF PosicionPunto > 0
    ValorString = SUB(pLinea, PosicionPunto + 1, LEN(pLinea))
    ValorString = CLIP(LEFT(ValorString))  ! Limpiar espacios
  END
  
  RETURN ValorString


EXTRACT_IMPORTE          PROCEDURE(STRING pLinea)
ImporteDecimal           DECIMAL(12,2)
PosicionPunto            LONG
TextoImporte             STRING(100)
TextoLimpio              STRING(100)
i                        LONG
  CODE
  ! Buscar los puntos que separan el nombre del valor
  PosicionPunto = INSTRING('.', pLinea, 1, -1)  ! Último punto
  
  IF PosicionPunto > 0
    TextoImporte = SUB(pLinea, PosicionPunto + 1, LEN(pLinea))
    TextoImporte = CLIP(LEFT(TextoImporte))  ! Limpiar espacios
    
    ! Remover el símbolo $ y espacios
    TextoImporte = REPLACE(TextoImporte, '$', '')
    TextoImporte = REPLACE(TextoImporte, ' ', '')
    
    ! Remover separadores de miles (comas)
    TextoImporte = REPLACE(TextoImporte, ',', '')
    
    ! Convertir a decimal
    ImporteDecimal = VAL(TextoImporte)
  END
  
  RETURN ImporteDecimal


!===============================================
! ALTERNATIVA: Usar JSON directamente
! Si tiene soporte JSON en Clarion
!===============================================

! NOTA: Clarion 5.5 no tiene soporte nativo de JSON
! Se recomienda usar el método de lectura del archivo
! formateado como se muestra arriba.

!===============================================
! EJEMPLO DE USO COMPLETO
!===============================================

EJEMPLO_COMPLETO         PROCEDURE
  CODE
  ! 1. Ejecutar el lector de QR
  RUN('c:\DEVPY\ReadQrBit\dist\ReadQR.exe', 1)
  
  ! 2. Leer los datos generados
  LEER_DATOS_QR()
  
  ! 3. Usar los datos en su aplicación
  ! (Los datos ya están en las variables globales)
  
  RETURN
