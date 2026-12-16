CREATE TABLE IF NOT EXISTS refund_reviews (
 refund_id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
 reviewed_by BIGINT UNSIGNED NOT NULL,
 decision ENUM('approved','rejected') NOT NULL,
 approved_minor BIGINT UNSIGNED NOT NULL,
 reason TEXT NOT NULL,
 created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
 FOREIGN KEY (refund_id) REFERENCES refunds(id),
 FOREIGN KEY (reviewed_by) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
