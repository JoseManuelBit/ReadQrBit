"""
Script para verificar la compatibilidad del ejecutable generado
"""
import os
import platform
import sys


def verificar_python():
    """Verifica la configuración de Python"""
    print("=" * 70)
    print("VERIFICACIÓN DE PYTHON")
    print("=" * 70)
    
    print(f"Versión Python: {sys.version}")
    print(f"Arquitectura: {platform.architecture()[0]}")
    print(f"Implementación: {platform.python_implementation()}")
    print(f"Sistema: {platform.system()} {platform.release()}")
    print(f"Procesador: {platform.machine()}")
    
    arch = platform.architecture()[0]
    if arch == "32bit":
        print("\n✓ Python de 32 bits detectado")
        print("  → El .exe generado funcionará en Windows de 32 y 64 bits")
        return True
    elif arch == "64bit":
        print("\n⚠ Python de 64 bits detectado")
        print("  → El .exe generado solo funcionará en Windows de 64 bits")
        print("  → Para máxima compatibilidad, use Python de 32 bits")
        return False
    
    return False


def verificar_pyinstaller():
    """Verifica si PyInstaller está instalado"""
    print("\n" + "=" * 70)
    print("VERIFICACIÓN DE PYINSTALLER")
    print("=" * 70)
    
    try:
        import PyInstaller
        print(f"✓ PyInstaller instalado")
        print(f"  Versión: {PyInstaller.__version__}")
        return True
    except ImportError:
        print("✗ PyInstaller NO está instalado")
        print("  Ejecute: pip install pyinstaller")
        return False


def verificar_tkinter():
    """Verifica si tkinter está disponible"""
    print("\n" + "=" * 70)
    print("VERIFICACIÓN DE TKINTER")
    print("=" * 70)
    
    try:
        import tkinter
        print(f"✓ tkinter disponible")
        print(f"  Versión TCL/TK: {tkinter.TclVersion}")
        return True
    except ImportError:
        print("✗ tkinter NO está disponible")
        print("  Reinstale Python con soporte de tkinter")
        return False


def verificar_ejecutable():
    """Verifica si existe el ejecutable generado"""
    print("\n" + "=" * 70)
    print("VERIFICACIÓN DE EJECUTABLE")
    print("=" * 70)
    
    exes = []
    if os.path.exists("dist/ReadQR.exe"):
        exes.append("dist/ReadQR.exe")
    if os.path.exists("dist/ReadQR_x32.exe"):
        exes.append("dist/ReadQR_x32.exe")
    if os.path.exists("dist/ReadQR_x64.exe"):
        exes.append("dist/ReadQR_x64.exe")
    
    if exes:
        print(f"✓ Ejecutable(s) encontrado(s):")
        for exe in exes:
            size = os.path.getsize(exe) / (1024 * 1024)  # MB
            print(f"  - {exe} ({size:.2f} MB)")
        return True
    else:
        print("✗ No se encontró ningún ejecutable")
        print("  Ejecute: build_exe.bat")
        return False


def mostrar_recomendaciones():
    """Muestra recomendaciones basadas en la configuración actual"""
    print("\n" + "=" * 70)
    print("RECOMENDACIONES")
    print("=" * 70)
    
    arch = platform.architecture()[0]
    
    if arch == "32bit":
        print("\n✅ CONFIGURACIÓN ÓPTIMA PARA COMPATIBILIDAD")
        print("\nPróximos pasos:")
        print("  1. Ejecutar: build_exe.bat")
        print("  2. Distribuir: dist\\ReadQR_x32.exe")
        print("  3. Este .exe funcionará en TODOS los Windows")
    else:
        print("\n⚠ CONFIGURACIÓN PARA WINDOWS DE 64 BITS ÚNICAMENTE")
        print("\nPara máxima compatibilidad:")
        print("  1. Descargar Python 32-bit de:")
        print("     https://www.python.org/downloads/")
        print("  2. Instalar en ruta personalizada:")
        print("     C:\\Python312-32\\")
        print("  3. Instalar PyInstaller:")
        print("     C:\\Python312-32\\python.exe -m pip install pyinstaller")
        print("  4. Compilar:")
        print("     C:\\Python312-32\\python.exe -m PyInstaller ...")
        print("\nAlternativamente:")
        print("  - El .exe de 64 bits funcionará solo en Windows de 64 bits")
        print("  - Para distribuir ambas versiones, use: build_both_versions.bat")


def main():
    """Función principal"""
    print("\n")
    print("╔" + "═" * 68 + "╗")
    print("║" + " " * 15 + "VERIFICADOR DE COMPATIBILIDAD" + " " * 24 + "║")
    print("║" + " " * 20 + "Lector QR AFIP" + " " * 35 + "║")
    print("╚" + "═" * 68 + "╝")
    print()
    
    # Ejecutar verificaciones
    python_ok = verificar_python()
    pyinstaller_ok = verificar_pyinstaller()
    tkinter_ok = verificar_tkinter()
    exe_exists = verificar_ejecutable()
    
    # Mostrar recomendaciones
    mostrar_recomendaciones()
    
    # Resumen
    print("\n" + "=" * 70)
    print("RESUMEN")
    print("=" * 70)
    
    checks = [
        ("Python instalado", True),
        ("Python 32-bit (compatibilidad universal)", python_ok),
        ("PyInstaller instalado", pyinstaller_ok),
        ("tkinter disponible", tkinter_ok),
        ("Ejecutable generado", exe_exists)
    ]
    
    passed = sum(1 for _, ok in checks if ok)
    total = len(checks)
    
    for nombre, ok in checks:
        estado = "✓" if ok else "✗"
        print(f"{estado} {nombre}")
    
    print("-" * 70)
    print(f"Verificaciones: {passed}/{total}")
    
    if passed == total and python_ok:
        print("\n✅ ¡Todo listo! El sistema está configurado óptimamente.")
        print("   El .exe generado funcionará en Windows de 32 y 64 bits.")
    elif passed >= 3:
        print("\n⚠ Sistema funcional, pero con advertencias.")
        print("   Revise las recomendaciones para mejorar la compatibilidad.")
    else:
        print("\n❌ Se requieren correcciones antes de continuar.")
    
    print("=" * 70)
    print()


if __name__ == "__main__":
    main()
