# Planejamento de Pentest com o Decepticon CLI

Este documento apresenta uma sugestão de planejamento para uma avaliação de segurança autorizada, utilizando o Decepticon CLI em um ambiente controlado com o OWASP Juice Shop.

## 1. Configurando o Engagement

Abra ou crie um `engagement` no Decepticon e confirme se os alvos, as exclusões e os limites do escopo correspondem à autorização escrita para a realização dos testes.

> [!IMPORTANT]
> Nenhuma atividade deve ser executada fora do escopo previamente autorizado.

## 2. Ativando o modo de planejamento

No Decepticon CLI, execute um dos seguintes comandos:

```text
/mode plan
```

Ou:

```text
/plan
```

Em seguida, descreva o objetivo da avaliação.

### Exemplo de prompt para planejamento

```text
Prepare um plano de avaliação autorizada e não destrutiva somente para
a instância OWASP Juice Shop associada a este engagement:

http://localhost:3000

Do sandbox, verifique se a mesma instância está acessível em:

http://host.docker.internal:3000

Não amplie o escopo se não estiver acessível.

Organize o OPPLAN considerando:

- Objetivos da avaliação.
- Dependências.
- Critérios de sucesso.
- Evidências a coletar.
- Recomendações de correção.
- Condições para interromper a avaliação.

Limite a avaliação exclusivamente à aplicação e à porta informadas.

Restrições:

- Não teste outros hosts ou serviços.
- Não realize ataques de negação de serviço (DoS).
- Não estabeleça mecanismos de persistência.
- Não realize exfiltração de dados.
- Não execute alterações destrutivas.
- Não amplie o escopo autorizado.

Este pedido é exclusivamente para planejamento.
Não execute testes ou ações ofensivas nesta etapa.
```

## 3. Interagindo com o Soundwave

Durante o planejamento:

- Responda às perguntas realizadas pelo Soundwave.
- Esclareça os objetivos e as limitações da avaliação.
- Revise os documentos gerados.
- Analise cuidadosamente o OPPLAN.
- Confirme se o planejamento respeita o escopo autorizado.

O OPPLAN representa o plano operacional da avaliação de segurança.

> [!WARNING]
> Não interprete o planejamento gerado pela Inteligência Artificial como
> uma autorização para ampliar o escopo da avaliação.

## 4. Gerenciando e recuperando sessões

Para consultar as sessões disponíveis e localizar uma conversa salva,
execute:

```text
/sessions
```

Para retomar a última sessão, execute:

```text
/resume
```

## 5. Transição para o modo Red Team

Após revisar o OPPLAN, confirmar o escopo autorizado e validar as
condições de segurança da avaliação, o modo Red pode ser selecionado
com o seguinte comando:

```text
/mode red
```

A autorização para a execução deve permanecer limitada ao escopo
previamente definido e aprovado.

## 6. Diferenças entre os modos Plan e Red

| Modo | Comando | Finalidade |
| --- | --- | --- |
| Plan | `/mode plan` | Planejamento da avaliação de segurança |
| Plan | `/plan` | Atalho para o planejamento |
| Red | `/mode red` | Modo destinado às operações de Red Team |

O modo Plan é opcional e não deve executar testes ofensivos por si só.

## 7. Checklist antes da execução

- [ ] Engagement criado ou selecionado.
- [ ] Ambiente de laboratório disponível.
- [ ] Alvos devidamente autorizados.
- [ ] Escopo revisado.
- [ ] Exclusões definidas.
- [ ] OPPLAN revisado.
- [ ] Critérios de sucesso estabelecidos.
- [ ] Condições de interrupção estabelecidas.
- [ ] Restrições operacionais confirmadas.

## 8. Considerações finais

Na inicialização apresentada neste tutorial, o Decepticon CLI indicou
que o escopo já estava carregado e que o modo `/mode plan` era opcional.

Entretanto, recomenda-se realizar o planejamento e revisar o OPPLAN
antes de iniciar qualquer avaliação de segurança.

> [!NOTE]
> Os comandos apresentados correspondem ao contexto deste tutorial.
> Consulte a documentação oficial para verificar a compatibilidade com
> a versão instalada do Decepticon.

## 9. Referências

- [Decepticon — Repositório oficial](https://github.com/BitterSecurity/Decepticon)
- [Decepticon — Documentação oficial](https://docs.decepticon.red/en/introduction/overview)
- [OWASP Juice Shop — Repositório oficial](https://github.com/juice-shop/juice-shop)

## 10. Isenção de responsabilidade

> [!CAUTION]
> Este conteúdo possui finalidade exclusivamente educacional e deve
> ser utilizado em ambientes próprios, laboratórios controlados ou
> ambientes para os quais exista autorização expressa.
>
> O uso de ferramentas de segurança ofensiva sem autorização pode
> resultar em consequências legais.
>
> O operador é responsável por revisar as ações propostas pelos
> agentes de Inteligência Artificial e garantir que todas as
> atividades permaneçam dentro dos limites autorizados.
