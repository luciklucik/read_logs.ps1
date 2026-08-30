#Write-Host "Введите путь к файлу: "
$filePath = Read-Host "Путь к файлу"

if (Test-Path $filePath)
   {
    Write-Host "Вывод всего файла ${filePath}:" -ForegroundColor Green
    Get-Content -Path $filePath
    Write-Host "Вывод добавленных строк после открытия файла ${filePath}:" -ForegroundColor Green
    Get-Content -Path $filePath -Wait -Tail 0
   }
 else
  {
   Write-Host "Ошибка: файл $filePath не существует." -ForegroundColor Red
  }

# Держит окно открытым, пока не нажмёте Enter
#Read-Host "Нажмите Enter, чтобы закрыть окно"
