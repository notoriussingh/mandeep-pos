Set oWS = WScript.CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
baseDir = fso.GetParentFolderName(WScript.ScriptFullName)
desktopPath = oWS.SpecialFolders("Desktop")
linkPath = desktopPath & "\Mandeep POS.lnk"

Set oLink = oWS.CreateShortcut(linkPath)
oLink.TargetPath = baseDir & "\Start-Mandeep-POS.bat"
oLink.WorkingDirectory = baseDir
oLink.IconLocation = baseDir & "\icon.ico"
oLink.WindowStyle = 7
oLink.Description = "Mandeep Glass & Ply — POS & Stock Suite"
oLink.Save

MsgBox "Desktop shortcut 'Mandeep POS' created successfully!", 64, "Mandeep POS"
