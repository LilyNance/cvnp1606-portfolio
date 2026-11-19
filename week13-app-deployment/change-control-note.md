# Change Control Note

#### What Is Changing

The change is to deploy ACME-Notepad++-ARM64 version 8.9.8.1 as a Win32 application through Microsoft Intune. The application was packaged as an .intunewin file and configured with a detection rule that checks whether the Notepad++ executable exists on the device.



#### Who Is Affected

The initial deployment is being targeted to the ACME-Pilot-Devices group. This allows the deployment to be tested on a small group of devices before rolling it out more broadly.

#### 

#### Pilot Plan

The application will be assigned as Required to the ACME-Pilot-Devices group. During the pilot, installation results will be monitored in Intune and the detection rule will be checked to make sure devices are reporting correctly. If any issues are found, they will be fixed before expanding the deployment to additional devices.



#### What Success Looks Like

The deployment will be considered successful if:



The application installs successfully on pilot devices.

The detection rule passes and correctly identifies the application as installed.

No Company Portal errors are reported.

Intune shows the application as Installed.

Users can open and use Notepad++ normally after installation.



#### Detection Rule

The detection rule checks for the file:



C:\\Program Files\\Notepad++\\notepad++.exe



If the file exists, Intune recognizes the application as installed. This helps prevent unnecessary reinstall attempts and confirms that the deployment completed successfully.



#### Rollback Plan

If problems are discovered during testing, the Required assignment can be removed and replaced with an Uninstall assignment for the pilot group. Device status will be monitored to confirm that the application is removed successfully. Once the issue is identified and fixed, the deployment can be tested again before being pushed to more devices.



#### Business Impact

This deployment helps make sure devices receive the applications they need in a consistent way. It also reduces support tickets caused by missing software and provides a documented process that can be reused for future Intune application deployments.

