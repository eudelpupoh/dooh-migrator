UPDATE screen
    SET project_id = (SELECT id FROM project ORDER BY created_at LIMIT 1)
    WHERE project_id IS NULL;

ALTER TABLE screen
    ALTER COLUMN project_id SET NOT NULL;
