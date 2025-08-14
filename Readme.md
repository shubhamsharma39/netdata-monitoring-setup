# 📊 Netdata Monitoring Setup 
     This project demonstrates how to **install and run Netdata** using Docker to monitor system and application performance metrics in real-time.  
     Netdata provides visual insights into CPU, Memory, Disk, Network usage, and Docker container performance.

---

## 🚀 Features
   - Real-time system monitoring
   - CPU, RAM, Disk, and Network usage charts
   - Docker container monitoring
   - Alerts and health checks
   - Easy to run using Docker

---

## 🛠️ Requirements
   - **Docker** installed (Docker Desktop for Windows / Docker Engine for Linux)
   - **PowerShell** (for Windows users)
   - Internet connection (to pull Netdata image)

---

## 📂 Project Structure

   netdata-monitoring/
   │
   ├── Readme.md # Project documentation
   └── setup.netdata.ps1 # PowerShell script to run Netdata in Docker

## ⚡ Installation & Usage

1️⃣ Clone the Repository
    git clone https://github.com/<your-username>/<repo-name>.git
    cd netdata-monitoring

2️⃣ Run the Script
    Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
    .\setup.netdata.ps1

3️⃣ Access the Dashboard
    Open in browser:
    http://localhost:19999

## 📁 Logs Location
    To check Netdata logs:
    docker ps
    docker exec -it netdata ls /var/log/netdata

## 📸 Screenshots
  - Netdata Dashboard
    ![Netdata Dashboard](screenshots/dashboard.png)

  - CPU Usage
    ![CPU Usage](screenshots/cpu.png)

  - Memory Usage
    ![Memory Usage](screenshots/memory.png)

  - RAM Usage
    ![RAM Usage](screenshots/ram.png)

  - Disk Usage
    ![Disk Usage](screenshots/disks.png)

  - Pressure Metrics
    ![Pressure Metrics](screenshots/pressure.png)

  - System Overview
    ![System Overview](screenshots/system.png)


## 📜 Logs & Monitoring
    Netdata generates various logs that help in debugging and monitoring the system performance.  
    You can access them using:
    - docker exec -it netdata ls /var/log/netdata

##  🗂 Available Log Files
    Log File	           Description
    - access.log	    Records dashboard access requests and API calls.
    - aclk.log	        Agent-Cloud Link communication logs for Netdata Cloud.
    - collector.log	    Logs from metric data collectors (CPU, Memory, Disk, Docker, etc.).
    - daemon.log	    Main Netdata daemon process logs.
    - debug.log	        Detailed debug information (useful for troubleshooting).
    - error.log	        Error messages and issues encountered by Netdata.
    - health.log	    Logs of health checks, alerts, and warning triggers.
    - otel/	Directory   for OpenTelemetry-related monitoring data.

