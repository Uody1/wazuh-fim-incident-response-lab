# File Integrity Monitoring Incident Response and Evidence Procedure

This procedure covers reviewing unexpected file changes, saving evidence, and restoring affected documents. It applies to the sample files in `C:\WazuhLab\Monitored` on Windows-Lab and the related evidence records.

**Responsibilities:** In the lab, I performed all steps. For business use, these tasks belong to the system administrator, with the business owner's approval for any action that interrupts work.

## Response procedure

1. **Check the alert.** Confirm the Wazuh agent is connected and the dashboard covers the right time period. Record the computer name, file location, type of change, event time, and alert details. If the alert is missing, check the search filters and the connection.
2. **Check whether the change was expected.** Compare the alert with the approved change record. Mark it approved, unapproved, or needs more information. An alert alone does not prove an attack occurred.
3. **Save the evidence.** Assign a case number, download the relevant alert records, and capture a readable screenshot. Record where the evidence came from, when it was collected, and where it was saved. Keep originals unchanged and review copies. Where possible, preserve a changed document before restoring it.
4. **Check the evidence files.** Calculate and save a SHA-256 hash for each retained evidence file. After copying a file, compare hashes to confirm the contents match. If they differ, keep both versions and investigate.
5. **Choose the response.** Identify the affected documents and whether recovery is needed. Get approval before replacing documents or interrupting work. Request technical help if the cause or extent is unclear.
6. **Restore and verify the file.** Restore from the correct backup and compare its hash with the backup's hash. Record the result and any recovery alert Wazuh generates. Investigate any mismatch before calling recovery complete.
7. **Record the outcome.** Document findings, response, recovery result, and remaining actions. Keep original tests separate from retests. Update this procedure when testing shows a better method.

## Evidence record

For each case, record: case number, computer name, file location, approval status, action and observation times, evidence filenames, collection details, SHA-256 hashes, response, and recovery result. Mark missing information as **Not recorded**.

## Applied during testing

- **M1** (unapproved edit) and **D1** (unapproved deletion) both generated the expected alerts. The files were restored from backup and both hash comparisons returned `True`.
- The original alert export and its saved copy had matching SHA-256 hashes, and a later re-check returned `True`.
- The standard account `WazuhTest` was denied read access to the exported alert file.

## Framework alignment

| NIST CSF 2.0 function | Where it appears |
| --- | --- |
| Detect | Wazuh FIM alerts on create, modify, delete |
| Respond | Steps 1–5: triage, evidence, response decision |
| Recover | Steps 6–7: verified restoration and lessons learned |

Steps 3–4 follow the evidence-handling guidance in NIST SP 800-61 Rev. 3.
