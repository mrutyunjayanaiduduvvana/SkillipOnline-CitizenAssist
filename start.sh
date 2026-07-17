#!/bin/bash
# CitizenAssist AI - Startup Script for macOS/Linux

clear
echo ""
echo "  ============================================================"
echo "  CitizenAssist AI - Government Scheme Assistant"
echo "  100% Offline - No Internet Required"
echo "  ============================================================"
echo ""

# Check if Python is available
if command -v python3 &>/dev/null; then
    PYTHON=python3
elif command -v python &>/dev/null; then
    PYTHON=python
else
    echo "  [ERROR] Python not found. Please install Python 3.x"
    echo "  Visit: https://www.python.org/downloads/"
    exit 1
fi

echo "  [OK] Python found: $($PYTHON --version)"
echo ""
echo "  Starting CitizenAssist AI on port 8080..."
echo "  Open your browser at: http://localhost:8080"
echo ""
echo "  Press Ctrl+C to stop the server."
echo "  ============================================================"
echo ""

# Navigate to script directory
cd "$(dirname "$0")"

# Open browser (try multiple methods)
if command -v xdg-open &>/dev/null; then
    (sleep 1.5 && xdg-open http://localhost:8080) &
elif command -v open &>/dev/null; then
    (sleep 1.5 && open http://localhost:8080) &
fi

# Start server
$PYTHON server.py
