-- Un escaneo por petición a un QR con atribución. Sin FKs a propósito: el evento
-- debe sobrevivir al borrado de una campaña y poder moverse a otra base de datos.
-- dooh_platform se copia tal cual de project_campaign.platform; los valores viven
-- en admin-api/src/main/java/com/adyacente/dooh/admin/api/project/domain/Platform.java.
CREATE TABLE scan_event (
    occurred_at          TIMESTAMPTZ NOT NULL,
    event_id             UUID        NOT NULL,

    -- atribución congelada en el momento del escaneo
    link_id              UUID NOT NULL,
    code                 TEXT NOT NULL,
    module               TEXT NOT NULL,
    client_campaign_id   UUID NOT NULL,
    project_campaign_id  UUID NOT NULL,
    client_id            UUID NOT NULL,
    project_id           UUID NOT NULL,
    screen_id            UUID NOT NULL,
    creative_id          UUID NOT NULL,
    location_id          UUID NOT NULL,
    dooh_platform        TEXT NOT NULL,
    external_campaign_id TEXT,
    social_platform      TEXT,

    outcome              TEXT NOT NULL,   -- REDIRECT | INACTIVE | NOT_STARTED | EXPIRED | NO_DESTINATION
    destination_url      TEXT,            -- solo en REDIRECT

    device_os            TEXT,
    is_bot               BOOLEAN NOT NULL DEFAULT false,
    bot_kind             TEXT,

    PRIMARY KEY (occurred_at, event_id)
);

CREATE INDEX idx_scan_event_link ON scan_event (link_id, occurred_at DESC);
CREATE INDEX idx_scan_event_client ON scan_event (client_id, occurred_at DESC);
