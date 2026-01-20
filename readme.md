# Bespoke PowerShell Scripts

A collection of utility scripts designed to assist operations teams in identifying and troubleshooting production issues.

## Overview

This repository contains custom PowerShell scripts for monitoring application health and diagnosing problems in production environments. These scripts are particularly useful for rapidly identifying outages and correlating application issues with relevant log data.

## Scripts

### OutageTail.ps1

Monitors a web endpoint for availability and automatically displays relevant log data when failures occur.

**Features:**
- Continuously polls a specified URL at regular intervals
- Captures HTTP status codes and response sizes for successful requests
- Automatically displays the last N lines of one or more log files when a failure is detected
- Stops monitoring once an outage is detected and logs are displayed

**Configuration:**
Before running, edit the script to set:
- `$logFile3` - Path to the primary log file to inspect on failure
- `$logFile4` - Path to a secondary log file (optional)
- `$watchUrl` - The URL endpoint to monitor
- `$tailLines` - Number of log lines to display (default: 50)

### OutageAndRecoveryTail.ps1

An enhanced monitoring script that tracks both outages and recovery events.

**Features:**
- Monitors a web endpoint for availability with automatic restart capability
- Continues polling even after an outage is detected, looking for recovery
- Displays relevant log files when failures occur
- Displays log files again when the service recovers
- Includes timestamped entries (ISO 8601 format) for all events

**Configuration:**
Before running, edit the script to set:
- `$logFile3` - Path to the log file to inspect
- `$watchUrl` - The URL endpoint to monitor
- `$tailLines` - Number of log lines to display (default: 50)

## Usage

1. Open the desired script in PowerShell ISE or your preferred editor
2. Configure the variables at the top of the script (log file paths, URL, etc.)
3. Run the script:
   ```powershell
   .\OutageTail.ps1
   ```
   or
   ```powershell
   .\OutageAndRecoveryTail.ps1
   ```

   If you don't have access to run powershell scripts in your environment, you might need to cut & paste them into your powershell CLI.

## Requirements

- PowerShell 3.0 or later
- Network access to the monitored URL
- Read access to the specified log files
- Local administrative privileges may be required depending on log file locations

## Notes

- All timestamps are in ISO 8601 format for easy parsing and comparison
- Log file excerpts are displayed in yellow for visibility
- The default polling interval is 3 seconds; adjust `Start-Sleep` values as needed for your use case
- Ensure log file paths are accessible from your environment before running

