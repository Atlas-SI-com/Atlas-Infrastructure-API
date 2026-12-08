"""Exemplo mínimo de chamada à Atlas Infrastructure API."""
import os
from openai import OpenAI

client = OpenAI(
    api_key=os.environ["ATLAS_API_KEY"],
    base_url="https://api.infra.atlas-si.com/v1",
)

result = client.chat.completions.create(
    model="atlas-lfm3-omni-2b",
    messages=[{"role": "user", "content": "Responde apenas: ATLAS_API_OK"}],
)

print(result.choices[0].message.content)
