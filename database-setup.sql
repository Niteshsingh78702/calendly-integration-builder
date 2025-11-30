-- Database Setup Script for AI Integration Builder
-- Run this after creating the database: integration_builder

-- Note: Tables will be auto-created by JPA (spring.jpa.hibernate.ddl-auto=update)


-- Replace YOUR_CALENDLY_API_KEY_HERE with your actual token
INSERT INTO api_config (systemName, baseUrl, authType, apiKey, endpoint, paginationEnabled, paginationParam)
VALUES (
    'Calendly',
    'https://api.calendly.com',
    'Bearer',
    'YOUR_CALENDLY_API_KEY_HERE',
    '/users',
    false,
    null
);

-- Get the ID from the above insert (check: SELECT id FROM api_config WHERE systemName = 'Calendly';)
-- Then insert field mappings (replace 1 with the actual ID)
INSERT INTO field_mapping (externalField, internalField, apiConfigId)
VALUES
('name', 'user.name', 1),
('email', 'user.email', 1);

-- Verify the data
SELECT * FROM api_config;
SELECT * FROM field_mapping;

