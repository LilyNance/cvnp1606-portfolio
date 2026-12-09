

## Final ACME Audit



#### Scenario Summary

Nexus Support Services was responsible for supporting and managing ACME's endpoints throughout this course. For the final audit, I was asked to show that the endpoints were secure, supportable, documented, and recoverable. This audit package brings together my health-report script, troubleshooting evidence, security work, cloud management work, and documentation from across the semester.



#### Tools Used Across the Course

Some of the main tools and commands I used during this course were:



\- PowerShell

\- Get-LocalUser

\- Get-LocalGroupMember

\- Get-MpComputerStatus

\- Get-NetFirewallProfile

\- Get-WinEvent

\- Get-ComputerInfo

\- Get-PnpDevice

\- Test-NetConnection

\- Resolve-DnsName

\- ipconfig

\- manage-bde

\- dsregcmd

\- Event Viewer

\- Device Manager

\- Task Manager

\- Resource Monitor

\- Windows Defender

\- Windows Firewall

\- BitLocker

\- Microsoft Intune admin center

\- Microsoft Entra ID

\- Windows Autopilot

\- Intune compliance policies

\- Conditional Access

\- Settings Catalog

\- Windows Update for Business

\- GitHub



#### Three Things I Got Right



##### 1\. I learned to use evidence instead of guessing.

One thing I got better at was checking the actual evidence before deciding what caused a problem. In Week 8, I used Get-WinEvent and found Event IDs 41 and 6008 during my root-cause analysis. That gave me real evidence of unexpected shutdowns instead of just assuming what happened.



##### 2\. I got better at verifying my work before saying a problem was fixed.

In Week 9, Device Manager showed Code 28 on an audio device because the driver was missing. I updated the driver and then went back into Device Manager to make sure the warning was gone and the device was working. I also documented a rollback plan instead of stopping as soon as the driver installed.



#### 3\. I learned that policy settings and the actual endpoint state both need to be checked.



In Week 14, I compared the firewall policy evidence with the actual endpoint settings. I used Get-NetFirewallProfile with the ActiveStore to verify the current firewall state. This helped me understand why I should verify what is actually happening on the endpoint instead of assuming a policy was applied correctly.



#### One Thing I Would Do Differently

One thing I would do differently is organize and verify my evidence earlier instead of waiting until the end of an assignment. During the semester, I sometimes had to go back through screenshots and files to make sure I had everything required. Now I would create the evidence folders first, use clear filenames as I work, and check each requirement before moving to the next part. That would make the final review easier and help prevent missing evidence.



#### What I Can Do Now

I now have experience with Windows support, PowerShell, networking, security, Intune, and endpoint management, along with a portfolio that shows how I troubleshoot problems, verify my work, and document the results.



