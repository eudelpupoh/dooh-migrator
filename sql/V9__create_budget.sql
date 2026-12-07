CREATE TABLE budget (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id     UUID NOT NULL REFERENCES project (id),
    amount         NUMERIC(14, 2) NOT NULL CHECK (amount > 0),
    current_amount NUMERIC(14, 2) NOT NULL CHECK (current_amount >= 0),
    currency       VARCHAR(8) NOT NULL,
    start_date     DATE NOT NULL,
    end_date       DATE,
    description    TEXT,
    notes          TEXT,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at     TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_budget_project ON budget (project_id);

CREATE TABLE budget_action (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    budget_id   UUID NOT NULL REFERENCES budget (id) ON DELETE CASCADE,
    action_type VARCHAR(16) NOT NULL,
    amount      NUMERIC(14, 2) NOT NULL CHECK (amount > 0),
    action_date DATE NOT NULL,
    description TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_budget_action_budget ON budget_action (budget_id);
