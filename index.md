
# Manual de administración del servidor COM10

## 1. Introducción

Este manual describe los procedimientos de administración, auditoría, supervisión y respaldo del servidor COM10.

Su objetivo es documentar los procedimientos realizados, los comandos utilizados, los scripts implementados y las evidencias obtenidas durante el desarrollo de la actividad.

## 2. Información del servidor

- **Nombre del servidor:** COM10-G01
- **Sistema operativo:** Ubuntu 26.06
- **Usuario administrador:** administrador
- **Directorio de datos:** `/srv/datos`
- **Directorio de respaldos:** `/srv/respaldos`

## 3. Auditoría del sistema

El script `auditoria.sh` permite realizar las verificaciones de auditoría del servidor.

**Ubicación del script:**

`/usr/local/sbin/auditoria.sh`

**Ejecución:**

```bash
sudo bash /usr/local/sbin/auditoria.sh
```

## 4. Supervisión del servidor

El script `supervision.sh` permite consultar información sobre el estado y funcionamiento del servidor.

**Ubicación del script:**

`/usr/local/sbin/supervision.sh`

**Ejecución:**

```bash
sudo bash /usr/local/sbin/supervision.sh
```

## 5. Respaldo de información

El script `respaldo.sh` permite generar copias de seguridad de los datos almacenados en el servidor.

**Ubicación del script:**

`/usr/local/sbin/respaldo.sh`

**Ejecución:**

```bash
sudo bash /usr/local/sbin/respaldo.sh
```

Los respaldos generados se almacenan en:

`/srv/respaldos/`


Para comparar los archivos originales con los restaurados:

```bash
sudo diff -r /srv/datos /tmp/restaurar/srv/datos
```

Para consultar los permisos ACL:

```bash
getfacl -p /tmp/restaurar/srv/datos/docentes
```

## 6. Evidencias

Las evidencias del desarrollo se encuentran organizadas en la carpeta `evidencias/`.

- E1.txt
- E2.txt
- E3.txt
- E4.txt
- E5.txt
- E6.txt
- E7.txt
- E8.txt

Cada archivo contiene las salidas correspondientes a las actividades realizadas.

## 7. Scripts

Los scripts utilizados se encuentran organizados en la carpeta `scripts/`.

- `auditoria.sh`
- `supervision.sh`
- `respaldo.sh`
