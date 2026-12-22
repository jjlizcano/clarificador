# Guía del orquestador

El orquestador convierte un encargo aprobado, normalmente un `plan.md` del clarificador, en PR pequeños y revisados. Reparte las tareas entre agentes implementadores, hace revisar cada PR por una sesión que no lo escribió y deja la fusión a la persona responsable.

```
to-do.md <-> clarificador -> plan.md -> orquestador -> implementadores -> revisor -> tú fusionas
```

Sus instrucciones están en [`templates/orquestador/instrucciones.md`](../templates/orquestador/instrucciones.md). No nombran herramientas de ningún agente: están pensadas para poder usarse con otros agentes, como Codex, pero de momento solo se han probado con Claude Code.

## Qué cambia respecto a un orquestador hecho a mano

- **La persona responsable.** El texto habla de «la persona responsable» en lugar de un nombre. Si quieres, sustitúyelo por el tuyo en tu copia; no lo hagas en el repo.
- **La revisión se pide por función.** El orquestador lanza una sesión nueva que no escribió el cambio y le pide revisar con las instrucciones del revisor si las tiene instaladas o, si no, en solo lectura. No depende de un subagente concreto.
- **El agente de cada tarea.** Usa el de la columna «Agente» del `plan.md`; si está vacía, el predeterminado. Si el indicado no está instalado, pregunta en vez de sustituirlo.

## Ponerlo en un bot de Orca

Orca guarda cada bot en una carpeta propia (`~/.orca/bots/<bot>/`). De sus archivos, el único que debes editar es `SOUL.md`: Orca reescribe `AGENTS.md`, `CLAUDE.md` y `bot.json`, así que lo que pongas en ellos se pierde.

1. Crea el bot desde Orca, si aún no existe. También puede proponerlo otro bot con `orca bot create --offer --name <bot> --purpose "<una frase>"`; se crea cuando aceptas la tarjeta.
2. Guarda una copia del `SOUL.md` actual y copia encima las instrucciones, desde el clon de este repo:

   ```powershell
   $soul = "$HOME\.orca\bots\<bot>\SOUL.md"
   $copia = "$soul.antes-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
   Copy-Item $soul $copia
   Copy-Item .\templates\orquestador\instrucciones.md $soul
   ```

3. Si tenías reglas propias en el `SOUL.md` anterior, compáralas con la copia (`git diff --no-index $copia $soul`) y vuelve a añadir las que quieras conservar.
4. Abre un chat nuevo con el bot para que empiece con las instrucciones nuevas.

Cada vez que repites el bloque se crea una copia nueva con fecha (`SOUL.md.antes-AAAAMMDD-HHmmss`), sin pisar las anteriores. Para volver atrás, copia la que quieras sobre `SOUL.md`.

## Cambiar su agente con `orca bot set`

El bot se ejecuta con un agente (Claude Code, Codex…). Para cambiar el predeterminado de los chats y automatizaciones futuros:

```powershell
orca bot set --bot <bot> --agent codex                  # cambia de agente
orca agent models --agent codex                         # lista los modelos válidos
orca bot set --bot <bot> --model <id> --effort <nivel>  # fija modelo y esfuerzo
orca bot set --bot <bot> --model default                # vuelve al modelo por defecto
orca bot set --bot <bot> --agent claude                 # vuelve a Claude Code
```

Notas de `orca bot set --help`:

- Lo que no indicas conserva su valor, salvo que `--agent` cambie de agente (borra el modelo y las opciones del anterior) o que `--model` elija un modelo que no admite el esfuerzo guardado (borra ese esfuerzo).
- Orca valida agente, modelo y esfuerzo antes de guardar.
- Los chats que usan los valores por defecto del bot pueden cambiar en su siguiente turno, si el host lo sincroniza.

Cambiar el agente del bot no cambia el de los workers: cada tarea usa el de la columna «Agente» del plan o el predeterminado.

## Usarlo sin Orca

Las instrucciones también sirven en una sesión normal de cualquier agente:

1. Abre una sesión en la carpeta que contiene tus repos y dale como instrucciones el contenido de `templates/orquestador/instrucciones.md`: pégalo al inicio o ponlo en el archivo de instrucciones que lea tu agente.
2. Pásale el `plan.md` aprobado.

Diferencias:

- Sin Orca no hay items ni workers gestionados. Donde las instrucciones dicen «item», la pregunta va en el propio chat; y tendrás que abrir tú cada sesión de implementador y de revisor, cada una en su worktree, con el prompt que te prepare el orquestador.
- Nadie vigila los PR por él: avísale cuando fusiones uno para que lance la tarea siguiente.
- Las reglas de «Never» siguen valiendo, pero solo las cumple el agente: no hay un bloqueo técnico que las garantice.
