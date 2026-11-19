# App Deployment Worksheet

## App Name and Version

App Name: ACME-Notepad++-ARM64



Version: 8.9.8.1



### Source Type

This application is a Win32 application packaged as an .intunewin file. The package was created using the Microsoft Win32 Content Prep Tool (IntuneWinAppUtil) before being uploaded to Intune. The uploaded package file was npp.8.9.8.1.Installer.arm64.intunewin.



#### Silent Install Switch

Install command:



npp.8.9.8.1.Installer.arm64.exe /S



The /S switch performs a silent installation so the app can install without requiring user interaction. The application is configured to install in System context.



#### Detection Rule Type and Logic

Detection Rule Type: File



Path:



C:\\Program Files\\Notepad++



File:



notepad++.exe



Detection Method:



File or folder exists



Intune checks whether the file notepad++.exe exists in the Notepad++ installation folder. If the file is found, Intune considers the application successfully installed. This helps prevent unnecessary reinstalls and allows Intune to report the correct installation status.



#### Target Group Name

ACME-Pilot-Devices



The application was assigned to a pilot group first so the deployment could be tested before a wider rollout.



#### Assignment Type

Required



The deployment was configured as a Required assignment. This means Intune automatically installs the application on devices in the target group without requiring the user to open Company Portal or start the installation manually. This approach helps ensure that all devices receive the required software consistently.



#### What Happens if the Detection Rule Fails

If the detection rule does not match, Intune assumes the application is not installed even if the install completed successfully. When this happens, Intune may continue attempting to reinstall the application at future check-ins because it cannot verify that the app already exists on the device.



Incorrect detection rules are a common cause of deployment problems and repeated installation attempts. For example, if the detection rule points to the wrong file path, wrong file name, or wrong application version, Intune may keep trying to install the application even though it is already present. This is why the detection rule must accurately match the application's actual install location.



In this deployment, the detection rule checks for the existence of notepad++.exe in the Notepad++ installation folder. Local verification confirmed that the file existed after deployment and that version 8.9.8.1 was successfully installed.

