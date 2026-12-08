# Segurança

## Segredos

Nunca colocar em Git:
- Virtual Keys;
- chaves de providers;
- master keys ou salt keys do gateway;
- passwords ou connection strings;
- ficheiros `.env`;
- dumps de bases de dados;
- logs com dados pessoais ou payloads sensíveis.

O repositório deve conter apenas exemplos com placeholders.

## Armazenamento de credenciais

- Guardar chaves no secret manager da plataforma.
- Restringir acesso por função e ambiente.
- Separar chaves de desenvolvimento, staging e produção.
- Definir processo de rotação e revogação.
- Não transmitir segredos em query strings, mensagens ou tickets.

## Aplicações cliente

Não incorporar Virtual Keys em:
- JavaScript executado no browser;
- aplicações móveis distribuídas;
- extensões públicas;
- repositórios públicos.

Se o cliente final precisar de IA, a aplicação deve chamar o seu próprio backend, que autentica na Atlas API.

## Dados

Envie apenas os dados necessários para a tarefa. Antes de transmitir dados pessoais, confidenciais, regulados ou de clientes a um modelo externo, valide a base legal, os contratos aplicáveis, as políticas do provider e os requisitos de retenção.

A disponibilidade de um modelo na API não significa que esteja aprovado para qualquer categoria de dados.

## Reportar vulnerabilidades

Não publique credenciais, exploits ou detalhes de vulnerabilidades em issues públicas. Encaminhe a comunicação de forma privada aos responsáveis Atlas-SI.
