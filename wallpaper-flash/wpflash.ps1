# WallFlash prank - a cada 2 min: minimiza tudo, troca o papel de parede por 5s
# por uma imagem aleatoria da pasta, restaura o original e devolve as janelas.
# Coloque suas imagens em %APPDATA%\wpflash\ (jpg / jpeg / png / bmp)
Add-Type @"
using System.Runtime.InteropServices;
public class WP {
    [DllImport("user32.dll", CharSet=CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
"@

$key  = 'HKCU:\Control Panel\Desktop'
$orig = (Get-ItemProperty $key -Name WallPaper).WallPaper
$imgs = Get-ChildItem "$env:APPDATA\wpflash\*" -Include *.jpg,*.jpeg,*.png,*.bmp

if ($imgs) {
    $pick  = ($imgs | Get-Random).FullName
    $shell = New-Object -ComObject Shell.Application
    $shell.MinimizeAll()                                 # revela a area de trabalho
    [WP]::SystemParametersInfo(0x0014, 0, $pick, 0x03)   # troca o papel de parede
    Start-Sleep -Seconds 5
    [WP]::SystemParametersInfo(0x0014, 0, $orig, 0x03)   # restaura o original
    $shell.UndoMinimizeALL()                             # devolve as janelas
}
