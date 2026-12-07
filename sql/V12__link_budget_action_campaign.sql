ALTER TABLE budget_action
    ADD COLUMN campaign_id UUID REFERENCES campaign (id);

CREATE INDEX idx_budget_action_campaign ON budget_action (campaign_id);
