# O Cara da Barba | Repo do Dia: osquery no Windows
# Objetivo: descobrir quem abriu uma porta no proprio PC e confirmar seu fechamento.
# Requisito: o comando osqueryi precisa estar disponivel no PATH.
# Rode em um terminal de teste. Se interromper antes do passo 4, feche esse terminal
# para liberar a porta. Se colou os comandos direto nele, tambem pode usar $escuta.Stop().

# 1. Abrir uma escuta TCP apenas neste computador.
# Loopback limita a escuta a 127.0.0.1. O 0 pede que o Windows escolha uma porta livre.
$escuta = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, 0)
$escuta.Start()
# LocalEndpoint.Port le o numero que o sistema realmente escolheu.
$porta = $escuta.LocalEndpoint.Port
"Porta TCP da aula: $porta"

# 2. Perguntar ao osquery quem abriu aquela porta.
# listening_ports lista escutas. O filtro pega apenas o endereco e a porta da aula.
# protocol = 6 significa TCP. --json muda o formato da saida, nao o que e consultado.
$sqlPorta = "SELECT address, port, pid FROM listening_ports WHERE address = '127.0.0.1' AND protocol = 6 AND port = $porta;"
osqueryi --json $sqlPorta

# 3. Usar o numero do processo (PID) para buscar seu nome e caminho.
# Read-Host espera que voce digite o PID mostrado; [int] converte o texto em numero.
$pidDaPorta = [int](Read-Host 'Digite o PID que a consulta mostrou')
# $PID identifica este PowerShell. A checagem evita consultar outro processo por engano.
if ($pidDaPorta -ne $PID) { throw 'Confira o PID da sessao de teste.' }
# Na tabela processes, path indica de onde o executavel foi iniciado.
osqueryi --json "SELECT pid, name, path FROM processes WHERE pid = $pidDaPorta;"

# 4. Encerrar apenas a escuta de teste; o PowerShell permanece aberto.
$escuta.Stop()
# Repetir a primeira consulta: se nao houver mais aquela escuta, o resultado fica vazio.
osqueryi --json $sqlPorta
# 0 indica que o osqueryi executou a consulta sem erro, mesmo se ela nao retornou linhas.
"Codigo de saida: $LASTEXITCODE"
