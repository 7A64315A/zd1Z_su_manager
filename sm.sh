#!/system/bin/sh

while true; do

clear

echo "--------------------------------------------------"
echo ""
echo ""

KSUD="${SM_KSUD:-/data/adb/ksud}"
MAGISKD="${SM_MAGISKD:-/data/adb/magiskd}"
APD="${SM_APD:-/data/adb/apd}"

if [ -e $KSUD ]; then
    	echo "           You Are Root (KSU)!"
    	echo "        Follow one's own inclinations!"
   	echo "           The kernel is scared"
elif [ -e $MAGISKD ]; then
	echo "           You Are Root (Magisk)!"
	echo "        Follow one's own inclinations"
elif [ -e $APD ]; then
	echo "           You Are Root (APatch)!"
	echo "        Follow one's own inclinations"
elif [ "$(id -u)" -eq 2000 ]; then
	echo "            You Are Shell!"
	echo "          Very close to root"
else
	echo "                   NoRoot!"
	echo "      Press 's' to open zd1Z_su_manager Repo"
fi

echo ""
echo ""
echo "--------------------------------------------------"

test -e "$KSUD" && ! (find /data/app -name "libksud.so" 2>/dev/null | grep -q .) && { echo -e "\033[31m[·] Impressive. You uninstalled the manager just to hide your environment?\033[0m"; }

echo "Kernel version: $(uname -r)"
fingerprint=$(getprop ro.build.fingerprint) 2>/dev/null && echo "Device fingerprint: $fingerprint" || echo "Device fingerprint: Unknown"
product=$(getprop ro.build.product) 2>/dev/null && echo "Device Code_name: $product" || echo "Device Code_name: Unknown"
btlock=$(getprop ro.boot.flash.locked) 2>/dev/null; test -z $btlock && echo "Bootloader Lock: Unknown" || echo "Bootloader lock: $(test $btlock == 1 && echo $(test -e $MAGISKD && echo 'locked (abnormality)' || echo 'locked') || echo 'unlocked')"
uid=$(id -u)
if test $uid == 2000 -o $uid == 1000 -o $uid == 0; then
	echo "Device name: $(settings get global device_name)"
fi
android=$(getprop ro.build.version.release 2>/dev/null)
sdk=$(getprop ro.build.version.sdk 2>/dev/null)
test -n "$android"  && echo "Android version: $android" || echo "Android version: Unknown"
test -n "$sdk"  && echo "Android SDK: $sdk" || echo "Android SDK: Unknown"

echo "[-.] Exit"
echo "[-s] To open zd1Z_su_manager Repo"
Reboot(){
    i=0
    while true; do
    clear
    echo "[-.] Exit"
    echo "[-f] Full reboot"
    echo "[-s] Soft reboot"
    echo "[-r] Reboot in Recovery"
    echo "[-b] Reboot in Bootloader (Fastboot)"
    test $i == 7 && { test $uid == 0 && echo "[-h] Soft Reboot (Unsoft)"; }
    read -n 1 key
    case "$key" in
        ".") return ;;
        "f") reboot; return ;;
        "s") stop && start; return ;;
        "r") reboot recovery; return ;;
        "b") reboot bootloader; return ;;
        "h") test $i == 7 && kill -9 $(pidof zygote) || i=$(($i+1)) ;;
        *) : ;;
    esac
    done
}
if test "$uid" = "2000" || test "$uid" = "0"; then
    echo "[-r] Reboot Menu"
fi
read -n 1 k
echo ""
clear
case "$k" in
    ".") return ;;
    "r") 
        if test "$uid" = "2000" || test "$uid" = "0"; then
            Reboot 
        fi
        ;;
    "s") am start -a android.intent.action.VIEW -d "https://github.com/7A64315A/zd1Z_su_manager" >/dev/null 2>&1 ;;
    *) : ;;
esac
done
