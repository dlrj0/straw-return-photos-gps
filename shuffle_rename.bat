@echo off
setlocal
cd /d "%~dp0"
echo Shuffle and rename all photos in this folder to 1..n
echo Folder: %CD%
set /p ANS=Continue? (y/n):
if /i not "%ANS%"=="y" exit /b
powershell -NoProfile -ExecutionPolicy Bypass -Command "$f=@(Get-ChildItem -LiteralPath . -File | Where-Object {$_.Extension -match '^\.(jpe?g|png)$'}); if($f.Count -eq 0){Write-Host 'No photos found.';exit}; $s=$f | Sort-Object {Get-Random}; $t=@(); foreach($x in $s){$g=[guid]::NewGuid().ToString('N')+$x.Extension.ToLower(); Rename-Item -LiteralPath $x.FullName -NewName $g; $t+=$g}; $i=1; foreach($g in $t){Rename-Item -LiteralPath $g -NewName ($i.ToString()+[IO.Path]::GetExtension($g)); $i++}; Write-Host ('Done: '+$f.Count+' photos renamed to 1..'+$f.Count)"
pause
