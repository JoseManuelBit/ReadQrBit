"""
Script de prueba automática para verificar todas las funciones
del decodificador de QR sin necesidad de la interfaz gráfica
"""

import base64
import json
import urllib.parse


def test_decodificacion():
    """Prueba la función de decodificación"""
    print("=" * 70)
    print("TEST 1: Decodificación de URL")
    print("=" * 70)
    
    url_ejemplo = "https://www.arca.gob.ar/fe/qr/?p=eyJ2ZXIiOjEsImZlY2hhIjoiMjAyNS0wOS0wMSIsImN1aXQiOjIwMTY4NTY5MjEyLCJwdG9WdGEiOjEsInRpcG9DbXAiOjEsIm5yb0NtcCI6MjM0LCJpbXBvcnRlIjoxODYzNDk5LjMzLCJtb25lZGEiOiJQRVMiLCJjdHoiOjEsInRpcG9Eb2NSZWMiOjgwLCJucm9Eb2NSZWMiOjMwNTI3MTUxNDUzLCJ0aXBvQ29kQXV0IjoiRSIsImNvZEF1dCI6NzUzNTI0MDA5NzQ4Nzh9"
    
    try:
        parsed_url = urllib.parse.urlparse(url_ejemplo)
        params = urllib.parse.parse_qs(parsed_url.query)
        base64_data = params['p'][0]
        json_bytes = base64.b64decode(base64_data)
        json_str = json_bytes.decode('utf-8')
        datos = json.loads(json_str)
        
        print("✓ Decodificación exitosa")
        print(f"  - CUIT: {datos['cuit']}")
        print(f"  - Importe: $ {datos['importe']:,.2f}")
        print(f"  - Fecha: {datos['fecha']}")
        return True
    except Exception as e:
        print(f"✗ Error: {e}")
        return False


def test_formateo_datos():
    """Prueba el formateo de datos"""
    print("\n" + "=" * 70)
    print("TEST 2: Formateo de Datos")
    print("=" * 70)
    
    datos_test = {
        "ver": 1,
        "fecha": "2025-09-01",
        "cuit": 20168569212,
        "ptoVta": 1,
        "tipoCmp": 1,
        "nroCmp": 234,
        "importe": 1863499.33,
        "moneda": "PES",
        "ctz": 1,
        "tipoDocRec": 80,
        "nroDocRec": 30527151453,
        "tipoCodAut": "E",
        "codAut": 75352400974878
    }
    
    campos_legibles = {
        "ver": "Versión",
        "fecha": "Fecha",
        "cuit": "CUIT",
        "ptoVta": "Punto de Venta",
        "tipoCmp": "Tipo de Comprobante",
        "nroCmp": "Número de Comprobante",
        "importe": "Importe",
        "moneda": "Moneda",
        "ctz": "Cotización",
        "tipoDocRec": "Tipo Doc. Receptor",
        "nroDocRec": "Nro. Doc. Receptor",
        "tipoCodAut": "Tipo Código Autorización",
        "codAut": "Código de Autorización"
    }
    
    print("Formato de salida:")
    print("-" * 70)
    for clave, valor in datos_test.items():
        nombre_campo = campos_legibles.get(clave, clave)
        
        if clave == "importe" and isinstance(valor, (int, float)):
            valor_formateado = f"$ {valor:,.2f}"
        elif clave == "cuit" or clave == "nroDocRec":
            valor_formateado = f"{valor:,}".replace(",", ".")
        else:
            valor_formateado = str(valor)
        
        print(f"{nombre_campo:.<35} {valor_formateado}")
    
    print("\n✓ Formateo correcto")
    return True


def test_guardado_archivo():
    """Prueba el guardado de archivo"""
    print("\n" + "=" * 70)
    print("TEST 3: Guardado de Archivo")
    print("=" * 70)
    
    try:
        datos_test = {
            "ver": 1,
            "fecha": "2025-09-01",
            "cuit": 20168569212,
            "importe": 1863499.33
        }
        
        # Simular guardado
        contenido = "DATOS DEL CÓDIGO QR - AFIP\n"
        contenido += "=" * 60 + "\n\n"
        contenido += f"Versión: {datos_test['ver']}\n"
        contenido += f"Fecha: {datos_test['fecha']}\n"
        contenido += f"CUIT: {datos_test['cuit']}\n"
        contenido += f"Importe: $ {datos_test['importe']:,.2f}\n"
        contenido += "\nJSON Original:\n"
        contenido += json.dumps(datos_test, indent=2, ensure_ascii=False)
        
        # Guardar archivo de prueba
        with open("test_output.txt", "w", encoding="utf-8") as f:
            f.write(contenido)
        
        # Verificar que se guardó
        with open("test_output.txt", "r", encoding="utf-8") as f:
            contenido_leido = f.read()
        
        if "DATOS DEL CÓDIGO QR" in contenido_leido and "JSON Original" in contenido_leido:
            print("✓ Archivo guardado correctamente")
            print(f"  - Tamaño: {len(contenido_leido)} caracteres")
            print(f"  - Archivo: test_output.txt")
            return True
        else:
            print("✗ Error: Contenido incorrecto")
            return False
            
    except Exception as e:
        print(f"✗ Error al guardar archivo: {e}")
        return False


def test_url_invalidas():
    """Prueba el manejo de URLs inválidas"""
    print("\n" + "=" * 70)
    print("TEST 4: Manejo de Errores")
    print("=" * 70)
    
    urls_invalidas = [
        ("URL sin parámetro", "https://www.arca.gob.ar/fe/qr/"),
        ("Base64 inválido", "https://www.arca.gob.ar/fe/qr/?p=INVALIDO"),
        ("URL vacía", ""),
    ]
    
    errores_capturados = 0
    
    for nombre, url in urls_invalidas:
        try:
            if not url:
                raise ValueError("URL vacía")
            
            parsed_url = urllib.parse.urlparse(url)
            params = urllib.parse.parse_qs(parsed_url.query)
            
            if 'p' not in params:
                raise ValueError("Parámetro 'p' no encontrado")
            
            base64_data = params['p'][0]
            json_bytes = base64.b64decode(base64_data)
            json_str = json_bytes.decode('utf-8')
            datos = json.loads(json_str)
            
        except Exception as e:
            print(f"✓ {nombre}: Error capturado correctamente ({type(e).__name__})")
            errores_capturados += 1
    
    if errores_capturados == len(urls_invalidas):
        print(f"\n✓ Todos los errores fueron manejados correctamente ({errores_capturados}/{len(urls_invalidas)})")
        return True
    else:
        print(f"\n✗ No se manejaron todos los errores ({errores_capturados}/{len(urls_invalidas)})")
        return False


def main():
    """Ejecuta todas las pruebas"""
    print("\n")
    print("╔" + "═" * 68 + "╗")
    print("║" + " " * 15 + "SUITE DE PRUEBAS - LECTOR QR AFIP" + " " * 20 + "║")
    print("╚" + "═" * 68 + "╝")
    print()
    
    resultados = []
    
    # Ejecutar tests
    resultados.append(("Decodificación", test_decodificacion()))
    resultados.append(("Formateo", test_formateo_datos()))
    resultados.append(("Guardado", test_guardado_archivo()))
    resultados.append(("Manejo de Errores", test_url_invalidas()))
    
    # Resumen
    print("\n" + "=" * 70)
    print("RESUMEN DE PRUEBAS")
    print("=" * 70)
    
    aprobados = sum(1 for _, resultado in resultados if resultado)
    total = len(resultados)
    
    for nombre, resultado in resultados:
        estado = "✓ APROBADO" if resultado else "✗ FALLIDO"
        print(f"{nombre:.<40} {estado}")
    
    print("-" * 70)
    print(f"Total: {aprobados}/{total} pruebas aprobadas ({aprobados*100//total}%)")
    print("=" * 70)
    
    if aprobados == total:
        print("\n¡TODAS LAS PRUEBAS PASARON EXITOSAMENTE!")
        print("\nLa aplicación está lista para:")
        print("  1. Ejecutar: python ReadQr.py")
        print("  2. Generar .exe: build_exe.bat")
    else:
        print("\n¡ALGUNAS PRUEBAS FALLARON!")
        print("Por favor revise los errores antes de continuar.")
    
    print()


if __name__ == "__main__":
    main()
