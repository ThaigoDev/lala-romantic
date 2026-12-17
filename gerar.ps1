# Gera o index.html final (com as fotos embutidas) a partir de jogo.html + pasta fotos/
# Uso:  powershell -ExecutionPolicy Bypass -File gerar.ps1
$d = $PSScriptRoot
$parts = foreach ($i in 1..11) {
  "$i`:'data:image/jpeg;base64," + [Convert]::ToBase64String([IO.File]::ReadAllBytes("$d\fotos\$i.jpg")) + "'"
}
$tag = "<script>window.FOTOS={" + ($parts -join ",") + "}</script>"
$html = [IO.File]::ReadAllText("$d\jogo.html", [Text.Encoding]::UTF8)
[IO.File]::WriteAllText("$d\index.html", $html.Replace("<!--FOTOS-->", $tag), (New-Object Text.UTF8Encoding $false))
Write-Host "index.html gerado."
