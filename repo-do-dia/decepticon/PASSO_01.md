# Inicializando o Decepticon no Windows 11

## 1. Pré-requisitos

Antes de iniciar o Decepticon, certifique-se de que:

- O Decepticon está instalado e configurado.
- O Docker Desktop está aberto e em execução.
- O PowerShell está disponível.

## 2. Inicialização padrão

Abra o PowerShell e execute:

```powershell
decepticon
```

## 3. Inicialização alternativa via Docker Compose

Caso seja necessário iniciar manualmente os contêineres do Decepticon, abra o PowerShell e execute:

```powershell
docker compose --env-file "$HOME\.decepticon\.env" -f "$HOME\.decepticon\docker-compose.yml" --profile cli up -d --no-build --wait --wait-timeout 600
```

## 4. Verificando o estado dos contêineres

Para conferir se os serviços estão em execução, utilize:

```powershell
docker compose --env-file "$HOME\.decepticon\.env" -f "$HOME\.decepticon\docker-compose.yml" --profile cli ps
```

## 5. Configuração do PostgreSQL

Neste ambiente, o PostgreSQL está configurado com o seguinte mapeamento de portas:

| Ambiente | Porta |
| --- | --- |
| Host (Windows 11) | 5433 |
| Contêiner Docker | 5432 |

Essa configuração evita conflitos com uma instalação local do PostgreSQL que utiliza a porta padrão `5432`.

> [!NOTE]
> Caso não exista uma instalação local do PostgreSQL, o mapeamento das portas poderá ser ajustado conforme a necessidade do ambiente.

> [!TIP]
> O comando `docker compose ps` permite verificar o estado dos contêineres, as portas disponibilizadas e os serviços em execução.

> [!IMPORTANT]
> Certifique-se de que o Docker Desktop esteja completamente inicializado antes de executar qualquer um dos comandos apresentados neste documento.
