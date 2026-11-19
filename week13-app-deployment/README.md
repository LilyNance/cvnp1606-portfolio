# Week 13 – Intune Application Lifecycle



## Scenario Summary

This week focused on application deployment and management with Microsoft Intune. The goal was to review a Win32 application deployment, examine assignment settings, verify detection rules, and document the deployment process. The scenario involved investigating inconsistent software deployments across managed devices and looking at how Intune can be used to deploy and verify applications correctly.



Because I did not have access to a live Intune tenant for this lab, I used the instructor-provided evidence package and screenshots that were supplied with the assignment. These screenshots included application properties, deployment settings, detection rules, assignments, packaging evidence, deployment status information, and Microsoft 365 Apps configuration settings. Using the instructor-provided evidence allowed me to analyze a realistic Intune deployment and complete the required documentation tasks while following the assignment requirements.



For this lab, I reviewed the deployment of ACME-Notepad++-ARM64 version 8.9.8.1. I examined the application properties, installation settings, assignment configuration, requirements, detection rule, deployment status, and Microsoft 365 Apps update channel options.



### Tools Used

Microsoft Intune Admin Center (instructor-provided screenshots)

Microsoft Win32 Content Prep Tool (IntuneWinAppUtil)

Microsoft 365 Apps Configuration Wizard

PowerShell

Windows File Explorer

GitHub

Visual Studio Code

### Steps Completed

Restored the VM to the W01\_CleanBaseline snapshot.

Verified the desktop loaded successfully after startup.

Reviewed the instructor-provided evidence package.

Examined the ACME-Notepad++-ARM64 Win32 application configuration.

Reviewed the Program settings, installation command, and install behavior.

Reviewed the application requirements.

Examined the file-based detection rule.

Reviewed the assignment configuration and target group.

Reviewed deployment status and installation results.

Reviewed Microsoft 365 Apps deployment settings and update channel choices.

Completed the application deployment worksheet.

Created a change-control note documenting the deployment plan.

Completed the Microsoft 365 Apps configuration summary.

Collected screenshots and supporting evidence.

Application Summary

The application reviewed in this lab was ACME-Notepad++-ARM64 version 8.9.8.1. The application was packaged as a Win32 application using the Microsoft Win32 Content Prep Tool and uploaded as an .intunewin package.



The install command used was:



npp.8.9.8.1.Installer.arm64.exe /S

The deployment was configured as a Required assignment targeting the ACME-Pilot-Devices group. A file-based detection rule was configured to verify that the application had been successfully installed.



The detection rule checked for:



C:\\Program Files\\Notepad++\\notepad++.exe

If the file exists, Intune recognizes the application as installed.



### Evidence Collected

#### Personal Lab Evidence

Screenshot showing the W01\_CleanBaseline snapshot selected

Screenshot of the desktop after boot



#### Instructor-Provided Evidence

Application Overview screenshot

Program Configuration screenshot

Detection Rules screenshot

Requirements screenshot

Assignments screenshot

Device Install Status screenshot

Microsoft 365 Apps Configuration Wizard screenshots

Monthly Enterprise Channel configuration screenshot

Win32 packaging evidence

Package provenance evidence

Deployment verification evidence

Local application verification evidence

The instructor-provided screenshots were used instead of a live Intune tenant and were reviewed to document the deployment configuration, assignment settings, detection rules, installation status, and Microsoft 365 Apps configuration.



#### Troubleshooting Narrative

**1. What went wrong, or what could realistically have gone wrong?**

A realistic issue would be an incorrect detection rule. If the detection rule points to the wrong file path, version, or application location, Intune may think the application is not installed even when it actually is. This can cause repeated installation attempts and inaccurate reporting.



**2. What evidence did you check first?**

I first reviewed the instructor-provided screenshots showing the application configuration, assignment settings, detection rule, and deployment status. I also reviewed the local verification evidence to confirm that the Notepad++ executable existed in the expected folder.



**3. What did you try?**

I compared the configured detection rule with the expected installation location. I also reviewed the assignment settings and deployment status to make sure the application was assigned correctly and reported as installed.



**4. What fixed it, or what would you try next?**

The next step would be making sure the detection rule matches the actual application installation location. If the problem continued, I would review Intune Management Extension logs, verify assignment settings, and confirm the deployment requirements were being met.



**5. How did you verify the result?**

I verified the result by reviewing the deployment status evidence and confirming that Notepad++ was detected in the expected installation folder. The deployment status showed the application as installed, which confirmed that the detection rule was working correctly.



**6. What was the support or deployment impact of the issue or fix?**

A correct detection rule helps prevent unnecessary reinstall attempts and reduces support tickets related to missing applications. It also improves deployment reporting and helps ensure users receive the applications they need.



### Portfolio Card

#### What I Can Do Now

I can review Win32 application deployments in Microsoft Intune, verify detection rules and assignments, document deployment plans using change-control procedures, and help make sure applications are deployed consistently across managed business devices.



Files Included

README.md

app-deployment-worksheet.md

m365-apps-config-summary.md

change-control-note.md

ai-disclosure.md

evidence-report.txt

Screenshots folder

Instructor Evidence folder

