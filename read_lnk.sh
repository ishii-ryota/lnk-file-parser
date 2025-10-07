#!/bin/zsh
#
# LNK File Analysis Tool - Shell Wrapper
#
# Analyzes Windows .lnk files (shortcut files) with automatic dependency management.
#
# Author: ishii-ryota
# License: MIT License
# Repository: https://github.com/ishii-ryota/lnk-file-parser
# Usage: ./read_lnk.sh "path/to/file.lnk"

# Color output settings
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Argument check
if [ $# -eq 0 ]; then
    echo "${RED}Usage: $0 <path_to_lnk_file>${NC}"
    echo "${YELLOW}Example: $0 \"file.lnk\"${NC}"
    exit 1
fi

# File existence check
if [ ! -f "$1" ]; then
    echo "${RED}Error: File not found: $1${NC}"
    exit 1
fi

# Python script path
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PYTHON_SCRIPT="$SCRIPT_DIR/read_lnk.py"

# Python script existence check
if [ ! -f "$PYTHON_SCRIPT" ]; then
    echo "${RED}Error: read_lnk.py not found: $PYTHON_SCRIPT${NC}"
    exit 1
fi

# Dependency check
if ! python3 -c "import LnkParse3" 2>/dev/null; then
    echo "${YELLOW}Warning: LnkParse3 is not installed${NC}"
    echo "${BLUE}Installing...${NC}"
    pip3 install LnkParse3
    if [ $? -ne 0 ]; then
        echo "${RED}Error: Failed to install LnkParse3${NC}"
        exit 1
    fi
    echo "${GREEN}LnkParse3 installation completed${NC}"
fi

# Main processing
echo "${GREEN}Analyzing LNK file...${NC}"
python3 "$PYTHON_SCRIPT" "$1"

# Processing based on execution result
if [ $? -eq 0 ]; then
    echo "${GREEN}Analysis completed${NC}"
else
    echo "${RED}Error occurred during analysis${NC}"
    exit 1
fi
