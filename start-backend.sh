#!/bin/bash

echo "🚀 Starting Go Backend Server..."
echo "================================"
echo ""
echo "Server will start on: http://localhost:8080"
echo "API endpoint: http://localhost:8080/api/todos"
echo ""
echo "Make sure MongoDB is running on port 27017"
echo ""

# Set MongoDB URI if not already set
export MONGODB_URI=${MONGODB_URI:-"mongodb://localhost:27017"}

# Run the Go server
go run main.go

