# Gestão de Ativos — SAP BTP

Solução end-to-end em SAP BTP para o Help Desk localizar ativos
físicos sem busca manual, por número, área ou responsável.

> **Nota honesta:** desenvolvido em SAP BTP Trial. O ambiente
> expirou após 90 dias e a demo ao vivo está indisponível.
> A arquitetura, os prints e a apresentação original estão
> documentados aqui, em `docs/`.

## Problema

Localizar ativos manualmente era lento e sem visibilidade de
onde cada ativo estava, em qual área e com qual responsável.

## Arquitetura

- Backend: SAP CAP, com `schema.cds` (UUID) e `service.cds`
  com OData v4 e CRUD automático
- Banco: SAP HANA Cloud
- Carga inicial: CSV
- Frontend: SAP Build Apps
- Deploy: MTA no Cloud Foundry

## Autenticação — ponto importante

Durante a implantação, o CAP v9 apresentou um bloqueio de
autenticação. No ambiente trial, o contorno foi com auth dummy.
XSUAA é o próximo passo para produção — não está configurado
neste projeto.

## Estrutura

- `db/schema.cds` — modelo de dados (versão recriada, ver abaixo)
- `srv/service.cds` — serviço OData v4 (versão recriada, ver abaixo)
- `docs/` — apresentação original em PDF, com prints

## Versão recriada para portfólio

O código original estava no ambiente BTP Trial, expirado após
90 dias. Abaixo, a versão mínima recriada a partir da
documentação original, para mostrar a estrutura. Não é o código
original completo.

### `db/schema.cds`

```cds
namespace gestao.ativos;

entity Ativos {
  key ID : UUID;
  numero : String;
  area : String;
  responsavel : String;
  localizacao : String;
}
```

### `srv/service.cds`

```cds
using gestao.ativos as db from '../db/schema';

service AtivosService {
  entity Ativos as projection on db.Ativos;
}
```

Rodar localmente (quando o código completo estiver disponível):
`cds watch` com SQLite, sem precisar do trial.

## Tecnologias

SAP CAP, CDS, OData v4, SAP HANA Cloud, SAP Build Apps,
Cloud Foundry, MTA, JavaScript, Node.js
