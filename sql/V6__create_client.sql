CREATE TABLE client (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name        VARCHAR(255) NOT NULL,
    category    VARCHAR(32) NOT NULL,
    location_id UUID NOT NULL UNIQUE REFERENCES location (id),
    status      VARCHAR(32) NOT NULL,
    start_date  DATE NOT NULL,
    description TEXT,
    business_id UUID REFERENCES business (id),
    project_id  UUID NOT NULL REFERENCES project (id),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_client_business ON client (business_id);
CREATE INDEX idx_client_project ON client (project_id);

CREATE TABLE client_schedule (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id   UUID NOT NULL REFERENCES client (id) ON DELETE CASCADE,
    day_of_week VARCHAR(16) NOT NULL,
    opens_at    TIME NOT NULL,
    closes_at   TIME NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_client_schedule_range UNIQUE (client_id, day_of_week, opens_at, closes_at)
);

CREATE INDEX idx_client_schedule_client ON client_schedule (client_id);

CREATE TABLE contact (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id  UUID NOT NULL REFERENCES client (id) ON DELETE CASCADE,
    full_name  VARCHAR(255) NOT NULL,
    role       VARCHAR(128),
    phone      VARCHAR(64),
    email      VARCHAR(255),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_contact_client ON contact (client_id);
