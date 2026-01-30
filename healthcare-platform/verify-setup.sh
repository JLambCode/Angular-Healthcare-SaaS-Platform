#!/bin/bash
# Verification script for project setup

echo "🔍 Verifying Healthcare O&P System Setup"
echo "=========================================="
echo ""

errors=0

# Check Java
echo -n "Checking Java... "
if java -version 2>&1 | grep -q "17"; then
    echo "✅ Java 17 found"
else
    echo "❌ Java 17 required"
    errors=$((errors + 1))
fi

# Check Maven
echo -n "Checking Maven... "
if command -v mvn &> /dev/null; then
    echo "✅ Maven found"
else
    echo "❌ Maven required"
    errors=$((errors + 1))
fi

# Check Node.js
echo -n "Checking Node.js... "
if node -v 2>&1 | grep -q "v20"; then
    echo "✅ Node.js 20+ found"
else
    echo "⚠️  Node.js 20+ recommended (you have $(node -v))"
fi

# Check npm
echo -n "Checking npm... "
if command -v npm &> /dev/null; then
    echo "✅ npm found"
else
    echo "❌ npm required"
    errors=$((errors + 1))
fi

# Check Angular CLI
echo -n "Checking Angular CLI... "
if command -v ng &> /dev/null; then
    echo "✅ Angular CLI found"
else
    echo "❌ Angular CLI required"
    errors=$((errors + 1))
fi

echo ""
echo "📁 Checking project structure..."

# Check directories
for dir in backend frontend fhir-service; do
    if [ -d "$dir" ]; then
        echo "✅ $dir/ exists"
    else
        echo "❌ $dir/ missing"
        errors=$((errors + 1))
    fi
done

echo ""
echo "🔨 Checking build configuration..."

# Check backend pom.xml
if [ -f "backend/pom.xml" ]; then
    echo "✅ backend/pom.xml exists"
else
    echo "❌ backend/pom.xml missing"
    errors=$((errors + 1))
fi

# Check frontend package.json
if [ -f "frontend/package.json" ]; then
    echo "✅ frontend/package.json exists"
else
    echo "❌ frontend/package.json missing"
    errors=$((errors + 1))
fi

# Check fhir-service package.json
if [ -f "fhir-service/package.json" ]; then
    echo "✅ fhir-service/package.json exists"
else
    echo "❌ fhir-service/package.json missing"
    errors=$((errors + 1))
fi

echo ""
echo "🧪 Testing compilation..."

# Test Spring Boot compilation
echo -n "Testing Spring Boot compilation... "
cd backend
if mvn compile -q > /dev/null 2>&1; then
    echo "✅ Success"
else
    echo "❌ Failed"
    errors=$((errors + 1))
fi
cd ..

# Test FHIR service compilation
echo -n "Testing FHIR service compilation... "
cd fhir-service
if npm run build > /dev/null 2>&1; then
    echo "✅ Success"
else
    echo "❌ Failed"
    errors=$((errors + 1))
fi
cd ..

echo ""
echo "=========================================="
if [ $errors -eq 0 ]; then
    echo "✅ All checks passed! System is ready."
    echo ""
    echo "Next steps:"
    echo "  1. Start all services: ./start-all.sh"
    echo "  2. Or start individually (see SETUP.md)"
    exit 0
else
    echo "❌ $errors error(s) found. Please fix before continuing."
    exit 1
fi
