# Clarificador

Agente opcional para Claude Code, **solo para Windows**: idea, cuestiona y diseña, y redacta prompts y planes para otros agentes. No implementa. Un hook limita su escritura a `docs/PENDIENTES.md` y `docs/PLAN-AGENTES.md`.

## Instalar

Requiere Git y Claude Code 2.1.295 o superior.

```powershell
.\scripts\instalar-clarificador.ps1 -Raiz <carpeta de tus repos>
```

Antes de usarlo, lee la [guía](docs/GUIA-CLARIFICADOR.md): explica qué puede leer el agente y sus limitaciones.

## Contenido

| Archivo | Qué es |
|---|---|
| [`docs/GUIA-CLARIFICADOR.md`](docs/GUIA-CLARIFICADOR.md) | Instalación, uso, desinstalación, limitaciones y errores |
| [`scripts/instalar-clarificador.ps1`](scripts/instalar-clarificador.ps1) | Instalador |
| [`templates/clarificador/`](templates/clarificador/) | Plantilla del agente y hook de escritura |
