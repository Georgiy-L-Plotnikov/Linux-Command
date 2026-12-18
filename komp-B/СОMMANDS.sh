# BEGIN github

ssh-keygen -t ed25519 -C "g.l.plotnikov@gmail.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
git config --global user.name "Georgiy-L-Plotnikov"
git config --global user.email "g.l.plotnikov@gmail.com"


git init
git add .
git commit -m "Добавил свой конфиг emacs"
git branch -M main
git remote add origin https://github.com/Georgiy-L-Plotnikov/.emacs.git
git remote set-url origin git@github.com:Georgiy-L-Plotnikov/.emacs.git
git push -u origin main


1. git add . — выбрать измененные файлы.
2. git commit -m "Опишите, что изменили" — зафиксировать изменения.
3. git push — отправить обновления на GitHub.




git clone git@github.com:Georgiy-L-Plotnikov/.emacs.git
git pull
git add .
git commit -m "Обновил конфиг со второго ПК"
git push

# END









sudo snap install telegram-desktop

xfconf-query -c keyboard-layout -p /Default/XkbOptions/Group -s "grp:caps_switch" -n -t string


history | grep "kate"

sudo snap install localsend

sudo apt-get install far2l

sudo apt-get install --fix-broken --yes

sudo apt autoremove -y

setxkbmap -option "caps:none"


# BEGIN kate

Exec=kate -style Fusion %U
sudo mousepad /usr/share/applications/org.kde.kate.desktop
sudo apt update && sudo apt install qt5-style-plugins qt5ct breeze-icon-theme
sudo apt update && sudo apt install kde-style-breeze plasma-desktop-data

# END

# BEGIN krusader





sudo apt install krusader

sudo apt update && sudo apt install qt5-style-plugins qt5ct breeze-icon-theme

qt5ct

QT_QPA_PLATFORMTHEME=qt5ct krusader

p ~/.local/share/applications
cp /usr/share/applications/org.kde.krusader.desktop ~/.local/share/applications/

sed -i 's|^Exec=krusader|Exec=env QT_QPA_PLATFORMTHEME=qt5ct krusader|g' ~/.local/share/applications/org.kde.krusader.desktop

grep "^Exec=" ~/.local/share/applications/org.kde.krusader.desktop

update-desktop-database ~/.local/share/applications/

sudo apt update && sudo apt install kde-style-breeze plasma-desktop-data

sudo apt install krusader kio-extras kde-config-gtk-style breeze-icon-theme p7zip-full p7zip-rar rar unrar plocate kdiff3 ark -y

sudo apt update && sudo apt install -y krusader kdiff3 ark kate konsole krename kde-cli-tools p7zip-full unrar unzip bzip2 cpio



# END

# BEGIN kvm

ls -al /var/lib/libvirt/images/
#Перенос виртуальной машины

virsh list --all

#Экспортируйте настройки (XML-профиль) вашей машины в файл. Например, если машина называется my_vm
virsh dumpxml my_vm > ~/Downloads/my_vm.xml

sudo cp /var/lib/libvirt/images/my_vm.qcow2 ~/Downloads/
sudo chown $USER:$USER ~/Downloads/my_vm.qcow2


sudo apt install qemu-kvm libvirt-daemon-system virt-manager

sudo systemctl enable libvirtd.socket libvirtd-ro.socket libvirtd-admin.socket
sudo systemctl start libvirtd.socket
sudo systemctl enable libvirtd
sudo systemctl start libvirtd

sudo usermod -aG libvirt,kvm $USER

sudo apt update
sudo apt install virtiofsd -y


# Регистрация новой виртуальной машины
virsh define ~/Downloads/my_vm.xml

sudo md5sum /var/lib/libvirt/images/ubuntu24.04 "/media/komp/FLASH 57_7GB/ubuntu24.04"


sudo apt install xserver-xorg-video-amdgpu xserver-xorg-video-ati xserver-xorg-video-intel xserver-xorg-video-nouveau xserver-xorg-video-qxl

xhost +SI:localuser:root
sudo usermod -aG video,render libvirt-qemu
sudo systemctl restart libvirtd

sudo killall -9 virtiofsd
sudo rm -f /var/log/libvirt/qemu/ubuntu24.04-fs0-virtiofsd.log
sudo systemctl restart libvirtd

sudo usermod -aG libvirt,kvm $USER

sudo chown $USER:$USER ubuntu24.04

--------------------------------------------------------------------------------------------------


sudo nano /etc/redsocks.conf

redsocks {
    /* Меняем на 0.0.0.0, чтобы принимать трафик из виртуалки */
    local_ip = 0.0.0.0;
    local_port = 60123;

    ip = 127.0.0.1;
    port = 2080;
    type = socks5;
}


sudo systemctl restart redsocks

check link
sudo ss -tlnp | grep 60123
sudo ss -tlnp | grep -E "60123|2080"


see rules
sudo iptables -t nat -L -n -v




sudo iptables -t nat -A PREROUTING -i virbr0 -p tcp -j REDIRECT --to-ports 12345
sudo iptables -t nat -D PREROUTING -i virbr0 -p tcp -j REDIRECT --to-ports 60123


sudo apt-get install netfilter-persistent
sudo netfilter-persistent save

sudo netfilter-persistent flush
sudo netfilter-persistent save

--------------------------------------------------------------------------------------------------




# END

# BEGIN firefox



#Расширение для темной темы фаерфокс
Dark Reader


# END

# BEGIN kernel



sudo apt purge linux-image-7.0.0-31-generic linux-headers-7.0.0-31-generic -y
sudo apt-get install -f -y


uname -r

sudo nano /etc/default/grub
sudo update-grub

sudo apt update
sudo apt install nvidia-driver-470 -y

glxinfo | grep -E "(OpenGL vendor|OpenGL renderer|rendering)"

glxgears


echo "blacklist sb_edac" | sudo tee /etc/modprobe.d/disable-edac.conf
sudo update-initramfs -u -k all
reboot

sudo dmesg -l err,crit,alert,emerg
systemd-analyze blame | head -n 15

sudo apt-get install -f -y
sudo apt autoremove -y


sudo apt purge nvidia* -y
sudo apt autoremove -y
sudo nano /etc/default/grub
sudo update-grub
sudo reboot

sudo apt purge linux-hwe-7.0* linux-image-7.0* linux-headers-7.0* linux-modules-7.0* linux-tools-7.0* -y
sudo dpkg --configure -a
sudo apt-get install -f -y
sudo apt autoremove -y
reboot


inxi -Gxx
systemd-analyze blame | head -n 20
sudo dmesg -l err,crit,alert,emerg
lspci -k | grep -A 3 -E "(VGA|3D)"
grep "(EE)" /var/log/Xorg.0.log

# END

# BEGIN Reload task panel



xfce4-panel --quit ; pkill xfce4-panel
rm -rf ~/.config/xfce4/panel/
xfconf-query -c xfce4-panel -p / -r -R
xfce4-panel &

sudo apt update
sudo apt install --reinstall xfce4-panel xubuntu-desktop





# END

# BEGIN kitty



--------------------------------------------------------------------------------------------------
sudo apt-get install kitty
sudo apt-get install far2l
--------------------------------------------------------------------------------------------------
sudo mount -t virtiofs shared ¬/host_dir
--------------------------------------------------------------------------------------------------

nano ~/.bashrc
# Размер истории в оперативной памяти для одной сессии
HISTSIZE=2000000

# Размер файла .bash_history на диске (около 100 МБ)
HISTFILESIZE=2000000

--------------------------------------------------------------------------------------------------

mkdir -p ~/.config/kitty && mousepad ~/.config/kitty/kitty.conf

# --- Шрифты ---
font_family      Fira Code
bold_font        auto
italic_font      auto
bold_italic_font auto
font_size        11.0

# --- Окно и внешний вид ---
window_padding_width 8
background_opacity 0.85
dynamic_background_opacity yes

# --- Курсор ---
cursor_shape underline
cursor_blink_interval 0.5

# --- Поведение ---
enable_audio_bell no
remember_window_size  no
initial_width         900
initial_height        600

# --- Горячие клавиши ---
# Управление прозрачностью на лету (Ctrl + Shift + [ или ])
map ctrl+shift+[ change_background_opacity -0.05
map ctrl+shift+] change_background_opacity +0.05


mark1_foreground black
mark1_background green

# Включение/выключение маркера по клавише F1 (iregex — регистронезависимое регулярное выражение)
map f1 toggle_marker iregex 1 komp@komp-Modern-14-C12M

Ctrl + Shift + F5



# END

# BEGIN Lightning keybord on noutbook MSI



--------------------------------------------------------------------------------------------------

sudo apt install -y git dkms build-essential linux-headers-$(uname -r)

sudo rm -r msi-ec

git clone https://github.com/MControlSuite/msi-ec

cd msi-ec/

sudo make dkms-install

sudo modprobe msi-ec

ls /sys/devices/platform/msi-ec/

sudo dpkg -i ./MControlCenter-0.5.1-Ubuntu_24.04.deb
sudo apt --fix-broken install -y

--------------------------------------------------------------------------------------------------


# END

# BEGIN EMACS

sudo apt update && sudo apt install -y build-essential
sudo apt install clang clangd
sudo apt install -y ngspice octave
sudo apt install -y gnuplot
sudo apt install -y octave-signal octave-control

# END



sudo apt purge smplayer smplayer-themes smplayer-l10n -y
sudo apt autoremove -y && sudo apt update
sudo apt install smplayer -y


gcc -std=c11 -O0 -g --coverage hla.c test_unit.c -lm -o build/test_cov_unit
gcc -std=c11 -O0 -g --coverage hla.c test_fuzz.c -lm -o build/test_cov_fuzz
./build/test_cov_unit
./build/test_cov_fuzz
gcov -b build/test_cov_unit-hla




gcc -std=c11 -O0 -g --coverage -c hla.c -o build/hla.o
gcc -std=c11 -O0 -g --coverage build/hla.o test_unit.c -lm -o build/u
gcc -std=c11 -O0 -g --coverage build/hla.o test_fuzz.c -lm -o build/f
./build/u && ./build/f
gcov -b build/hla





export https_proxy="socks5h://127.0.0.1:2080"
export all_proxy="socks5h://127.0.0.1:2080"
export HTTP_PROXY="socks5h://127.0.0.1:2080"
export HTTPS_PROXY="socks5h://127.0.0.1:2080"
export ALL_PROXY="socks5h://127.0.0.1:2080"

curl -s https://ipinfo.io
























