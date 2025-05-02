#!/bin/bash

# Run unit tests only (skipping integration tests)
echo "Running unit tests..."
SKIP_INTEGRATION=1 pytest -v --cov=webscrapper_client_api

# Run integration tests if requested
if [ "$1" == "--with-integration" ]; then
    echo "Running integration tests..."
    pytest -v tests/test_integration.py
fi
