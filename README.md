# LNK File Analysis Tool

A tool for analyzing Windows .lnk files (shortcut files) and displaying link target information.

## 🖥️ Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| **macOS** | ✅ Fully Supported | Native support with zsh |
| **Linux** | ❌ Not Recommended | Untested, use at your own risk |
| **Windows** | ❌ Not Supported | Use WSL or Linux subsystem |

## 📁 File Structure

```
lnk-file-parser/
├── README.md           # Usage overview (this file)
├── LICENSE             # MIT License
├── setup_alias.sh      # Alias setup script
├── read_lnk.py         # Main analysis script (Python)
└── read_lnk.sh         # Shell script version
```

## 🚀 Setup

```bash
# Alias setup (one-time only)
cd /path/to/lnk-file-parser
./setup_alias.sh
source ~/.zshrc
```

## 💡 Usage

```bash
# Short command
lnk "path/to/file.lnk"

# Full command
read-lnk "path/to/file.lnk"
```

## ✨ Features

- **Multiple Format Output**: Display paths in both Windows and Unix formats
- **Error Handling**: Detailed error messages
- **Colored Output**: Easy-to-read color display (terminal version)
- **Unicode Support**: Support for Unicode file paths
- **Lightweight**: Simple configuration without GUI
- **Command Line Integration**: Easy access via aliases

## 🔧 Dependencies

### System Requirements

- **Python 3.9+** (required)
- **zsh** (macOS default)
- **pip3** for package installation

### Python Packages

- **LnkParse3** (automatically installed on first use)

### Automatic Installation

When you run the tool for the first time, it will automatically:
1. Check if LnkParse3 is installed
2. Install it via `pip3 install LnkParse3` if missing
3. Display installation progress with colored output
4. Continue with the analysis once installed

No manual installation steps required!

## 📚 Usage Examples

```bash
# Analyze .lnk file
lnk ~/Downloads/shortcut.lnk

# Detailed output
read-lnk ~/Desktop/app.lnk
```

## 🗑️ Uninstall

To completely remove the LNK File Analysis Tool:

### 1. Remove Aliases

```bash
# Edit your shell configuration file
nano ~/.zshrc

# Remove the following lines:
# Aliases for LNK file analysis tool
# alias read-lnk='/path/to/tool/lnk/read_lnk.sh'
# alias lnv='path/to/tool/lnk/read_lnk.sh'

# Apply changes
source ~/.zshrc
```

### 2. Remove Python Dependencies (Optional)

```bash
# Uninstall LnkParse3 if not needed for other projects
pip3 uninstall LnkParse3
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
