# MySQL QA Audit Lab

Laboratório local para testar integridade de regras de expiração em um fluxo
fictício de pedidos e vouchers. Demonstra rastreabilidade entre tabelas,
detecção de divergências de datas, cardinalidade e análise de índices.

## Subir o banco

```bash
docker compose up -d
docker compose exec mysql mysql -uqa -pqa_local qa_audit
```

No cliente MySQL, execute:

```sql
SOURCE /sql/003_audit_queries.sql;
SOURCE /sql/004_index_experiments.sql;
```

Todos os registros são sintéticos. As credenciais existem somente para o
container local e não devem ser reutilizadas em outro ambiente.

