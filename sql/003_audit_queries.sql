-- Uma linha por item, usando o evento mais recente do fornecedor.
WITH latest_provider_event AS (
  SELECT
    pe.*,
    ROW_NUMBER() OVER (
      PARTITION BY pe.order_item_id
      ORDER BY pe.created_at DESC, pe.id DESC
    ) AS event_rank
  FROM provider_events AS pe
)
SELECT
  o.id AS orders__id__pk,
  oi.id AS order_items__id__pk,
  oi.order_id AS order_items__order_id__fk_many_to_one,
  vl.id AS voucher_links__id__pk,
  vl.order_item_id AS voucher_links__order_item_id__fk_one_to_one_in_fixture,
  lpe.id AS provider_events__id__pk_latest,
  oi.expires_at AS order_items__expires_at,
  vl.expires_at AS voucher_links__expires_at,
  lpe.provider_expires_at AS provider_events__provider_expires_at,
  CASE
    WHEN lpe.provider_expires_at IS NULL THEN 'PROVIDER_DATE_MISSING'
    WHEN DATE(oi.expires_at) <> DATE(lpe.provider_expires_at) THEN 'DATE_DIVERGENCE'
    WHEN oi.expires_at <> vl.expires_at THEN 'INTERNAL_DIVERGENCE'
    ELSE 'CONSISTENT'
  END AS audit_result
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.id
LEFT JOIN voucher_links AS vl ON vl.order_item_id = oi.id
LEFT JOIN latest_provider_event AS lpe
  ON lpe.order_item_id = oi.id AND lpe.event_rank = 1
ORDER BY o.id, oi.id;

-- Verifica cardinalidades inesperadas antes de interpretar a auditoria.
SELECT order_item_id, COUNT(*) AS voucher_link_count
FROM voucher_links
GROUP BY order_item_id
HAVING COUNT(*) <> 1;

