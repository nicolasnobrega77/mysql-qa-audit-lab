EXPLAIN ANALYZE
SELECT id, order_id, status, expires_at
FROM order_items
WHERE expires_at < CURRENT_TIMESTAMP
  AND status = 'AVAILABLE'
ORDER BY expires_at
LIMIT 100;

EXPLAIN ANALYZE
SELECT id, event_type, provider_expires_at, created_at
FROM provider_events
WHERE order_item_id = 2001
ORDER BY created_at DESC, id DESC
LIMIT 1;

