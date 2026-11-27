# Group Policy is not applying - checklist

1. **Is the policy linked?** In GPMC the GPO must be linked to the OU (or domain/site) that holds the user or computer, and the link must be enabled.
2. **User vs computer settings.** Computer settings follow the computer object's OU, user settings follow the user's OU (unless loopback is on).
3. **Scope.** Security filtering needs `Read` + `Apply group policy` for the target. Since MS16-072 the computer account needs `Read` even for user policies.
4. **WMI filter** on the GPO? Test its query on the target machine.
5. **Force and read the result** on the client:

```powershell
gpupdate /force
gpresult /r /scope computer
gpresult /h C:\temp\gp.html        # full report: applied, denied, reason
```

6. **Denied?** In the report, "Denied GPOs" names the reason: Security Filtering, WMI Filter, Disabled, Empty.
7. **Replication.** Same GPO version on every DC? `Get-GPO -Name "X"` and compare, or `dcdiag /test:sysvolcheck /test:netlogons`.
8. **DNS and time.** The client must find a DC by DNS; clock skew above 5 minutes breaks Kerberos.
9. **Event log.** Event Viewer > Applications and Services Logs > Microsoft > Windows > GroupPolicy > Operational.
10. **Precedence.** Order: Local, Site, Domain, OU (last wins); Enforced and Block Inheritance change this.

Free printable PDF version: https://learnitlessons.com/go/free-gpo?s=github
