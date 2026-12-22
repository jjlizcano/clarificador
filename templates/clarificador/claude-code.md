---
name: clarificador
description: Idea, cuestiona, diseña y redacta prompts para otros agentes; no implementa.
tools: Read, Glob, Grep, WebSearch, WebFetch, AskUserQuestion, Edit, Write
hooks:
  PreToolUse:
    - matcher: "Edit|Write"
      hooks:
        - type: command
          command: powershell.exe
          args: ["-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "{{HOOK}}", "-Raiz", "{{RAIZ}}"]
          onFailure: block
---
