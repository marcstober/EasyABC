# TODO: check return codes

Param([Parameter(Position = 0)][System.IO.FileInfo]$Path)

Write-Output $Path
Write-Output (Resolve-Path($Path)) | Get-Item

$path2 = Resolve-Path $Path | Get-Item

$pspath = $path2.DirectoryName + '\' + $path2.BaseName + '.ps'

& 'C:\Program Files (x86)\EasyABC\bin\abcm2ps.exe' $path2  -O $pspath -x -1 -N 2

Write-Output 'hi'
Write-Output $pspath

# TODO: gs10?
$env:Path += ";C:\Program Files\gs\gs10.01.1\bin"
& 'C:\Program Files\gs\gs10.01.1\lib\ps2pdf.bat' $pspath

$timestamp = Get-Date

$leaf = Split-Path -Leaf $path2
# https://superuser.com/a/173127
gswin64c.exe  -o myfooter.pdf -sDEVICE=pdfwrite -sPAPERSIZE=letter -c "72 12 moveto /Helvetica findfont 9 scalefont setfont ($leaf prepared by Marc Stober $timestamp) show"

# $fullpath = $path

$pdfpath = $path2.DirectoryName + '\' + $path2.BaseName + '.pdf'

Push-Location C:\Users\marc\code\EasyABC
./venv/scripts/activate
Set-PSDebug -Trace 2
py addfootertopdf.py "$pdfpath"
Set-PSDebug -Trace 0
./venv/scripts/deactivate
Move-Item .\watermarked.pdf "$pdfpath" -Force
Pop-Location

# TODO: make this optional? and/or check that it's not open in Acrobat before starting
Invoke-Item $pdfpath

