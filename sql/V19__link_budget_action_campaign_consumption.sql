ALTER TABLE budget_action
    ADD COLUMN campaign_consumption_id UUID REFERENCES campaign_consumption (id);

CREATE UNIQUE INDEX uk_budget_action_campaign_consumption
    ON budget_action (campaign_consumption_id);
