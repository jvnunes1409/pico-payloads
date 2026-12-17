# WallFlash prank - a cada 120 min, com 50% de chance: mostra a area de trabalho
# (Win+D nativo), troca o papel de parede por 3s por uma imagem aleatoria,
# restaura o original (de orig.txt) e devolve as janelas (Win+D de novo).
# Imagens em %APPDATA%\wpflash\. O orig.txt e gravado na instalacao.
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class WP {
  [DllImport("user32.dll", CharSet=CharSet.Auto)] public static extern int SystemParametersInfo(int a,int b,string c,int d);
  [DllImport("user32.dll")] public static extern void keybd_event(byte vk, byte scan, uint flags, IntPtr extra);
}
"@

function Show-Desktop {
    [WP]::keybd_event(0x5B,0,0,[IntPtr]::Zero); [WP]::keybd_event(0x44,0,0,[IntPtr]::Zero)
    [WP]::keybd_event(0x44,0,2,[IntPtr]::Zero); [WP]::keybd_event(0x5B,0,2,[IntPtr]::Zero)
}

if ((Get-Random -Minimum 1 -Maximum 3) -eq 1) {   # 50% de chance
    $orig = (Get-Content "$env:APPDATA\wpflash\orig.txt" -Raw -ErrorAction SilentlyContinue)
    if ($orig) { $orig = $orig.Trim() }
    if (-not $orig) { $orig = (Get-ItemProperty 'HKCU:\Control Panel\Desktop' -Name WallPaper).WallPaper }
    $imgs = Get-ChildItem "$env:APPDATA\wpflash\*" -Include *.jpg,*.jpeg,*.png,*.bmp
    if ($imgs) {
        $pick = ($imgs | Get-Random).FullName
        Show-Desktop                                        # mostra a area de trabalho (Win+D)
        Start-Sleep -Milliseconds 300
        [WP]::SystemParametersInfo(0x0014, 0, $pick, 0x03)  # troca o papel de parede
        Start-Sleep -Seconds 3
        [WP]::SystemParametersInfo(0x0014, 0, $orig, 0x03)  # restaura o original
        Show-Desktop                                        # devolve as janelas (Win+D de novo)
    }
}
