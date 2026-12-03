

# Patch Strategy Memo

### Ring Rationale

For ACME, I would use a pilot ring before the production ring so updates can be tested on a smaller group of devices first. The instructor evidence shows the pilot ring is ACME-Ring-1-Pilot and is assigned to ACME-Pilot-Devices. This gives ACME a chance to catch update problems before the same update reaches the production devices. If an update causes failures or other problems in the pilot group, the production rollout can be paused while the problem is investigated.



#### Deferral Value Choices

Based on the instructor-provided Intune evidence, the pilot ring uses a 0-day quality update deferral and a 7-day feature update deferral. It also has a 2-day quality update deadline, 7-day feature update deadline, and 1-day grace period.

The production ring, ACME-Ring-2-Standard, uses a 7-day quality update deferral and a 30-day feature update deferral. It has a 3-day quality update deadline, 14-day feature update deadline, and 2-day grace period. The production ring includes ACME-Standard and excludes ACME-Pilot-Devices.

I think these values make sense because the pilot devices receive updates earlier, giving ACME time to see if there are problems before the updates reach production. Production has longer deferrals because an update problem affecting the whole branch fleet could cause a much bigger disruption.



#### Monitoring Strategy

After the pilot ring receives an update, I would review the Windows update reports shown in the instructor evidence before allowing the rollout to continue. I would look at the update versions on the devices and check for devices that are behind or showing problems.

The supplied quality update evidence shows two devices. CVNP1601\_SWOS is on 2026-10 B, while CVNP1606-LAB is still on 2026-08 B. This tells me the devices are not currently on the same quality update level. The provided evidence does not specifically show a Failed status or an error code for CVNP1606-LAB, so I would investigate that device instead of assuming the update failed.



#### Continuity and Recovery Proof



#### Rollback Path

If the pilot devices start having problems after an update, I would stop the rollout from moving forward to production while the problem is investigated. If necessary, the update ring can be paused so additional production devices do not receive the update. The problem update could then be investigated and the appropriate recovery action taken before continuing the rollout.



#### Monitoring Signal

My main monitoring signal would be the Windows update reporting evidence. I would watch for devices that are behind on quality updates, failed updates or error information when it is available, and problems that appear after the pilot devices receive the update. The instructor evidence already shows one device on 2026-10 B and another on 2026-08 B, so the older device should be investigated before assuming the rollout is completely healthy.



#### Escalation Trigger

I would pause the rollout if 10% or more of the pilot devices show update failures, or if an update causes a serious problem with an important application or device function. At that point, I would escalate the issue to Maya before making changes to the production rollout. If the evidence shows that the problem is caused by a Microsoft update regression and is affecting devices broadly, I would escalate the issue to Microsoft support.



#### Conclusion

Using separate pilot and production rings gives ACME a safer way to manage Windows updates. The shorter pilot deferrals allow problems to show up first on a limited group, while the longer production deferrals give IT time to review the results. Based on the instructor evidence, I would investigate the device that is still on the older quality update before treating the rollout as fully healthy.



