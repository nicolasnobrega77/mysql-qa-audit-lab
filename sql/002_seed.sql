INSERT INTO orders (id, customer_ref, status, created_at) VALUES
  (1001, 'customer-a', 'DELIVERED', '2026-01-10 10:00:00'),
  (1002, 'customer-b', 'DELIVERED', '2026-01-10 11:00:00');

INSERT INTO order_items (id, order_id, status, expires_at, created_at) VALUES
  (2001, 1001, 'AVAILABLE', '2026-04-10 23:59:59', '2026-01-10 10:00:01'),
  (2002, 1002, 'AVAILABLE', '2026-04-15 23:59:59', '2026-01-10 11:00:01');

INSERT INTO voucher_links (id, order_item_id, public_ref, expires_at, created_at) VALUES
  (3001, 2001, 'sample-link-a', '2026-04-10 23:59:59', '2026-01-10 10:00:02'),
  (3002, 2002, 'sample-link-b', '2026-04-15 23:59:59', '2026-01-10 11:00:02');

INSERT INTO provider_events
  (id, order_item_id, event_type, provider_expires_at, response_code, created_at)
VALUES
  (4001, 2001, 'CREATED', '2026-04-10 00:00:00', '201', '2026-01-10 10:00:03'),
  (4002, 2002, 'CREATED', '2026-04-12 00:00:00', '201', '2026-01-10 11:00:03');

