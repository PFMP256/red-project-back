# Java API Service Starter

This is a minimal Java API service starter based on [Google Cloud Run Quickstart](https://cloud.google.com/run/docs/quickstarts/build-and-deploy/deploy-java-service).

## Getting Started

To run the application, you can use Maven:
```sh
mvn spring-boot:run
```

By default, the application uses an in-memory SQLite database for local development.

## Deployment Configuration (Production)

This application is configured to switch between a local SQLite database and a production PostgreSQL database using Spring Profiles.

To deploy this application, you need to configure the following environment variables:

### 1. `SPRING_PROFILES_ACTIVE`

This variable activates the production configuration.

-   **Variable:** `SPRING_PROFILES_ACTIVE`
-   **Value:** `postgres`

Setting this profile enables the application to connect to a PostgreSQL database.

### 2. `DB_URL`

The JDBC connection string for your PostgreSQL database.

-   **Variable:** `DB_URL`
-   **Example Value:** `jdbc:postgresql://<your-db-host>:<your-db-port>/<your-db-name>`

### 3. `DB_USER`

The username for your PostgreSQL database.

-   **Variable:** `DB_USER`
-   **Example Value:** `myuser`

### 4. `DB_PASS`

The password for your PostgreSQL database.

-   **Variable:** `DB_PASS`
-   **Example Value:** `mypassword`

---

By setting these environment variables, the application will automatically connect to your specified PostgreSQL database when deployed.
