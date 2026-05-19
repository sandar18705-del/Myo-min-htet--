#!/data/data/com.termux/files/usr/bin/bash

# ရောင်စုံစနစ် သတ်မှတ်ချက်များ
GREEN='\033[92m'
RED='\033[91m'
YELLOW='\033[93m'
CYAN='\033[96m'
RESET='\033[0m'

echo -e "${CYAN}[*] Starting Tool Installation & Architecture Check...${RESET}"

# ၁။ လိုအပ်သော packages များ ရှိမရှိ စစ်ဆေးပြီး install လုပ်ခြင်း
echo -e "${YELLOW}[~] Checking and updating system packages...${RESET}"
pkg update -y && pkg upgrade -y
pkg install python curl -y

# ၂။ ဖုန်း၏ CPU Architecture (32-bit သို့မဟုတ် 64-bit) ကို စစ်ဆေးခြင်း
ARCH=$(uname -m)
echo -e "[*] Detected CPU Architecture: ${CYAN}$ARCH${RESET}"

REPO_URL="https://raw.githubusercontent.com/sandar18705-del/Myo-min-htet-/main"

if [[ "$ARCH" == "aarch64" || "$ARCH" == "x86_64" ]]; then
    echo -e "${GREEN}[🟢 64-Bit Detected] Downloading whpath64bit.so...${RESET}"
    curl -L -o whpath.so "${REPO_URL}/whpath64bit.so"
elif [[ "$ARCH" == "armv7l" || "$ARCH" == "armeabi" || "$ARCH" == "i686" ]]; then
    echo -e "${GREEN}[🟢 32-Bit Detected] Downloading whpath32bit.so...${RESET}"
    curl -L -o whpath.so "${REPO_URL}/whpath32bit.so"
else
    echo -e "${RED}[❌ ERROR] Unknown architecture: $ARCH. Trying 64-bit as fallback...${RESET}"
    curl -L -o whpath.so "${REPO_URL}/whpath64bit.so"
fi

# ဒေါင်းလုဒ် အောင်မြင်မှု ရှိမရှိ စစ်ဆေးခြင်း
if [ -f "whpath.so" ]; then
    echo -e "${GREEN}[🟢 SUCCESS] Binary library (whpath.so) downloaded successfully.${RESET}"
else
    echo -e "${RED}[❌ ERROR] Download failed! Please check your internet or GitHub repository URL.${RESET}"
    exit 1
fi

# ၃။ run.py ရှိမရှိ စစ်ဆေးပြီး မရှိလျှင် ဒေါင်းလုဒ်ဆွဲခြင်း
if [ ! -f "run.py" ]; then
    echo -e "${YELLOW}[~] Downloading run.py...${RESET}"
    curl -L -O "${REPO_URL}/run.py"
fi

echo -e "\n${GREEN}==============================================="
echo -e "      🎉 SETUP COMPLETED SUCCESSFULLY! 🎉"
echo -e "===============================================${RESET}"
echo -e "ယခုမှစ၍ script ကို run ချင်သည့်အခါ အောက်ပါ command ကို သုံးနိုင်ပါပြီ -"
echo -e "${CYAN}python run.py${RESET}\n"
