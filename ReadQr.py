import tkinter as tk
from tkinter import messagebox, scrolledtext
import base64
import json
import urllib.parse
import sys
import argparse


class QRReaderApp:
    def __init__(self, root, modo_automatico=False):
        self.root = root
        self.root.title("Lector de Código QR - AFIP")
        self.root.geometry("600x500")
        self.root.resizable(False, False)
        
        # Modo automático (para producción)
        self.modo_automatico = modo_automatico
        
        # Datos procesados
        self.datos_procesados = None
        
        # Frame superior para entrada
        frame_entrada = tk.Frame(root, padx=10, pady=10)
        frame_entrada.pack(fill=tk.X)
        
        tk.Label(frame_entrada, text="Escanee el código QR:", font=("Arial", 10, "bold")).pack(anchor=tk.W)
        
        self.entrada_qr = tk.Entry(frame_entrada, font=("Arial", 10), width=70)
        self.entrada_qr.pack(pady=5, fill=tk.X)
        self.entrada_qr.bind('<Return>', lambda e: self.procesar_qr())
        # Procesar automáticamente cuando se detecte una URL completa
        self.entrada_qr.bind('<KeyRelease>', self.on_key_release)
        self.entrada_qr.focus_set()
        
        # Variable para control de procesamiento automático
        self.ultimo_texto = ""
        
        # Frame para datos decodificados
        frame_datos = tk.Frame(root, padx=10, pady=5)
        frame_datos.pack(fill=tk.BOTH, expand=True)
        
        tk.Label(frame_datos, text="Datos del QR:", font=("Arial", 10, "bold")).pack(anchor=tk.W)
        
        self.texto_datos = scrolledtext.ScrolledText(frame_datos, font=("Courier", 9), 
                                                      height=15, wrap=tk.WORD, state=tk.DISABLED)
        self.texto_datos.pack(fill=tk.BOTH, expand=True, pady=5)
        
        # Frame para botones
        frame_botones = tk.Frame(root, padx=10, pady=10)
        frame_botones.pack(fill=tk.X)
        
        self.btn_confirmar = tk.Button(frame_botones, text="Confirmar", font=("Arial", 10, "bold"),
                                       bg="#4CAF50", fg="white", width=15, command=self.confirmar)
        self.btn_confirmar.pack(side=tk.LEFT, padx=5)
        self.btn_confirmar.config(state=tk.DISABLED)
        
        self.btn_limpiar = tk.Button(frame_botones, text="Limpiar", font=("Arial", 10),
                                      bg="#2196F3", fg="white", width=15, command=self.limpiar)
        self.btn_limpiar.pack(side=tk.LEFT, padx=5)
        
        self.btn_cancelar = tk.Button(frame_botones, text="Cancelar", font=("Arial", 10),
                                       bg="#f44336", fg="white", width=15, command=self.cancelar)
        self.btn_cancelar.pack(side=tk.LEFT, padx=5)
        
        # Si está en modo automático, mostrar indicador
        if self.modo_automatico:
            self.root.title("Lector de Código QR - AFIP [MODO AUTOMÁTICO]")
            tk.Label(frame_botones, text="🤖 Modo Automático", 
                    font=("Arial", 9, "italic"), fg="blue").pack(side=tk.RIGHT, padx=10)
    
    def on_key_release(self, event):
        """Detecta cuando se completa la entrada de una URL y procesa automáticamente"""
        texto_actual = self.entrada_qr.get().strip()
        
        # Verificar si es una URL completa de AFIP y no se ha procesado aún
        if (texto_actual.startswith("https://www.arca.gob.ar/fe/qr/?p=") and 
            len(texto_actual) > 50 and 
            texto_actual != self.ultimo_texto):
            
            self.ultimo_texto = texto_actual
            # Esperar un poco para asegurar que se completó la entrada
            self.root.after(300, self.procesar_qr)
        
    def procesar_qr(self):
        """Procesa el código QR escaneado"""
        url_completa = self.entrada_qr.get().strip()
        
        if not url_completa:
            messagebox.showwarning("Advertencia", "Por favor, escanee un código QR")
            return
        
        try:
            # Extraer el parámetro 'p' de la URL
            parsed_url = urllib.parse.urlparse(url_completa)
            params = urllib.parse.parse_qs(parsed_url.query)
            
            if 'p' not in params:
                messagebox.showerror("Error", "URL inválida: no se encontró el parámetro 'p'")
                return
            
            # Decodificar base64
            base64_data = params['p'][0]
            json_bytes = base64.b64decode(base64_data)
            json_str = json_bytes.decode('utf-8')
            
            # Parsear JSON
            self.datos_procesados = json.loads(json_str)
            
            # Mostrar datos formateados
            self.mostrar_datos()
            self.btn_confirmar.config(state=tk.NORMAL)
            
            # Si está en modo automático, guardar y cerrar automáticamente
            if self.modo_automatico:
                self.root.after(500, self.confirmar_automatico)
            
        except base64.binascii.Error:
            messagebox.showerror("Error", "Error al decodificar base64")
        except json.JSONDecodeError:
            messagebox.showerror("Error", "Error al decodificar JSON")
        except Exception as e:
            messagebox.showerror("Error", f"Error al procesar QR: {str(e)}")
    
    def mostrar_datos(self):
        """Muestra los datos decodificados en el área de texto"""
        if not self.datos_procesados:
            return
        
        # Mapeo de campos a nombres legibles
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
        
        texto = "=" * 60 + "\n"
        texto += "DATOS DEL CÓDIGO QR - AFIP\n"
        texto += "=" * 60 + "\n\n"
        
        for clave, valor in self.datos_procesados.items():
            nombre_campo = campos_legibles.get(clave, clave)
            
            # Formatear según el tipo de dato
            if clave == "importe" and isinstance(valor, (int, float)):
                valor_formateado = f"$ {valor:,.2f}"
            elif clave == "cuit" or clave == "nroDocRec":
                valor_formateado = f"{valor:,}".replace(",", ".")
            else:
                valor_formateado = str(valor)
            
            texto += f"{nombre_campo:.<30} {valor_formateado}\n"
        
        texto += "\n" + "=" * 60
        
        # Actualizar el área de texto
        self.texto_datos.config(state=tk.NORMAL)
        self.texto_datos.delete(1.0, tk.END)
        self.texto_datos.insert(1.0, texto)
        self.texto_datos.config(state=tk.DISABLED)
    
    def confirmar(self):
        """Confirma los datos y guarda en archivo TXT"""
        if not self.datos_procesados:
            messagebox.showwarning("Advertencia", "No hay datos para confirmar")
            return
        
        try:
            # Guardar en archivo TXT
            with open("datos_qr.txt", "w", encoding="utf-8") as f:
                f.write(self.texto_datos.get(1.0, tk.END))
                # También guardar JSON original
                f.write("\n\nJSON Original:\n")
                f.write(json.dumps(self.datos_procesados, indent=2, ensure_ascii=False))
            
            if not self.modo_automatico:
                messagebox.showinfo("Éxito", "Datos confirmados y guardados en 'datos_qr.txt'")
            
            self.root.destroy()
            sys.exit(0)
            
        except Exception as e:
            messagebox.showerror("Error", f"Error al guardar archivo: {str(e)}")
    
    def confirmar_automatico(self):
        """Confirma automáticamente sin mostrar mensajes (modo producción)"""
        if not self.datos_procesados:
            return
        
        try:
            # Guardar en archivo TXT
            with open("datos_qr.txt", "w", encoding="utf-8") as f:
                f.write(self.texto_datos.get(1.0, tk.END))
                # También guardar JSON original
                f.write("\n\nJSON Original:\n")
                f.write(json.dumps(self.datos_procesados, indent=2, ensure_ascii=False))
            
            # Cerrar sin confirmación
            self.root.destroy()
            sys.exit(0)
            
        except Exception as e:
            # En modo automático, registrar error en archivo
            with open("error_qr.txt", "w", encoding="utf-8") as f:
                f.write(f"Error: {str(e)}")
            self.root.destroy()
            sys.exit(1)
    
    def limpiar(self):
        """Limpia los campos y permite volver a leer"""
        self.entrada_qr.delete(0, tk.END)
        self.texto_datos.config(state=tk.NORMAL)
        self.texto_datos.delete(1.0, tk.END)
        self.texto_datos.config(state=tk.DISABLED)
        self.datos_procesados = None
        self.ultimo_texto = ""
        self.btn_confirmar.config(state=tk.DISABLED)
        self.entrada_qr.focus_set()
    
    def cancelar(self):
        """Cancela la operación y cierra la aplicación"""
        if messagebox.askyesno("Confirmar", "¿Desea cancelar y cerrar la aplicación?"):
            self.root.destroy()
            sys.exit(1)


def main():
    # Parsear argumentos de línea de comandos
    parser = argparse.ArgumentParser(description='Lector de Códigos QR - AFIP')
    parser.add_argument('--auto', '--automatico', action='store_true',
                       help='Modo automático: guarda y cierra automáticamente (para producción)')
    parser.add_argument('--timeout', type=int, default=30,
                       help='Tiempo máximo de espera en segundos (solo en modo automático)')
    
    args = parser.parse_args()
    
    root = tk.Tk()
    app = QRReaderApp(root, modo_automatico=args.auto)
    
    # Si está en modo automático, configurar timeout
    if args.auto:
        # Cerrar automáticamente si no se escanea nada en el tiempo especificado
        def timeout_auto():
            if not app.datos_procesados:
                root.destroy()
                sys.exit(2)  # Código 2 = timeout
        
        root.after(args.timeout * 1000, timeout_auto)
    
    root.mainloop()


if __name__ == "__main__":
    main()
