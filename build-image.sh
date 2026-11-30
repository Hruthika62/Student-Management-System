
#!/bin/bash

set -e

echo "Building Student Management System Docker image..."

docker build -t student-management-system:latest .

echo "Docker image built successfully!"

docker images student-management-system

docker rm -f student-management-app 2>/dev/null || true

docker run -d --name student-management-app -p 5000:5000 student-management-system:latest

echo "Student Management System is running at http://localhost:5000"
