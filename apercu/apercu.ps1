# Apercu local du site, avec ce que Windows contient deja (rien a installer).
# Usage, depuis le dossier du site :
#   powershell -ExecutionPolicy Bypass -File apercu/apercu.ps1
# Ce fichier reste sans accents : Windows PowerShell les lirait mal.

param([switch]$SansNavigateur)

$racine = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path.TrimEnd('\') + '\'
$types = @{
  '.html' = 'text/html; charset=utf-8'
  '.css'  = 'text/css; charset=utf-8'
  '.js'   = 'text/javascript; charset=utf-8'
  '.md'   = 'text/plain; charset=utf-8'
  '.yml'  = 'text/plain; charset=utf-8'
  '.svg'  = 'image/svg+xml'
  '.png'  = 'image/png'
  '.jpg'  = 'image/jpeg'
  '.jpeg' = 'image/jpeg'
  '.gif'  = 'image/gif'
  '.webp' = 'image/webp'
  '.pdf'  = 'application/pdf'
}

# Premier port libre a partir de 4000, accessible depuis cet ordinateur seulement
$serveur = $null
foreach ($port in 4000..4010) {
  $essai = New-Object System.Net.HttpListener
  $essai.Prefixes.Add("http://localhost:$port/")
  try { $essai.Start(); $serveur = $essai; break } catch { $essai.Close() }
}
if (-not $serveur) {
  Write-Host 'Impossible de demarrer : les ports 4000 a 4010 sont tous occupes.' -ForegroundColor Red
  exit 1
}

$adresse = "http://localhost:$port/"
Write-Host ''
Write-Host "  Apercu du site : $adresse" -ForegroundColor Green
Write-Host '  Apres une modification : enregistrer le fichier, puis F5 dans le navigateur.'
Write-Host '  Pour arreter : Ctrl + C, ou fermer cette fenetre.'
Write-Host ''
if (-not $SansNavigateur) { Start-Process $adresse }

try {
  while ($serveur.IsListening) {
    # Attente par petits pas pour que Ctrl + C reponde tout de suite
    $attente = $serveur.GetContextAsync()
    while (-not $attente.Wait(200)) { }
    $contexte = $attente.Result
    $reponse = $contexte.Response
    try {
      $chemin = [Uri]::UnescapeDataString($contexte.Request.Url.AbsolutePath).TrimStart('/')
      if ($chemin -eq '') { $chemin = 'index.html' }
      $fichier = [IO.Path]::GetFullPath((Join-Path $racine $chemin))
      $dansLeSite = $fichier.StartsWith($racine, [StringComparison]::OrdinalIgnoreCase)

      # Une page .html du site est fabriquee a partir du .md par rendu.html
      if ($dansLeSite -and $chemin -like '*.html' -and -not (Test-Path -LiteralPath $fichier -PathType Leaf)) {
        $fichier = Join-Path $PSScriptRoot 'rendu.html'
      }

      if ($dansLeSite -and (Test-Path -LiteralPath $fichier -PathType Leaf)) {
        $octets = [IO.File]::ReadAllBytes($fichier)
        $type = $types[[IO.Path]::GetExtension($fichier).ToLower()]
        if (-not $type) { $type = 'application/octet-stream' }
      } else {
        $reponse.StatusCode = 404
        $octets = [Text.Encoding]::UTF8.GetBytes("Fichier introuvable : $chemin")
        $type = 'text/plain; charset=utf-8'
      }
      $reponse.ContentType = $type
      $reponse.Headers.Add('Cache-Control', 'no-store')
      $reponse.ContentLength64 = $octets.Length
      if ($contexte.Request.HttpMethod -ne 'HEAD') {
        $reponse.OutputStream.Write($octets, 0, $octets.Length)
      }
    } catch {
      Write-Host "  Erreur : $($_.Exception.Message)" -ForegroundColor Yellow
    } finally {
      try { $reponse.Close() } catch { }
    }
  }
} finally {
  $serveur.Close()
}
