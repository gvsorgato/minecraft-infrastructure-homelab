
# Minecraft Infrastructure Homelab

A hands-on IT infrastructure project focused on Linux system administration, virtualization, networking, monitoring, backup automation, disaster recovery testing, and incident troubleshooting.

## Project Overview

This project simulates a small-scale IT infrastructure environment using two Linux virtual machines hosted on Oracle VirtualBox.

A Minecraft Java server serves as the application workload, while a dedicated Zabbix server provides centralized monitoring and service availability tracking.

The main objective is to develop and demonstrate practical infrastructure and IT operations skills through implementation, configuration, validation, and troubleshooting.

## Technologies Used

- Oracle VirtualBox
- Windows 11
- Ubuntu Server 26.04 LTS
- Ubuntu Server 24.04 LTS
- Minecraft Java Vanilla
- Zabbix Server 7.0 LTS
- Zabbix Agent
- PostgreSQL
- Bash Scripting
- systemd
- Cron
- SSH
- TCP/IP Networking
- Git and GitHub
- Draw.io

## Infrastructure Architecture

The environment consists of two virtual machines connected through a dedicated host-only network, with individual NAT adapters providing internet access.

![Infrastructure Architecture](network%20topology.png)

### Physical Host

| Component | Specification |
|---|---|
| Operating System | Windows 11 |
| Processor | Intel Core i5-12400F |
| Memory | 32 GB RAM |
| Hypervisor | Oracle VirtualBox |
| Hypervisor Type | Type 2 |

### Virtual Machines

| Specification | SRV-MC-01 | SRV-ZBX-01 |
|---|---|---|
| Operating System | Ubuntu Server 26.04 LTS | Ubuntu Server 24.04 LTS |
| vCPU | 4 | 2 |
| RAM | 8 GB | 4 GB |
| Storage | 60 GB | 40 GB |
| Static IP | 192.168.60.10 | 192.168.60.20 |
| Primary Role | Application Server | Monitoring Server |

## Network Configuration

Each virtual machine uses two network adapters.

### Adapter 1 - NAT

- Interface: enp0s3
- Network: 10.0.2.0/24
- IP assignment: DHCP
- Purpose: Internet access and package management
- Individual NAT configuration per virtual machine

### Adapter 2 - Host-only

- Interface: enp0s8
- Network: 192.168.60.0/24
- IP assignment: Static
- Purpose: Internal communication, administration, and monitoring

### Network Services and Ports

| Service | Protocol | Port |
|---|---|---|
| SSH | TCP | 22 |
| Zabbix Web Interface | TCP | 80 |
| Zabbix Agent | TCP | 10050 |
| Minecraft Java | TCP | 25565 |

### Network Validation

Static IP addressing and network configuration were validated directly on the Linux environment.

![Static IP Validation](screenshots/01-static-ip-validation.png)

## Application Server

The Minecraft Java Vanilla server runs on SRV-MC-01 as a dedicated systemd service.

The application server provides a practical workload for service administration, resource monitoring, backup automation, and incident response.

### Service Management

The Minecraft service is managed using standard Linux administration tools:

- systemctl start minecraft
- systemctl stop minecraft
- systemctl restart minecraft
- systemctl status minecraft
- journalctl -u minecraft

## Monitoring and Observability

A dedicated Zabbix 7.0 LTS server provides centralized infrastructure monitoring.

The Minecraft server communicates with the monitoring server through the host-only network using passive Zabbix Agent checks over TCP port 10050.

### Host Configuration

![Zabbix Hosts](screenshots/02-zabbix-hosts.png)

### Metrics Collection

Zabbix collects infrastructure metrics to provide visibility into system health and resource utilization.

![Metrics Collection](screenshots/03-metrics-collection.png)

### Monitoring Dashboard

A centralized dashboard provides visibility into the monitored environment.

![Monitoring Dashboard](screenshots/04-monitoring-dashboard.png)

### Service Availability Monitoring

A dedicated trigger detects Minecraft service unavailability, allowing service interruptions and subsequent recovery events to be recorded.

## Backup Automation

A Bash script was implemented to automate Minecraft server backups.

### Backup Workflow

1. Stop the Minecraft service to ensure file consistency.
2. Compress the server files into a timestamped tar.gz archive.
3. Validate archive readability.
4. Rename the temporary archive after successful validation.
5. Restart the Minecraft service.
6. Remove expired backup archives.

The script includes error handling through Bash strict mode and an EXIT trap designed to restart the Minecraft service if the backup process fails.

### Backup Configuration

| Parameter | Configuration |
|---|---|
| Source Directory | /opt/minecraft |
| Backup Directory | /opt/backups/minecraft |
| Archive Format | tar.gz |
| Automation | Cron |
| Retention | Approximately 7 days |
| Validation | Archive readability check |

### Backup Script

[View the automated backup script](scripts/minecraft-backup.sh)

### Backup Validation

![Backup Validation](screenshots/05-backup-validation.png)

## Disaster Recovery Testing

Backup extraction was tested in a separate directory to validate archive accessibility without overwriting the original application files.

This procedure demonstrates an initial recovery validation process and reduces the risk associated with untested backups.

![Restore Extraction](screenshots/06-restore-extraction.png)

## Incident Troubleshooting

Service interruption and recovery scenarios were used to validate the monitoring environment and practice Linux incident troubleshooting.

### Incident Detection

Zabbix detected Minecraft service unavailability and generated a problem event.

![Incident Detected](screenshots/07-incident-detected.png)

### Investigation

Linux service management and system logs were used to investigate service behavior and identify configuration issues.

![Incident Troubleshooting](screenshots/08-incident-troubleshooting.png)

### Corrective Action and Validation

The systemd service configuration was corrected and service behavior was validated.

![Systemd Fix Validation](screenshots/09-systemd-fix-validation.png)

### Incident Recovery

Zabbix recorded the recovery of the Minecraft service, confirming that the monitoring environment could detect both service interruptions and recovery events.

![Incident History](screenshots/10-incident-history.png)

## Skills Demonstrated

- Linux system administration
- Virtual machine provisioning
- Virtual network configuration
- Static IP addressing
- TCP/IP fundamentals
- Remote administration through SSH
- Application service deployment
- systemd service management
- Infrastructure monitoring with Zabbix
- Metrics collection and visualization
- Service availability monitoring
- Bash scripting
- Scheduled task automation
- Backup management
- Recovery validation
- Log analysis
- Incident detection and troubleshooting
- Technical documentation
- Infrastructure diagramming
- Version control with Git and GitHub

## Repository Structure

    minecraft-infrastructure-homelab/
    ├── README.md
    ├── network topology.png
    ├── scripts/
    │   └── minecraft-backup.sh
    └── screenshots/
        ├── 01-static-ip-validation.png
        ├── 02-zabbix-hosts.png
        ├── 03-metrics-collection.png
        ├── 04-monitoring-dashboard.png
        ├── 05-backup-validation.png
        ├── 06-restore-extraction.png
        ├── 07-incident-detected.png
        ├── 08-incident-troubleshooting.png
        ├── 09-systemd-fix-validation.png
        └── 10-incident-history.png

## Future Improvements

- Implement off-site backup storage.
- Implement the 3-2-1 backup strategy.
- Automate infrastructure provisioning with Ansible.
- Configure email notifications for monitoring alerts.
- Implement additional firewall and security hardening measures.
- Configure HTTPS for the monitoring web interface.
- Perform full disaster recovery simulations.
- Establish Recovery Time Objective (RTO) and Recovery Point Objective (RPO) targets.

## Project Conclusion

This homelab demonstrates the implementation and operation of a small virtualized Linux infrastructure environment, covering multiple aspects of IT operations, from initial network configuration and application deployment to monitoring, backup automation, recovery validation, and incident troubleshooting.

The project was developed as a practical learning environment and a technical portfolio demonstrating infrastructure and IT operations competencies.
