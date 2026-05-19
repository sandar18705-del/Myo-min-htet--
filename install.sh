#!/data/data/com.termux/files/usr/bin/bash

# ရောင်စုံစနစ် သတ်မှတ်ချက်များ
GREEN='\033[92m'
RED='\033[91m'
YELLOW='\033[93m'
CYAN='\033[96m'
RESET='\033[0m'

echo -e "${CYAN}[*] Starting Tool Installation (All Architecture Downloader)...${RESET}"

# ၁။ လိုအပ်သော packages များ စစ်ဆေးပြီး install လုပ်ခြင်း (အင်တာနက်ရှိမှ လုပ်မည်)
echo -e "${YELLOW}[~] Checking system packages...${RESET}"
if ping -c 1 8.8.8.8 &> /dev/null; then
    echo -e "${GREEN}[+] Internet detected. Updating system packages...${RESET}"
    pkg update -y && pkg upgrade -y
    pkg install python curl wget unzip coreutils -y
    pip install requests aiohttp ping3 ntplib pycryptodome
else
    echo -e "${YELLOW}[!] No internet detected. Skipping package updates...${RESET}"
fi

# ၂။ V2Ray Core ရှိမရှိ စစ်ဆေးခြင်း (မရှိမှသာ ဒေါင်းလုဒ်ဆွဲမည် - Offline Support)
if [ ! -f "~/v2ray/v2ray" ]; then
    if [ -f "v2ray-linux-64.zip" ]; then
        echo -e "${GREEN}[+] Local v2ray zip archive found. Extracting offline...${RESET}"
        mkdir -p ~/v2ray && unzip -o v2ray-linux-64.zip -d ~/v2ray
        cd ~/v2ray && chmod +x v2ray && cd - &> /dev/null
    elif ping -c 1 8.8.8.8 &> /dev/null; then
        echo -e "${YELLOW}[~] Downloading V2Ray Core from GitHub...${RESET}"
        wget -q --show-progress https://github.com/v2fly/v2ray-core/releases/latest/download/v2ray-linux-64.zip
        mkdir -p ~/v2ray && unzip -o v2ray-linux-64.zip -d ~/v2ray
        cd ~/v2ray && chmod +x v2ray && cd - &> /dev/null
    else
        echo -e "${RED}[❌ OFFLINE ERROR] V2Ray Core is missing and no internet to download!${RESET}"
    fi
else
    echo -e "${GREEN}[🟢 OFFLINE READY] V2Ray Core is already installed.${RESET}"
fi

# ၃။ GitHub link သတ်မှတ်ချက်
REPO_URL="https://raw.githubusercontent.com/sandar18705-del/Myo-min-htet--/main"

# ၄။ ဘာ Architecture လာလာ ၃၂ ရော ၆၄ ရော နှစ်ခုလုံးကို အကုန်ဒေါင်းမည့်အပိုင်း (Offline Cache)
echo -e "${YELLOW}[~] Syncing binary libraries for 32-bit and 64-bit...${RESET}"

# 64-Bit Library ဒေါင်းလုဒ်လုပ်ခြင်း
if [ -f "v2ray64bit.so" ]; then
    echo -e "${GREEN}[🟢 OFFLINE READY] v2ray64bit.so already exists.${RESET}"
else
    if ping -c 1 8.8.8.8 &> /dev/null; then
        echo -e "${GREEN}[+] Downloading v2ray64bit.so...${RESET}"
        curl -L -o v2ray64bit.so "${REPO_URL}/v2ray64bit.so"
    fi
fi

# 32-Bit Library ဒေါင်းလုဒ်လုပ်ခြင်း
if [ -f "v2ray32bit.so" ]; then
    echo -e "${GREEN}[🟢 OFFLINE READY] v2ray32bit.so already exists.${RESET}"
else
    if ping -c 1 8.8.8.8 &> /dev/null; then
        echo -e "${GREEN}[+] Downloading v2ray32bit.so...${RESET}"
        curl -L -o v2ray32bit.so "${REPO_URL}/v2ray32bit.so"
    fi
fi

# ၅။ hack_encoded.txt ဖိုင်အား စစ်ဆေးပြီး ဒေါင်းလုဒ်ဆွဲခြင်း
if [ -f "hack_encoded.txt" ]; then
    echo -e "${GREEN}[🟢 OFFLINE READY] hack_encoded.txt already exists.${RESET}"
else
    if ping -c 1 8.8.8.8 &> /dev/null; then
        echo -e "${YELLOW}[~] Downloading required text file (hack_encoded.txt)...${RESET}"
        curl -L -O "${REPO_URL}/hack_encoded.txt"
    else
        echo -e "${YELLOW}[!] Offline Mode: Creating an empty hack_encoded.txt to prevent errors...${RESET}"
        touch hack_encoded.txt
    fi
fi

# ၆။ run.py ရှိမရှိ စစ်ဆေးပြီး ဒေါင်းလုဒ်ဆွဲခြင်း
if [ -f "run.py" ]; then
    echo -e "${GREEN}[🟢 OFFLINE READY] run.py is ready.${RESET}"
else
    if ping -c 1 8.8.8.8 &> /dev/null; then
        echo -e "${YELLOW}[~] Downloading run.py...${RESET}"
        curl -L -O "${REPO_URL}/run.py"
    else
        echo -e "${RED}[❌ OFFLINE ERROR] run.py is missing!${RESET}"
    fi
fi

echo -e "\n${GREEN}==============================================="
echo -e "      🎉 SETUP COMPLETED SUCCESSFULLY! 🎉"
echo -e "===============================================${RESET}"
echo -e "ယခုမှစ၍ script ကို အွန်လိုင်း/အော့ဖ်လိုင်း ကြိုက်သလို run နိုင်ပါပြီ -"
echo -e "${CYAN}python run.py${RESET}\n"

