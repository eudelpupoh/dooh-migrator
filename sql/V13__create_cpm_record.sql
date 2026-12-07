CREATE TABLE cpm_record (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    screen_id   UUID NOT NULL REFERENCES screen (id) ON DELETE CASCADE,
    record_date DATE NOT NULL,
    min_cpm     NUMERIC(12, 4) NOT NULL CHECK (min_cpm >= 0),
    max_cpm     NUMERIC(12, 4) NOT NULL CHECK (max_cpm >= 0),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_cpm_record_screen_date UNIQUE (screen_id, record_date),
    CONSTRAINT ck_cpm_record_range CHECK (min_cpm <= max_cpm)
);

CREATE INDEX idx_cpm_record_screen ON cpm_record (screen_id);
