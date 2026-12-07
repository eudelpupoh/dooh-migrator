CREATE TABLE campaign (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id    UUID NOT NULL REFERENCES client (id),
    project_id   UUID NOT NULL REFERENCES project (id),
    budget       NUMERIC(14, 2) NOT NULL CHECK (budget > 0),
    currency     VARCHAR(8) NOT NULL,
    description  TEXT,
    start_date   DATE NOT NULL,
    end_date     DATE,
    platform_url TEXT,
    status       VARCHAR(32) NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_campaign_client ON campaign (client_id);
CREATE INDEX idx_campaign_project ON campaign (project_id);

CREATE TABLE campaign_screen (
    campaign_id UUID NOT NULL REFERENCES campaign (id) ON DELETE CASCADE,
    screen_id   UUID NOT NULL REFERENCES screen (id) ON DELETE CASCADE,
    PRIMARY KEY (campaign_id, screen_id)
);

CREATE INDEX idx_campaign_screen_screen ON campaign_screen (screen_id);
