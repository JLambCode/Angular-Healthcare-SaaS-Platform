# Orthotics & Prosthetics API - Spring Boot Backend

## Overview
RESTful API for managing orthotics and prosthetics patient records, prescriptions, and fittings.

## Technology Stack
- Java 17
- Spring Boot 3.2.2
- Spring Data JPA
- H2 Database (development) / PostgreSQL (production)
- Lombok
- Maven

## Running the Application

### Prerequisites
- Java 17 or higher
- Maven 3.6+

### Build and Run
```bash
# Build the project
mvn clean install

# Run the application
mvn spring-boot:run
```

The API will be available at http://localhost:8080

## Database
- **Development**: H2 in-memory database
- **H2 Console**: http://localhost:8080/h2-console
  - JDBC URL: `jdbc:h2:mem:orthoticsdb`
  - Username: `sa`
  - Password: (leave empty)

## API Endpoints
Coming soon...

## Configuration
See `src/main/resources/application.properties` for configuration options.
