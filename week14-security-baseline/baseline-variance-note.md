

# Baseline Variance Note



#### Evidence Reviewed

For this lab, I used the instructor-provided Intune screenshots and endpoint evidence because I do not have access to a live Intune tenant. I compared the ACME-Firewall-Baseline policy with the provided Defender and Windows Firewall results.



#### Defender Status

The Defender evidence showed:



\- AntivirusEnabled: True

\- RealTimeProtectionEnabled: True

\- AMRunningMode: Normal

\- AntivirusSignatureAge: 0

\- QuickScanAge: 1

\- QuickScanOverdue: False

These results showed that Microsoft Defender Antivirus and real-time protection were enabled when the evidence was captured. I did not find a Defender variance in the local evidence provided.



#### Firewall Policy

The Intune policy reviewed was ACME-Firewall-Baseline, assigned to the ACME-Pilot-Devices group.

The policy requires the Domain, Private, and Public firewall profiles to be enabled. It also sets the default inbound action to Block, default outbound action to Allow, and enables logging of dropped packets.



#### Initial Firewall Variance

The earlier firewall evidence showed that all three firewall profiles were enabled, which matched the policy.

However, the same evidence showed DefaultInboundAction as NotConfigured and LogBlocked as False. These values did not directly match the saved Intune policy.

This showed a difference between the local firewall state and the policy settings at the time of the earlier capture.



#### Later Verification

Later evidence using Get-NetFirewallProfile -PolicyStore ActiveStore showed:



\- Domain: Enabled True, Inbound Block, Outbound Allow, LogBlocked True

\- Private: Enabled True, Inbound Block, Outbound Allow, LogBlocked True

\- Public: Enabled True, Inbound Block, Outbound Allow, LogBlocked True

These values match the main firewall settings shown in the ACME-Firewall-Baseline policy.

The later Intune monitoring evidence also showed one successful device result for CVNP1601\_SWOS with no errors or conflicts.



#### Conclusion

The earlier firewall evidence showed a variance between the local settings and the Intune policy. The later ActiveStore evidence showed that the Domain, Private, and Public profiles matched the policy settings for enabled state, inbound action, outbound action, and dropped-packet logging.

Microsoft Defender Antivirus and real-time protection were also enabled in the provided evidence.

Based on the later evidence, I did not find an unresolved firewall variance for the settings I reviewed. The earlier difference is still documented because it shows why checking both the policy settings and the current device state is important.



