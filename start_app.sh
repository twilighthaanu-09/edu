#!/bin/bash

# EduNext AI Learning Platform - Startup Script
echo "🚀 Starting EduNext AI Learning Platform..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to check if port is in use
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null ; then
        echo -e "${YELLOW}Port $1 is already in use. Killing existing process...${NC}"
        lsof -ti:$1 | xargs kill -9 2>/dev/null || true
        sleep 2
    fi
}

# Function to start backend
start_backend() {
    echo -e "${BLUE}📡 Starting Backend API...${NC}"
    cd backend
    check_port 8000
    python3 -m uvicorn app.main_simple:app --host 0.0.0.0 --port 8000 &
    BACKEND_PID=$!
    echo $BACKEND_PID > ../backend.pid
    cd ..
    
    # Wait for backend to start
    echo -e "${YELLOW}Waiting for backend to start...${NC}"
    sleep 5
    
    # Check if backend is running
    if curl -s http://localhost:8000/health > /dev/null; then
        echo -e "${GREEN}✅ Backend is running on http://localhost:8000${NC}"
    else
        echo -e "${RED}❌ Backend failed to start${NC}"
        exit 1
    fi
}

# Function to start frontend
start_frontend() {
    echo -e "${BLUE}🎨 Starting Frontend Web App...${NC}"
    cd frontend/flutter_edunext
    check_port 3000
    
    # Check if Flutter is installed
    if ! command -v flutter &> /dev/null; then
        echo -e "${RED}❌ Flutter is not installed. Please install Flutter first.${NC}"
        echo "Visit: https://flutter.dev/docs/get-started/install"
        exit 1
    fi
    
    # Run Flutter app
    flutter run -d chrome --web-port 3000 &
    FRONTEND_PID=$!
    echo $FRONTEND_PID > ../../frontend.pid
    cd ../..
    
    echo -e "${GREEN}✅ Frontend is starting on http://localhost:3000${NC}"
}

# Function to stop services
stop_services() {
    echo -e "${YELLOW}🛑 Stopping services...${NC}"
    
    if [ -f backend.pid ]; then
        kill $(cat backend.pid) 2>/dev/null || true
        rm backend.pid
    fi
    
    if [ -f frontend.pid ]; then
        kill $(cat frontend.pid) 2>/dev/null || true
        rm frontend.pid
    fi
    
    # Kill any remaining processes
    lsof -ti:8000 | xargs kill -9 2>/dev/null || true
    lsof -ti:3000 | xargs kill -9 2>/dev/null || true
    
    echo -e "${GREEN}✅ Services stopped${NC}"
}

# Function to show status
show_status() {
    echo -e "${BLUE}📊 Service Status:${NC}"
    
    if curl -s http://localhost:8000/health > /dev/null; then
        echo -e "${GREEN}✅ Backend: Running on http://localhost:8000${NC}"
    else
        echo -e "${RED}❌ Backend: Not running${NC}"
    fi
    
    if curl -s http://localhost:3000 > /dev/null; then
        echo -e "${GREEN}✅ Frontend: Running on http://localhost:3000${NC}"
    else
        echo -e "${RED}❌ Frontend: Not running${NC}"
    fi
}

# Main script
case "$1" in
    start)
        start_backend
        start_frontend
        echo -e "${GREEN}🎉 EduNext AI Learning Platform is now running!${NC}"
        echo -e "${BLUE}📱 Web App: http://localhost:3000${NC}"
        echo -e "${BLUE}🔧 API: http://localhost:8000${NC}"
        echo -e "${YELLOW}Press Ctrl+C to stop all services${NC}"
        
        # Wait for user to stop
        trap stop_services EXIT
        wait
        ;;
    stop)
        stop_services
        ;;
    restart)
        stop_services
        sleep 2
        start_backend
        start_frontend
        echo -e "${GREEN}🎉 Services restarted!${NC}"
        ;;
    status)
        show_status
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status}"
        echo ""
        echo "Commands:"
        echo "  start   - Start both backend and frontend"
        echo "  stop    - Stop all services"
        echo "  restart - Restart all services"
        echo "  status  - Show service status"
        echo ""
        echo "Examples:"
        echo "  ./start_app.sh start"
        echo "  ./start_app.sh status"
        echo "  ./start_app.sh stop"
        exit 1
        ;;
esac
