# Repo do Dia: osquery no Windows 11

Seu aplicativo não inicia porque a porta já está em uso? Nesta aula, você parte do número da porta para descobrir o **PID**, o **nome** e o **caminho** do programa responsável. A bancada roda localmente, sem encerrar programas do sistema.

## O que é o osquery?

O [osquery](https://osquery.io/) é um projeto de código aberto que apresenta informações do sistema operacional como tabelas consultáveis por SQL. Serve, por exemplo, para conferir processos em execução, portas em escuta e itens de inventário. As tabelas disponíveis variam conforme o sistema e, em alguns casos, as permissões.

O `osqueryi` roda consultas pontuais, como as deste vídeo. O `osqueryd` pode executar consultas recorrentes e registrar os resultados quando configurado; não é necessário para a aula. A consulta de uma porta mostra o estado naquele instante: ela não reconstrói o histórico e não prova que um programa é malicioso nem que uma porta está acessível pela internet.

## Onde baixar

- [Repositório oficial do osquery](https://github.com/osquery/osquery)
- [Site oficial](https://osquery.io/)
- [Documentação oficial](https://osquery.readthedocs.io/en/stable/) e [guia do shell osqueryi](https://osquery.readthedocs.io/en/stable/introduction/using-osqueryi/)
- [Releases para download](https://github.com/osquery/osquery/releases) e [arquivos da versão 5.24.1 usada na aula](https://github.com/osquery/osquery/releases/expanded_assets/5.24.1)
- [Visual Studio Code: download oficial](https://code.visualstudio.com/download) (editor usado no vídeo; opcional)

Em **Assets** da versão da aula, escolha o ZIP `windows_x86_64` para Windows x64, ou `windows_arm64` para Windows ARM64. Use o pacote binário do Windows, não o ZIP **Source code**. Compare o SHA-256 do arquivo com o valor publicado no release antes de extrair. Para repetir o vídeo, coloque no `PATH` a pasta que contém `osqueryi.exe` e abra um novo terminal. Não é preciso instalar o serviço `osqueryd`.

## Como reproduzir a demonstração

1. Salve o [script comentado](./osquery-porta-tcp-comentado.ps1) e abra o PowerShell na pasta onde salvou o arquivo.
2. Verifique se o executável é reconhecido e rode o script:

   ```powershell
   osqueryi.exe --version
   .\osquery-porta-tcp-comentado.ps1
   ```

3. Quando o script pedir, digite o PID exibido pela primeira consulta, **não** o número da porta. Esse PID deve ser o do próprio PowerShell usado para a aula.
4. Compare as saídas:

   | Etapa | Resultado esperado |
   | --- | --- |
   | Escuta de teste em `127.0.0.1` | O Windows escolhe uma porta livre. |
   | Consulta de `listening_ports` | Aparecem o endereço, a porta e o PID que abriu a escuta. |
   | Consulta de `processes` | Aparecem o mesmo PID, o nome e o caminho do executável. |
   | Mesma consulta após `$escuta.Stop()` | A escuta de teste deixa de aparecer; código de saída `0` indica consulta bem-sucedida. |

Se `osqueryi` não for reconhecido, confira o `PATH` naquela janela antes de rodar o script. Se interromper a demonstração antes do final, feche o terminal dedicado ao teste para liberar a porta. Se estiver colando os comandos no terminal, também pode executar `$escuta.Stop()` diretamente.

**Na prática:** numa porta inesperada, registre o PID, o caminho e o horário e confirme se aquele programa deveria estar rodando. Não encerre um processo desconhecido só pelo nome.

## Arquivos desta aula

- [`osquery-porta-tcp-comentado.ps1`](./osquery-porta-tcp-comentado.ps1): os mesmos comandos do vídeo, com comentários.
- [`DESCRICAO_VIDEO.md`](./DESCRICAO_VIDEO.md): descrição em texto simples para o YouTube.
