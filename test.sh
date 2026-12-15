#!/usr/bin/env bash
echo  
tput setaf 3
echo "Installing packages from pklist!"
tput sgr0
echo

DIR="$HOME/Github/extra"
DIR_DMENU="$HOME/Github/extra/dmenu-5.2"
DIR_DWM="$HOME/Github/extra/dwm-6.4"
DIR_DWB="$HOME/Github/extra/dwmblocks"
DIR_ST="$HOME/Github/extra/st"

BLUE='\033[38;5;4m'
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

# Adăugare error handling
set -e  # Exit on any error

# Verificare prerequisite
command -v git >/dev/null 2>&1 || { echo "Git not installed"; exit 1; }

sudo pacman -S --needed --noconfirm - < "${PWD%/}/pklist.txt"
echo -e "${GREEN}Installing packages done! ${NC}\n" 
xdg-user-dirs-update --force

# Install trizen
echo -e "${GREEN}Clone trizen for install! ${NC}\n"  
echo -e "${RED}Remove older folder! ${NC}\n" 
cd /tmp
rm -rf trizen
AUR_SUB="aur"
ARCH_DOM="archlinux"
TLD="org"
git clone "https://${AUR_SUB}.${ARCH_DOM}.${TLD}/trizen.git"
cd /tmp/trizen
makepkg -fsi --noconfirm
rm -rf /tmp/trizen
cd "$HOME"
echo -e "${GREEN}Trizen done${NC}" 

# Install from AUR
echo -e "Install from AUR"  
pkaur=(
# pulseaudio-nextsink
# sublime-text-4
# task-spooler
i3lock-color
checkupdates-systemd-git
# downgrade
# reddio
)

for package in "${pkaur[@]}"; do
    if ! pacman -Qm "$package" &>/dev/null; then
        echo -e "Installing $package..."
        trizen -S --noconfirm "$package"
    else
        echo -e "$package --> From AUR is already installed. Skipping."
    fi
done

echo -e "Install from AUR done"
sleep 1

echo -e "Git Clone oh-my-zsh and tool"
sleep 1

GH="github.com"
RAW_SUB="raw"
GH_USER="githubusercontent.com"

rm -rf "$HOME/.config"
rm -rf "$HOME/.fonts"
rm -rf "$HOME/.fzf"
rm -rf "$HOME/.oh-my-zsh"
rm -rf "$HOME/.home"

git clone --depth 1 "https://${GH}/Dronne34/config" "$HOME/.config"
# git clone --depth 1 "https://${GH}/Dronne34/font" "$HOME/.fonts"
git clone --depth 1 "https://${GH}/Dronne34/home" "$HOME/.home"
git clone --depth 1 "https://${GH}/junegunn/fzf.git" "$HOME/.fzf"

git clone --depth 1 "https://${GH}/ohmyzsh/ohmyzsh.git" "$HOME/.oh-my-zsh"
git clone --depth 1 "https://${GH}/zsh-users/zsh-autosuggestions" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
git clone --depth 1 "https://${GH}/zsh-users/zsh-completions" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-completions"
git clone --depth 1 "https://${GH}/zsh-users/zsh-syntax-highlighting.git" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
git clone --depth 1 "https://${GH}/romkatv/powerlevel10k.git" "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

# Copiere curată fără README.md, .git sau fișiere reziduale
mkdir -p "$HOME/Github"
rm -rf "$HOME/Github/home"
cp -rf "$HOME/.home" "$HOME/Github/home"

find "$HOME/.home" -mindepth 1 -maxdepth 1 \
    ! -name '.git' \
    ! -name 'README.md' \
    ! -name '~' \
    ! -name 'curl_response' \
    ! -name 'dconf-settings.ini' \
    ! -name 'echo' \
    -exec cp -arf {} "$HOME/" \;

rm -rf "$HOME/.home"

echo -e "Install oh-my-zsh setup done!"
sleep 1

mkdir -p "$DIR"
cd "$DIR"
echo "Script executed from: ${PWD}"
BASEDIR=$(dirname "$0")
echo "Script location: ${BASEDIR}"
sleep 1

echo -e "Install numix-icons"
sleep 1
mkdir -p "$HOME/.icons"
wget -q --show-progress "https://${RAW_SUB}.${GH_USER}/Dronne34/numix-icons/main/Numix.tar.gz"
tar -xf Numix.tar.gz
cp -rf Numix "$HOME/.icons/"
rm -rf Numix*
echo -e "Install numix-icons done!"
sleep 1

echo -e "Install cursor Bibata-Modern-Ice"
sleep 1
wget -q --show-progress "https://${GH}/ful1e5/Bibata_Cursor/releases/download/v2.0.4/Bibata-Modern-Ice.tar.xz"
tar -xf Bibata-Modern-Ice.tar.xz
cp -rf Bibata-Modern-Ice "$HOME/.icons/"
rm -rf Bibata-*
echo -e "Install cursor Bibata-Modern-Ice done!"
sleep 1

echo -e "Install Arc-Dark theme"
sleep 1
mkdir -p /tmp/arc-extract "$HOME/.themes" && cd /tmp/arc-extract
DEB_HOST="ftp.de.debian"
DEB_PATH="debian/pool/main/a/arc-theme/arc-theme_20221218-1_all.deb"
wget -q --show-progress "http://${DEB_HOST}.${TLD}/${DEB_PATH}"
ar x arc-theme_20221218-1_all.deb
tar -xf data.tar.xz
cp -rf usr/share/themes/Arc* "$HOME/.themes/"
sudo cp -rf usr/share/themes/Arc* /usr/share/themes/
cd "$DIR"
rm -rf /tmp/arc-extract
echo -e "Install Arc-Dark theme done!"
sleep 1

cd "$DIR"
#### clone and install dwm-6.4
rm -rf "$DIR_DWM"
git clone --depth 1 "https://${GH}/Dronne34/dwm-6.4"
cd "$DIR_DWM" 
sudo make install
echo -e "Install dwm-6.4 done!"
sleep 1

cd "$DIR"
### clone and install dmenu
rm -rf "$DIR_DMENU"
git clone --depth 1 "https://${GH}/Dronne34/dmenu-5.2"
cd "$DIR_DMENU" 
sudo make install
echo -e "Install dmenu done!"
sleep 1

cd "$DIR"
### clone and install st-0.9
rm -rf "$DIR_ST"
git clone --depth 1 "https://${GH}/Dronne34/st"
cd "$DIR_ST"  
sudo make install
echo -e "Install st-terminal done!"
sleep 1

cd "$DIR"
### clone and install dwmblocks
rm -rf "$DIR_DWB"
git clone --depth 1 "https://${GH}/Dronne34/dwmblocks"
cd "$DIR_DWB"  
sudo make install
echo -e "Install dwmblocks done!"
sleep 1

cd "$DIR"

### root
rm -rf "$HOME/Github/st" "$HOME/Github/dmenu-5.2" "$HOME/Github/dwm-6.4" "$HOME/Github/dwmblocks"
cp -rf st/ dmenu-5.2/ dwm-6.4/ dwmblocks/ "$HOME/Github/"
rm -rf st/ dmenu-5.2/ dwm-6.4/ dwmblocks/

sudo cp -rf "$DIR/bin/30-touchpad.conf" /usr/share/X11/xorg.conf.d/
#sudo cp -rf "$DIR/bin/bluetooth-disable-before-sleep.service" /etc/systemd/system/
sudo cp -rf "$DIR/bin/20-intel.conf" /etc/X11/xorg.conf.d/
sudo cp -rf "$DIR/bin/pacman.conf" /etc/
sudo cp -rf "$DIR/bin/oblivion.xml" /usr/share/gtksourceview-4/styles/
sudo cp -rf "$DIR/bin/backlight.rules" /etc/udev/rules.d/
sudo cp -rf "$DIR/bin/dpms.conf" /etc/X11/xorg.conf.d/
sudo cp -rf "$DIR/bin/wakelock@.service" /etc/systemd/system/
sudo cp -rf "$DIR/bin/vconsole.conf" /etc/
sudo cp -rf "$HOME/.local/bin/pfetch" /usr/bin/
sudo cp -rf "$HOME/.local/bin/dmenu_run_history" /usr/local/bin/
sudo cp -rf "$HOME/.local/bin/dm-power" /usr/local/bin/

grep -qxF 'GTK_THEME=Arc-Dark' /etc/environment || echo 'GTK_THEME=Arc-Dark' | sudo tee -a /etc/environment

### System service
sudo systemctl start man-db.service
#sudo systemctl enable wakelock@dell --now
#sudo systemctl enable bluetooth-disable-before-sleep.service
#sudo systemctl enable bluetooth
#sudo systemctl start bluetooth

# sudo systemctl enable libvirtd
# sudo systemctl start libvirtd
# sudo usermod -G libvirt -a $USER
# sudo virsh net-autostart default
# sudo virsh net-start default
# virsh list --all

# Todo #
# betterlockscreen -u .config/screen/road_marking_bridge.jpg
rm -rf "$HOME/.config/ranger/plugins/ranger_devicons"
git clone "https://${GH}/alexanderjeurissen/ranger_devicons" "$HOME/.config/ranger/plugins/ranger_devicons"

rm -rf "$HOME/.tmux/plugins/tpm"
git clone "https://${GH}/tmux-plugins/tpm" "$HOME/.tmux/plugins/tpm"

echo -e "${GREEN}All done!${NC}"
