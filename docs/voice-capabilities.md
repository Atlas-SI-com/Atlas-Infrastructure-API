# Atlas-Omni — validação de voz

**Data:** 2026-12-08  
**Ambiente:** AWS CORE / AtlasBot-AWS  
**Estado:** entrada e saída de áudio comprovadas no runtime; entrada validada também no serviço LiteLLM interno. Realtime e percurso público ainda por validar.

## Ambiente testado

- EC2: `i-067ff0b1d6dc8a800`, `m7i.2xlarge`, 8 vCPU, 32 GiB RAM, região `eu-north-1`.
- Runtime: `llama.cpp`, build fingerprint `b13024-2ed8d0971`.
- Modelo: `LFM3-Omni-2B-Q4_K_M.gguf`.
- Projetor: `mmproj-LFM3-Omni-2B-Q4_K_M.gguf`.
- Alias runtime: `atlas-lfm3-omni-2b-q4km`.
- Alias LiteLLM: `atlas-lfm3-omni-2b`.
- Runtime escuta na rede Docker em `9931`; host binding restrito a `127.0.0.1:8091`.

## Resultados observados

| Teste | Caminho | Resultado |
|---|---|---|
| Health | llama.cpp `GET /health` | PASS — HTTP 200 |
| Carregamento multimodal | llama.cpp com `--mmproj` | PASS — log confirma modelo multimodal carregado |
| Geração de fala | llama.cpp `POST /tts` | PASS — HTTP 200, `audio/wav`, 184.364 bytes, cabeçalho RIFF/WAVE |
| Perceção de áudio | llama.cpp `POST /v1/chat/completions` | PASS — WAV enviado via `input_audio`, resposta textual em português |
| Perceção via gateway interno | LiteLLM `POST /v1/chat/completions`, alias `atlas-lfm3-omni-2b` | PASS — HTTP 200, áudio encaminhado com sucesso |
| API pública + Caddy + Virtual Key | `https://api.infra.atlas-si.com/v1/chat/completions` | PENDENTE — ainda não validado com Virtual Key de aplicação |
| WebSocket realtime | `/v1/realtime` | PENDENTE — não foi feito handshake autenticado nem sessão |
| Voz humana independente | gravação externa | PENDENTE — ensaio inicial usou fala sintética do próprio modelo |
| TTS através do gateway | LiteLLM | PENDENTE — TTS validado apenas no endpoint interno llama.cpp |

### Detalhe do ensaio áudio

Texto enviado ao endpoint interno `POST /tts`:

> Olá. Esta é uma prova de voz do Atlas Omni.

O runtime devolveu WAV válido (HTTP 200, 184.364 bytes). O ficheiro foi reenviado como `input_audio` com a instrução “Transcreve exatamente o que ouves neste audio.” O modelo respondeu:

> Olá, esta é uma prova de voz do Atlas Home.

A transcrição é próxima, mas confundiu “Omni” com “Home”. O mesmo teste de entrada foi repetido através do alias LiteLLM `atlas-lfm3-omni-2b`, no serviço LiteLLM interno, com HTTP 200 e a mesma resposta.

**Limitação:** o áudio de entrada era fala sintética gerada pelo próprio Atlas-Omni. O ensaio comprova o percurso técnico áudio → modelo → texto e o encaminhamento no gateway interno, mas não substitui a validação com gravação humana independente nem prova o percurso público Caddy + Virtual Key.

## Contrato de entrada de áudio validado internamente

`POST /v1/chat/completions`:

```json
{
  "model": "atlas-lfm3-omni-2b",
  "messages": [
    {
      "role": "user",
      "content": [
        { "type": "text", "text": "Transcreve o que ouves." },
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

A resposta do ensaio foi texto. A entrada de áudio foi comprovada apenas para Atlas-Omni; não generalizar para os restantes aliases. A publicação do mesmo contrato na rota externa com Virtual Key continua pendente.

## Saída de áudio e segurança

A geração de fala foi comprovada diretamente em `POST /tts` no servidor interno llama.cpp. Esta rota **não faz parte do contrato público da Atlas Infrastructure API** nesta versão. Não expor a porta do runtime à Internet nem distribuir a chave interna.

O runtime exige autenticação. Os testes não registaram nem publicaram credenciais.

## Próximos testes

1. Testar gravação humana independente em português do Brasil e português europeu.
2. Validar a entrada de áudio na rota pública Caddy + LiteLLM com uma Virtual Key de aplicação.
3. Medir latência e qualidade com WAVs de diferentes durações.
4. Validar o WebSocket `/v1/realtime` com autenticação, sessão e áudio bidirecional.
5. Decidir como expor TTS/realtime através da API Atlas sem expor o runtime.
6. Atualizar o website para distinguir voz nativa do modelo de speech-to-text/text-to-speech do browser.

## Conclusão

**Atlas-Omni demonstrou entrada e saída de áudio reais no runtime AWS CORE. A entrada de áudio também foi validada no serviço LiteLLM interno.** A validação com voz humana externa, o percurso público com Virtual Key, a conversação realtime e a exposição pública da geração de áudio continuam pendentes.
