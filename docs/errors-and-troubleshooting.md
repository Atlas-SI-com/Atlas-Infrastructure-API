# Erros e troubleshooting

## 401 — Unauthorized

Causas possíveis:
- header Authorization ausente;
- token mal copiado ou revogado;
- variável de ambiente não carregada;
- formato Bearer incorreto.

Verifique:

```bash
test -n "$ATLAS_API_KEY" && echo "ATLAS_API_KEY definida"
```

Não imprima o valor do segredo no terminal partilhado nem em logs.

## 403 — Forbidden

A chave pode ser válida, mas não ter acesso ao alias solicitado. Consulte os modelos visíveis em `GET /v1/models` e reveja as permissões da Virtual Key.

## 404 — Not Found

Confirme:
- hostname `api.infra.atlas-si.com`;
- prefixo `/v1`;
- caminho `/chat/completions` ou `/models`;
- nome exato do alias.

## 429 — Too Many Requests

Pode refletir limites da chave, do gateway ou do provider. Aplique backoff exponencial com jitter, limite tentativas e evite retries concorrentes em massa.

## 5xx — Server Error

O erro pode ocorrer no gateway, provider externo ou runtime próprio. Registe timestamp, endpoint, alias e status HTTP. Remova tokens e dados sensíveis dos registos antes de partilhar o diagnóstico.

## Timeout / erro de ligação

Verifique DNS, TLS, conectividade de saída, timeout configurado e latência do modelo. Modelos e providers diferentes podem ter latências significativamente diferentes.

## Checklist

1. A chave está definida no processo?
2. O header Bearer está correto?
3. O alias está autorizado?
4. O endpoint inclui `/v1`?
5. O corpo JSON é válido?
6. O cliente tem timeout apropriado?
7. O tratamento de erros evita retries ilimitados?

Não utilize endpoints privados, portas internas ou a UI administrativa para contornar problemas de autenticação.
