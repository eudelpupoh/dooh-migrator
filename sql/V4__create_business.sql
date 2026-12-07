CREATE TABLE business (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name        VARCHAR(255) NOT NULL,
    location_id UUID NOT NULL UNIQUE REFERENCES location (id),
    category    VARCHAR(32) NOT NULL,
    description TEXT,
    notes       TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE business_schedule (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    business_id UUID NOT NULL REFERENCES business (id) ON DELETE CASCADE,
    day_of_week VARCHAR(16) NOT NULL,
    opens_at    TIME NOT NULL,
    closes_at   TIME NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_business_schedule_range UNIQUE (business_id, day_of_week, opens_at, closes_at)
);

CREATE INDEX idx_business_schedule_business ON business_schedule (business_id);
