# Screenshots

Lab evidence from the test run. Usernames and personal paths are redacted.

| File | Shows |
| --- | --- |
| 01-agent-connected.png | Windows-Lab agent connected before testing |
| 02a-unapproved-change-m1.png | Modification alert for the unapproved change (rule 550, level 7) |
| 02b-approved-change-m2.png | Same rule and level for the approved change |
| 03-recovery-verified.png | Restored files match their backups (`True`) |
| 05-evidence-hash-match.png | Original export and saved copy have identical SHA-256 hashes |
| 06-saved-hash-check.png | Later re-check against the saved hash returns `True` |
| 08-access-denied.png | Standard account denied read access to the exported alert file |
