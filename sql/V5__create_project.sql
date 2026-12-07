CREATE TABLE project (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name          VARCHAR(255) NOT NULL,
    description   TEXT,
    start_date    DATE NOT NULL,
    status        VARCHAR(32) NOT NULL,
    platform      VARCHAR(32) NOT NULL,
    radius_meters INTEGER NOT NULL CHECK (radius_meters > 0),
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE milestone (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id  UUID NOT NULL REFERENCES project (id) ON DELETE CASCADE,
    title       VARCHAR(255) NOT NULL,
    description TEXT,
    due_date    DATE NOT NULL,
    status      VARCHAR(32) NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_milestone_project ON milestone (project_id);

ALTER TABLE screen
    ADD COLUMN project_id UUID REFERENCES project (id);

CREATE INDEX idx_screen_project ON screen (project_id);

ALTER TABLE business
    ADD COLUMN project_id UUID NOT NULL REFERENCES project (id);

CREATE INDEX idx_business_project ON business (project_id);
