# Test Plan and Results

## Method

Nine controlled actions were run in `C:\WazuhLab\Monitored`: three file creations (C), three modifications (M), and three deletions (D). After each action, the dashboard was checked about every 10 seconds for up to 120 seconds. The observation delay is the time from the action to when the alert was seen on the dashboard, so it measures the whole observation process, not Wazuh's processing speed alone.

Approved vs. unapproved status came from the test plan: M1, M3, D1 and D3 represented unapproved changes; M2 represented an approved change.

## Results (December 3, 2026)

| Test | Expected alert | Observation delay |
| --- | --- | --- |
| C1 | File added | 73.54 s (retest: 21.64 s) |
| C2 | File added | Not recorded (command-entry error); retest: 14.14 s |
| C3 | File added | 13.21 s |
| M1 | File modified | 17.88 s |
| M2 | File modified | 20.22 s |
| M3 | File modified | 18.83 s |
| D1 | File deleted | 15.61 s |
| D2 | File deleted | 15.35 s |
| D3 | File deleted | 33.41 s |

All nine actions generated the expected alert. Across the eight recorded original times, the median was 18.36 s.

## Results against targets

| Target | Status | Notes |
| --- | --- | --- |
| Connection and detection | Partially met | Agent confirmed connected before testing; all 9 alerts appeared; 8 delays within 120 s. Recovery alerts after the last test show the agent was still reporting, but a formal after-test check was not documented. |
| Timeliness (≥ 8 within 60 s) | Not met | 7 of 8 original delays within 60 s |
| Monitoring boundary | Met for the tested file | No alert for a file outside the folder over ~5 min 25 s (target: 2 min) |
| Evidence protection | Partially met | Standard account could not read the exported alert file; hashes matched. Folder-level access still to be tested. |
| Recovery | Met | Both restored files matched their backups |

## Alert export

The exported CSV held 18 records: 10 additions, 5 modifications, 3 deletions. These covered preparation activity, the nine original actions, the C2 retest, and two recovery events. The C1 retest happened later and was not in this export.

## Corrective actions

- Changed the timing method to save the observation timestamp before displaying it.
- Ran separate retests for C1 and C2, keeping the original results.
- Planned: repeat the full nine-action evaluation, and test whether a standard account can open or list the Evidence folder.
