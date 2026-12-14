# Hook PreToolUse del agente clarificador. Lo ejecuta Windows PowerShell 5.1: mantener en ASCII.
param([string]$Raiz)

function Bloquear($motivo) {
    [Console]::Error.WriteLine("Bloqueado: $motivo")
    exit 2
}

try {
    if ([string]::IsNullOrEmpty($Raiz) -or $Raiz -notmatch '^[A-Za-z]:[\\/]') {
        Bloquear 'falta -Raiz o no es una ruta absoluta.'
    }
    $raiz = [IO.Path]::GetFullPath($Raiz).TrimEnd('\', '/') + '\'

    $lector = New-Object IO.StreamReader([Console]::OpenStandardInput(), [Text.Encoding]::UTF8)
    try { $entrada = $lector.ReadToEnd() | ConvertFrom-Json }
    catch { Bloquear 'la entrada no es JSON valido.' }

    $original = $entrada.tool_input.file_path
    if ($original -isnot [string] -or $original -eq '') { Bloquear 'falta tool_input.file_path.' }
    if ($original -notmatch '^[A-Za-z]:[\\/]') { Bloquear "la ruta no es absoluta: $original" }

    $ruta = [IO.Path]::GetFullPath($original)
    $nombre = [IO.Path]::GetFileName($ruta)
    $carpeta = [IO.Path]::GetDirectoryName($ruta)

    if (@('PENDIENTES.md', 'PLAN-AGENTES.md') -cnotcontains $nombre) {
        Bloquear "el archivo debe llamarse PENDIENTES.md o PLAN-AGENTES.md, no '$nombre'."
    }
    # Los dos archivos viven en la raiz del repo, no en una subcarpeta.
    $repo = $carpeta
    if (-not $repo.StartsWith($raiz, [StringComparison]::OrdinalIgnoreCase)) {
        Bloquear "el repo '$repo' no esta bajo $raiz"
    }
    if (-not (Test-Path -LiteralPath "$repo\.git" -PathType Container)) {
        Bloquear "'$repo' no contiene un directorio .git (el archivo va en la raiz de un checkout principal)."
    }

    # Un junction o enlace simbolico podria sacar la escritura del repo: se rechaza cualquier
    # reparse point entre la raiz y el archivo (la propia raiz queda fuera: la eliges tu).
    $partes = $ruta.Substring($raiz.Length).Split('\')
    $actual = $raiz.TrimEnd('\')
    foreach ($parte in $partes) {
        $actual = "$actual\$parte"
        $atributos = $null
        try { $atributos = [IO.File]::GetAttributes($actual) } catch { $atributos = $null }
        if ($null -ne $atributos -and (($atributos -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
            Bloquear "'$actual' es un enlace (junction o enlace simbolico); no se escribe a traves de enlaces."
        }
    }

    # Se consulta desde la raiz del repo; el archivo puede no existir todavia.
    & git -C $repo check-ignore -q -- "$nombre" 2>$null
    if ($LASTEXITCODE -ne 0) {
        Bloquear "Git no ignora '$nombre' en '$repo' (git check-ignore salio con $LASTEXITCODE)."
    }

    $decision = 'allow'
    if ($nombre -ceq 'PLAN-AGENTES.md') { $decision = 'ask' }
    "{`"hookSpecificOutput`":{`"hookEventName`":`"PreToolUse`",`"permissionDecision`":`"$decision`"}}"
    exit 0
} catch {
    Bloquear "no se pudo validar la ruta: $($_.Exception.Message)"
}
