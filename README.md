# Internet Connection Monitor – Enhanced (v2.0)

A powerful Windows batch script for monitoring internet connectivity using multiple global endpoints.
This tool continuously checks your connection quality by pinging Google DNS, Amazon AWS, and Cloudflare DNS, and displays detailed live results in the terminal.

The script supports multiple monitoring modes, color-coded status messages, real-time summaries, and a minimal ultra-fast mode for lightweight monitoring.

## 🚀 Features

✔ Multi-service Connectivity Checks  
Pings three highly reliable servers:
- Google DNS — 8.8.8.8
- Amazon AWS — 54.239.28.85
- Cloudflare DNS — 1.1.1.1

✔ Multiple Monitoring Modes  
1. Quick Check – Continuous (1 ping, keeps monitoring)  
2. Standard Check – Continuous (4 pings, keeps monitoring)  
3. Quick Check – Single (runs once and returns to menu)  
4. Minimal Monitor – Ultra Fast (1 ping, 3-second interval, minimal output)

✔ Intelligent Output  
- Color-coded results
- Shows timestamps
- Full service-by-service summary
- Auto-refresh with timers
- Quit or reload at any time during monitoring

✔ Continuous Summary Tracking  
Counts total checks, online checks, and offline checks to help detect patterns and diagnose intermittent connection issues.

## 🖥 Requirements

- Windows 7 / 8 / 10 / 11
- Command Prompt
- Permission to run .bat scripts
- No external dependencies

## 📦 Installation

1. Create a new file named `InternetMonitor.bat`.
2. Paste the batch script code into the file.
3. Save and double-click to run, or run via CMD.

## ▶ Usage

You will see this menu when the script runs:

    [1] Quick Check - Continuous
    [2] Standard Check - Continuous
    [3] Quick Check - Single
    [4] Minimal Monitor - Ultra Fast
    [5] Exit

Enter the number you want and press Enter.

### Controls while monitoring:
- Press `Q` + Enter → Quit to menu
- Press `R` + Enter → Reload and clear screen
- If doing nothing, the script continues automatically

## 🔍 What the Script Does

- Uses Windows `ping` to check connectivity.
- Extracts meaningful lines using `findstr`.
- Detects failures, timeouts, unreachable hosts.
- Evaluates health based on number of successful services.
- Colors output to show quality:
  - Green = Excellent
  - Yellow = Degraded
  - Red = Poor or Offline

## 🧪 Connection Quality Levels

**Excellent (3/3 online)** – All services responding  
**Degraded (2/3 online)** – Partial packet loss or weak connection  
**Poor (1/3 online)** – Severe instability  
**Failed (0/3 online)** – No connectivity

## 📄 About This File

This README explains the full functionality of the Enhanced Internet Connection Monitor v2.0, including features, usage instructions, internal behavior, and connection health criteria.



