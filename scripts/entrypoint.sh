#!/bin/bash
# scripts/entrypoint.sh
# Proof of: Bash Scripting, Unix-like Environments

set -e

echo "[INFO] Starting AI Model Validation Pipeline..."
echo "[INFO] Environment: $(uname -a)"

# Function to check for required GPU drivers (simulated for CI/CD)
check_drivers() {
    if command -v nvidia-smi &> /dev/null; then
        echo "[INFO] NVIDIA drivers detected."
    else
        echo "[WARN] Running in CPU-only mode. Latency may increase."
    fi
}

check_drivers

# Run the Python validation suite
# Captures exit code to determine pipeline success/failure
echo "[INFO] Executing validation suite..."
python3 src/validator.py --strict --output results.json

EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
    echo "[SUCCESS] Model validation passed. Artifacts saved to results.json"
    exit 0
else
    echo "[ERROR] Model validation failed with exit code $EXIT_CODE"
    exit 1
fi
