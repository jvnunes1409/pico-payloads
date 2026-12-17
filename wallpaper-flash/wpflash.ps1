# WallFlash prank - a cada 2 min (via agendamento) troca o papel de parede
# por 5s pra uma imagem aleatoria da pasta e restaura o original.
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
    $pick = ($imgs | Get-Random).FullName
    [WP]::SystemParametersInfo(0x0014, 0, $pick, 0x03)   # troca
    Start-Sleep -Seconds 5
    [WP]::SystemParametersInfo(0x0014, 0, $orig, 0x03)   # restaura
}
