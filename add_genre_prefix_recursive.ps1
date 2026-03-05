# Принудительно устанавливаем кодировки для работы с Юникодом и кириллицей
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$parentDir = Split-Path -Parent $scriptDir

# Используем коды символов (так надежнее для кириллицы и спецзнаков)
$omega = [char]937   # Ω
$arrow = [char]10146 # ➢

# Получаем папки. Параметр -ErrorAction SilentlyContinue делает работу "тихой"
$folders = Get-ChildItem -Path $parentDir -Directory -Recurse -ErrorAction SilentlyContinue | 
           Where-Object { $_.FullName -notlike "$scriptDir*" } |
           Sort-Object { $_.FullName.Length } -Descending

foreach ($folder in $folders) {
    # Ищем файлы, включая скрытые (-Force). Используем расширенный поиск
    $targetFile = Get-ChildItem -Path $folder.FullName -File -Force -ErrorAction SilentlyContinue | 
                  Where-Object { $_.Name.Contains($omega) } | 
                  Select-Object -First 1

    if ($targetFile) {
        # BaseName корректно берет кириллицу без расширения
        $baseName = $targetFile.BaseName
        
        # Разрезаем по Омеге
        $parts = $baseName.Split($omega)
        
        if ($parts.Count -gt 1) {
            # Берем последнюю часть (жанр), Trim() уберет лишние пробелы
            $genre = $parts[-1].Trim()
            $oldName = $folder.Name

            # Проверяем наличие стрелочки. Если ее нет - переименовываем
            if (-not $oldName.Contains($arrow)) {
                $newName = "$genre $arrow $oldName"
                
                try {
                    # Переименование с полным путем для исключения ошибок доступа
                    Rename-Item -Path $folder.FullName -NewName $newName -ErrorAction SilentlyContinue
                } catch {
                    # В тихом режиме ошибки просто игнорируются
                }
            }
        }
    }
}

# Мгновенный выход
exit