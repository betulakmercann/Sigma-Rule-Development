# Splunk Alert Setup & Validation: Suspicious Process Execution from AppData

## Overview
This document covers deploying the converted SPL query (`spl/win_suspicious_process_appdata.spl`) as a Splunk Alert using Windows Sysmon process creation logs (`EventCode=1`) and validating trigger behavior via the `Log Event` action.

## Alert Configuration
1. Run the SPL query in **Search & Reporting** with an appropriate time range (e.g., **Last 15 minutes** or **Last 60 minutes** during testing).
2. Select **Save As > Alert**.
3. Configure alert settings:
   - **Alert type:** `Scheduled` (for example, `Run every minute` during lab testing).
   - **Trigger alert when:** `Per-Result` (or `Number of Results` greater than `0`).
   - **Trigger Actions:** Add **Log Event** (writes summary events to `index=main` with `sourcetype=stash`).

## Verification Steps
1. Execute `tests/test_appdata_execution.ps1` to generate a benign `EventCode=1` log from `%TEMP%`.
2. Check **Activity > Jobs** to confirm the alert search completes with `Done` and non-zero event count.
3. Check **Activity > Triggered Alerts** (adjusting `App` and `Owner` filters if needed).
4. Query `index=main sourcetype=stash` in Search to verify `Log Event` output (`source=alert:...`).

## Common Troubleshooting Notes
- **No results in Triggered Alerts:** Verify the search time range matches when test events occurred and check `App` / `Owner` filters on the **Triggered Alerts** page.
- **Save blocked with action warning:** Ensure at least one trigger action such as **Log Event** is added before saving.
