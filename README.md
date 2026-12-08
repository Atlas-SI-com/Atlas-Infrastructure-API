# Atlas Infrastructure API

**One API. Multiple models. One governed inference layer.**

A Atlas Infrastructure API é a camada central de inferência da Atlas-SI. Expõe uma interface compatível com a API da OpenAI, permitindo que produtos Atlas e aplicações de clientes integrem modelos próprios e fornecedores externos através de um endpoint e de credenciais por aplicação.

> **Estado:** infraestrutura inicial operacional. Este repositório documenta apenas os endpoints, aliases e mecanismos confirmados. Capacidades específicas variam conforme o modelo de destino.

## Endpoint

- **Base URL:** `https://api.infra.atlas-si.com`
- **API version path:** `/v1`
- **Console administrativo:** acesso restrito em `https://console.infra.atlas-si.com` (não é endpoint para aplicações de clientes).

## O que disponibiliza

- API de chat compatível com o formato OpenAI, através de LiteLLM.
- Catálogo de aliases Atlas que desacopla as aplicações dos identificadores dos fornecedores.
- Atlas-Omni, modelo próprio servido em infraestrutura Atlas.
- Entrada de áudio multimodal validada no runtime e no serviço LiteLLM interno para o alias `atlas-lfm3-omni-2b`; a rota pública com Virtual Key ainda está por validar.
- Geração de fala validada no endpoint interno llama.cpp; ainda não publicada como rota de áudio na API externa.
- Modelos externos através de integrações NVIDIA NIM, OpenRouter, Groq e Gemini.
- Virtual Keys para autenticação e controlo de acesso por aplicação.

## Modelos publicados

| Alias API | Rota / família |
|---|---|
| `atlas-lfm3-omni-2b` | Atlas-Omni |
| `atlas-gemini-flash-visao` | Gemini 2.5 Flash |
| `atlas-groq-llama-rapido-free` | Groq — GPT-OSS 120B |
| `atlas-nemotron-120b-visao-free` | NVIDIA NIM — Nemotron 3.5 Super VL 120B |
| `atlas-nemotron-30b-rapido-free` | NVIDIA NIM — Nemotron 3.5 Lightning 30B |
| `atlas-nemotron-550b-raciocinio-free` | NVIDIA NIM — Nemotron 3 Ultra 550B |
| `atlas-openrouter-free` | OpenRouter — rota free |
| `atlas-free-auto` | Seleção automática entre rotas configuradas |

Os nomes são identificadores estáveis da camada Atlas, não garantias de disponibilidade, preço, latência ou capacidade multimodal. O alias `atlas-free-auto` pode selecionar diferentes fornecedores; não o utilize quando a aplicação exigir um fornecedor ou comportamento determinístico.

## Quick start

Crie uma Virtual Key para a aplicação no console administrativo. Guarde-a num secret manager ou variável de ambiente; nunca a inclua no frontend, repositório, logs ou aplicações móveis distribuídas.

```bash
export ATLAS_API_KEY="YOUR_VIRTUAL_KEY"
```

### cURL

```bash
curl https://api.infra.atlas-si.com/v1/chat/completions \
  -H "Authorization: Bearer $ATLAS_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "atlas-lfm3-omni-2b",
    "messages": [
      {"role": "user", "content": "Responde apenas: ATLAS_API_OK"}
    ]
  }'
```

### Python

```bash
pip install openai
```

```python
import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["ATLAS_API_KEY"],
    base_url="https://api.infra.atlas-si.com/v1",
)

response = client.chat.completions.create(
    model="atlas-lfm3-omni-2b",
    messages=[{"role": "user", "content": "Olá, Atlas!"}],
)

print(response.choices[0].message.content)
```

### JavaScript / TypeScript

```bash
npm install openai
```

```javascript
import OpenAI from "openai";

const client = new OpenAI({
  apiKey: process.env.ATLAS_API_KEY,
  baseURL: "https://api.infra.atlas-si.com/v1",
});

const response = await client.chat.completions.create({
  model: "atlas-lfm3-omni-2b",
  messages: [{ role: "user", content: "Olá, Atlas!" }],
});

console.log(response.choices[0].message.content);
```

## Documentação

- [Começar](docs/getting-started.md)
- [Arquitetura](docs/architecture.md)
- [Autenticação e Virtual Keys](docs/authentication.md)
- [Catálogo de modelos](docs/models-catalog.md)
- [API reference](docs/api-reference.md)
- [Capacidades de voz do Atlas-Omni](docs/voice-capabilities.md)
- [Integração Python](docs/integrations/python.md)
- [Integração JavaScript / TypeScript](docs/integrations/javascript-typescript.md)
- [Integração cURL](docs/integrations/curl.md)
- [Segurança](docs/security.md)
- [Erros e troubleshooting](docs/errors-and-troubleshooting.md)
- [Changelog](CHANGELOG.md)

## Princípios de integração

1. Use sempre os aliases Atlas, não nomes internos de deployment.
2. Crie uma Virtual Key distinta por aplicação, ambiente ou consumidor.
3. Conceda apenas os modelos necessários a cada chave.
4. Mantenha as credenciais no backend e num gestor de segredos.
5. Trate limites, disponibilidade e capacidades como dependentes do modelo e do fornecedor.
6. Não assuma que todos os modelos suportam visão, ferramentas, JSON estruturado ou streaming.

## Estado e suporte

Este projeto é a fonte de documentação técnica para developers da Atlas Infrastructure API. A configuração operacional pode evoluir; alterações de catálogo e comportamento devem ser refletidas aqui através de commits e do changelog.

**Não publique aqui credenciais, tokens, chaves de fornecedores, configurações privadas ou dados de clientes.**
