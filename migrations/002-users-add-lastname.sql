-- migrate:up
ALTER TABLE users ADD COLUMN lastname VARCHAR(50);

-- migrate:down
ALTER TABLE users DROP COLUMN lastname;