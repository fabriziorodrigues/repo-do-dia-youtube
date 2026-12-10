# O Cara da Barba | Windows PowerShell 5.1 | Script de ensaio.
# Para gravar por etapas, use os blocos avulsos e as falas do teleprompter.
# Efeitos: escuta temporaria restrita a 127.0.0.1 e um TXT ficticio descartavel.
[CmdletBinding()]
# Este parametro opcional so exibe ipconfig se for solicitado. Use em privado.
param([switch]$MostrarIpconfig)

# Se houver um erro de comando, pare a execucao e passe pelo finally correspondente.
$ErrorActionPreference = 'Stop'

Write-Host '1. CONFIGURACAO DE REDE'
# ipconfig e um executavel do Windows. Pode mostrar dados que voce nao quer gravar.
if ($MostrarIpconfig) {
    ipconfig
} else {
    Write-Host 'Rede oculta. Use -MostrarIpconfig no ensaio privado.'
}

Write-Host '2. PING NO PROPRIO COMPUTADOR'
# -n 2 envia duas solicitacoes. 127.0.0.1 volta para o proprio computador.
ping -n 2 127.0.0.1

Write-Host '3. PIPELINE: MOSTRAR SO A COLUNA ESCOLHIDA'
# A barra | passa os objetos para o proximo comando. -Property escolhe a coluna.
# InterfaceIndex e o numero da interface, sem exibir enderecos ou nomes.
Get-NetIPConfiguration |
    Select-Object -Property InterfaceIndex |
    Format-Table -AutoSize

Write-Host '4 A 6. PORTA LOCAL, PROCESSO E TESTE TCP'
# O cifrao nomeia a variavel; = guarda nela o objeto que o lado direito criou.
# ::new cria o objeto. Loopback limita a escuta ao proprio PC; 0 pede porta livre.
$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 0)
try {
    # Start inicia a escuta. .LocalEndpoint.Port pega so o numero da porta real.
    $listener.Start()
    $porta = $listener.LocalEndpoint.Port
    "Porta da aula: $porta"

    # Busque so o estado Listen no endereco e na porta desta aula.
    $escuta = Get-NetTCPConnection -LocalAddress 127.0.0.1 -LocalPort $porta -State Listen

    # OwningProcess e o PID (numero do processo) que abriu a porta.
    $escuta | Select-Object -Property LocalPort, State, OwningProcess | Format-Table -AutoSize

    # Use o mesmo PID para achar o nome do processo, normalmente powershell.
    Get-Process -Id $escuta.OwningProcess | Select-Object -Property Id, ProcessName | Format-Table -AutoSize

    # -Port faz um teste TCP, diferente de ping. Quiet retorna True ou False.
    $antes = Test-NetConnection -ComputerName 127.0.0.1 -Port $porta -InformationLevel Quiet
    "TCP antes de fechar: $antes"
}
finally {
    # Encerra a escuta mesmo se ocorrer um erro dentro do try.
    $listener.Stop()
}

# Teste a mesma porta. SilentlyContinue oculta o aviso esperado, nao o resultado.
$depois = Test-NetConnection -ComputerName 127.0.0.1 -Port $porta -InformationLevel Quiet -WarningAction SilentlyContinue
"TCP depois de fechar: $depois"
ping -n 2 127.0.0.1

Write-Host '7. HASH: UMA LETRA DIFERENTE'
# $env:TEMP indica a pasta temporaria. NewGuid gera um nome exclusivo de aula.
$arquivo = Join-Path $env:TEMP ('barba-aula-' + [guid]::NewGuid().ToString('N') + '.txt')
try {
    # Crie o arquivo com um texto simples; -LiteralPath nao interpreta curingas.
    Set-Content -LiteralPath $arquivo -Value 'Amostra A' -Encoding ASCII

    # Os parenteses calculam o hash primeiro; .Hash pega o campo do resultado.
    $hashAntes = (Get-FileHash -LiteralPath $arquivo -Algorithm SHA256).Hash

    # Escreva de novo no mesmo arquivo, trocando A por B, e recalcule.
    Set-Content -LiteralPath $arquivo -Value 'Amostra B' -Encoding ASCII
    $hashDepois = (Get-FileHash -LiteralPath $arquivo -Algorithm SHA256).Hash

    # $() avalia a expressao dentro do texto. -eq compara os dois valores.
    "SHA-256 antes : $hashAntes"
    "SHA-256 depois: $hashDepois"
    "Hashes iguais? $($hashAntes -eq $hashDepois)"
}
finally {
    # Apague so o arquivo da aula. Se nao foi criado, nao interrompa pela limpeza.
    Remove-Item -LiteralPath $arquivo -ErrorAction SilentlyContinue
}
