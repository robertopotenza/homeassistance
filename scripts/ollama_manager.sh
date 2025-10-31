#!/bin/bash
# Ollama Model Manager
# Helper script for managing Ollama models

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

OLLAMA_HOST="${OLLAMA_HOST:-http://localhost:11434}"

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}   Ollama Model Manager${NC}"
echo -e "${BLUE}================================${NC}"
echo ""

# Function to list models
list_models() {
    echo -e "${GREEN}Available Models:${NC}"
    curl -s "$OLLAMA_HOST/api/tags" | jq -r '.models[] | "\(.name) - \(.size)"'
}

# Function to pull a model
pull_model() {
    local model=$1
    echo -e "${YELLOW}Pulling model: $model${NC}"
    curl -X POST "$OLLAMA_HOST/api/pull" -d "{\"name\": \"$model\"}"
}

# Function to remove a model
remove_model() {
    local model=$1
    echo -e "${YELLOW}Removing model: $model${NC}"
    curl -X DELETE "$OLLAMA_HOST/api/delete" -d "{\"name\": \"$model\"}"
}

# Function to test model
test_model() {
    local model=$1
    echo -e "${YELLOW}Testing model: $model${NC}"
    curl -X POST "$OLLAMA_HOST/api/generate" -d "{
        \"model\": \"$model\",
        \"prompt\": \"Say hello in one sentence.\",
        \"stream\": false
    }"
}

# Main menu
case "$1" in
    list)
        list_models
        ;;
    pull)
        if [ -z "$2" ]; then
            echo "Usage: $0 pull <model-name>"
            echo "Example: $0 pull llama3"
            exit 1
        fi
        pull_model "$2"
        ;;
    remove)
        if [ -z "$2" ]; then
            echo "Usage: $0 remove <model-name>"
            exit 1
        fi
        remove_model "$2"
        ;;
    test)
        if [ -z "$2" ]; then
            echo "Usage: $0 test <model-name>"
            exit 1
        fi
        test_model "$2"
        ;;
    *)
        echo "Usage: $0 {list|pull|remove|test} [model-name]"
        echo ""
        echo "Commands:"
        echo "  list              - List all installed models"
        echo "  pull <model>      - Download a new model"
        echo "  remove <model>    - Remove an installed model"
        echo "  test <model>      - Test a model with a simple prompt"
        echo ""
        echo "Examples:"
        echo "  $0 list"
        echo "  $0 pull llama3"
        echo "  $0 test llama3"
        exit 1
        ;;
esac
