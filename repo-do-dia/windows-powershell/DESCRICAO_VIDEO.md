PowerShell para pentest: do ping à porta TCP, sem instalar nada

Fechei uma porta e o ping continuou respondendo. Neste vídeo eu mostro por quê, passo a passo, usando ferramentas que já vêm no Windows 11.

A gente começa com ipconfig e ping, aprende a filtrar a saída do PowerShell e testa uma porta TCP no próprio computador. Depois, você vai ver como descobrir qual processo abriu a porta e como uma única letra muda o SHA-256 de um arquivo. A demonstração usa 127.0.0.1 e um arquivo fictício. O VS Code é o editor que aparece no vídeo, mas é opcional para acompanhar os comandos.

Baixe o Visual Studio Code: https://code.visualstudio.com/download
Código da aula no GitHub: https://github.com/fabriziorodrigues/repo-do-dia-youtube/tree/main/repo-do-dia/windows-powershell
Script comentado: https://github.com/fabriziorodrigues/repo-do-dia-youtube/blob/main/repo-do-dia/windows-powershell/PowerShell-Windows11-Comentado.ps1

Qual saída do PowerShell mais confunde você? Me conta nos comentários.

Imagens ilustrativas.

Fontes:
- Microsoft Learn: ipconfig - https://learn.microsoft.com/pt-br/windows-server/administration/windows-commands/ipconfig
- Microsoft Learn: ping - https://learn.microsoft.com/pt-br/windows-server/administration/windows-commands/ping
- Microsoft Learn: Get-NetIPConfiguration - https://learn.microsoft.com/en-us/powershell/module/nettcpip/get-netipconfiguration?view=windowsserver2025-ps
- Microsoft Learn: Select-Object - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/select-object?view=powershell-5.1
- Microsoft Learn: TcpListener - https://learn.microsoft.com/en-us/dotnet/api/system.net.sockets.tcplistener?view=netframework-4.8.1
- Microsoft Learn: Test-NetConnection - https://learn.microsoft.com/pt-br/powershell/module/nettcpip/test-netconnection?view=windowsserver2025-ps
- Microsoft Learn: Get-NetTCPConnection - https://learn.microsoft.com/en-us/powershell/module/nettcpip/get-nettcpconnection?view=windowsserver2025-ps
- Microsoft Learn: Get-Process - https://learn.microsoft.com/pt-br/powershell/module/microsoft.powershell.management/get-process?view=powershell-5.1
- Microsoft Learn: Get-FileHash - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/get-filehash?view=powershell-5.1

#PowerShell, #Windows11, #PentestParaIniciantes, #Ciberseguranca, #RedesDeComputadores, #OCaraDaBarba

Descrição para Shorts, Reels e TikTok

Fechei a porta. Por que o ping ainda responde?

O ping respondeu, mas o teste TCP deu False. No Windows 11 eu mostro por que isso acontece e como descobrir qual programa abriu a porta. Quer repetir no seu PC? Veja o passo a passo no vídeo completo do canal O Cara da Barba.

VS Code (download oficial): https://code.visualstudio.com/download
Código comentado no GitHub: https://github.com/fabriziorodrigues/repo-do-dia-youtube/tree/main/repo-do-dia/windows-powershell

Imagens ilustrativas.

Fontes:
- Microsoft Learn: ping - https://learn.microsoft.com/pt-br/windows-server/administration/windows-commands/ping
- Microsoft Learn: Test-NetConnection - https://learn.microsoft.com/pt-br/powershell/module/nettcpip/test-netconnection?view=windowsserver2025-ps

#PowerShell, #Windows11, #PentestParaIniciantes, #Ciberseguranca, #RedesDeComputadores
