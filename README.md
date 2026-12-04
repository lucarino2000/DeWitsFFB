# DeWit's Force Feedback

![DeWit](DeWit.png)

This is a customized version of the classic iRacing force-feedback application. It includes configurable gear-change and shift-RPM wheel vibrations.

Download the [compiled installer](Installer/DeWitsAIRA-Setup-1.13.610.1439.exe).

The application does not check for or install updates automatically. To install a build, publish the app and compile `InstallScript.iss` with Inno Setup.

## Build

On Windows with the .NET 8 SDK:

```powershell
dotnet publish DeWitsAIRA.csproj -c Release -o bin\publish\DeWitsAIRA
```

Then open `InstallScript.iss` with the Inno Setup Compiler to create the installer. The installer uses a separate application ID from the original application and does not replace it.

This project is based on the original work by Marvin Herbold; see [LICENSE](LICENSE) for the applicable license and copyright notices.
