![Artboard](https://github.com/leminlimez/Nugget-Mobile/blob/1881fdc2b721fd2675a2909e7fbc24769d11bb53/readme-images/icon.png)

# Nugget (mobile)
Unlock your device's full potential! Should work on all versions iOS 18.0 - 27.3 developer beta 1.

This will not work on iOS 27.3 beta 2 or newer. Please do not make issues about this, it will not be fixed. You will have to use the [pc version of Nugget](https://github.com/leminlimez/Nugget) unless a fix comes in the future.

A `.mobiledevicepairing` file are required in order to use this. Read the [sections](#getting-your-mobiledevicepairing-file) below to see how to get those.

> [!NOTE]
> This uses the worse_query exploit to write to files outside of the intended restore location, like mobilegestalt.

> [!CAUTION]
> I am not responsible if your device bootloops, use this software with caution. Please back up your data before using!

## Getting Your mobiledevicepairing File
To get the pairing file, use the following steps:
1. Download `jitterbugpair` for your system from here: <https://github.com/osy/Jitterbug/releases/latest>
    - **Note:** On mac or linux, you may have to run the terminal command `chmod +x ./jitterbugpair` in the same directory.
2. Run the program by either double clicking it or using terminal/powershell
3. Share the `.mobiledevicepairing` file to your iOS device
4. Open the app and select the pairing file

> [!TIP]
> You should only have to do this once unless you lose the file and delete the app's data.

## Credits
- [ForcequitOS](https://github.com/forcequitOS/) for worse_query/[bad_query](https://github.com/forcequitOS/worse_query)
- frs0n for [GestaltEdit](https://github.com/frs0n/GestaltEdit)
- [pymobiledevice3](https://github.com/doronz88/pymobiledevice3)
- [disfordottie](https://x.com/disfordottie) for some global flag features
- f1shy-dev for the old [AI Enabler](https://gist.github.com/f1shy-dev/23b4a78dc283edd30ae2b2e6429129b5#file-eligibility-plist)
- [SideStore](https://sidestore.io/) for em_proxy and minimuxer
- [libimobiledevice](https://libimobiledevice.org) for the restore library
