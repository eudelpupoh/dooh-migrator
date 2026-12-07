CREATE TABLE campaign_consumption (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    campaign_id     UUID NOT NULL REFERENCES campaign (id) ON DELETE CASCADE,
    record_date     DATE NOT NULL,
    consumed_amount NUMERIC(14, 2) NOT NULL CHECK (consumed_amount > 0),
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_campaign_consumption_date UNIQUE (campaign_id, record_date)
);

CREATE INDEX idx_campaign_consumption_campaign ON campaign_consumption (campaign_id);
