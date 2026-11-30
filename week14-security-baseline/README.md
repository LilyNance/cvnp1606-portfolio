

# Week 14 – Endpoint Security at Scale



#### Scenario Summary

This week focused on endpoint security and checking whether managed devices match the security settings expected by the organization. The goal was to review an endpoint security policy, check Microsoft Defender and Windows Firewall status, document any differences between the local settings and policy settings, and review how BitLocker encryption and recovery keys should be managed.

Because I do not have access to a live Intune tenant for this lab, I used the instructor-provided Intune screenshots and endpoint evidence supplied with the assignment. The evidence included firewall policy settings, policy assignments, Defender status, Windows Firewall status, BitLocker settings, disk encryption assignments, and recovery key information.

For this lab, I reviewed the ACME-Firewall-Baseline policy and compared the saved policy settings with the provided local endpoint evidence. I also reviewed the ACME-BitLocker-Review policy and documented how BitLocker enforcement and recovery-key handling should work.



#### Tools Used



\- Microsoft Intune Admin Center (instructor-provided screenshots)

\- Microsoft Defender Antivirus

\- Windows Defender Firewall

\- PowerShell

\- BitLocker

\- VMware

\- Windows File Explorer

\- GitHub

\- Visual Studio Code



#### Steps Completed



\- Restored the VM to the W01\_CleanBaseline snapshot.

\- Verified that the desktop loaded successfully after startup.

\- Reviewed the instructor-provided endpoint security evidence.

\- Reviewed the ACME-Firewall-Baseline policy settings.

\- Reviewed the firewall policy assignment to ACME-Pilot-Devices.

\- Reviewed the supplied Microsoft Defender PowerShell output.

\- Reviewed the supplied Windows Firewall PowerShell output.

\- Compared the local firewall state with the saved Intune firewall policy.

\- Reviewed the later ActiveStore firewall evidence.

\- Documented the firewall findings in baseline-variance-note.md.

\- Reviewed the ACME-BitLocker-Review policy.

\- Reviewed the BitLocker recovery-key path and assignment evidence.

\- Created a BitLocker SOP.

\- Reviewed the submission for sensitive information.



#### Endpoint Security Policy Summary

The endpoint security policy I reviewed was ACME-Firewall-Baseline. This was a Windows Firewall policy assigned to the ACME-Pilot-Devices group.

The policy enabled the Domain, Private, and Public Windows Firewall profiles. It also configured the default inbound action as Block, default outbound action as Allow, and enabled logging of dropped packets.

The instructor evidence included an earlier policy capture showing zero device results. Later monitoring evidence showed one successful result for CVNP1601\_SWOS with no errors or conflicts.



#### Defender and Firewall Findings

The supplied Defender evidence showed:



\- AntivirusEnabled: True

\- RealTimeProtectionEnabled: True

\- AMRunningMode: Normal

\- AntivirusSignatureAge: 0

\- QuickScanAge: 1

\- QuickScanOverdue: False

These results showed that Microsoft Defender Antivirus and real-time protection were enabled when the evidence was captured.

The earlier Windows Firewall evidence showed that the Domain, Private, and Public profiles were enabled. However, DefaultInboundAction was shown as NotConfigured and LogBlocked was False at the time of that capture.

Later evidence using Get-NetFirewallProfile -PolicyStore ActiveStore showed:



\- Domain: Enabled True, Inbound Block, Outbound Allow, LogBlocked True

\- Private: Enabled True, Inbound Block, Outbound Allow, LogBlocked True

\- Public: Enabled True, Inbound Block, Outbound Allow, LogBlocked True

The later values matched the main settings in the ACME-Firewall-Baseline policy. The earlier difference and later verification are documented in baseline-variance-note.md.



##### BitLocker Findings

The instructor-provided ACME-BitLocker-Review policy required device encryption. The operating system and fixed data drives were configured to use XTS-AES 256-bit encryption.

The policy also required a TPM and did not allow BitLocker without a compatible TPM. Recovery settings included a requirement for a 48-digit recovery password.

The policy was assigned to the ACME-Autopilot group, but the evidence showed that the group contained 0 devices and 0 users. Because of this, the policy evidence does not prove that the reviewed BitLocker policy was applied to one of the lab devices.

The provided local BitLocker evidence showed the C: drive as FullyDecrypted with ProtectionStatus Off and EncryptionMethod None.

The Recovery keys evidence showed that no BitLocker recovery key was found for the device. No real recovery key was displayed or exported.

Any recovery key used in documentation should be replaced with \[RECOVERY-KEY-REDACTED].

#### 

#### Evidence Collected



##### Personal Lab Evidence



\- Screenshot showing the W01\_CleanBaseline snapshot selected

\- Screenshot of the desktop after boot



#### Instructor-Provided Evidence



\- Microsoft Defender status evidence

\- Windows Firewall status evidence

\- Windows Firewall ActiveStore evidence

\- ACME-Firewall-Baseline policy settings

\- ACME-Firewall-Baseline assignment evidence

\- Firewall policy device status and monitoring evidence

\- ACME-BitLocker-Review policy settings

\- BitLocker assignment evidence

\- BitLocker startup configuration evidence

\- BitLocker recovery configuration evidence

\- Recovery keys blade evidence

\- Local BitLocker status evidence

The instructor-provided evidence was used instead of a live Intune tenant and was reviewed to compare the endpoint security settings with the intended Intune policy configuration.



#### Troubleshooting Narrative



###### 1\. What went wrong, or what could realistically have gone wrong?

The earlier firewall evidence showed that the local settings did not fully match the saved Intune policy. The firewall profiles were enabled, but the default inbound action was NotConfigured and dropped-packet logging was False.

###### 2\. What evidence did you check first?

I first reviewed the instructor-provided Intune firewall policy and its assignment settings. I then compared those settings with the provided firewall and Defender PowerShell evidence.

###### 3\. What did you try?

I compared the local firewall values with the settings in the ACME-Firewall-Baseline policy. I also reviewed the later ActiveStore firewall evidence to see whether the current firewall settings matched the policy.

###### 4\. What fixed it, or what would you try next?

The evidence does not show exactly what caused the earlier difference. However, the later ActiveStore evidence showed that the firewall settings matched the policy. If the problem continued in a live environment, I would check the policy assignment, device sync status, and whether another policy or local setting was causing a conflict.

###### 5\. How did you verify the result?

I verified the later firewall state by comparing the ActiveStore results with the saved Intune policy. The Domain, Private, and Public profiles were enabled, the inbound action was Block, the outbound action was Allow, and dropped-packet logging was True.

The later Intune evidence also showed one successful device result for CVNP1601\_SWOS.

###### 6\. What was the security or compliance impact of the issue or fix?

Security settings that do not match the expected policy can create a compliance problem because the organization cannot be sure that every endpoint has the expected protection. Comparing the local state with the policy helps find these differences and gives IT better evidence for a security audit.



##### Portfolio Card

###### What I Can Do Now

I can review endpoint security policies in Microsoft Intune, compare Defender and Windows Firewall status with policy settings, document security baseline findings, and help protect BitLocker recovery information during an endpoint security audit.



###### Files Included



\- README.md

\- baseline-variance-note.md

\- bitlocker-sop.md

\- redaction-checklist.md

\- ai-disclosure.md

\- evidence-report.txt

\- Screenshots folder

\- Instructor Evidence folder



