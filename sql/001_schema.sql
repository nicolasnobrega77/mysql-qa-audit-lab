CREATE TABLE orders (
  id BIGINT UNSIGNED PRIMARY KEY,
  customer_ref VARCHAR(64) NOT NULL,
  status VARCHAR(32) NOT NULL,
  created_at DATETIME NOT NULL,
  INDEX idx_orders_customer_created (customer_ref, created_at)
);

CREATE TABLE order_items (
  id BIGINT UNSIGNED PRIMARY KEY,
  order_id BIGINT UNSIGNED NOT NULL,
  status VARCHAR(32) NOT NULL,
  expires_at DATETIME NULL,
  created_at DATETIME NOT NULL,
  CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders(id),
  INDEX idx_order_items_order (order_id),
  INDEX idx_order_items_expiration (expires_at, status)
);

CREATE TABLE voucher_links (
  id BIGINT UNSIGNED PRIMARY KEY,
  order_item_id BIGINT UNSIGNED NOT NULL,
  public_ref VARCHAR(64) NOT NULL UNIQUE,
  expires_at DATETIME NULL,
  created_at DATETIME NOT NULL,
  CONSTRAINT fk_voucher_links_item FOREIGN KEY (order_item_id) REFERENCES order_items(id),
  INDEX idx_voucher_links_item (order_item_id)
);

CREATE TABLE provider_events (
  id BIGINT UNSIGNED PRIMARY KEY,
  order_item_id BIGINT UNSIGNED NOT NULL,
  event_type VARCHAR(32) NOT NULL,
  provider_expires_at DATETIME NULL,
  response_code VARCHAR(16) NULL,
  created_at DATETIME NOT NULL,
  CONSTRAINT fk_provider_events_item FOREIGN KEY (order_item_id) REFERENCES order_items(id),
  INDEX idx_provider_events_item_created (order_item_id, created_at)
);

