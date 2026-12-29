"""Makes letter.docx, the Word file for the editing tests."""
import io
import zipfile

from docx import Document
from docx.oxml import parse_xml
from docx.oxml.ns import nsdecls
from docx.shared import Pt, RGBColor
from PIL import Image as Pixels

W = nsdecls('w')
document = Document()
body = document.element.body


def add(xml):
    body.insert(len(body) - 1, parse_xml(xml))


document.add_heading('Yearly letter', 1)
growth = document.add_paragraph('Sales went up by ')
run = growth.add_run('12%')
run.bold = True
run.font.color.rgb = RGBColor(0xC0, 0x20, 0x20)
run.font.size = Pt(14)
growth.add_run(' this year.')

# A link, a page number that covers several runs, and a footnote.
document.part.relate_to(
    'https://example.com/',
    'http://schemas.openxmlformats.org/officeDocument/2006/relationships/'
    'hyperlink', is_external=True)
link = [k for k, r in document.part.rels.items() if r.is_external][0]
add(f'''<w:p {W} {nsdecls('r')}><w:bookmarkStart w:id="1" w:name="here"/>
<w:r><w:t xml:space="preserve">Read </w:t></w:r><w:hyperlink r:id="{link}"><w:r>
<w:rPr><w:color w:val="0563C1"/></w:rPr><w:t>our site</w:t></w:r></w:hyperlink>
<w:r><w:t xml:space="preserve"> on page </w:t></w:r>
<w:r><w:fldChar w:fldCharType="begin"/></w:r>
<w:r><w:instrText xml:space="preserve"> PAGE </w:instrText></w:r>
<w:r><w:fldChar w:fldCharType="separate"/></w:r><w:r><w:t>1</w:t></w:r>
<w:r><w:fldChar w:fldCharType="end"/></w:r><w:bookmarkEnd w:id="1"/>
<w:r><w:t xml:space="preserve"> or below</w:t></w:r>
<w:r><w:rPr><w:vertAlign w:val="superscript"/></w:rPr>
<w:footnoteReference w:id="2"/></w:r><w:r><w:t>.</w:t></w:r></w:p>'''.replace(
    '\n', ''))

add(f'''<w:p {W}><w:r><w:t>One</w:t><w:tab/><w:t>two</w:t><w:br/>
<w:t>three</w:t><w:br w:type="page"/><w:t>four</w:t></w:r></w:p>'''.replace(
    '\n', ''))
add(f'''<w:p {W}><w:r><w:t xml:space="preserve">Now </w:t></w:r>
<w:ins w:id="5" w:author="A" w:date="2026-01-01T00:00:00Z"><w:r><w:t>added</w:t>
</w:r></w:ins><w:del w:id="6" w:author="A" w:date="2026-01-01T00:00:00Z"><w:r>
<w:delText>gone</w:delText></w:r></w:del><w:r>
<w:t xml:space="preserve"> text</w:t></w:r></w:p>'''.replace('\n', ''))
math = 'http://schemas.openxmlformats.org/officeDocument/2006/math'
add(f'''<w:p {W} xmlns:m="{math}"><w:r><w:t xml:space="preserve">Area </w:t></w:r>
<m:oMath><m:r><m:t>x=2</m:t></m:r></m:oMath><w:r><w:t xml:space="preserve"> m</w:t>
</w:r></w:p>'''.replace('\n', ''))

# A text box: a paragraph inside a paragraph.
add(f'''<w:p {W} {nsdecls('wp', 'a')}
 xmlns:wps="http://schemas.microsoft.com/office/word/2010/wordprocessingShape">
<w:r><w:t xml:space="preserve">Beside a box</w:t></w:r><w:r><w:drawing>
<wp:inline><wp:extent cx="900000" cy="400000"/><wp:docPr id="9" name="Box"/>
<a:graphic><a:graphicData
 uri="http://schemas.microsoft.com/office/word/2010/wordprocessingShape">
<wps:wsp><wps:cNvSpPr txBox="1"/><wps:spPr><a:xfrm><a:off x="0" y="0"/>
<a:ext cx="900000" cy="400000"/></a:xfrm><a:prstGeom prst="rect"/></wps:spPr>
<wps:txbx><w:txbxContent><w:p><w:r><w:t>In the box</w:t></w:r></w:p>
</w:txbxContent></wps:txbx><wps:bodyPr/></wps:wsp></a:graphicData></a:graphic>
</wp:inline></w:drawing></w:r></w:p>'''.replace('\n', ''))

# A table of contents: one field over several paragraphs.
add(f'''<w:p {W}><w:r><w:fldChar w:fldCharType="begin"/></w:r><w:r>
<w:instrText xml:space="preserve"> TOC \\o </w:instrText></w:r><w:r>
<w:fldChar w:fldCharType="separate"/></w:r><w:r><w:t>Contents one</w:t></w:r>
</w:p>'''.replace('\n', ''))
add(f'<w:p {W}><w:r><w:t>Contents two</w:t></w:r></w:p>')
add(f'<w:p {W}><w:r><w:t>Contents end</w:t></w:r><w:r>'
    '<w:fldChar w:fldCharType="end"/></w:r></w:p>')

add(f'<w:p {W}><w:pPr><w:rPr><w:del w:id="7" w:author="A" '
    'w:date="2026-01-01T00:00:00Z"/></w:rPr></w:pPr><w:del w:id="8" '
    'w:author="A" w:date="2026-01-01T00:00:00Z"><w:r><w:delText>Deleted line'
    '</w:delText></w:r></w:del></w:p>')
add(f'''<w:sdt {W}><w:sdtPr><w:dataBinding w:xpath="/a" w:storeItemID="{{0}}"/>
</w:sdtPr><w:sdtContent><w:p><w:r><w:t>Bound title</w:t></w:r></w:p>
</w:sdtContent></w:sdt>'''.replace('\n', ''))

document.add_paragraph('First point', style='List Bullet')
table = document.add_table(rows=2, cols=2, style='Table Grid')
for number, cell in enumerate(c for row in table.rows for c in row.cells):
    cell.text = f'Cell {number + 1}'
picture = io.BytesIO()
Pixels.new('RGB', (60, 30), (31, 111, 235)).save(picture, 'PNG')
document.add_paragraph('Picture ').add_run().add_picture(picture)
document.add_paragraph('नमस्ते दुनिया 😀 مرحبا')
empty = document.add_paragraph()
empty.paragraph_format.space_after = Pt(20)
quote = document.add_paragraph('', style='Intense Quote')  # bold and italic
quote.add_run('Quoted words')
document.sections[0].header.paragraphs[0].text = 'Header text'

plain = io.BytesIO()
document.save(plain)
with zipfile.ZipFile(plain) as source:
    parts = {i.filename: source.read(i.filename) for i in source.infolist()}
notes = (
    f'<w:footnotes {W}>'
    '<w:footnote w:type="separator" w:id="0"><w:p><w:r><w:separator/></w:r>'
    '</w:p></w:footnote><w:footnote w:type="continuationSeparator" w:id="1">'
    '<w:p><w:r><w:continuationSeparator/></w:r></w:p></w:footnote>'
    '<w:footnote w:id="2"><w:p><w:r><w:t>A note</w:t></w:r></w:p></w:footnote>'
    '</w:footnotes>')
parts['word/footnotes.xml'] = notes.encode()
parts['[Content_Types].xml'] = parts['[Content_Types].xml'].replace(
    b'</Types>',
    b'<Override PartName="/word/footnotes.xml" ContentType="application/vnd.'
    b'openxmlformats-officedocument.wordprocessingml.footnotes+xml"/></Types>')
parts['word/_rels/document.xml.rels'] = parts[
    'word/_rels/document.xml.rels'].replace(
    b'</Relationships>',
    b'<Relationship Id="rId90" Type="http://schemas.openxmlformats.org/'
    b'officeDocument/2006/relationships/footnotes" Target="footnotes.xml"/>'
    b'</Relationships>')
with zipfile.ZipFile('letter.docx', 'w', zipfile.ZIP_DEFLATED) as target:
    for name, data in parts.items():
        info = zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        target.writestr(info, data)
