import OpenAI from "openai";

const client = new OpenAI({
  apiKey: process.env.ATLAS_API_KEY,
  baseURL: "https://api.infra.atlas-si.com/v1",
});

const result = await client.chat.completions.create({
  model: "atlas-lfm3-omni-2b",
  messages: [{ role: "user", content: "Responde apenas: ATLAS_API_OK" }],
});

console.log(result.choices[0].message.content);
