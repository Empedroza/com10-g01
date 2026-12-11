#!/bin/bash
# /usr/local/sbin/supervision.sh · grupo 01
# Script de supervision - grupo NN

echo "===== $(date) - $(hostname) =====" >> /var/log/supervision.log

echo "--- 1. INFORMACION DEL SISTEMA ---" >> /var/log/supervision.log
uptime >> /var/log/supervision.log

echo "--- 2. USO DE DISCO ---" >> /var/log/supervision.log
df -h >> /var/log/supervision.log

echo "--- 3. USO DE MEMORIA ---" >> /var/log/supervision.log
free -h >> /var/log/supervision.log

echo "--- 4. USUARIOS CONECTADOS ---" >> /var/log/supervision.log
who >> /var/log/supervision.log

echo "--- 5. PROCESOS ACTIVOS ---" >> /var/log/supervision.log
ps aux | head -n 10 >> /var/log/supervision.log

echo "--- 6. ESPACIO DE INODOS ---" >> /var/log/supervision.log
df -i >> /var/log/supervision.log

echo "--- 7. NOMBRE Y VERSION DEL SISTEMA ---" >> /var/log/supervision.log
hostnamectl >> /var/log/supervision.log

echo "===== FIN DE SUPERVISION =====" >> /var/log/supervision.log
