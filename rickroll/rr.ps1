# Rickroll prank - 25% de chance por execucao
# Agendado pra rodar de hora em hora via schtasks (ver comandos.txt)
if ((Get-Random -Minimum 1 -Maximum 5) -eq 1) {
    $w = New-Object -ComObject WScript.Shell
    1..50 | ForEach-Object { $w.SendKeys([char]175) }   # volume up x50 = maximo
    Start-Process "https://www.youtube.com/watch?v=dQw4w9WgXcQ"
}
