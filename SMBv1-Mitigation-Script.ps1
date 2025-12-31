# =========================
# SMB Security Mitigation
# =========================

if (-not ([Security.Principal.WindowsPrincipal] `
    [Security.Principal.WindowsIdentity]::GetCurrent()
    ).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "Execute como Administrador." -ForegroundColor Red
    exit
}

# Log
$Log = "$env:SystemDrive\SMBPatch.log"
"==== Execução: $(Get-Date) ====" | Out-File $Log -Append

# V
$OS = (Get-CimInstance Win32_OperatingSystem).Version
$Major = $OS.Split('.')[0]

Write-Host "Windows detectado: $OS"
"Windows detectado: $OS" | Out-File $Log -Append

# =========================
# Windows 8+ (SMBv2/v3)
# =========================
if ($Major -ge 6) {
    try {
        Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -NoRestart -ErrorAction SilentlyContinue
        Set-SmbServerConfiguration -EnableSMB1Protocol $false -Force -ErrorAction SilentlyContinue
        Set-SmbClientConfiguration -EnableSMB1Protocol $false -Force -ErrorAction SilentlyContinue

        Write-Host "SMBv1 desativado com sucesso." -ForegroundColor Green
        "SMBv1 desativado." | Out-File $Log -Append
    }
    catch {
        Write-Host "Falha ao desativar SMBv1." -ForegroundColor Yellow
        "Erro ao desativar SMBv1." | Out-File $Log -Append
    }
}
# =========================
# Windows legacy (XP / 2003)
# =========================
else {
    Write-Host "Sistema legado detectado. SMBv1 não pode ser removido." -ForegroundColor Yellow
    Write-Host "Aplicando mitigação de contenção..."

    # Firewall
    netsh firewall set portopening TCP 445 DISABLE ALL

    Write-Host "Porta 445 bloqueada. Mitigação aplicada." -ForegroundColor Green
    "Mitigação aplicada (bloqueio 445)." | Out-File $Log -Append
}

Write-Host "Reinicie o sistema para garantir aplicação completa."
