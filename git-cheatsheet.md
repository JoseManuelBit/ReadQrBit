# Comandos Git - Guía Rápida

## Configuración Inicial (solo primera vez)
```bash
# Configurar nombre
git config --global user.name "Tu Nombre"

# Configurar email
git config --global user.email "tu@email.com"

# Verificar configuración
git config --list
```

## Inicializar Repositorio
```bash
# Inicializar Git en el proyecto
git init

# Agregar todos los archivos
git add .

# Primer commit
git commit -m "Initial commit - Lector QR AFIP v1.0"
```

## Conectar con GitHub
```bash
# Agregar repositorio remoto (cambiar TU-USUARIO)
git remote add origin https://github.com/TU-USUARIO/ReadQrBit.git

# Renombrar rama principal a 'main'
git branch -M main

# Subir código por primera vez
git push -u origin main
```

## Workflow Diario
```bash
# Ver estado de archivos
git status

# Agregar cambios
git add .                    # Todos los archivos
git add archivo.py           # Archivo específico

# Hacer commit
git commit -m "Descripción del cambio"

# Subir cambios a GitHub
git push
```

## Ver Información
```bash
# Ver historial de commits
git log
git log --oneline            # Versión compacta

# Ver diferencias
git diff

# Ver remotos configurados
git remote -v

# Ver ramas
git branch
```

## Trabajar con Ramas
```bash
# Crear nueva rama
git branch nombre-rama

# Cambiar a una rama
git checkout nombre-rama

# Crear y cambiar en un solo comando
git checkout -b nombre-rama

# Ver todas las ramas
git branch -a

# Fusionar rama a main
git checkout main
git merge nombre-rama

# Eliminar rama local
git branch -d nombre-rama

# Eliminar rama remota
git push origin --delete nombre-rama
```

## Actualizar desde GitHub
```bash
# Bajar cambios
git pull

# Bajar cambios de rama específica
git pull origin main
```

## Deshacer Cambios
```bash
# Descartar cambios en archivo (antes de add)
git checkout -- archivo.py

# Sacar archivo del staging (después de add)
git reset HEAD archivo.py

# Deshacer último commit (mantener cambios)
git reset --soft HEAD~1

# Deshacer último commit (descartar cambios)
git reset --hard HEAD~1

# Volver a un commit específico
git reset --hard COMMIT_HASH
```

## Tags (Versiones)
```bash
# Crear tag
git tag v1.0.0
git tag -a v1.0.0 -m "Versión 1.0.0"

# Ver tags
git tag

# Subir tag a GitHub
git push origin v1.0.0

# Subir todos los tags
git push --tags

# Eliminar tag local
git tag -d v1.0.0

# Eliminar tag remoto
git push origin --delete v1.0.0
```

## Stash (Guardar cambios temporalmente)
```bash
# Guardar cambios sin commit
git stash

# Ver stashes guardados
git stash list

# Recuperar último stash
git stash pop

# Recuperar stash específico
git stash apply stash@{0}

# Eliminar stash
git stash drop
```

## Clonar Repositorio
```bash
# Clonar desde GitHub
git clone https://github.com/TU-USUARIO/ReadQrBit.git

# Clonar en carpeta específica
git clone https://github.com/TU-USUARIO/ReadQrBit.git mi-carpeta
```

## Comandos Útiles
```bash
# Ver quién modificó cada línea
git blame archivo.py

# Buscar en commits
git log --grep="palabra"

# Ver archivos en un commit
git show COMMIT_HASH

# Ver cambios en archivo específico
git log -p archivo.py

# Limpiar archivos no rastreados
git clean -n                 # Ver qué se eliminará
git clean -f                 # Eliminar
```

## .gitignore
```bash
# Ejemplo de .gitignore
__pycache__/
*.pyc
dist/
build/
*.log
datos_qr.txt
```

## Solución de Problemas
```bash
# Error de autenticación
# Usar Personal Access Token en vez de contraseña

# Conflictos en merge
# 1. Editar archivos con conflictos
# 2. git add archivo-con-conflicto
# 3. git commit

# Revisar configuración
git config --list --show-origin

# Cambiar URL del remoto
git remote set-url origin NUEVA_URL
```

## Comandos Avanzados
```bash
# Rebase (reescribir historial)
git rebase main

# Cherry-pick (aplicar commit específico)
git cherry-pick COMMIT_HASH

# Reflog (recuperar commits "perdidos")
git reflog

# Bisect (encontrar commit que introdujo bug)
git bisect start
git bisect bad
git bisect good COMMIT_HASH
```

## Atajos Útiles
```bash
# Commit rápido
git commit -am "Mensaje"     # add + commit

# Ver últimos commits
git log -5                   # Últimos 5 commits

# Ver cambios de último commit
git show

# Crear alias
git config --global alias.st status
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit

# Usar alias
git st                       # En vez de git status
```

---

**Nota:** Reemplace `TU-USUARIO` con su nombre de usuario de GitHub.
