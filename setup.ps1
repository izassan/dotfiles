$links = @(
    @{ "src" = "$PWD\.config\powershell"; "dest" = "$HOME\Documents\Powershell" }
    @{ "src" = "$PWD\.config\git"; "dest" = "$HOME\.config\git" }
    @{ "src" = "$PWD\.vim"; "dest" = "$HOME\vimfiles" }
)

$links | ForEach-Object {
    $link = [PSCustomObject]$_
    New-Item -ItemType Directory -Path (Split-Path -Path $link.dest ) -Force | Out-Null
    New-Item -ItemType SymbolicLink -Force -Path $link.dest -Value $link.src
}
