# Integração Python

## Instalação

```bash
python -m pip install --upgrade openai
```

## Configuração

Defina `ATLAS_API_KEY` no ambiente do processo. Use um gestor de segredos em produção.

```python
import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["ATLAS_API_KEY"],
    base_url="https://api.infra.atlas-si.com/v1",
)
```

## Chat completion

```python
response = client.chat.completions.create(
    model="atlas-lfm3-omni-2b",
    messages=[
        {"role": "system", "content": "És um assistente útil."},
        {"role": "user", "content": "Resume o propósito da Atlas Infrastructure API."},
    ],
)

message = response.choices[0].message
print(message.content)
```

## Listar modelos visíveis

```python
models = client.models.list()
for model in models.data:
    print(model.id)
```

## Tratamento de erros

```python
from openai import APIConnectionError, APIStatusError, RateLimitError

try:
    response = client.chat.completions.create(
        model="atlas-lfm3-omni-2b",
        messages=[{"role": "user", "content": "Olá!"}],
        timeout=60.0,
    )
    print(response.choices[0].message.content)
except RateLimitError:
    # Aplicar backoff com jitter; evitar retries agressivos.
    raise
except APIStatusError as exc:
    print("Atlas API HTTP status:", exc.status_code)
    raise
except APIConnectionError:
    # Verificar DNS, TLS, conectividade e timeout.
    raise
```

Não registe headers de autenticação, objetos de configuração que contenham segredos ou conteúdo privado dos utilizadores.
