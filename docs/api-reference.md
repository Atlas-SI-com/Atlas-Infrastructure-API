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

### Entrada de áudio — Atlas-Omni (validação interna)

A entrada de áudio foi validada no alias `atlas-lfm3-omni-2b` através de `POST /v1/chat/completions`, incluindo encaminhamento pelo serviço LiteLLM interno. **A rota pública Caddy + LiteLLM com Virtual Key de aplicação ainda não foi validada para este payload multimodal.**

Exemplo de corpo usado no ensaio interno, com um ficheiro WAV codificado em Base64:

```json
{
  "model": "atlas-lfm3-omni-2b",
  "messages": [
    {
      "role": "user",
      "content": [
        {"type": "text", "text": "Transcreve o que ouves."},
        {
          "type": "input_audio",
          "input_audio": {
            "data": "BASE64_WAV_DATA",
            "format": "wav"
          }
        }
      ]
    }
  ]
}
```

O teste interno devolveu texto em resposta ao áudio. A entrada de áudio foi comprovada apenas para Atlas-Omni; não assuma suporte equivalente nos restantes aliases. O primeiro ensaio usou fala sintética gerada pelo próprio modelo e não substitui a validação com gravações humanas.

### Geração de áudio

A geração de fala foi comprovada no endpoint interno `POST /tts` do llama.cpp. Este endpoint **não faz parte do contrato público da Atlas Infrastructure API** nesta versão. Não o invoque diretamente a partir de aplicações clientes nem exponha a chave interna do runtime.

A exposição pública de geração de áudio e a conversação WebSocket em tempo real permanecem pendentes de implementação e validação no gateway.

## Parâmetros

| Campo | Tipo | Descrição |
|---|---|---|
| `model` | string | Alias Atlas autorizado na Virtual Key. |
| `messages` | array | Mensagens de chat no formato compatível com OpenAI. |
| `messages[].content` | string ou array | Texto ou partes multimodais tipadas, quando suportadas pelo modelo. |
| `input_audio.data` | string | Áudio codificado em Base64. |
| `input_audio.format` | string | Formato do áudio; WAV foi validado no ensaio interno. |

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
