# Arquitetura

## Visão lógica

```text
Atlas products / Customer applications
                |
                | HTTPS + Virtual Key
                v
     api.infra.atlas-si.com
                |
              Caddy
                |
           LiteLLM Gateway
                |
       Alias / routing layer
        /       |       \
       /        |        \
 Atlas-Omni  External providers  Auto route
             |      |      |
          NVIDIA  Gemini  Groq / OpenRouter
                |
         PostgreSQL (gateway data)
```

## Componentes confirmados

### API edge

- Hostname público: `api.infra.atlas-si.com`.
- HTTPS termina no proxy Caddy.
- O proxy encaminha os pedidos para o serviço LiteLLM.
- A rota administrativa `/ui` não é exposta através do hostname público da API.

### Gateway

LiteLLM fornece a compatibilidade de API, autenticação por Virtual Keys, catálogo de modelos e encaminhamento para os providers configurados.

A configuração do gateway e os segredos operacionais são mantidos na infraestrutura privada, não neste repositório.

### Inferência própria

Atlas-Omni é servido por llama.cpp na infraestrutura Atlas e integrado no gateway através de uma rede privada de containers. O endpoint interno do runtime não é público.

Alias publicado: `atlas-lfm3-omni-2b`.

### Providers externos

As integrações atualmente configuradas incluem NVIDIA NIM, Gemini, Groq e OpenRouter. Os aliases Atlas isolam as aplicações dos identificadores nativos dos providers.

### Persistência

PostgreSQL é utilizado pelo gateway para os dados persistentes suportados pela configuração LiteLLM. A base de dados não tem porta pública exposta.

## Limites de confiança

- As aplicações comunicam apenas com o endpoint HTTPS público.
- As Virtual Keys são validadas pelo gateway.
- Os runtimes e a base de dados permanecem em redes privadas.
- Credenciais de providers e segredos do gateway nunca são distribuídos aos consumidores.

## O que esta arquitetura não promete

Esta documentação não declara SLA, alta disponibilidade multi-região, quotas uniformes, failover garantido, isolamento físico por cliente ou paridade funcional entre modelos. Esses compromissos exigem especificação e validação próprias.
