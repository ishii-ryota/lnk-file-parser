#!/bin/zsh
#
# LNK File Analysis Tool - Alias Setup Script
#
# Sets up shell aliases for easy command access.
#
# Author: ishii-ryota
# License: MIT License
# Repository: https://github.com/ishii-ryota/lnk-file-parser

echo "🔧 Starting alias setup for LNK file analysis tool..."

# Get current directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Alias configuration
ALIAS_CONTENT="
# Aliases for LNK file analysis tool
alias read-lnk='$SCRIPT_DIR/read_lnk.sh'
alias lnk='$SCRIPT_DIR/read_lnk.sh'
"

# Add aliases to .zshrc
echo "$ALIAS_CONTENT" >> ~/.zshrc

echo "✅ Aliases added to ~/.zshrc"
echo ""
echo "📋 Added aliases:"
echo "  read-lnk   : Analyze LNK files"
echo "  lnk        : Analyze LNK files (short version)"
echo ""
echo "🔄 To apply the settings, run the following command:"
echo "  source ~/.zshrc"
echo ""
echo "💡 Usage examples:"
echo "  read-lnk \"path/to/file.lnk\""
echo "  lnk \"path/to/file.lnk\""
echo ""
echo "🎉 Setup completed!"
