# Configurando as API Keys da DeepSeek e Anthropic no Decepticon

## 1. Criando as chaves de API

Acesse os consoles das respectivas plataformas e crie suas chaves de API:

- [DeepSeek — API Platform](https://platform.deepseek.com/)
- [Anthropic — Console](https://console.anthropic.com/)

> [!IMPORTANT]
> O consumo das APIs é cobrado separadamente das assinaturas ou contas utilizadas nas interfaces convencionais do Claude.ai e DeepSeek.

## 2. Acessando o arquivo de configuração

Abra o PowerShell e execute o seguinte comando para editar o arquivo `.env` do Decepticon:

```powershell
notepad "$HOME\.decepticon\.env"
```

## 3. Configurando as API Keys

Adicione as seguintes variáveis de ambiente ao arquivo `.env`, substituindo os valores pelas respectivas chaves de API, sem utilizar aspas:

```env
DEEPSEEK_API_KEY=sua-chave-aqui
ANTHROPIC_API_KEY=sua-chave-aqui
```

## 4. Definindo a prioridade de autenticação

Para definir explicitamente a ordem de prioridade dos provedores de autenticação, adicione também a seguinte variável ao arquivo `.env`:

```env
DECEPTICON_AUTH_PRIORITY=deepseek_api,anthropic_api
```

Nesta configuração, a ordem de prioridade pretendida é:

1. DeepSeek API.
2. Anthropic API.

## 5. Reiniciando o Decepticon

Salve o arquivo `.env` e reinicie o Decepticon para que os serviços carreguem as configurações atualizadas.

No PowerShell, execute:

```powershell
decepticon
```

## 6. Recomendações de segurança

> [!CAUTION]
> As chaves de API são credenciais sensíveis e devem ser armazenadas de maneira segura.

- Nunca compartilhe suas chaves de API em chats, fóruns ou redes sociais.
- Não inclua chaves em comandos que possam ficar registrados no histórico do terminal.
- Nunca versione o arquivo `.env` em repositórios Git.
- Adicione o arquivo `.env` ao `.gitignore`.
- Revogue imediatamente qualquer chave que tenha sido exposta.
- Monitore o consumo e os custos das APIs regularmente.
- Configure limites de utilização e orçamento sempre que o provedor disponibilizar esses recursos.

## 7. Referências

- [Decepticon — Repositório oficial](https://github.com/BitterSecurity/Decepticon)
- [Decepticon — Documentação oficial](https://docs.decepticon.red/en/introduction/overview)
- [DeepSeek — Documentação da API](https://api-docs.deepseek.com/)
- [Anthropic — Documentação](https://docs.anthropic.com/)

> [!NOTE]
> As variáveis de ambiente apresentadas seguem a configuração deste tutorial. Consulte a documentação da versão instalada do Decepticon caso encontre problemas de autenticação.
