import zipfile
import xml.etree.ElementTree as ET

docx_path = r'C:\Users\Dieu\Downloads\Lab_A9_HuongDanThucHanh.docx'
try:
    with zipfile.ZipFile(docx_path, 'r') as z:
        xml_content = z.read('word/document.xml')
        root = ET.fromstring(xml_content)
        # Find all text elements
        texts = []
        for elem in root.iter():
            if elem.tag.endswith('t') and elem.text:
                texts.append(elem.text)
            elif elem.tag.endswith('br'):
                texts.append('\n')
            elif elem.tag.endswith('p'):
                texts.append('\n')
        print(''.join(texts))
except Exception as e:
    print(f"Error: {e}")
