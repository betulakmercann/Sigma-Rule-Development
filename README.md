# Sigma to Splunk Detection Engineering Lab

Windows Sysmon telemetrisi kullanarak Sigma kurallarını `sigma-cli` ile Splunk SPL sorgularına dönüştürme, test etme ve alert olarak devreye alma çalışmaları.

## Rules

| Rule Name | Source | Target | Status |
| :--- | :--- | :--- | :--- |
| Suspicious Process Execution from AppData | `rules/win_suspicious_process_appdata.yml` | Splunk (`EventCode=1`) | Tested & Alerting |

## Workflow
1. Write or adapt Sigma rule in `rules/`.
2. Convert to Splunk SPL via terminal using `sigma-cli`.
3. Validate detection with a benign test execution in `tests/`.
4. Configure scheduled alert and `Log Event` action in Splunk.
