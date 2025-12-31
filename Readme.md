# SMBv1 Security Mitigation Patch

Script em PowerShell para **mitigação de riscos associados ao protocolo SMBv1** em sistemas Windows modernos e legados.

Este projeto **não é um patch oficial da Microsoft**, e sim uma solução de **hardening e contenção de segurança**, focada em reduzir a superfície de ataque explorada por vulnerabilidades conhecidas (ex: EternalBlue, WannaCry).

---

## ⚠️ Aviso Importante

- Este script **NÃO substitui atualizações oficiais da Microsoft**
- Em sistemas muito antigos (Windows XP / Server 2000 / 2003), o SMBv1 **não pode ser corrigido**, apenas **contido**
- Use por sua conta e risco
- Sempre teste em ambiente controlado antes de usar em produção

---

## 🎯 O que este script faz

Dependendo da versão do Windows detectada, o script executa automaticamente:

### Windows 7 / 8 / 8.1 / 10 / 11 / Server modernos
- Desativa completamente o protocolo SMBv1
- Impede negociação SMBv1 no cliente e no servidor
- Mantém SMBv2/SMBv3 funcionando normalmente

### Windows XP / Server 2000 / 2003 (legado)
- SMBv1 não pode ser removido
- Aplica **mitigação de contenção**, incluindo:
  - Bloqueio da porta TCP 445
  - Redução da superfície de ataque

---

## 🖥️ Sistemas suportados

✔ Windows 7  
✔ Windows 8 / 8.1  
✔ Windows 10  
✔ Windows 11  
✔ Windows Server 2008 R2 até versões atuais  

⚠ Windows XP / Server 2000 / 2003 (apenas contenção, não correção)

---

## ▶️ Como usar

1. Baixe o arquivo `SMBv1-Mitigation-Script.ps1`
2. Abra o **PowerShell como Administrador**
3. Execute:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\SMBv1-Mitigation-Script.ps1
```

Reinicie o sistema após a execução

## 📄 Log

O script gera um log em:

C:\SMBPatch.log


Contendo:

Data e hora da execução

Versão do Windows detectada

Ações aplicadas

Avisos ou limitações

🔒 Objetivo do projeto

Este projeto existe para:

Ajudar a proteger sistemas Windows legados

Facilitar hardening de SMB em ambientes domésticos e corporativos

Reduzir riscos de exploração lateral em redes

📜 Licença

Este projeto é distribuído sob a licença MIT.
Consulte o arquivo LICENSE para mais informações.