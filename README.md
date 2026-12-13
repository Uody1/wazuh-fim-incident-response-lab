# Wazuh File Integrity Monitoring & Incident Response Lab

Detecting, investigating, and recovering from unauthorized file changes in a simulated small business, using **Wazuh FIM**, **PowerShell**, and a written **incident response and evidence procedure** aligned with **NIST CSF 2.0** and **NIST SP 800-61 Rev. 3**.

![Lab network diagram](images/network-diagram.png)

## The problem

A small business with no security team had no central record of changes to its important documents. If a file was edited or deleted without approval, nobody would know when it happened, which file was affected, or whether a restored copy was correct.

## What I built

| Component | Details |
| --- | --- |
| Monitored endpoint | Windows-Lab (192.168.56.1) running the Wazuh agent |
| Wazuh server | Ubuntu Server 24.04 LTS VM in Oracle VirtualBox (4 vCPU, 8 GiB RAM, 60 GB disk), 192.168.56.10 |
| Monitoring | Real-time FIM on `C:\WazuhLab\Monitored`; existing Windows monitoring left enabled |
| Evidence handling | CSV alert exports, SHA-256 hashing with `Get-FileHash`, NTFS permissions restricting the Evidence folder |
| Recovery | Restore from `C:\WazuhLab\Backup`, verified by hash comparison |
| Procedure | [7-step incident response and evidence procedure](docs/incident-response-procedure.md) |

## How I tested it

I ran nine controlled actions in the monitored folder (three creations, three modifications, three deletions), then tested the monitoring boundary, evidence protection, and recovery. Full results are in [docs/test-results.md](docs/test-results.md).

| Test area | Result |
| --- | --- |
| Detection | **9 of 9** actions generated the expected alert (added, modified, deleted) |
| Observation delay | 8 original times recorded; 13.21–73.54 s, median **18.36 s** |
| Timeliness target (8 of 9 within 60 s) | **Not met**: 7 of 8 within 60 s, corrected with a revised recording method and retests |
| Monitoring boundary | No alert for a file created outside the folder over ~5 min 25 s |
| Evidence integrity | Original alert export and saved copy had identical SHA-256 hashes; later re-check returned `True` |
| Evidence confidentiality | Standard account `WazuhTest` got **Access is denied** reading the exported alert file |
| Recovery | One modified and one deleted file restored; both hashes matched their backups |

## Evidence

| Same alert for approved and unapproved edits | Evidence protected from a standard account |
| --- | --- |
| ![Unapproved change alert](screenshots/02a-unapproved-change-m1.png) | ![Access denied](screenshots/08-access-denied.png) |

| Restored files verified by SHA-256 | Evidence copy matches the original |
| --- | --- |
| ![Recovery verified](screenshots/03-recovery-verified.png) | ![Hash match](screenshots/05-evidence-hash-match.png) |

More in [screenshots/](screenshots/).

## Key findings

- **An alert is not a verdict.** An approved edit and a simulated unapproved edit both triggered rule 550 at level 7. Alerts had to be compared with an approved-change record before any response.
- **The timeline can be rebuilt from alerts.** For example, `formal-delete-1.txt` was recorded as deleted at 04:24:25 and added again at 04:32:01 after restoration.
- **Recording mistakes are a real risk.** A copy-paste error lost one original timing. I kept the original result, fixed the method (save the timestamp before displaying it), and logged retests separately.
- **Local backups share a single point of failure.** Documents, backups, and evidence all lived on one computer, so the next step is protected off-device backups.

## Skills demonstrated

SIEM deployment and configuration · File integrity monitoring · Alert triage · Digital evidence handling and chain of custody · SHA-256 integrity verification · Access control with NTFS permissions · Backup and recovery validation · Incident response procedure writing · Test planning and honest reporting of results · NIST CSF 2.0 (Detect, Respond, Recover) · PowerShell · Linux server administration · Virtualization

## Repository contents

```
docs/
  incident-response-procedure.md   7-step response and evidence procedure (original artifact)
  test-results.md                  Test plan, results table, targets, corrective actions
  maintenance-plan.md              Daily to quarterly maintenance checks
  risks.md                         Post-implementation risks and mitigations
scripts/
  Invoke-FimTest.ps1               Runs a test action and records the observation delay
  Save-Evidence.ps1                Copies an alert export to Evidence and records its SHA-256 hash
  Test-EvidenceHash.ps1            Re-checks evidence against its saved hash
  Restore-AndVerify.ps1            Restores a file from backup and verifies the hash
config/
  syscheck-snippet.xml             FIM directory entry added to the agent's ossec.conf
images/
  network-diagram.png / .svg       Lab architecture
screenshots/                       Redacted lab evidence
```

## Limitations and next steps

- Single endpoint, single folder, sample files only; a real deployment needs broader scope and tuning.
- Alert review, evidence export, and recovery were manual. Next: email or Slack alerting and Wazuh active response.
- Folder-level access testing for the Evidence folder is still planned.
- Repeat the full nine-action evaluation against the original timing target.

## References

- Wazuh documentation: [File integrity monitoring](https://documentation.wazuh.com/current/user-manual/capabilities/file-integrity/index.html), [Quickstart](https://documentation.wazuh.com/current/quickstart.html)
- NIST, [Cybersecurity Framework 2.0](https://doi.org/10.6028/NIST.CSWP.29)
- NIST, [SP 800-61 Rev. 3: Incident Response Recommendations](https://doi.org/10.6028/NIST.SP.800-61r3)
- Microsoft Learn: [Get-FileHash](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/get-filehash), [icacls](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/icacls)

---

*Built as part of my M.S. in Cybersecurity and Information Assurance capstone at WGU. All testing used sample files in an isolated lab.*
