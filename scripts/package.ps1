$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$out = if ($args.Count -gt 0) { $args[0] } else { Join-Path $root 'pet-relay.zip' }
$paths = @('app.js','app.json','app.wxss','project.config.json','sitemap.json','custom-tab-bar','components','pages','styles','utils','README.md') | ForEach-Object { Join-Path $root $_ }
Compress-Archive -Path $paths -DestinationPath $out -Force
Write-Output "Created $out"
