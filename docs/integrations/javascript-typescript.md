# Integração JavaScript / TypeScript

## Instalação

```bash
npm install openai
```

## Configuração

Execute no backend Node.js. Não inclua a Virtual Key em código entregue ao browser.

```javascript
import OpenAI from "openai";

const client = new OpenAI({
  apiKey: process.env.ATLAS_API_KEY,
  baseURL: "https://api.infra.atlas-si.com/v1",
});
```

## JavaScript

```javascript
const response = await client.chat.completions.create({
  model: "atlas-lfm3-omni-2b",
  messages: [
    { role: "system", content: "És um assistente útil." },
    { role: "user", content: "Olá, Atlas!" },
  ],
});

console.log(response.choices[0].message.content);
```

## TypeScript

```typescript
import OpenAI from "openai";

const client = new OpenAI({
  apiKey: process.env.ATLAS_API_KEY!,
  baseURL: "https://api.infra.atlas-si.com/v1",
});

const response = await client.chat.completions.create({
  model: "atlas-gemini-flash-visao",
  messages: [{ role: "user", content: "Explica o que é inferência." }],
});

console.log(response.choices[0]?.message?.content);
```

## Boas práticas

- Mantenha o cliente no backend.
- Injete `ATLAS_API_KEY` por variável de ambiente ou secret manager.
- Defina timeouts adequados à latência do modelo.
- Trate erros HTTP e limites de utilização.
- Não assuma que todos os aliases aceitam os mesmos parâmetros ou formatos de conteúdo.
