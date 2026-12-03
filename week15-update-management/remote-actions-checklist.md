

## Remote Actions Checklist

For this checklist, I used the instructor-provided Intune evidence because I do not have access to a live Intune tenant. The screenshots show the remote action options that would be available to an administrator. The authorization levels below are based on the ACME guidelines provided in the Week 15 Lab Help Guide.



#### Sync

What it does: Forces the device to check in with Intune and apply pending policies.

Authorization: Technician

Reversible: Yes / non-destructive

Ticket documentation: Record the device name, the Sync action, date and time it was triggered, why the sync was needed, and the result.



##### Restart

What it does: Restarts the device. This can be used when an update is waiting for a restart or after a policy change.

Authorization: Technician

Reversible: Yes. The device should return to normal operation after restarting.

Ticket documentation: Record the device name, Restart action, date and time, reason for the restart, and the result after the device comes back online.



#### Remote Lock

What it does: Locks the device screen. This could be used if a device is reported lost or stolen.

Authorization: Technician

Reversible: Yes. The user can unlock the device with their normal sign-in method.

Ticket documentation: Record the device name, Remote Lock action, date and time, reason the device was locked, and the reported lost/stolen information or other authorization related to the request.



#### Wipe

What it does: Performs a factory reset and removes data from the device.

Authorization: Manager authorization required

Reversible: No. This is a destructive action and should not be used without authorization.

Ticket documentation: Record the device name, Wipe action, date and time, business reason, who authorized the wipe, and any recovery or backup information that was checked before performing the action.



#### Retire

What it does: Removes company data and management from the device. On a BYOD device, personal data is left in place.

Authorization: Manager authorization required for corporate devices.

Reversible: No. Because the action removes company management and data, it should be treated as an action that requires approval.

Ticket documentation: Record the device name, Retire action, date and time, reason for retiring the device, whether it is corporate or personally owned, and who authorized the action.



#### Fresh Start

What it does: Reinstalls Windows while preserving user data when configured to do so. It can be used when a Windows endpoint is too degraded to fix normally.

Authorization: Manager authorization required before using it on a production device.

Reversible: No. It changes the Windows installation and should not be treated like a simple Sync or Restart.

Ticket documentation: Record the device name, Fresh Start action, date and time, reason for using it, who authorized the action, and any recovery or user-data checks completed before starting.



#### Authorization Summary

For ACME, I would allow a technician to use actions that are safe and can be recovered from easily, such as Sync, Restart, and Remote Lock. Actions that remove data, remove management, or reinstall the operating system require manager authorization. This helps prevent a technician from accidentally performing a destructive action without the right approval.



