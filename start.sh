#!/bin/bash

echo "Starting CreditAssist AI Initialization..."

# 1. Start Backend
echo "Setting up backend..."
cd backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

echo "Initializing Knowledge Base and ChromaDB..."
python -c "from rag_engine import RAGEngine; r = RAGEngine(); r.initialize()"

echo "Starting FastAPI Server..."
python -m uvicorn main:app --reload --port 8000 &
BACKEND_PID=$!

# 2. Start Frontend
echo "Setting up frontend..."
cd ../frontend
npm install
echo "Starting Vite Server..."
npm run dev &
FRONTEND_PID=$!

echo "Both servers are starting."
echo "Backend PID: $BACKEND_PID"
echo "Frontend PID: $FRONTEND_PID"

# Wait for background processes to prevent script from exiting
wait
