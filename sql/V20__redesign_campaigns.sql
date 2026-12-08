-- Rediseño de campañas: ProjectCampaign (campaña externa) + ClientCampaign (parte por cliente)
-- + Creativity (vídeo del cliente). Sin backfill: el dataset demo se regenera.

ALTER TABLE budget_action
    DROP COLUMN campaign_id,
    DROP COLUMN campaign_consumption_id;

DROP TABLE campaign_screen;
DROP TABLE campaign_consumption;
DROP TABLE campaign;

ALTER TABLE project DROP COLUMN platform;

CREATE TABLE project_campaign (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id   UUID NOT NULL REFERENCES project (id),
    platform     VARCHAR(32) NOT NULL,
    external_id  VARCHAR(255),
    platform_url TEXT,
    name         VARCHAR(255) NOT NULL,
    description  TEXT,
    budget       NUMERIC(14, 2) NOT NULL CHECK (budget > 0),
    currency     VARCHAR(8) NOT NULL,
    start_date   DATE NOT NULL,
    end_date     DATE,
    status       VARCHAR(32) NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_project_campaign_external UNIQUE (project_id, external_id)
);

CREATE INDEX idx_project_campaign_project ON project_campaign (project_id);
CREATE INDEX idx_project_campaign_status ON project_campaign (status);

CREATE TABLE project_campaign_screen (
    project_campaign_id UUID NOT NULL REFERENCES project_campaign (id) ON DELETE CASCADE,
    screen_id           UUID NOT NULL REFERENCES screen (id) ON DELETE CASCADE,
    PRIMARY KEY (project_campaign_id, screen_id)
);

CREATE INDEX idx_project_campaign_screen_screen ON project_campaign_screen (screen_id);

CREATE TABLE creativity (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id   UUID NOT NULL REFERENCES client (id),
    external_id VARCHAR(255) NOT NULL,
    type        VARCHAR(16) NOT NULL,
    name        VARCHAR(255) NOT NULL,
    url         TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_creativity_client_external UNIQUE (client_id, external_id)
);

CREATE INDEX idx_creativity_client ON creativity (client_id);

CREATE TABLE project_campaign_creativity (
    project_campaign_id UUID NOT NULL REFERENCES project_campaign (id) ON DELETE CASCADE,
    creativity_id       UUID NOT NULL REFERENCES creativity (id) ON DELETE CASCADE,
    PRIMARY KEY (project_campaign_id, creativity_id)
);

CREATE INDEX idx_project_campaign_creativity_creativity
    ON project_campaign_creativity (creativity_id);

CREATE TABLE client_campaign (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_campaign_id UUID NOT NULL REFERENCES project_campaign (id) ON DELETE CASCADE,
    client_id           UUID NOT NULL REFERENCES client (id),
    description         TEXT,
    budget              NUMERIC(14, 2) NOT NULL CHECK (budget > 0),
    start_date          DATE NOT NULL,
    end_date            DATE,
    status              VARCHAR(32) NOT NULL,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_client_campaign_client UNIQUE (project_campaign_id, client_id)
);

CREATE INDEX idx_client_campaign_project_campaign ON client_campaign (project_campaign_id);
CREATE INDEX idx_client_campaign_client ON client_campaign (client_id);
CREATE INDEX idx_client_campaign_status ON client_campaign (status);

CREATE TABLE client_campaign_screen (
    client_campaign_id UUID NOT NULL REFERENCES client_campaign (id) ON DELETE CASCADE,
    screen_id          UUID NOT NULL REFERENCES screen (id) ON DELETE CASCADE,
    PRIMARY KEY (client_campaign_id, screen_id)
);

CREATE INDEX idx_client_campaign_screen_screen ON client_campaign_screen (screen_id);

CREATE TABLE client_campaign_creativity (
    client_campaign_id UUID NOT NULL REFERENCES client_campaign (id) ON DELETE CASCADE,
    creativity_id      UUID NOT NULL REFERENCES creativity (id) ON DELETE CASCADE,
    PRIMARY KEY (client_campaign_id, creativity_id)
);

CREATE INDEX idx_client_campaign_creativity_creativity
    ON client_campaign_creativity (creativity_id);

CREATE TABLE client_campaign_consumption (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_campaign_id UUID NOT NULL REFERENCES client_campaign (id) ON DELETE CASCADE,
    record_date        DATE NOT NULL,
    consumed_amount    NUMERIC(14, 2) NOT NULL CHECK (consumed_amount > 0),
    created_at         TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at         TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_client_campaign_consumption_date
        UNIQUE (client_campaign_id, record_date)
);

CREATE INDEX idx_client_campaign_consumption_campaign
    ON client_campaign_consumption (client_campaign_id);

ALTER TABLE budget_action
    ADD COLUMN client_campaign_id UUID REFERENCES client_campaign (id),
    ADD COLUMN client_campaign_consumption_id UUID
        REFERENCES client_campaign_consumption (id) ON DELETE CASCADE;

CREATE INDEX idx_budget_action_client_campaign ON budget_action (client_campaign_id);
CREATE UNIQUE INDEX uk_budget_action_client_campaign_consumption
    ON budget_action (client_campaign_consumption_id);
