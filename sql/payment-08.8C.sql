-- Additive only; no role grants. Owner assigns permissions later.
INSERT INTO permissions(code,description) VALUES
('refund.view','View refunds'),('refund.review','Review refunds'),
('refund.approve','Approve refunds'),('refund.reject','Reject refunds'),
('refund.initiate','Initiate refunds'),('refund.verify','Verify refunds'),
('refund.settings','Refund settings'),('payment.cancel','Cancel unpaid orders')
ON DUPLICATE KEY UPDATE code=code;
