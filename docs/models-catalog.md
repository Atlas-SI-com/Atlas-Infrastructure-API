# Catálogo de modelos

Os identificadores abaixo são aliases da Atlas Infrastructure API. As rotas internas podem mudar sem exigir alterações nas aplicações, desde que o alias permaneça publicado e compatível.

| Alias | Destino atualmente configurado | Observação |
|---|---|---|
| `atlas-lfm3-omni-2b` | Atlas-Omni | Modelo próprio servido em infraestrutura Atlas. |
| `atlas-gemini-flash-visao` | Gemini 2.5 Flash | Provider Gemini. |
| `atlas-groq-llama-rapido-free` | GPT-OSS 120B via Groq | Provider Groq. |
| `atlas-nemotron-120b-visao-free` | Nemotron 3.5 Super VL 120B | NVIDIA NIM. |
| `atlas-nemotron-30b-rapido-free` | Nemotron 3.5 Lightning 30B | NVIDIA NIM. |
| `atlas-nemotron-550b-raciocinio-free` | Nemotron 3 Ultra 550B | NVIDIA NIM. |
| `atlas-openrouter-free` | OpenRouter Free | Rota agregada OpenRouter. |
| `atlas-free-auto` | NVIDIA NIM / Groq | Alias com mais de um destino configurado. |

## Seleção

- Prefira aliases explícitos quando o comportamento ou o fornecedor for importante.
- `atlas-free-auto` é uma rota variável; não assuma um provider fixo.
- O sufixo `free` identifica a classificação atual da rota, não constitui promessa de gratuidade permanente, disponibilidade ou ausência de limites.
- A disponibilidade depende do provider, da quota, da rede e da configuração operacional.

## Capacidades

Não assuma suporte universal a:
- entrada de imagem ou visão;
- chamadas de ferramentas / function calling;
- JSON mode ou structured outputs;
- streaming;
- context windows ou limites de tokens;
- parâmetros de sampling idênticos.

Valide cada capacidade no modelo efetivamente utilizado antes de depender dela em produção.

## Atualização do catálogo

Qualquer alteração de alias, provider ou estado deve ser refletida nesta página e em `CHANGELOG.md`. Não publique nomes internos, URLs privadas ou credenciais de providers.
