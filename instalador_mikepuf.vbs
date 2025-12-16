' Script de Instalación Silenciosa desde USB
Option Explicit
Dim objFSO, objShell, usbPath, desktopPath, targetFolder, sourceFolder

Set objFSO = CreateObject("Scripting.FileSystemObject")
Set objShell = CreateObject("WScript.Shell")

' 1. Obtener la ruta de la carpeta "data" en la USB
' (Asume que "data" está al lado de este script)
usbPath = objFSO.GetParentFolderName(WScript.ScriptFullName)
sourceFolder = usbPath & "\data"

' 2. Obtener la ruta del Escritorio del computador actual
desktopPath = objShell.SpecialFolders("Desktop")
' Definir la ruta final: Escritorio\nuevo\tortuga
targetFolder = desktopPath & "\nuevo\tortuga"

' 3. Crear la estructura de carpetas en el Escritorio si no existe
If Not objFSO.FolderExists(desktopPath & "\nuevo") Then
    objFSO.CreateFolder(desktopPath & "\nuevo")
End If

' 4. Copiar los archivos de la USB al Computador
' El "True" al final permite sobrescribir si ya existen
On Error Resume Next ' Evitar errores si la carpeta ya existe
objFSO.CopyFolder sourceFolder, targetFolder, True
On Error GoTo 0

' 5. Ejecutar la broma desde el computador (NO desde la USB)
' Esto permite quitar la USB después
Dim launcherPath
launcherPath = targetFolder & "\Iniciar.vbs"

If objFSO.FileExists(launcherPath) Then
    ' Ejecutar de forma invisible
    objShell.Run """" & launcherPath & """", 0, False
Else
    MsgBox "Error: No se pudo completar la copia.", 16, "Error de Sistema"
End If