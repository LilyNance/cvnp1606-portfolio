

# Week 15 - Cloud Updates, Remote Actions, and Reporting

## Scenario Summary

For Week 15, I worked on an update management plan for ACME branch devices. The goal was to use a pilot and production update ring strategy so updates can be tested on a smaller group before they reach the rest of the devices.

For this lab, I used the instructor-provided Intune screenshots and reports instead of a live Intune tenant.



#### Tools



\- Microsoft Intune instructor-provided evidence

\- Windows Update reports

\- PowerShell

\- GitHub

\- collect-evidence.ps1



#### Update Ring Strategy

The instructor evidence shows two update rings.



#### Pilot Ring - ACME-Ring-1-Pilot



\- Quality update deferral: 0 days

\- Feature update deferral: 7 days

\- Quality update deadline: 2 days

\- Feature update deadline: 7 days

\- Grace period: 1 day

\- Assigned group: ACME-Pilot-Devices



#### Production Ring - ACME-Ring-2-Standard



\- Quality update deferral: 7 days

\- Feature update deferral: 30 days

\- Quality update deadline: 3 days

\- Feature update deadline: 14 days

\- Grace period: 2 days

\- Included group: ACME-Standard

\- ACME-Pilot-Devices is excluded

The pilot ring gets updates earlier so problems can be caught on a smaller number of devices first. The production ring has longer deferrals, which gives ACME time to review the pilot results before the update reaches more devices.



#### Steps Completed



1\. Reviewed the instructor-provided pilot and production update ring evidence.

2\. Compared the deferral, deadline, grace period, and assignment settings.

3\. Reviewed the provided Windows update reports.

4\. Reviewed the remote actions shown in the instructor evidence.

5\. Reviewed the Delivery Optimization evidence.

6\. Documented the pilot-to-production patch strategy.

7\. Created a remote actions checklist with authorization requirements.

8\. Reviewed the rollout health evidence and identified a device that needs more investigation.

9\. Organized the evidence and documentation for my GitHub portfolio.



#### Rollout Health

The provided quality update evidence shows two managed devices.



\- CVNP1601\_SWOS is on quality update 2026-10 B.

\- CVNP1606-LAB is on quality update 2026-08 B.

The evidence does not show a confirmed Failed status or an error code for CVNP1606-LAB, so I did not assume the device failed. My recommendation is to investigate that device before considering the rollout fully healthy.



#### Continuity and Recovery

If problems show up during the pilot rollout, I would pause the rollout before the update reaches production and investigate the issue. I would use the Windows update reporting evidence to monitor the rollout.

If 10% or more of the pilot devices show update failures, or an important application or device function has a serious problem after the update, I would stop the rollout and escalate the issue before continuing to production.



#### Evidence

The instructor-provided evidence is stored in:

Screenshots/Instructor Evidence/

The evidence includes:



\- Pilot update ring settings, deadlines, assignments, and monitoring

\- Production update ring settings, deadlines, and assignments

\- Windows quality and feature update reports

\- Device update status

\- Remote device actions

\- Delivery Optimization settings

\- Supporting text and CSV evidence



#### Deliverables



\- patch-strategy-memo.md

\- remote-actions-checklist.md

\- rollout-health-summary.md

\- README.md

\- ai-disclosure.md

\- collect-evidence.ps1

\- evidence-report.txt

\- Screenshots/Instructor Evidence/



#### What I Can Do Now

I can use update ring settings and Windows update reports to plan a safer pilot-to-production rollout, document remote action rules, and identify devices that need more investigation before updates are pushed to more devices.



