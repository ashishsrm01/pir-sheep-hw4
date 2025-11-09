#!/bin/bash
set -e

echo "Setting up PIR SHEEP development environment..."

# Install Python dependencies
if [ -d "SHEEP-master/frontend" ]; then
    echo "Installing pysheep..."
    pip install -e SHEEP-master/frontend
    echo "pysheep installed successfully!"
else
    echo "Warning: SHEEP-master/frontend directory not found"
fi

# Check if Python is available
if command -v python3 &> /dev/null; then
    echo "Python version: $(python3 --version)"
fi

echo ""
echo "Setup complete!"
echo ""
echo "To start the SHEEP server, run:"
echo "  python SHEEP-master/frontend/pysheep/sheep_client.py"
echo ""
echo "Then in another terminal, run the PIR demo:"
echo "  python hw4-3-pir_sheep.py"
echo ""

