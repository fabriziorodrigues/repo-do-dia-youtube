Qual programa abriu essa porta no Windows? Descubra com osquery

Seu aplicativo não abre porque a porta já está em uso? Antes de sair fechando programas, dá pra descobrir quem abriu a porta e de onde o executável rodou.

Neste Repo do Dia, eu mostro onde baixar o osquery e como usar duas consultas SQL no Windows. Primeiro encontro o PID da porta de teste. Depois uso esse número para descobrir o nome e o caminho do processo. No fim, fecho só a escuta da aula e repito a consulta para confirmar o resultado. Tudo acontece no próprio computador, em 127.0.0.1.

Código do vídeo e instruções: https://github.com/fabriziorodrigues/repo-do-dia-youtube/tree/main/repo-do-dia/osquery
Script PowerShell comentado: https://github.com/fabriziorodrigues/repo-do-dia-youtube/blob/main/repo-do-dia/osquery/osquery-porta-tcp-comentado.ps1

Já encontrou uma porta ocupada sem saber qual programa usava? Conta nos comentários em que situação isso aconteceu.

Imagens ilustrativas.

Fontes:
- Projeto oficial osquery - https://github.com/osquery/osquery
- Site do osquery - https://osquery.io/
- Documentação oficial do osquery - https://osquery.readthedocs.io/en/stable/
- Pacotes do osquery usados na aula - https://github.com/osquery/osquery/releases/expanded_assets/5.24.1
- Visual Studio Code (download oficial) - https://code.visualstudio.com/download

#osquery, #Windows11, #PowerShell, #SQL, #Ciberseguranca, #RepoDoDia
