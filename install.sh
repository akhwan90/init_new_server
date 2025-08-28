sudo apt update

sudo timedatectl set-timezone Asia/Jakarta

sudo apt install nginx -y
sudo systemctl enable nginx

sudo apt update && sudo apt upgrade -y

sudo apt install -y lsb-release ca-certificates apt-transport-https software-properties-common gnupg2

# Tambah repo Sury
sudo wget -O /etc/apt/trusted.gpg.d/sury.gpg https://packages.sury.org/php/apt.gpg
echo "deb https://packages.sury.org/php $(lsb_release -sc) main" | sudo tee /etc/apt/sources.list.d/sury-php.list

# Update & install PHP 8.3
sudo apt update
sudo apt install -y php8.3 php8.3-cli php8.3-common php8.3-fpm php8.3-mysql php8.3-xml php8.3-bcmath php8.3-curl php8.3-mbstring php8.3-zip unzip

sudo systemctl start php8.3-fpm
sudo systemctl enable php8.3-fpm

cd ~
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
sudo php composer-setup.php --install-dir=/usr/local/bin --filename=composer
rm composer-setup.php

sudo apt install -y git

sudo apt install -y mariadb-server mariadb-client
sudo systemctl enable mariadb
sudo systemctl start mariadb