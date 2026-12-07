CREATE TABLE client_conversion (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    business_id     UUID NOT NULL REFERENCES business (id),
    client_id       UUID NOT NULL REFERENCES client (id),
    conversion_date DATE NOT NULL,
    description     TEXT,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_client_conversion_business UNIQUE (business_id),
    CONSTRAINT uk_client_conversion_client UNIQUE (client_id)
);

CREATE INDEX idx_client_conversion_client ON client_conversion (client_id);
