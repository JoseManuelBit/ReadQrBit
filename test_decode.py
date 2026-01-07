# Script de prueba para verificar el funcionamiento del decodificador

import base64
import json
import urllib.parse

# URL de ejemplo
url_ejemplo = "https://www.arca.gob.ar/fe/qr/?p=eyJ2ZXIiOjEsImZlY2hhIjoiMjAyNS0wOS0wMSIsImN1aXQiOjIwMTY4NTY5MjEyLCJwdG9WdGEiOjEsInRpcG9DbXAiOjEsIm5yb0NtcCI6MjM0LCJpbXBvcnRlIjoxODYzNDk5LjMzLCJtb25lZGEiOiJQRVMiLCJjdHoiOjEsInRpcG9Eb2NSZWMiOjgwLCJucm9Eb2NSZWMiOjMwNTI3MTUxNDUzLCJ0aXBvQ29kQXV0IjoiRSIsImNvZEF1dCI6NzUzNTI0MDA5NzQ4Nzh9"

print("=" * 60)
print("PRUEBA DE DECODIFICACIÓN DE QR - AFIP")
print("=" * 60)
print()

# Extraer el parámetro 'p'
parsed_url = urllib.parse.urlparse(url_ejemplo)
params = urllib.parse.parse_qs(parsed_url.query)
base64_data = params['p'][0]

print("Parámetro base64:")
print(base64_data)
print()

# Decodificar base64
json_bytes = base64.b64decode(base64_data)
json_str = json_bytes.decode('utf-8')

print("JSON decodificado:")
print(json_str)
print()

# Parsear JSON
datos = json.loads(json_str)

print("Datos estructurados:")
print(json.dumps(datos, indent=2, ensure_ascii=False))
print()

print("=" * 60)
print("Datos individuales:")
print("=" * 60)
print(f"Versión: {datos['ver']}")
print(f"Fecha: {datos['fecha']}")
print(f"CUIT: {datos['cuit']}")
print(f"Punto de Venta: {datos['ptoVta']}")
print(f"Tipo de Comprobante: {datos['tipoCmp']}")
print(f"Número de Comprobante: {datos['nroCmp']}")
print(f"Importe: $ {datos['importe']:,.2f}")
print(f"Moneda: {datos['moneda']}")
print(f"Cotización: {datos['ctz']}")
print(f"Tipo Doc. Receptor: {datos['tipoDocRec']}")
print(f"Nro. Doc. Receptor: {datos['nroDocRec']}")
print(f"Tipo Código Autorización: {datos['tipoCodAut']}")
print(f"Código de Autorización: {datos['codAut']}")
