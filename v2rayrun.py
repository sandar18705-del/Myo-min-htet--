import os
import sys

def run_script():
    # whpath.so ဖိုင် တကယ်ရှိမရှိ စစ်ဆေးခြင်း
    if not os.path.exists("v2ray.so"):
        print("[❌ ERROR] whpath.so not found! Please run 'bash install.sh' first.")
        sys.exit(1)
        
    print("[*] Executing diagnostic module...\n")
    try:
        import whpath
    except ImportError as e:
        print(f"[❌ ERROR] Could not import whpath.so. Error: {e}")
        print("[*] Tip: If you recently updated Python, please run 'bash install.sh' again to re-sync.")

if __name__ == "__main__":
    run_script()
