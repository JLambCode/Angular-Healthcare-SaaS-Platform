# 🚀 Quick Reference Card

## Healthcare Orthotics & Prosthetics Management System

### Architecture
```
Angular (4200) ──┬──> Spring Boot API (8080) ──> H2 Database
                 └──> Node.js FHIR Service (3000) ──> HAPI FHIR Server
```

### Quick Start
```bash
./start-all.sh          # Start all services
./verify-setup.sh       # Verify setup
```

### Individual Services

#### FHIR Service (Port 3000)
```bash
cd fhir-service
npm run dev             # Development mode
npm run build           # Production build
npm start               # Run production
```

#### Spring Boot API (Port 8080)
```bash
cd backend
mvn spring-boot:run     # Run application
mvn clean install       # Build
mvn test                # Run tests
```

#### Angular Frontend (Port 4200)
```bash
cd frontend
ng serve                # Development server
ng build                # Production build
ng test                 # Run tests
```

### Service URLs
| Service | URL | Purpose |
|---------|-----|---------|
| Angular | http://localhost:4200 | Main UI |
| Spring Boot | http://localhost:8080 | REST API |
| H2 Console | http://localhost:8080/h2-console | Database UI |
| FHIR Service | http://localhost:3000 | FHIR Integration |
| FHIR Health | http://localhost:3000/health | Service status |

### H2 Database Access
- URL: http://localhost:8080/h2-console
- JDBC URL: `jdbc:h2:mem:orthoticsdb`
- Username: `sa`
- Password: (empty)

### Key Files
```
backend/
  ├── pom.xml                                    # Maven dependencies
  ├── src/main/resources/application.properties # Configuration
  └── src/main/java/.../OrthoticsApiApplication.java

frontend/
  ├── package.json                               # npm dependencies
  ├── angular.json                               # Angular config
  └── src/app/                                   # Components

fhir-service/
  ├── package.json                               # npm dependencies
  ├── .env                                       # Environment config
  └── src/index.ts                               # Main server
```

### Tech Stack
- **Frontend**: Angular 17+, TypeScript, SCSS
- **Backend**: Java 17, Spring Boot 3.2.2, JPA, H2
- **FHIR**: Node.js 20+, Express, TypeScript, fhir-kit-client

### Current Status
✅ Phase 1: Project Setup - COMPLETE
- All services configured
- Dependencies installed
- Build verified
- Ready for development

### Next Phase
Phase 2: Spring Boot Backend Development
- Create domain models (Patient, Prescription, Fitting)
- Implement JPA repositories
- Create REST controllers
- Add service layer
