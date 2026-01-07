!================================================================
! EJEMPLO COMPLETO DE INTEGRACIÓN CLARION 5.5
! Lector de Códigos QR - AFIP
! Versión: 1.0
!================================================================

!----------------------------------------------------------------
! ESTRUCTURAS DE DATOS
!----------------------------------------------------------------

! Registro para almacenar los datos del QR
DatosQR                  GROUP,PRE(QR)
Version                    LONG
Fecha                      STRING(10)    ! YYYY-MM-DD
Cuit                       STRING(20)    ! CUIT del emisor
PuntoVenta                 LONG
TipoComprobante            LONG
NumeroComprobante          LONG
Importe                    DECIMAL(15,2)
Moneda                     STRING(10)
Cotizacion                 DECIMAL(10,4)
TipoDocReceptor            LONG
NumeroDocReceptor          STRING(20)
TipoCodAutorizacion        STRING(5)
CodigoAutorizacion         STRING(20)
                         END

! Variables globales
RutaExe                  STRING(255)
ArchivoSalida            STRING(255)
LineaTexto               STRING(1000)
ResultadoEjecucion       BYTE


!----------------------------------------------------------------
! PROCEDIMIENTO PRINCIPAL
! Ejecuta el lector de QR y procesa los datos
!----------------------------------------------------------------

LEER_CODIGO_QR           PROCEDURE
ModoProduccion           BYTE(TRUE)   ! TRUE = automático, FALSE = manual
  CODE
  ! Limpiar datos anteriores
  CLEAR(DatosQR)
  
  ! Configurar rutas
  RutaExe = 'c:\DEVPY\ReadQrBit\dist\ReadQR.exe'
  ArchivoSalida = 'datos_qr.txt'
  
  ! Eliminar archivo anterior si existe
  REMOVE(ArchivoSalida)
  
  ! Ejecutar el lector de QR
  ! En MODO PRODUCCIÓN: usa --auto para que se cierre automáticamente
  ! En MODO PRUEBAS: sin parámetros para ver la ventana y botones
  
  IF ModoProduccion
    ! PRODUCCIÓN: Modo automático - cierra solo después de leer
    RUN(RutaExe & ' --auto', 1)
  ELSE
    ! PRUEBAS: Modo manual - usuario usa botones
    RUN(RutaExe, 1)
  END
  
  ! Verificar si se generó el archivo
  IF NOT EXISTS(ArchivoSalida)
    MESSAGE('No se generó el archivo de datos.|' & |
            'Es posible que el usuario haya cancelado.', |
            'Información', ICON:Asterisk)
    RETURN
  END
  
  ! Leer y procesar los datos
  IF PROCESAR_ARCHIVO_QR()
    ! Datos leídos correctamente
    MOSTRAR_DATOS_QR()
    RETURN
  ELSE
    MESSAGE('Error al procesar el archivo de datos', |
            'Error', ICON:Exclamation)
    RETURN
  END


!----------------------------------------------------------------
! PROCESAR_ARCHIVO_QR
! Lee el archivo generado y extrae los datos
!----------------------------------------------------------------

PROCESAR_ARCHIVO_QR      PROCEDURE
ArchivoQR                FILE,DRIVER('DOS'),PRE(AQR)
RecordQR                   RECORD
Linea                        STRING(1000)
                           END
                         END
Linea                    STRING(1000)
PosInicio                LONG
PosFin                   LONG
Valor                    STRING(500)
Exito                    BYTE(FALSE)
  CODE
  ! Abrir el archivo
  AQR:RecordQR.Linea = ''
  AQR:ArchivoQR{PROP:Name} = 'datos_qr.txt'
  OPEN(AQR:ArchivoQR, READ_ONLY)
  
  IF ERROR()
    MESSAGE('Error al abrir el archivo: datos_qr.txt', |
            'Error', ICON:Exclamation)
    RETURN FALSE
  END
  
  ! Leer línea por línea
  LOOP
    CLEAR(AQR:RecordQR)
    GET(AQR:ArchivoQR)
    IF ERROR() THEN BREAK.
    
    Linea = CLIP(AQR:RecordQR.Linea)
    
    ! Buscar y extraer cada campo
    ! Formato: "Campo........................ Valor"
    
    IF INSTRING('Versión', Linea, 1, 1) AND |
       NOT INSTRING('Código', Linea, 1, 1)
      QR:Version = EXTRAER_NUMERO(Linea)
    .
    
    IF INSTRING('Fecha', Linea, 1, 1)
      QR:Fecha = EXTRAER_TEXTO(Linea)
    .
    
    IF INSTRING('CUIT', Linea, 1, 1) AND |
       NOT INSTRING('Versión', Linea, 1, 1)
      QR:Cuit = EXTRAER_TEXTO(Linea)
    .
    
    IF INSTRING('Punto de Venta', Linea, 1, 1)
      QR:PuntoVenta = EXTRAER_NUMERO(Linea)
    .
    
    IF INSTRING('Tipo de Comprobante', Linea, 1, 1)
      QR:TipoComprobante = EXTRAER_NUMERO(Linea)
    .
    
    IF INSTRING('Número de Comprobante', Linea, 1, 1)
      QR:NumeroComprobante = EXTRAER_NUMERO(Linea)
    .
    
    IF INSTRING('Importe', Linea, 1, 1) AND |
       NOT INSTRING('Código', Linea, 1, 1)
      QR:Importe = EXTRAER_IMPORTE(Linea)
    .
    
    IF INSTRING('Moneda', Linea, 1, 1)
      QR:Moneda = EXTRAER_TEXTO(Linea)
    .
    
    IF INSTRING('Cotización', Linea, 1, 1)
      QR:Cotizacion = EXTRAER_DECIMAL(Linea)
    .
    
    IF INSTRING('Tipo Doc. Receptor', Linea, 1, 1)
      QR:TipoDocReceptor = EXTRAER_NUMERO(Linea)
    .
    
    IF INSTRING('Nro. Doc. Receptor', Linea, 1, 1)
      QR:NumeroDocReceptor = EXTRAER_TEXTO(Linea)
    .
    
    IF INSTRING('Tipo Código Autorización', Linea, 1, 1)
      QR:TipoCodAutorizacion = EXTRAER_TEXTO(Linea)
    .
    
    IF INSTRING('Código de Autorización', Linea, 1, 1)
      QR:CodigoAutorizacion = EXTRAER_TEXTO(Linea)
    .
    
  END
  
  CLOSE(AQR:ArchivoQR)
  
  ! Verificar que se hayan leído datos
  IF QR:NumeroComprobante > 0
    Exito = TRUE
  END
  
  RETURN Exito


!----------------------------------------------------------------
! FUNCIONES AUXILIARES DE EXTRACCIÓN
!----------------------------------------------------------------

EXTRAER_NUMERO           PROCEDURE(STRING pLinea)
Resultado                LONG
PosUltimoPunto           LONG
TextoDespues             STRING(500)
TextoLimpio              STRING(500)
i                        LONG
  CODE
  ! Buscar el último punto en la línea
  PosUltimoPunto = 0
  LOOP i = 1 TO LEN(CLIP(pLinea))
    IF pLinea[i] = '.'
      PosUltimoPunto = i
    END
  END
  
  IF PosUltimoPunto > 0
    ! Extraer texto después del último punto
    TextoDespues = SUB(pLinea, PosUltimoPunto + 1, LEN(pLinea))
    TextoDespues = CLIP(LEFT(TextoDespues))
    
    ! Limpiar puntos de separación de miles
    TextoLimpio = ''
    LOOP i = 1 TO LEN(CLIP(TextoDespues))
      IF TextoDespues[i] <> '.'
        TextoLimpio = CLIP(TextoLimpio) & TextoDespues[i]
      END
    END
    
    ! Convertir a número
    Resultado = VAL(TextoLimpio)
  END
  
  RETURN Resultado


EXTRAER_TEXTO            PROCEDURE(STRING pLinea)
Resultado                STRING(500)
PosUltimoPunto           LONG
i                        LONG
  CODE
  ! Buscar el último punto en la línea
  PosUltimoPunto = 0
  LOOP i = 1 TO LEN(CLIP(pLinea))
    IF pLinea[i] = '.'
      PosUltimoPunto = i
    END
  END
  
  IF PosUltimoPunto > 0
    ! Extraer texto después del último punto
    Resultado = SUB(pLinea, PosUltimoPunto + 1, LEN(pLinea))
    Resultado = CLIP(LEFT(Resultado))
  END
  
  RETURN Resultado


EXTRAER_IMPORTE          PROCEDURE(STRING pLinea)
ImporteDecimal           DECIMAL(15,2)
PosUltimoPunto           LONG
TextoImporte             STRING(500)
TextoLimpio              STRING(500)
i                        LONG
c                        STRING(1)
  CODE
  ! Buscar el último punto en la línea
  PosUltimoPunto = 0
  LOOP i = 1 TO LEN(CLIP(pLinea))
    IF pLinea[i] = '.'
      PosUltimoPunto = i
    END
  END
  
  IF PosUltimoPunto > 0
    ! Extraer texto después del último punto
    TextoImporte = SUB(pLinea, PosUltimoPunto + 1, LEN(pLinea))
    TextoImporte = CLIP(LEFT(TextoImporte))
    
    ! Limpiar caracteres no numéricos (excepto el punto decimal)
    TextoLimpio = ''
    LOOP i = 1 TO LEN(CLIP(TextoImporte))
      c = TextoImporte[i]
      IF INSTRING(c, '0123456789.', 1, 1)
        ! Es número o punto decimal
        IF c = '.' AND INSTRING('.', TextoLimpio, 1, 1)
          ! Ya hay un punto, ignorar (separador de miles)
        ELSE
          TextoLimpio = CLIP(TextoLimpio) & c
        END
      END
    END
    
    ! Remover separadores de miles (comas si las hubiera)
    TextoLimpio = REPLACE(TextoLimpio, ',', '')
    
    ! Convertir a decimal
    IF LEN(CLIP(TextoLimpio))
      ImporteDecimal = VAL(TextoLimpio)
    END
  END
  
  RETURN ImporteDecimal


EXTRAER_DECIMAL          PROCEDURE(STRING pLinea)
DecimalResult            DECIMAL(10,4)
  CODE
  ! Usar la misma función que para importes
  DecimalResult = EXTRAER_IMPORTE(pLinea)
  RETURN DecimalResult


!----------------------------------------------------------------
! MOSTRAR_DATOS_QR
! Muestra los datos leídos en un mensaje
!----------------------------------------------------------------

MOSTRAR_DATOS_QR         PROCEDURE
Mensaje                  STRING(2000)
  CODE
  Mensaje = 'DATOS DEL CÓDIGO QR LEÍDOS CORRECTAMENTE' & '<13,10,13,10>'
  
  Mensaje = CLIP(Mensaje) & 'Versión: ' & QR:Version & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Fecha: ' & CLIP(QR:Fecha) & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'CUIT: ' & CLIP(QR:Cuit) & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Punto de Venta: ' & QR:PuntoVenta & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Tipo Comprobante: ' & QR:TipoComprobante & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Nro. Comprobante: ' & QR:NumeroComprobante & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Importe: $ ' & FORMAT(QR:Importe, @n15.2) & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Moneda: ' & CLIP(QR:Moneda) & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Nro. Doc. Receptor: ' & CLIP(QR:NumeroDocReceptor) & '<13,10>'
  Mensaje = CLIP(Mensaje) & 'Código Autorización: ' & CLIP(QR:CodigoAutorizacion)
  
  MESSAGE(Mensaje, 'Datos del Código QR', ICON:Asterisk)
  
  RETURN


!----------------------------------------------------------------
! EJEMPLO DE USO EN UNA VENTANA
!----------------------------------------------------------------

VENTANA_EJEMPLO          WINDOW('Lectura de Código QR'),AT(,,350,200),CENTER,GRAY
  BUTTON('Leer Código QR'),AT(20,20,150,20),USE(?BtnLeerQR)
  STRING(@s50),AT(20,50,310,),USE(QR:Cuit)
  STRING(@n6),AT(20,70,310,),USE(QR:NumeroComprobante)
  STRING(@n15.2),AT(20,90,310,),USE(QR:Importe)
  BUTTON('Salir'),AT(20,170,100,20),USE(?BtnSalir)
END

VENTANA_EJEMPLO_CODE     PROCEDURE
  CODE
  OPEN(VENTANA_EJEMPLO)
  
  LOOP
    ACCEPT
    
    CASE ACCEPTED()
    OF ?BtnLeerQR
      ! Leer código QR
      LEER_CODIGO_QR()
      
      ! Los datos están en la estructura DatosQR (QR:...)
      ! Se actualizan automáticamente en la ventana
      DISPLAY
      
    OF ?BtnSalir
      BREAK
    END
  END
  
  CLOSE(VENTANA_EJEMPLO)
  RETURN


!================================================================
! FIN DEL EJEMPLO
!================================================================

! NOTAS IMPORTANTES:
!
! 1. Ajustar la ruta del ejecutable según su instalación:
!    RutaExe = 'c:\DEVPY\ReadQrBit\dist\ReadQR.exe'
!
! 2. MODOS DE OPERACIÓN:
!
!    MODO AUTOMÁTICO (PRODUCCIÓN):
!    - Comando: RUN(RutaExe & ' --auto', 1)
!    - Se cierra automáticamente después de leer el QR
!    - No muestra mensajes de confirmación
!    - Ideal para producción
!
!    MODO MANUAL (PRUEBAS):
!    - Comando: RUN(RutaExe, 1)
!    - Usuario ve la ventana y usa los botones
!    - Muestra mensajes de confirmación
!    - Ideal para desarrollo y pruebas
!
! 3. TIMEOUT en modo automático:
!    - Por defecto: 30 segundos
!    - Personalizar: RUN(RutaExe & ' --auto --timeout 60', 1)
!    - Si no se escanea nada, se cierra automáticamente
!
! 4. CÓDIGOS DE SALIDA:
!    - 0 = Éxito (datos guardados)
!    - 1 = Error o cancelado
!    - 2 = Timeout (solo en modo automático)
!
! 5. El archivo datos_qr.txt se genera en la carpeta actual
!    donde se ejecuta la aplicación Clarion
!
! 6. Los datos quedan en la estructura DatosQR (QR:...)
!    listos para usar en su aplicación
!
! 7. Puede integrar este código en sus ventanas y reportes
!    existentes según sus necesidades
!
!================================================================
! EJEMPLO DE USO CON VARIABLE DE ENTORNO
!================================================================

! Usar una variable global para controlar el modo
GLO:ModoProduccion      BYTE    ! TRUE en producción, FALSE en desarrollo

! En el código de inicio de la aplicación:
!   GLO:ModoProduccion = TRUE   ! Para producción
!   GLO:ModoProduccion = FALSE  ! Para pruebas

! Luego en LEER_CODIGO_QR usar:
!   IF GLO:ModoProduccion
!     RUN(RutaExe & ' --auto', 1)
!   ELSE
!     RUN(RutaExe, 1)
!   END
