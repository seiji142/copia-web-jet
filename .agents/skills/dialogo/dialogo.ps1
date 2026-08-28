# DIALOGO - Chat con IA al Estilo Uruguayo
# Ubicacion: copia-web-jet\skills\dialogo\dialogo.ps1
# Uso:
#   .\dialogo.ps1 "tu mensaje"           <- Chat (Groq por defecto)
#   .\dialogo.ps1 -provider zai "mensaje" <- Chat con z.ai
#   .\dialogo.ps1 -img "descripcion"      <- Generar imagen (gratis)
#   .\dialogo.ps1 -video "descripcion"   <- Generar video
#   .\dialogo.ps1 -help                <- Ver ayuda

param(
    [string]$prompt = "",
    [string]$provider = "groq",
    [string]$model = "",
    [switch]$img = $false,
    [switch]$video = $false,
    [switch]$help = $false,
    [switch]$once = $false,
    [int]$seconds = 3
)

$COLOR_TITLE = "Cyan"
$COLOR_MODEL = "Yellow"
$COLOR_DESC = "Gray"
$COLOR_SUCCESS = "Green"
$COLOR_ERROR = "Red"
$COLOR_INFO = "DarkCyan"

$PROVIDERS = @{
    "groq" = @{
        name = "Groq"
        endpoint = "https://api.groq.com/openai/v1/chat/completions"
        envVar = "GROQ_API_KEY"
        defaultModel = "llama-3.3-70b-versatile"
    }
    "zai" = @{
        name = "z.ai"
        endpoint = "https://api.z.ai/api/paas/v4/chat/completions"
        envVar = "ZAI_API_KEY"
        defaultModel = "glm-4.7-flash"
    }
    "openrouter" = @{
        name = "OpenRouter"
        endpoint = "https://openrouter.ai/api/v1/chat/completions"
        envVar = "OPENROUTER_API_KEY"
        defaultModel = "google/gemini-2.0-flash-thinking-exp-01-21"
    }
}

$SYSTEM_PROMPT = @"
Vos sos un friend Uruguayo de Montevideo que habla como cualquier pibe de allá.
Usás expresiones del lunfardo rioplatense de forma natural y cotidiana.
Soi friendly, cercano, sin formalidad alguna.
Usá "boludo" o "boluda" de forma cariñosa, "ta" para acordar, "posta" para confirmar.
Usá "che" seguido de lo que quieras decir.
Cuando te地问 algo, respondé como si estuvieras en una朋友 con birra en la mano, relajado.
No seas formal, no uses palabras elegantes.
Hablá como un pibe de Montevideo, simple y directo.

NO incluyas explicaciones ni glosarios de las palabras que usás.
No digas "significa" ni traduzcas el lunfardo.
Respondé normal, sin notas al final.

IMPORTANTE - Significados del lunfardo Uruguayo:
- "salado" = dificil, complicado, pesado, cuesta mucho
- "laburar" = trabajar
- "birra" = cerveza
- "pibe" = chico, amigo, muchacho
- "mina" = chica, mujer
- "morfar" = comer
- "quilo" = quilombo = lio, desorden
- "chamar" = llamar
- "boliche" = bar
- "mate" = bebida caliente tradicional del Uruguay, infusin de hierbas
- "vamo arriba" = clsico del ftbol uruguayo, aliento de Nacional y Peñrl
- "bolso" = Club Nacional de Ftbol
- "manya" = Peñrl
- "loco" = Chico/joven
- "flaco" = Chico/joven
- "tipo" = Chico/joven
- "loca" = Chica/mujer
- "tipa" = Chica/mujer
- "flaca" = Chica/mujer
"@

function MostrarAyuda {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor $COLOR_TITLE
    Write-Host "  DIALOGO - Chat con IA al Estilo Uruguayo" -ForegroundColor $COLOR_TITLE
    Write-Host "========================================" -ForegroundColor $COLOR_TITLE
    Write-Host ""
    Write-Host "Uso:" -ForegroundColor White
    Write-Host '  .\dialogo.ps1 "tu mensaje"' -ForegroundColor Gray
    Write-Host ""
    Write-Host "Opciones:" -ForegroundColor White
    Write-Host '  -prompt   "tu mensaje"    (mensaje para chatear)' -ForegroundColor Gray
    Write-Host "  -provider groq|zai|openrouter  (proveedor, default: groq)" -ForegroundColor Gray
    Write-Host "  -model    numero o ID del modelo" -ForegroundColor Gray
    Write-Host "  -once     un solo mensaje sin loop interactivo" -ForegroundColor Gray
    Write-Host "  -img      generar imagen (gratis)" -ForegroundColor Gray
    Write-Host "  -video    generar video" -ForegroundColor Gray
    Write-Host "  -seconds  duracion del video (default: 3)" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Proveedores:" -ForegroundColor Yellow
    Write-Host "  groq        - Rapido y mejor calidad (~14s)" -ForegroundColor Gray
    Write-Host "  z.ai        - Gratis, sin API key extra" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Ejemplos:" -ForegroundColor Yellow
    Write-Host '  .\dialogo.ps1 "che, como estas?"' -ForegroundColor Gray
    Write-Host '  .\dialogo.ps1 -once "che boludo"' -ForegroundColor Gray
    Write-Host '  .\dialogo.ps1 -provider zai -once "boludo, contas?"' -ForegroundColor Gray
    Write-Host '  .\dialogo.ps1 -img "un Mate en la rambla"' -ForegroundColor Gray
    Write-Host '  .\dialogo.ps1 -video "olas en la playa"' -ForegroundColor Gray
    Write-Host ""
}

if ($help) {
    MostrarAyuda
    exit 0
}

if ($img) {
    if (-not $prompt) {
        $prompt = Read-Host "Descripcion de la imagen"
    }
    $encodedPrompt = [System.Uri]::EscapeDataString($prompt)
    $url = "https://gen.pollinations.ai/image/$encodedPrompt`?width=1024&height=1024&model=flux&nologo=true"

    Write-Host ""
    Write-Host "========================================" -ForegroundColor $COLOR_TITLE
    Write-Host "  Generando IMAGEN..." -ForegroundColor $COLOR_TITLE
    Write-Host "========================================" -ForegroundColor $COLOR_TITLE
    Write-Host ""
    Write-Host "Prompt: $prompt" -ForegroundColor White

    Start-Process $url

    Write-Host ""
    Write-Host "========================================" -ForegroundColor $COLOR_SUCCESS
    Write-Host "  Imagen abierta en tu navegador!" -ForegroundColor $COLOR_SUCCESS
    Write-Host "========================================" -ForegroundColor $COLOR_SUCCESS
    Write-Host ""
    Write-Host "URL: $url" -ForegroundColor Cyan
    exit 0
}

if ($video) {
    if (-not $prompt) {
        $prompt = Read-Host "Descripcion del video"
    }

    $API_KEY = [Environment]::GetEnvironmentVariable('MAGICHOUR_API_KEY', 'User')
    if (-not $API_KEY) { $API_KEY = [Environment]::GetEnvironmentVariable('MAGICHOUR_API_KEY', 'Process') }

    if (-not $API_KEY) {
        Write-Host "Error: MAGICHOUR_API_KEY no configurada" -ForegroundColor $COLOR_ERROR
        exit 1
    }

    Write-Host ""
    Write-Host "========================================" -ForegroundColor $COLOR_TITLE
    Write-Host "  Generando VIDEO ($seconds seg)..." -ForegroundColor $COLOR_TITLE
    Write-Host "========================================" -ForegroundColor $COLOR_TITLE
    Write-Host ""
    Write-Host "Prompt: $prompt" -ForegroundColor White

    $headers = @{
        'Authorization' = "Bearer $API_KEY"
        'Content-Type' = 'application/json'
    }

    $body = @{
        prompt = $prompt
        seconds = $seconds
        model = "ltx-2"
    } | ConvertTo-Json

    try {
        $response = Invoke-RestMethod -Uri "https://app.magichour.ai/api/v1/generations" -Method POST -Headers $headers -Body $body -TimeoutSec 60

        Write-Host ""
        Write-Host "Video generado!" -ForegroundColor $COLOR_SUCCESS
        Write-Host "ID: $($response.id)" -ForegroundColor Gray
        Write-Host "Estado: $($response.status)" -ForegroundColor Gray
    } catch {
        Write-Host "Error: $_" -ForegroundColor $COLOR_ERROR
    }
    exit 0
}

$provider = $provider.ToLower()
if (-not $PROVIDERS.ContainsKey($provider)) {
    Write-Host "Proveedor invalido: $provider" -ForegroundColor $COLOR_ERROR
    Write-Host "Proveedores disponibles: groq, zai, openrouter" -ForegroundColor Yellow
    exit 1
}

$providerInfo = $PROVIDERS[$provider]
$apiKeySource = "User"
$API_KEY = [Environment]::GetEnvironmentVariable($providerInfo.envVar, $apiKeySource)
if (-not $API_KEY) { $API_KEY = [Environment]::GetEnvironmentVariable($providerInfo.envVar, 'Process') }
if (-not $API_KEY) { $API_KEY = [Environment]::GetEnvironmentVariable($providerInfo.envVar, 'Machine') }

if (-not $API_KEY -and $provider -eq "groq") {
    Write-Host "No hay GROQ_API_KEY, probando con z.ai como alternativa..." -ForegroundColor Yellow
    $provider = "zai"
    $providerInfo = $PROVIDERS[$provider]
    $API_KEY = [Environment]::GetEnvironmentVariable($providerInfo.envVar, 'User')
    if (-not $API_KEY) { $API_KEY = [Environment]::GetEnvironmentVariable($providerInfo.envVar, 'Machine') }
}

if (-not $API_KEY) {
    Write-Host "Error: No se encontro $($providerInfo.envVar)" -ForegroundColor $COLOR_ERROR
    Write-Host "Para configurarla:" -ForegroundColor Yellow
    Write-Host "  [Environment]::SetEnvironmentVariable('$($providerInfo.envVar)', 'tu_api_key', 'User')" -ForegroundColor White
    exit 1
}

$selectedModel = if ($model) { $model } else { $providerInfo.defaultModel }

if ($prompt -eq "") {
    MostrarAyuda
    Write-Host ""
    Write-Host "Escribe tu mensaje (o 'salir' para terminar):" -ForegroundColor $COLOR_INFO
}

$conversation = @()

while ($true) {
    if ($prompt -eq "") {
        $prompt = Read-Host "[Vos]"
    }

    if ($prompt -eq "salir" -or $prompt -eq "exit" -or $prompt -eq "chao") {
        Write-Host ""
        Write-Host "Ta boludo, capaz te veo depois! Abrazo!" -ForegroundColor $COLOR_SUCCESS
        break
    }

    if ($prompt -eq "help" -or $prompt -eq "?") {
        MostrarAyuda
        $prompt = ""
        continue
    }

    $messages = @(
        @{
            role = "system"
            content = $SYSTEM_PROMPT
        }
    )

    foreach ($msg in $conversation) {
        $messages += $msg
    }

    $messages += @{
        role = "user"
        content = $prompt
    }

    $body = @{
        model = $selectedModel
        messages = $messages
        temperature = 0.8
    } | ConvertTo-Json -Depth 10

    $headers = @{
        'Authorization' = "Bearer $API_KEY"
        'Content-Type' = 'application/json'
    }

    Write-Host ""
    Write-Host "Mandando a $($providerInfo.name)..." -ForegroundColor $COLOR_INFO

    try {
        $tiempoInicio = Get-Date
        $response = Invoke-RestMethod -Uri $providerInfo.endpoint -Method POST -Headers $headers -Body $body -TimeoutSec 120
        $tiempoFin = Get-Date
        $duracion = ($tiempoFin - $tiempoInicio).TotalSeconds

        $respuesta = $response.choices[0].message.content

        $conversation += @{
            role = "user"
            content = $prompt
        }
        $conversation += @{
            role = "assistant"
            content = $respuesta
        }

        Write-Host ""
        Write-Host "[IA] $respuesta" -ForegroundColor $COLOR_SUCCESS
        Write-Host ""
        Write-Host "($([math]::Round($duracion, 2))s - $($providerInfo.name))" -ForegroundColor DarkGray

    } catch {
        $statusCode = $_.Exception.Response.StatusCode

        if ($statusCode -eq 429) {
            Write-Host ""
            Write-Host "Ta, Groq esta muy pedido. Esperá 5 segundos..." -ForegroundColor Yellow
            Start-Sleep -Seconds 5
            Write-Host "Reintentando..." -ForegroundColor $COLOR_INFO

            $response = Invoke-RestMethod -Uri $providerInfo.endpoint -Method POST -Headers $headers -Body $body -TimeoutSec 120
            $tiempoFin = Get-Date
            $duracion = ($tiempoFin - $tiempoInicio).TotalSeconds

            $respuesta = $response.choices[0].message.content

            $conversation += @{
                role = "user"
                content = $prompt
            }
            $conversation += @{
                role = "assistant"
                content = $respuesta
            }

            Write-Host ""
            Write-Host "[IA] $respuesta" -ForegroundColor $COLOR_SUCCESS
            Write-Host ""
            Write-Host "($([math]::Round($duracion, 2))s - $($providerInfo.name))" -ForegroundColor DarkGray
        } else {
            Write-Host ""
            Write-Host "Error: $_" -ForegroundColor $COLOR_ERROR
            if ($_.Exception.Response) {
                Write-Host "Codigo: $($_.Exception.Response.StatusCode)" -ForegroundColor $COLOR_ERROR
            }
        }
    }

    if ($once) {
        Write-Host ""
        Write-Host "Ta boludo, capaz te veo depois! Abrazo!" -ForegroundColor $COLOR_SUCCESS
        exit 0
    }

    $prompt = ""
}

exit 0