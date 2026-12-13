# Post-Implementation Risks

Likelihood and impact are estimates based on the lab setup and testing.

| Risk | Likelihood | Impact | Mitigation |
| --- | --- | --- | --- |
| Too many alerts or wrong decisions | High | Medium | Compare alerts with an approved-change record; tune monitoring |
| Recording mistakes during testing | High | Medium | Practice commands, save results immediately, label retests separately |
| Computer or disk failure | Medium | High | Keep protected backups off the lab computer; test recovery regularly |
| Misuse of administrator access | Medium | High | Limit admin accounts; keep protected separate copies of evidence |
| Monitoring interruption | Medium | High | Check agent and services daily; test alerts after restarts |
| Limited computer resources | Medium | Medium | Monitor memory, CPU, and storage on the server VM |
| Expansion without further checks | High | High | Review security settings, support, and capacity before scaling up |
