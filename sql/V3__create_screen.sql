CREATE TABLE screen (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    external_id VARCHAR(255) UNIQUE,
    location_id UUID NOT NULL UNIQUE REFERENCES location (id),
    status      VARCHAR(32) NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE screen_metadata (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    screen_id    UUID NOT NULL REFERENCES screen (id) ON DELETE CASCADE,
    metadata_key VARCHAR(64) NOT NULL,
    value        TEXT NOT NULL,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT uk_screen_metadata_screen_key UNIQUE (screen_id, metadata_key)
);

CREATE INDEX idx_screen_metadata_screen ON screen_metadata (screen_id);

CREATE TABLE video_requirement (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    screen_id            UUID NOT NULL REFERENCES screen (id) ON DELETE CASCADE,
    width                INTEGER NOT NULL CHECK (width > 0),
    height               INTEGER NOT NULL CHECK (height > 0),
    fps                  INTEGER CHECK (fps > 0),
    format               VARCHAR(64) NOT NULL,
    max_duration_seconds INTEGER CHECK (max_duration_seconds > 0),
    max_size_mb          BIGINT CHECK (max_size_mb > 0),
    created_at           TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at           TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_video_requirement_screen ON video_requirement (screen_id);
