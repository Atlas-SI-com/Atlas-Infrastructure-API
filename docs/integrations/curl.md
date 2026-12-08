# Integração cURL

## Variável de ambiente

```bash
export ATLAS_API_KEY="YOUR_VIRTUAL_KEY"
```

## Listar modelos disponíveis para a chave

```bash
curl --fail-with-body \
  https://api.infra.atlas-si.com/v1/models \
  -H "Authorization: Bearer $ATLAS_API_KEY"
```

## Criar uma resposta

```bash
curl --fail-with-body \
  https://api.infra.atlas-si.com/v1/chat/completions \
  -H "Authorization: Bearer $ATLAS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "atlas-lfm3-omni-2b",
    "messages": [
      {"role": "user", "content": "Responde apenas: ATLAS_API_OK"}
    ]
  }'
```

## Utilizar outro alias

Substitua o valor de `model` por um alias permitido na Virtual Key, por exemplo `atlas-gemini-flash-visao` ou `atlas-nemotron-30b-rapido-free`.

## Diagnóstico rápido

- `401`: confirme se a chave está presente e válida.
- `403`: confirme se o alias está autorizado nessa chave.
- `404`: confirme o endpoint e o alias.
- `429`: respeite limites e implemente backoff.
- `5xx`: registe o identificador de pedido, se fornecido, e tente novamente com política limitada.
