# Autenticação e Virtual Keys

## Método

A API utiliza Virtual Keys no formato Bearer Token.

Envie a chave no header HTTP:

```http
Authorization: Bearer YOUR_VIRTUAL_KEY
```

Não envie a chave em query strings nem no corpo do pedido.

## Ciclo de vida recomendado

1. Criar uma chave por aplicação e ambiente.
2. Atribuir um nome que identifique o consumidor.
3. Autorizar apenas os aliases necessários.
4. Guardar o segredo num gestor de segredos.
5. Substituir/revogar a chave quando houver suspeita de exposição ou mudança de responsável.
6. Nunca reutilizar uma chave de servidor numa aplicação pública.

## Princípio do menor privilégio

Uma aplicação que utiliza apenas `atlas-lfm3-omni-2b` não deve receber acesso a todos os aliases. Limite a lista de modelos permitidos ao conjunto realmente necessário.

## Chaves de teste e produção

Mantenha chaves distintas. Uma chave de teste não deve ser promovida informalmente para produção. Documente internamente o proprietário, finalidade, ambiente e processo de rotação de cada segredo — sem guardar o valor da chave.

## Listar modelos permitidos

O endpoint de modelos pode ser consultado com a mesma Virtual Key:

```bash
curl https://api.infra.atlas-si.com/v1/models \
  -H "Authorization: Bearer $ATLAS_API_KEY"
```

A resposta reflete os modelos visíveis/autorizados para essa credencial, não necessariamente todo o catálogo interno.

## Importante

O console é uma interface administrativa restrita. Não o incorpore no produto do cliente nem distribua credenciais administrativas. Para integração de aplicações, utilize exclusivamente Virtual Keys.
