# Healthcare Orthotics & Prosthetics Patient Management System

A full-stack application demonstrating Angular, Spring Boot, and Node.js integration for managing orthotics and prosthetics patient records with FHIR interoperability.

## Architecture

```
┌─────────────────────┐
│   Angular Frontend  │ (Patient UI, Provider Dashboard)
│   (Port: 4200)      │
└──────────┬──────────┘
           │
           ├──────────────────┬─────────────────┐
           │                  │                 │
           v                  v                 v
┌──────────────────┐  ┌──────────────┐  ┌─────────────────┐
│  Spring Boot API │  │   Node.js    │  │    External     │
│   (Port: 8080)   │  │ FHIR Service │  │  FHIR Servers   │
│                  │  │ (Port: 3000) │  │                 │
│ - Patient CRUD   │◄─┤              │◄─┤ - HAPI FHIR     │
│ - Prescriptions  │  │ - FHIR Client│  │ - Public Test   │
│ - Fittings       │  │ - Data Sync  │  │   Servers       │
│ - Business Logic │  │ - Transform  │  │                 │
└────────┬─────────┘  └──────────────┘  └─────────────────┘
         │
         v
┌──────────────────┐
│   H2 Database    │
│   (In-Memory)    │
└──────────────────┘
```

## Project Structure

```
.
├── frontend/          # Angular application
├── backend/           # Spring Boot REST API
├── fhir-service/      # Node.js FHIR integration microservice
└── README.md          # This file
```

## Technology Stack

### Frontend
- Angular 17+
- TypeScript
- RxJS
- SCSS
- Angular Material (to be added)

### Backend API
- Java 17
- Spring Boot 3.2.2
- Spring Data JPA
- H2 Database (development)
- PostgreSQL (production ready)
- Lombok
- Maven

### FHIR Service
- Node.js 20+
- Express.js
- TypeScript
- fhir-kit-client
- HAPI FHIR R4

## Prerequisites

- Java 17 or higher
- Maven 3.6+
- Node.js 20+
- npm 11+
- Angular CLI

## Getting Started

### 1. Start the FHIR Service

```bash
cd fhir-service
npm install
npm run dev
```

The FHIR service will be available at http://localhost:3000

### 2. Start the Spring Boot Backend

```bash
cd backend
mvn clean install
mvn spring-boot:run
```

The API will be available at http://localhost:8080
- H2 Console: http://localhost:8080/h2-console

### 3. Start the Angular Frontend

```bash
cd frontend
npm install
ng serve
```

The application will be available at http://localhost:4200

## Core Features

### Patient Management
- Patient registration and profile management
- Medical history and conditions
- Contact information and insurance details
- FHIR Patient resource integration

### Prescription Management
- Create/view prescriptions for orthotics/prosthetics devices
- Device specifications and measurements
- Prescription status tracking (pending, approved, completed)
- FHIR ServiceRequest integration

### Fitting Records
- Document fitting appointments
- Progress notes and adjustments
- Before/after measurements
- FHIR Observation and Procedure resources

### FHIR Integration
- Sync patient data to FHIR server
- Retrieve patient records from external systems
- Transform between internal model and FHIR resources
- Support for Patient, ServiceRequest, Observation resources

## Development

Each subdirectory contains its own README with specific setup and development instructions:
- [Frontend README](./frontend/README.md)
- [Backend README](./backend/README.md)
- [FHIR Service README](./fhir-service/README.md)

## API Endpoints

### Spring Boot API (Port 8080)
- Coming soon...

### FHIR Service (Port 3000)
- `GET /health` - Service health check
- `GET /api/fhir/metadata` - FHIR server capabilities
- `GET /api/fhir/patients` - Search patients
- `GET /api/fhir/patients/:id` - Get patient
- `POST /api/fhir/patients` - Create patient
- `PUT /api/fhir/patients/:id` - Update patient

## FHIR Resources

This application implements the following FHIR R4 resources:
- **Patient**: Demographics, identifiers, contact info
- **ServiceRequest**: Prescriptions for orthotic/prosthetic devices
- **Observation**: Measurements, fitting notes

## Testing

Each service can be tested independently:

```bash
# Test FHIR Service
curl http://localhost:3000/health

# Test Spring Boot API
curl http://localhost:8080/actuator/health

# Test Angular app
# Navigate to http://localhost:4200 in browser
```

## Database

### Development
Uses H2 in-memory database for quick development and testing.
- Console: http://localhost:8080/h2-console
- JDBC URL: `jdbc:h2:mem:orthoticsdb`
- Username: `sa`
- Password: (empty)

### Production
Ready to connect to PostgreSQL. Update `application.properties` accordingly.

## License

MIT

## Contributing

This is a demonstration/learning project. Feel free to fork and experiment!
