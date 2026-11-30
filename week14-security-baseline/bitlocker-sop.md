

# BitLocker SOP



#### Enforcement

BitLocker can be managed through an Intune disk encryption policy. For this lab, I reviewed the instructor-provided ACME-BitLocker-Review policy.

The policy requires device encryption and uses XTS-AES 256-bit encryption for the operating system drive and fixed data drives. The policy also requires a TPM and does not allow BitLocker without a compatible TPM.

The policy was assigned to the ACME-Autopilot group. The instructor evidence showed that this group had 0 devices and 0 users, so the evidence does not prove that the policy was actually applied to one of the lab devices.

If I was troubleshooting this in a live Intune environment, I would first check that the device was assigned to the correct group and then check the policy status and device sync.

#### 

#### Recovery Key Backup Path

BitLocker recovery information can be accessed in Intune by going to:

Intune → Devices → All devices → select the device → Recovery keys

The instructor evidence included the Recovery keys page, but no real recovery key was shown or exported.

A real BitLocker recovery key should never be included in screenshots, documentation, support notes, or GitHub. If I needed to show where a recovery key would appear in documentation, I would use:

\[RECOVERY-KEY-REDACTED]

The BitLocker policy also included settings for storing recovery information. However, the evidence provided for this lab does not prove that a recovery key was successfully backed up for one of the lab devices.

#### 

#### Authorization

Only authorized ACME IT or security staff should be able to retrieve a BitLocker recovery key.

Before viewing a recovery key, I would make sure there was a valid support reason for the request and verify that the correct device was being recovered. I would also make sure any required approval was received before accessing the recovery key.

Recovery keys should only be viewed when they are actually needed because they can be used to unlock an encrypted device.

#### 

#### Ticket Documentation

If a BitLocker recovery key is retrieved or used, I would document the recovery action in the support ticket.

I would record:



\- The affected device

\- Why the recovery key was needed

\- Who requested the recovery

\- Who approved the request

\- The date and time of the recovery

\- Whether the recovery was successful

\- Any follow-up action that was completed

I would never put the actual BitLocker recovery key in the ticket. If I needed to reference it in documentation, I would use \[RECOVERY-KEY-REDACTED].

After the recovery, I would verify that BitLocker protection was working correctly again and check the device in Intune to make sure it was reporting the expected status.

For this lab, I cannot say that BitLocker encryption or recovery-key backup was successfully completed on the lab devices because the instructor evidence did not show a device receiving the reviewed policy



