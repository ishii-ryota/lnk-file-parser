#!/usr/bin/env python3
"""
LNK File Analysis Tool - Python Core Module

Analyzes Windows .lnk files (shortcut files) and displays link target information.

Author: ishii-ryota
License: MIT License
Repository: https://github.com/ishii-ryota/lnk-file-parser
"""

import sys
import os
from LnkParse3.lnk_file import LnkFile

if len(sys.argv) < 2:
    print("Usage: python3 read_lnk.py <path_to_lnk_file>")
    sys.exit(1)

filepath = sys.argv[1]

if not os.path.exists(filepath):
    print(f"Error: File not found: {filepath}")
    sys.exit(1)

try:
    with open(filepath, 'rb') as f:
        lnk = LnkFile(f)
        
        print("================================")
        print(f"Shortcut File:")
        print(f"  {os.path.basename(filepath)}")
        print("================================")
        
        main_path_found = False
        
        if hasattr(lnk, 'link_info') and lnk.link_info:
            if hasattr(lnk.link_info, 'local_base_path') and lnk.link_info.local_base_path:
                print(f"📁 Local Path:")
                print(f"   {lnk.link_info.local_base_path}")
                main_path_found = True
            if hasattr(lnk.link_info, 'network_path') and lnk.link_info.network_path:
                print(f"🌐 Network Path:")
                print(f"   {lnk.link_info.network_path}")
                main_path_found = True
        
        if hasattr(lnk, 'string_data') and lnk.string_data:
            try:
                rel_path = lnk.string_data.relative_path()
                if rel_path:
                    print(f"📂 Relative Path (Windows format):")
                    print(f"   {rel_path}")
                    unix_path = rel_path.replace('\\', '/')
                    print(f"📂 Relative Path (Unix format):")
                    print(f"   {unix_path}")
                    main_path_found = True
            except:
                pass
        
        if not main_path_found:
            print("⚠️ Main path information not found")
        
        print("================================")

except Exception as e:
    print("================================")
    print(f"❌ Error occurred: {e}")
    print("================================")
