-- =========================
-- Tabela: courier
-- =========================
CREATE TABLE courier (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    fulfilled_deliveries_quantity INTEGER NOT NULL DEFAULT 0,
    pending_deliveries_quantity INTEGER NOT NULL DEFAULT 0,
    last_fulfilled_delivery_at TIMESTAMP WITH TIME ZONE
);

-- =========================
-- Tabela: assigned_delivery
-- =========================
CREATE TABLE assigned_delivery (
    id UUID PRIMARY KEY,
    assigned_at TIMESTAMP WITH TIME ZONE NOT NULL,
    courier_id UUID NOT NULL,

    CONSTRAINT fk_assigned_delivery_courier
        FOREIGN KEY (courier_id)
        REFERENCES courier(id)
        ON DELETE CASCADE
);

-- =========================
-- Índices
-- =========================
CREATE INDEX idx_assigned_delivery_courier_id
    ON assigned_delivery(courier_id);