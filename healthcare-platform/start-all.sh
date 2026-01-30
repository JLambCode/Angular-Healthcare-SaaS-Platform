#!/bin/bash
# Quick Start Script for Healthcare O&P Management System

echo "🏥 Healthcare Orthotics & Prosthetics Management System"
echo "========================================================"
echo ""
echo "This will start all three services:"
echo "  - FHIR Service (Node.js) on port 3000"
echo "  - Spring Boot API on port 8080"
echo "  - Angular Frontend on port 4200"
echo ""
echo "Press Ctrl+C to stop all services"
echo ""

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "Stopping all services..."
    kill $(jobs -p) 2>/dev/null
    exit 0
}

trap cleanup SIGINT SIGTERM

# Start FHIR Service
echo "Starting FHIR Service..."
cd fhir-service
npm run dev > ../logs/fhir-service.log 2>&1 &
FHIR_PID=$!
cd ..

# Wait a bit for FHIR service to start
sleep 5

# Start Spring Boot API
echo "Starting Spring Boot API..."
cd backend
mvn spring-boot:run > ../logs/spring-boot.log 2>&1 &
SPRING_PID=$!
cd ..

# Wait for Spring Boot to start
sleep 10

# Start Angular Frontend
echo "Starting Angular Frontend..."
cd frontend
ng serve > ../logs/angular.log 2>&1 &
ANGULAR_PID=$!
cd ..

echo ""
echo "✅ All services started!"
echo ""
echo "📍 Service URLs:"
echo "   - FHIR Service:    http://localhost:3000"
echo "   - Spring Boot API: http://localhost:8080"
echo "   - Angular App:     http://localhost:4200"
echo "   - H2 Console:      http://localhost:8080/h2-console"
echo ""
echo "📝 Logs are being written to the logs/ directory"
echo ""
echo "Press Ctrl+C to stop all services..."

# Wait for all background jobs
wait
