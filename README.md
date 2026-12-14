# Clarificador

Agente opcional para Claude Code, **solo para Windows**: idea, cuestiona y diseña, y redacta prompts y planes para otros agentes. No implementa. Un hook limita su escritura a `PENDIENTES.md` y `PLAN-AGENTES.md` en la raíz de cada repo.

## Instalar

Requiere Git y Claude Code 2.1.295 o superior.

```powershell
.\scripts\instalar-clarificador.ps1 -Raiz <carpeta de tus repos>
```

Antes de usarlo, lee la [guía](docs/GUIA-CLARIFICADOR.md): explica qué puede leer el agente y sus limitaciones.

## Crear los dos archivos en cada repo

En cada repo donde uses el clarificador hay que crear `PENDIENTES.md` y `PLAN-AGENTES.md` **en la raíz del repositorio**, junto a `.git`, **no en `docs/`**. El instalador no los crea. Desde la raíz del repo:

```powershell
foreach ($f in 'PENDIENTES.md', 'PLAN-AGENTES.md') { if (-not (Test-Path $f)) { New-Item $f -ItemType File } }
```

El instalador los añade al gitignore global, así que no se versionan. Si ya tenías estos archivos en `docs/`, muévelos a la raíz: el agente ya no puede escribirlos ahí.

## Contenido

| Archivo | Qué es |
|---|---|
| [`docs/GUIA-CLARIFICADOR.md`](docs/GUIA-CLARIFICADOR.md) | Instalación, uso, desinstalación, limitaciones y errores |
| [`scripts/instalar-clarificador.ps1`](scripts/instalar-clarificador.ps1) | Instalador |
| [`templates/clarificador/`](templates/clarificador/) | Plantilla del agente y hook de escritura |
