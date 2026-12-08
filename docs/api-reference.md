# API reference

## Base URL

`https://api.infra.atlas-si.com`

## Autenticação

Todos os endpoints de inferência documentados exigem uma Virtual Key:

`Authorization: Bearer YOUR_VIRTUAL_KEY`

## Endpoints documentados

### GET /v1/models

Lista os modelos visíveis para a credencial utilizada.

```bash
curl https://api.infra.atlas-si.com/v1/models \
  -H "Authorization: Bearer $ATLAS_API_KEY"
```

### POST /v1/chat/completions

Cria uma resposta de chat.

```http
POST /v1/chat/completions
Content-Type: application/json
Authorization: Bearer YOUR_VIRTUAL_KEY
```

Exemplo de corpo:

```json
{
  "model": "atlas-lfm3-omni-2b",
  "messages": [
    {"role": "system", "content": "Responde de forma clara e concisa."},
    {"role": "user", "content": "O que é uma API de inferência?"}
  ]
}
```

O formato de resposta segue o contrato Chat Completions compatível com OpenAI. Campos opcionais e parâmetros aceites podem variar de acordo com a versão do gateway e o provider de destino.

## Parâmetros

| Campo | Tipo | Descrição |
|---|---|---|
| `model` | string | Alias Atlas autorizado na Virtual Key. |
| `messages` | array | Mensagens de chat no formato compatível com OpenAI. |

Outros parâmetros compatíveis com a API podem ser encaminhados pelo gateway, mas a aceitação e semântica dependem do modelo/provider. Não assuma suporte sem teste.

## Códigos HTTP

- `2xx`: pedido aceite/processado.
- `400`: pedido inválido ou parâmetro não suportado.
- `401`: credencial ausente, inválida ou não aceite.
- `403`: credencial sem autorização para o recurso.
- `404`: rota ou modelo não encontrado.
- `429`: limite/quota/rate limit do gateway ou provider.
- `5xx`: erro no gateway, provider ou runtime.

O corpo de erro pode incluir detalhes adicionais. Não exponha mensagens internas nem segredos ao utilizador final.

## Health e operações

Os endpoints operacionais/administrativos não são parte do contrato público para developers. Não dependa de `/health`, da UI administrativa ou de endpoints internos para monitorização da aplicação cliente.
