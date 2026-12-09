

## Portfolio Defense Notes



#### 1\. Walk me through the most complex ticket you resolved this semester.

I would probably pick my Week 8 root-cause analysis. The computer had unexpected shutdowns, so I used Get-WinEvent and looked through event-export.txt instead of trying to guess the cause. I found Event IDs 41 and 6008 showing that Windows had not shut down cleanly. That gave me actual evidence I could use when I wrote the root-cause analysis.



#### 2\. What is the difference between endpoint security policies and security baselines in Intune?

I think of a security baseline as the bigger standard security setup for the device. Endpoint security policies are more focused on individual areas like antivirus, firewall, BitLocker, and attack surface reduction. During Week 14, I compared the firewall policy evidence with the endpoint and used Get-NetFirewallProfile with the ActiveStore to see what was actually being applied.



#### 3\. How would you prove to an auditor that a managed device is compliant?

I would show the auditor evidence instead of just saying the device is compliant. I would show the Intune compliance information and compare that with information from the endpoint. I have used dsregcmd /status for join and enrollment information and manage-bde -status C: for BitLocker. That gives the auditor evidence from both sides instead of relying on only one screen.



#### 4\. Describe a time you had to choose between fixing something quickly and doing it correctly.

My Week 9 audio-driver ticket is a good example. Device Manager showed Code 28, so I updated the driver using Search automatically for drivers. I did not close the ticket as soon as the installation finished. I reopened Device Manager, made sure the warning was gone, confirmed the device was working, and documented what I would do if I had to roll the change back.



#### 5\. What would you do in the first 30 days of a help desk role at an MSP?

I would spend the first month learning the clients and the MSP's process. I would want to know the ticket rules, escalation process, security requirements, and what normal looks like before changing things. I would use the same habits I practiced in this course: get evidence first, make the smallest change needed, verify the result, and document what happened. If I need to escalate something, I would make sure the next technician has enough evidence to continue without repeating everything



