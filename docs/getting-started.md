# Começar

Este guia coloca uma aplicação a fazer a primeira chamada à Atlas Infrastructure API.

## 1. Obter uma Virtual Key

Aceda ao console administrativo autorizado em [console.infra.atlas-si.com](https://console.infra.atlas-si.com), autentique-se e crie uma Virtual Key para a aplicação.

Ao criar a chave:
- atribua um nome identificável (por exemplo, `website-staging`);
- autorize apenas os aliases necessários;
- mantenha chaves separadas entre desenvolvimento, staging e produção;
- guarde o segredo num secret manager.

A chave é apresentada como segredo. Copie-a no momento da criação e não a partilhe.

## 2. Configurar o ambiente

Defina a variável de ambiente `ATLAS_API_KEY` no servidor da aplicação:

```bash
export ATLAS_API_KEY="YOUR_VIRTUAL_KEY"
```

Em produção, injete o segredo através do mecanismo de secrets da plataforma. Não grave o valor em ficheiros versionados.

## 3. Fazer uma chamada

```bash
curl https://api.infra.atlas-si.com/v1/chat/completions \
  -H "Authorization: Bearer $ATLAS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "atlas-lfm3-omni-2b",
    "messages": [{"role": "user", "content": "Escreve uma saudação curta."}]
  }'
```

Uma resposta bem-sucedida segue o formato Chat Completions compatível com OpenAI. O conteúdo exato depende do modelo escolhido.

## 4. Escolher o alias

Consulte [Catálogo de modelos](models-catalog.md). Para um teste inicial, use um alias que esteja autorizado na Virtual Key. Não escolha um alias apenas pelo nome: valide as capacidades e condições do fornecedor.

## 5. Validar a integração

- Confirme que a aplicação envia o header `Authorization: Bearer`.
- Confirme que o campo `model` corresponde a um alias permitido.
- Confirme que a aplicação trata respostas não-2xx e timeouts.
- Não exponha a Virtual Key no browser ou numa aplicação cliente.

## Ambientes

Use credenciais independentes por ambiente. A documentação pública não define atualmente endpoints separados de staging ou sandbox; utilize o endpoint publicado e as chaves emitidas para o ambiente autorizado.

## Próximo passo

- [Python](integrations/python.md)
- [JavaScript / TypeScript](integrations/javascript-typescript.md)
- [cURL](integrations/curl.md)
