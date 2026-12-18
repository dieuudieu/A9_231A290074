Add-Type -AssemblyName System.IO.Compression.FileSystem
$path = 'C:\Users\Dieu\Downloads\Lab_A9_HuongDanThucHanh.docx'
$zip = [IO.Compression.ZipFile]::OpenRead($path)
$entry = $zip.GetEntry('word/document.xml')
$reader = New-Object IO.StreamReader($entry.Open())
$xmlContent = $reader.ReadToEnd()
$reader.Close()
$zip.Dispose()

[xml]$xml = $xmlContent
$ns = New-Object Xml.XmlNamespaceManager($xml.NameTable)
$ns.AddNamespace('w', 'http://schemas.openxmlformats.org/wordprocessingml/2006/main')
$nodes = $xml.SelectNodes('//w:p', $ns)
foreach ($p in $nodes) {
    $p.InnerText
}
