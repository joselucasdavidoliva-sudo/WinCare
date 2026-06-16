# Caminhos
$pastaBase = "C:\T.I"
$pastaExtracao = Join-Path $pastaBase "WinCare"
$arquivoZip = Join-Path $pastaBase "WinCare-Pro.zip"

# Link RAW do GitHub
$urlZip = "https://raw.githubusercontent.com/joselucasdavidoliva-sudo/WinCare/main/WinCare-Pro.zip"

try {
    # Criar pasta
    New-Item -Path $pastaBase -ItemType Directory -Force | Out-Null

    # Remover arquivos antigos
    if (Test-Path $pastaExtracao) {
        Remove-Item $pastaExtracao -Recurse -Force
    }

    if (Test-Path $arquivoZip) {
        Remove-Item $arquivoZip -Force
    }

    # Download do WinCare
    Invoke-WebRequest -Uri $urlZip -OutFile $arquivoZip

    # Extrair o ZIP
    Expand-Archive -Path $arquivoZip -DestinationPath $pastaExtracao -Force

    # Localizar o BAT
    $arquivoBat = Get-ChildItem -Path $pastaExtracao `
        -Filter "Abrir_WinCare_Pro.bat" `
        -Recurse |
    Select-Object -First 1

    if (-not $arquivoBat) {
        throw "Abrir_WinCare_Pro.bat não encontrado."
    }

    # Executar o WinCare
    Start-Process -FilePath $arquivoBat.FullName `
        -WorkingDirectory $arquivoBat.DirectoryName
}
catch {
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
}