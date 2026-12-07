DROP INDEX idx_budget_project;

ALTER TABLE budget
    ADD CONSTRAINT uk_budget_project UNIQUE (project_id);
