# Maintenance Plan

Routine checks belong to the administrator role. Unresolved problems go to technical support.

| When | Checks |
| --- | --- |
| Daily (while in use) | Agent connected; Wazuh services running; alerts arriving; enough storage. Record and investigate anything unusual. |
| Weekly | Review alerts against approved changes; tune monitoring if needed; confirm backups open; re-check evidence hashes. |
| Monthly / update window | Back up current settings; apply updates in a planned window; confirm the agent reconnects and a test change produces an alert. |
| Every 3 months and after major changes | Restore a sample file and verify its hash; review permissions, network settings, storage, monitored folders, and support contacts. |
| After an incident or failed test | Preserve evidence; review what happened; update the procedure; repeat the affected checks. |
| Before business use | Set a record-retention period; move protected backups to a separate device or service; disable temporary accounts. |
