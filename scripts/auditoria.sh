#!/bin/bash 

# Escribibles por todos (sin enlaces) 

sudo find /srv /etc /usr/local -xdev -perm -0002 ! -type l 

# Directorios escribibles sin sticky bit 

sudo find / -xdev -type d -perm -0002 ! -perm -1000 

# Programas con SUID 

sudo find / -xdev -perm -4000 -type f 

# Usuarios con UID 0 

awk -F: '$3 == 0 {print $1}' /etc/passwd 

# Quién tiene sudo y con qué reglas 

getent group sudo ; sudo cat /etc/sudoers.d/* 

sudo -l -U usuario 

# Estado de cuentas (P activa, L bloqueada) 

sudo passwd -S usuario ; sudo chage -l usuario 

# Tareas de root, umask y SSH 

ls -l /etc/cron.d/ ; sudo crontab -l 

grep -rn umask /etc/profile /etc/profile.d/ 

sudo sshd -T | grep -Ei 'permitroot|passwordauth' 

# ACL de todo un árbol 

getfacl -R -p /srv/datos | lessss 
