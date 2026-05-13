# Proyecto Final - Administración Integral de una Red Linux Segura

## Descripción
Este proyecto implementa un entorno cliente-servidor Linux virtualizado con KVM. Se utilizaron dos máquinas virtuales: `proyecto-servidor` con Rocky Linux 10 y `proyecto-cliente` como equipo cliente.

## Componentes implementados
- Configuración de red cliente-servidor con IP fija.
- Acceso remoto mediante SSH.
- Administración de usuarios, grupos y permisos.
- Montaje de disco adicional en `/datos`.
- Cuotas de usuario con XFS.
- Automatización con `cron` y `at`.
- Bitácoras del sistema con `rsyslog`, `logger` y `journalctl`.
- Respaldos locales y remotos con `rsync`.
- Monitoreo con Cockpit.
- Servicio web contenerizado con Podman y Nginx.

## Direccionamiento utilizado
- Servidor: `192.168.122.10`
- Cliente: `192.168.122.20`

## Estructura del repositorio
```text
proyecto-final-linux/
├── README.md
├── informe/
├── scripts/
├── configuraciones/
├── evidencias/
├── respaldos/
└── contenedor/
```

## Scripts
- `scripts/monitoreo_basico.sh`: genera reportes de disco, memoria, carga del sistema y usuarios conectados.
- `scripts/respaldo_sistema.sh`: genera respaldos comprimidos de directorios importantes del servidor.

## Contenedor
Se implementó un servicio web Nginx con Podman usando Quadlet. El servicio se administra con:

```bash
sudo systemctl status nginx-proyecto.service
```

El servicio web se publica en:

```text
http://192.168.122.10:8080
```

## Evidencias
Las capturas de pantalla estan colocadas en:

```text
evidencias/capturas/
```

## Nota
No se incluyen máquinas virtuales `.qcow2`, contraseñas ni respaldos pesados. El repositorio contiene scripts, configuraciones exportadas, evidencias y documentación del proyecto.
