# FHIR Integration Service

## Overview
Node.js/Express microservice for integrating with FHIR (Fast Healthcare Interoperability Resources) servers. This service handles communication between the Spring Boot API and external FHIR-compliant healthcare systems.

## Technology Stack
- Node.js 20+
- Express.js
- TypeScript
- fhir-kit-client
- HAPI FHIR R4 (test server)

## Features
- Patient resource CRUD operations
- FHIR R4 resource transformation
- Integration with HAPI FHIR public test server
- RESTful API for Spring Boot backend integration

## Installation

```bash
npm install
```

## Running the Service

### Development Mode
```bash
npm run dev
```

### Production Mode
```bash
npm run build
npm start
```

The service will be available at http://localhost:3000

## API Endpoints

### Health Check
- `GET /health` - Service health status

### FHIR Metadata
- `GET /api/fhir/metadata` - Get FHIR server capability statement

### Patient Operations
- `GET /api/fhir/patients` - Search patients (query params: name, identifier)
- `GET /api/fhir/patients/:id` - Get patient by ID
- `POST /api/fhir/patients` - Create new patient
- `PUT /api/fhir/patients/:id` - Update patient

## Configuration
See `.env` file for configuration options.

## FHIR Server
Default: HAPI FHIR public test server (http://hapi.fhir.org/baseR4)
