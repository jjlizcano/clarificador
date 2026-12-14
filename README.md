# Clarificador

Agente para Claude Code, **solo para Windows**, que te ayuda a pensar antes de implementar: cuestiona ideas, diseña, convierte lo que detectas al probar un producto en requerimientos y redacta prompts y planes para otros agentes. No escribe código: un hook limita su escritura a dos archivos, `PENDIENTES.md` y `PLAN-AGENTES.md`, en la raíz de cada repo.

El agente responde y trabaja en español por defecto.

## Requisitos

- Windows, con Windows PowerShell 5.1 o PowerShell 7.
- Git y Claude Code 2.1.295 o superior.

## Instalar

Clona este repositorio y, desde su carpeta, ejecuta:

```powershell
.\scripts\instalar-clarificador.ps1 -Raiz <carpeta que contiene tus repos>
```

Antes de usarlo, lee la [guía](docs/GUIA-CLARIFICADOR.md): explica qué puede leer el agente y sus limitaciones.

## Usar

**1. Crea los dos archivos en cada repo** donde vayas a usarlo. Van en la raíz del repositorio, junto a `.git`, no dentro de `docs/` ni de otra subcarpeta. Desde la raíz del repo:

```powershell
foreach ($f in 'PENDIENTES.md', 'PLAN-AGENTES.md') { if (-not (Test-Path $f)) { New-Item $f -ItemType File } }
```

El instalador los añade a tu gitignore global, así que no se versionan.

**2. Abre el agente** desde el repo, en una terminal nueva:

```powershell
clar
```

| Archivo | Para qué sirve |
|---|---|
| `PENDIENTES.md` | Lo que detectas probando el producto, escrito como requerimientos verificables |
| `PLAN-AGENTES.md` | Plan de tareas, con un prompt autocontenido por tarea |

El plan está pensado para la orquestación de [Orca](docs/GUIA-CLARIFICADOR.md#qué-es-y-cómo-encaja), que reparte las tareas entre varios agentes. Sin Orca, puedes pasar cada prompt al agente que uses.

## Contenido

| Archivo | Qué es |
|---|---|
| [`docs/GUIA-CLARIFICADOR.md`](docs/GUIA-CLARIFICADOR.md) | Instalación, uso, desinstalación, limitaciones y errores |
| [`scripts/instalar-clarificador.ps1`](scripts/instalar-clarificador.ps1) | Instalador |
| [`templates/clarificador/`](templates/clarificador/) | Plantilla del agente y hook de escritura |
