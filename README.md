# AI Integration Builder

A generic Spring Boot application that can fetch user data from any external API (Calendly, Dropbox, etc.) by configuring API details in the database.

## Features

-  Generic API integration - works with any REST API
-  Database-driven configuration - no code changes needed for new APIs
-  Automatic pagination support
-  Field mapping configuration
-  Error handling and logging
-  Temporary user data storage

## Prerequisites

- Java 17 or higher
- Maven 3.6+
- MySQL 8.0+ (or Docker)

## Setup Instructions

### 1. Create MySQL Database

```sql
CREATE DATABASE integration_builder;
```

### 2. Update Database Credentials

Edit `src/main/resources/application.properties` and update:
- `spring.datasource.password` - your MySQL password

### 3. Build and Run

```bash
mvn clean package
mvn spring-boot:run
```

The application will start on `http://localhost:8080`

### 4. Configure Calendly API

#### Get Calendly Personal Access Token

1. Go to https://calendly.com/integrations/api
2. Log in to your Calendly account
3. Navigate to **Integrations** → **API & Webhooks**
4. Create a **Personal Access Token**
5. Copy the token

#### Insert API Configuration

Run these SQL commands in MySQL:

```sql
-- Insert Calendly API Config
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

-- Get the ID from above insert (assume it's 1)
-- Insert Field Mappings
INSERT INTO field_mapping (externalField, internalField, apiConfigId)
VALUES
('name', 'user.name', 1),
('email', 'user.email', 1);
```

** Replace `YOUR_CALENDLY_API_KEY_HERE` with your actual Calendly token.

### 5. Test the Integration

```bash
curl http://localhost:8080/api/integration/fetch/Calendly
```

Expected response:
```
Users from Calendly saved successfully. Total: X
```

### 6. Verify Data

Check the `user_data_temp` table:

```sql
SELECT * FROM user_data_temp WHERE systemName = 'Calendly';
```

## API Endpoints

### Fetch Users from External System

```
GET /api/integration/fetch/{systemName}
```

Example:
```
GET /api/integration/fetch/Calendly
```

## Adding New APIs

To add support for a new API (e.g., Dropbox):

1. Insert configuration in `api_config` table:
```sql
INSERT INTO api_config (systemName, baseUrl, authType, apiKey, endpoint, paginationEnabled, paginationParam)
VALUES ('Dropbox', 'https://api.dropboxapi.com', 'Bearer', 'YOUR_TOKEN', '/users/list', true, 'king');
```

2. Insert field mappings:
```sql
INSERT INTO field_mapping (externalField, internalField, apiConfigId)
VALUES ('display_name', 'user.name', 2), ('email', 'user.email', 2);
```

3. Call the endpoint:
```
GET /api/integration/fetch/Dropbox
```


## Project Structure

```
src/main/java/com/integration/aibuilder/
├── entity/          # JPA entities
├── repository/      # Spring Data repositories
├── service/         # Business logic
├── controller/      # REST endpoints
└── AiBuilderApplication.java
```

## Logging

Logs are configured in `application.properties`. Check console output for:
- API calls being made
- Pagination progress
- Errors and exceptions

## Troubleshooting

### Database Connection Error
- Verify MySQL is running
- Check credentials in `application.properties`
- Ensure database `integration_builder` exists

### API Authentication Failed
- Verify your Calendly token is correct
- Check token hasn't expired
- Ensure token has required permissions

### No Users Fetched
- Check API response structure matches expected format
- Verify field mappings are correct
- Check logs for detailed error messages

