import os
import sys
import platform

def run_script():
    # ဖုန်းရဲ့ CPU Architecture ကို Python ကနေ စစ်ဆေးခြင်း
    arch = platform.machine()
    so_file = ""

    # Architecture အလိုက် သုံးရမည့် .so ဖိုင်အမည်ကို သတ်မှတ်ခြင်း
    if "aarch64" in arch or "x86_64" in arch:
        so_file = "v2ray64bit.so"
    elif "arm" in arch or "i686" in arch:
        so_file = "v2ray32bit.so"
    else:
        # armv8l စသည့် အခြားအမျိုးအစားများအတွက် သတ်မှတ်ခြင်း
        so_file = "v2ray32bit.so"

    # ဖိုင်တကယ် ရှိမရှိ စစ်ဆေးခြင်း
    if not os.path.exists(so_file):
        print(f"[❌ ERROR] Required file ({so_file}) not found! Please run 'bash install.sh' first.")
        sys.exit(1)

    # ၎င်း .so ဖိုင်အရှည်ကြီးကို Python က import လုပ်နိုင်ရန် 'v2ray.so' အဖြစ် ခေတ္တ အမည်ပြောင်းလဲခြင်း
    if os.path.exists("v2ray.so"):
        os.remove("v2ray.so") # ဖိုင်ဟောင်းရှိရင် ဖျက်သည်
        
    os.link(so_file, "v2ray.so") # သက်ဆိုင်ရာ 32 သို့မဟုတ် 64 .so ဖိုင်ကို v2ray.so အဖြစ် Link ချိတ်သည်

    print(f"[*] Executing diagnostic module using {so_file}...")
    try:
        import v2ray # v2ray.so ကို လှမ်းခေါ်သည်
    except ImportError as e:
        print(f"[❌ ERROR] Could not import library. Error: {e}")
    finally:
        # Run ပြီးသွားလျှင် ယာယီဆောက်ထားသော v2ray.so ကို ပြန်ဖျက်သည်
        if os.path.exists("v2ray.so"):
            os.remove("v2ray.so")

if __name__ == "__main__":
    run_script()
    
