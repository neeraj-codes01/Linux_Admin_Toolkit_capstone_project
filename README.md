# 🐧 Linux System Administration & Automation Toolkit

### An Interactive Linux Administration Project

---

## 👨‍🎓 Project Information

| Detail | Information |
|---|---|
| **Project Title** | Linux System Administration & Automation Toolkit |
| **Student Name** | Neeraj |
| **Roll Number** | 2601940018 |
| **Course** | MCA – Semester I |
| **Subject** | Linux System Administration & Automation |
| **Subject Code** | SECSE002 |
| **Academic Year** | 2026–27 |
| **University** | K.R. Mangalam University |

---

📌 Project Overview

The Linux System Administration & Automation Toolkit is a Bash-based project developed to simplify common Linux system administration tasks through automation.

The toolkit provides features for file backup and restoration, system monitoring, log analysis, process and service monitoring, disk utilization analysis, and automated system maintenance.

It uses shell scripting and built-in Linux utilities to help users perform routine administration tasks efficiently through a menu-driven interface.

🎯 Project Objectives

- Automate common Linux system administration tasks.
- Create and restore compressed backups of important files.
- Monitor CPU, memory, and disk utilization.
- Analyze system log files and identify errors and warnings.
- Monitor running processes and system services.
- Identify disk usage and large files.
- Perform safe temporary-file maintenance.
- Generate and store system reports.
- Provide a simple menu-driven interface.

🛠️ Technologies Used

- Operating System: Ubuntu Linux (WSL)
- Scripting Language: Bash Shell Scripting
- Editor: Visual Studio Code
- Version Control: Git
- Repository Hosting: GitHub
- Utilities: tar, df, free, ps, pgrep, systemctl, grep, find

📂 Project Structure

Linux_Admin_Toolkit/
│
├── dashboard.sh
├── backup.sh
├── monitor.sh
├── log_analyzer.sh
├── process_monitor.sh
├── maintenance.sh
│
├── sample_data/
│   ├── StudentFiles/
│   ├── temp_demo/
│   └── sample_log.txt
│
├── backups/
├── restored/
├── reports/
└── logs/

⚙️ Project Modules

Module 1: File Backup and Restoration

- Creates compressed ".tar.gz" backups.
- Verifies backup archive creation.
- Restores files from available backups.
- Maintains backup and restoration activity logs.

Module 2: System Dashboard and Log Analysis

- Displays CPU utilization.
- Displays memory usage.
- Shows disk utilization.
- Displays hostname, kernel and uptime.
- Counts ERROR and WARNING messages in log files.
- Generates timestamped log analysis reports.

Module 3: Process, Service and Disk Analysis

- Displays running processes.
- Searches processes by name.
- Checks system service status.
- Analyzes disk utilization.
- Identifies large files and directories.
- Generates system analysis reports.

Module 4: Automated System Maintenance and Validation

- Scans temporary demonstration files.
- Asks for confirmation before moving files for review.
- Archives log files.
- Generates maintenance reports.
- Supports safe maintenance operations.

Module 5: Integrated Menu-Driven Dashboard

- Provides a single entry point through "dashboard.sh".
- Displays a numbered main menu.
- Connects the menu options to individual Bash scripts.
- Handles invalid menu choices.
- Allows users to return to the main menu.
- Supports clean application exit.
- Displays generated reports and log files.

🚀 Installation and Setup

Step 1: Install Required Utilities

sudo apt update
sudo apt install git cron tree zip unzip -y

Step 2: Open the Project Directory

cd ~/Linux_Admin_Toolkit

Step 3: Create Required Directories

mkdir -p reports backups logs restored

Step 4: Configure Script Permissions

chmod +x dashboard.sh backup.sh monitor.sh log_analyzer.sh process_monitor.sh maintenance.sh

Step 5: Launch the Application

bash dashboard.sh

📋 Application Main Menu

The application provides the following options:

1. File Backup
2. File Restoration
3. System Monitoring Dashboard
4. Log File Analysis
5. Process and Service Monitoring
6. Disk Utilization Analysis
7. Automated System Maintenance
8. Generate Complete System Report
9. Exit

📊 Reports and Logs

The toolkit stores generated reports in the "reports/" directory and activity logs in the "logs/" directory.

Examples include:

- Backup and restoration activity logs.
- Log analysis reports.
- System analysis reports.
- Maintenance reports.
- Compressed log archives.

🔐 Safety and Validation

- Backup archives are verified after creation.
- Restored files are kept separately from original files.
- Temporary files are moved only after user confirmation.
- Invalid menu choices are handled safely.
- System monitoring operations are designed to avoid unnecessary changes to system configuration.

🎓 Learning Outcomes

Through this project, practical knowledge is gained in:

- Linux command-line operations.
- Bash scripting and automation.
- File handling and archive management.
- CPU, memory and disk monitoring.
- Linux process and service management.
- Log analysis and troubleshooting.
- Report generation.
- Git and GitHub project management.

👨‍💻 Developed By

Name: Neeraj
Roll Number: 2601940018
Course: MCA – Semester I
University: K.R. Mangalam University
Academic Year: 2026–27

---

Linux System Administration & Automation Toolkit – Making Linux Administration Easier Through Shell Scripting.
